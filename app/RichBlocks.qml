import QtQuick
import QtQuick.Layouts
import qs.Commons
import "Model.js" as Model

// Renders a normalized TDLib richMessage block tree inside a message bubble.
//
// All message text goes through Model.richText (escaped HTML, checked link schemes) or PlainText.
// Wide tables and code blocks scroll sideways inside the bubble; the wheel still scrolls the chat.
ColumnLayout {
  id: root

  property var app
  property var view
  property var message
  property var blocks: []
  property real maxWidth: 0
  property bool revealed: false
  property string codeBackground: "transparent"
  property string linkHex: ""
  property var emojiImages: null
  property bool isFull: true
  property bool isRtl: false
  property int depth: 0
  property string keyPrefix: ""

  readonly property real messageId: root.message ? root.message.id : 0
  readonly property bool loadingFull: root.depth === 0 && !!root.view && !!root.view.richLoading && !!root.view.richLoading[root.messageId]
  readonly property string loadError: root.depth === 0 && !!root.view && !!root.view.richErrors ? (root.view.richErrors[root.messageId] || "") : ""

  spacing: root.depth === 0 ? Style.space(6) : Style.space(4)

  // Layouts take their real size a frame late. The chat list goes back to its end whenever its height
  // changes, so a row that starts tall and then shrinks makes it create and drop rows without end.
  // This gives every nested layout its size at once: widths on the way down, heights on the way up.
  function settle() { root.polishTree(root) }

  function polishTree(item) {
    item.ensurePolished()
    for (var i = 0; i < item.children.length; i++) root.polishTree(item.children[i])
    item.ensurePolished()
  }

  function openLink(link) {
    if (root.view && root.message) root.view.openLink(link, root.message)
  }

  function headingSize(block) {
    var role = block ? block.role : ""
    var level = block && typeof block.level === "number" ? block.level : 2
    if (role === "title" || (role === "section" && level <= 1)) return Math.round(Style.font.title * 1.2)
    if (role === "header" || role === "subtitle" || (role === "section" && level === 2)) return Style.font.title
    if (role === "subheader" || (role === "section" && level === 3)) return Math.round(Style.font.body * 1.12)
    if (role === "section" && level === 4) return Style.font.body
    if (role === "section" && level === 5) return Style.font.bodySmall
    return Style.font.caption
  }

  function detailOpen(key, initialOpen) {
    if (root.view && root.view.richDetails && root.view.richDetails[key] !== undefined) {
      return !!root.view.richDetails[key]
    }
    return !!initialOpen
  }

  function toggleDetail(key, initialOpen) {
    if (root.view) root.view.toggleRichDetail(key, !!initialOpen)
  }

  function componentFor(kind) {
    switch (kind) {
    case "heading": return headingComp
    case "paragraph": return paragraphComp
    case "pre": return preComp
    case "math": return mathComp
    case "list": return listComp
    case "quote": return quoteComp
    case "expandableQuote": return expandableQuoteComp
    case "pullQuote": return pullQuoteComp
    case "table": return tableComp
    case "details": return detailsComp
    case "divider": return dividerComp
    case "footer": return footerComp
    case "thinking": return thinkingComp
    case "muted": return mutedComp
    default: return placeholderComp
    }
  }

  Repeater {
    model: root.blocks && typeof root.blocks.length === "number" ? root.blocks : []
    delegate: Loader {
      id: slot
      required property var modelData
      required property int index
      readonly property var block: modelData || ({})
      readonly property int blockIndex: index

      Layout.fillWidth: true
      Layout.maximumWidth: root.maxWidth
      sourceComponent: root.componentFor(block.kind)
    }
  }

  // Truncated rich message (is_full == false): user asks explicitly before fetching the rest.
  ColumnLayout {
    visible: root.depth === 0 && !root.isFull
    Layout.fillWidth: true
    spacing: Style.space(4)

    Rectangle {
      id: fullButton
      implicitWidth: Math.min(root.maxWidth, fullLabel.implicitWidth + Style.space(20))
      implicitHeight: fullLabel.implicitHeight + Style.space(10)
      radius: Style.cornerRadius
      color: Qt.rgba(root.app.accent.r, root.app.accent.g, root.app.accent.b,
                     fullArea.containsMouse && !root.loadingFull ? 0.22 : 0.12)
      border.width: 1
      border.color: Qt.rgba(root.app.accent.r, root.app.accent.g, root.app.accent.b, 0.35)

      Text {
        id: fullLabel
        anchors.centerIn: parent
        text: root.loadingFull ? "Loading…" : "Show full message"
        textFormat: Text.PlainText
        color: root.app.accentText
        font.family: root.app.fontFamily
        font.pixelSize: Style.font.bodySmall
        font.bold: true
      }

      MouseArea {
        id: fullArea
        anchors.fill: parent
        enabled: !root.loadingFull
        hoverEnabled: true
        cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
        onClicked: if (root.view && root.message) root.view.loadFullRich(root.message)
      }
    }

    Text {
      visible: root.loadError !== ""
      Layout.fillWidth: true
      Layout.maximumWidth: root.maxWidth
      wrapMode: Text.Wrap
      text: root.loadError
      textFormat: Text.PlainText
      color: root.app.urgent
      font.family: root.app.fontFamily
      font.pixelSize: Style.font.caption
    }
  }

  FontMetrics {
    id: bodyMetrics
    font.family: root.app.fontFamily
    font.pixelSize: Style.font.body
  }

  // ------------------------------------------------ reusable primitives

  component RichLine: Text {
    id: line
    property string sourceText: ""
    property var sourceEntities: []
    property string prefixText: ""

    text: prefixText
          ? Model.richTextWithPrefix(prefixText, sourceText, sourceEntities, root.revealed, root.codeBackground, root.emojiImages, root.linkHex)
          : Model.richText(sourceText, sourceEntities, root.revealed, root.codeBackground, root.emojiImages, root.linkHex)
    textFormat: Text.RichText
    wrapMode: Text.Wrap
    horizontalAlignment: root.isRtl ? Text.AlignRight : Text.AlignLeft
    color: root.app.foreground
    linkColor: root.app.accentText
    font.family: root.app.fontFamily
    font.pixelSize: Style.font.body
    onLinkActivated: function (link) { root.openLink(link) }

    HoverHandler { cursorShape: line.hoveredLink ? Qt.PointingHandCursor : Qt.ArrowCursor }
  }

  // Horizontal scroller for wide tables and code/math blocks.
  component HScroll: Item {
    id: scroller
    default property alias content: inner.data
    property real contentWidth: 0
    property real contentHeight: 0
    property real contentX: 0
    readonly property bool overflowing: scroller.contentWidth > scroller.width + 1
    readonly property real maxX: Math.max(0, scroller.contentWidth - scroller.width)

    onMaxXChanged: if (scroller.contentX > scroller.maxX) scroller.contentX = scroller.maxX

    clip: true
    implicitWidth: scroller.contentWidth
    implicitHeight: scroller.contentHeight + (scroller.overflowing ? Style.space(8) : 0)

    Item {
      id: inner
      x: -scroller.contentX
      y: 0
      width: Math.max(scroller.width, scroller.contentWidth)
      height: scroller.contentHeight
    }

    // A MouseArea, not a WheelHandler: a handler keeps the wheel from the chat list even when it
    // does not accept it. What is not a sideways scroll of a block that overflows goes on to the list.
    MouseArea {
      anchors.fill: parent
      z: -1
      acceptedButtons: Qt.NoButton
      onWheel: function (event) {
        var touchpad = event.pixelDelta.x !== 0 || event.pixelDelta.y !== 0
        var dx = touchpad ? event.pixelDelta.x * 1.8 : event.angleDelta.x
        var dy = touchpad ? event.pixelDelta.y * 1.8 : event.angleDelta.y
        if (event.modifiers & Qt.ShiftModifier) [dx, dy] = [dy, dx]
        event.accepted = scroller.overflowing && Math.abs(dx) > Math.abs(dy)
        if (event.accepted) scroller.contentX = Math.max(0, Math.min(scroller.maxX, scroller.contentX - dx))
      }
    }

    DragHandler {
      target: null
      enabled: scroller.overflowing
      yAxis.enabled: false
      property real startX: 0
      onActiveChanged: if (active) startX = scroller.contentX
      onTranslationChanged: {
        if (active) scroller.contentX = Math.max(0, Math.min(scroller.maxX, startX - translation.x))
      }
    }

    Item {
      visible: scroller.overflowing
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.bottom: parent.bottom
      height: Style.space(6)

      Rectangle {
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: parent.left
        anchors.right: parent.right
        height: Style.space(3)
        radius: height / 2
        color: Qt.rgba(root.app.foreground.r, root.app.foreground.g, root.app.foreground.b, 0.08)

        Rectangle {
          readonly property real ratio: scroller.contentWidth > 0 ? Math.min(1, scroller.width / scroller.contentWidth) : 1
          readonly property real thumbW: Math.max(Style.space(24), parent.width * ratio)
          x: scroller.maxX > 0 ? (parent.width - thumbW) * (scroller.contentX / scroller.maxX) : 0
          width: thumbW
          height: parent.height
          radius: height / 2
          color: Qt.rgba(root.app.foreground.r, root.app.foreground.g, root.app.foreground.b, barArea.containsMouse ? 0.45 : 0.25)
        }
      }

      MouseArea {
        id: barArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        function jump(mx) {
          if (parent.width <= 0) return
          var ratio = Math.max(0, Math.min(1, mx / parent.width))
          scroller.contentX = ratio * scroller.maxX
        }
        onPressed: function (mouse) { jump(mouse.x) }
        onPositionChanged: function (mouse) { if (pressed) jump(mouse.x) }
      }
    }
  }

  // Dynamic recursion for nested block containers (lists, block quotes, details).
  component NestedBlocks: Loader {
    id: nested
    property var subBlocks: []
    property real subMaxWidth: root.maxWidth
    property string subKeyPrefix: root.keyPrefix
    property bool loadEnabled: true

    active: loadEnabled && root.depth < 16 && !!subBlocks && typeof subBlocks.length === "number" && subBlocks.length > 0
    source: active ? Qt.resolvedUrl("RichBlocks.qml") : ""
    Layout.fillWidth: true

    onLoaded: {
      item.app = Qt.binding(function () { return root.app })
      item.view = Qt.binding(function () { return root.view })
      item.message = Qt.binding(function () { return root.message })
      item.blocks = Qt.binding(function () { return nested.subBlocks })
      item.maxWidth = Qt.binding(function () { return nested.subMaxWidth })
      item.revealed = Qt.binding(function () { return root.revealed })
      item.codeBackground = Qt.binding(function () { return root.codeBackground })
      item.linkHex = Qt.binding(function () { return root.linkHex })
      item.emojiImages = Qt.binding(function () { return root.emojiImages })
      item.isRtl = Qt.binding(function () { return root.isRtl })
      item.depth = root.depth + 1
      item.keyPrefix = Qt.binding(function () { return nested.subKeyPrefix })
    }
  }

  // ------------------------------------------------ block renderers

  Component {
    id: headingComp
    RichLine {
      readonly property var b: parent ? parent.block : ({})
      sourceText: b.text || ""
      sourceEntities: b.entities || []
      font.pixelSize: root.headingSize(b)
      font.bold: b.role !== "subtitle"
      color: b.role === "subtitle" || b.role === "kicker" ? root.app.muted : root.app.foreground
    }
  }

  Component {
    id: paragraphComp
    RichLine {
      readonly property var b: parent ? parent.block : ({})
      sourceText: b.text || ""
      sourceEntities: b.entities || []
    }
  }

  Component {
    id: preComp
    Rectangle {
      id: preBox
      readonly property var b: parent ? parent.block : ({})
      readonly property real pad: Style.space(8)
      implicitWidth: Math.min(root.maxWidth, Math.max(langLabel.visible ? langLabel.implicitWidth : 0, codeText.implicitWidth) + pad * 2)
      implicitHeight: preCol.implicitHeight + pad * 2
      radius: Style.cornerRadius
      color: Qt.rgba(root.app.foreground.r, root.app.foreground.g, root.app.foreground.b, 0.06)
      border.width: 1
      border.color: Qt.rgba(root.app.foreground.r, root.app.foreground.g, root.app.foreground.b, 0.12)

      Column {
        id: preCol
        x: preBox.pad
        y: preBox.pad
        width: Math.max(0, preBox.width - preBox.pad * 2)
        spacing: Style.space(4)

        Text {
          id: langLabel
          visible: (preBox.b.language || "") !== ""
          width: parent.width
          elide: Text.ElideRight
          text: preBox.b.language || ""
          textFormat: Text.PlainText
          color: root.app.muted
          font.family: root.app.fontFamily
          font.pixelSize: Style.font.caption
          font.bold: true
        }

        HScroll {
          width: parent.width
          height: implicitHeight
          contentWidth: codeText.implicitWidth
          contentHeight: codeText.implicitHeight

          Text {
            id: codeText
            text: Model.richText(preBox.b.text || "", preBox.b.entities || [], root.revealed, "transparent", root.emojiImages, root.linkHex)
            textFormat: Text.RichText
            color: root.app.foreground
            linkColor: root.app.accentText
            font.family: "monospace"
            font.pixelSize: Style.font.bodySmall
            onLinkActivated: function (link) { root.openLink(link) }
            HoverHandler { cursorShape: codeText.hoveredLink ? Qt.PointingHandCursor : Qt.ArrowCursor }
          }
        }
      }
    }
  }

  Component {
    id: mathComp
    Rectangle {
      id: mathBox
      readonly property var b: parent ? parent.block : ({})
      readonly property real pad: Style.space(8)
      implicitWidth: Math.min(root.maxWidth, mathText.implicitWidth + pad * 2)
      implicitHeight: mathScroll.implicitHeight + pad * 2
      radius: Style.cornerRadius
      color: Qt.rgba(root.app.foreground.r, root.app.foreground.g, root.app.foreground.b, 0.05)

      HScroll {
        id: mathScroll
        x: mathBox.pad
        y: mathBox.pad
        width: Math.max(0, mathBox.width - mathBox.pad * 2)
        height: implicitHeight
        contentWidth: mathText.implicitWidth
        contentHeight: mathText.implicitHeight

        Text {
          id: mathText
          text: mathBox.b.text || ""
          textFormat: Text.PlainText
          color: root.app.foreground
          font.family: "monospace"
          font.pixelSize: Style.font.bodySmall
        }
      }
    }
  }

  Component {
    id: listComp
    ColumnLayout {
      id: listBox
      readonly property var b: parent ? parent.block : ({})
      readonly property int bIndex: parent ? parent.blockIndex : 0
      spacing: Style.space(4)

      Repeater {
        model: listBox.b.items && typeof listBox.b.items.length === "number" ? listBox.b.items : []
        delegate: RowLayout {
          id: listItem
          required property var modelData
          required property int index
          readonly property var entry: modelData || ({})
          readonly property bool hasCheckbox: entry.checked === true || entry.checked === false
          // A bot may write a long label: it must leave room for the item.
          readonly property real maxMarkerWidth: Math.max(Style.space(16), root.maxWidth * 0.3)
          readonly property real markerWidth: hasCheckbox ? Style.space(18)
                                            : Math.min(maxMarkerWidth, Math.max(Style.space(16), Math.ceil(markerText.implicitWidth)))

          Layout.fillWidth: true
          spacing: Style.space(6)

          Item {
            visible: listItem.hasCheckbox
            Layout.alignment: Qt.AlignTop
            Layout.topMargin: Style.space(2)
            implicitWidth: Style.space(16)
            implicitHeight: Style.space(16)

            Rectangle {
              anchors.centerIn: parent
              width: Style.space(14)
              height: Style.space(14)
              radius: Style.space(3)
              color: listItem.entry.checked ? Qt.rgba(root.app.accent.r, root.app.accent.g, root.app.accent.b, 0.2) : "transparent"
              border.width: 1
              border.color: listItem.entry.checked ? root.app.accent : root.app.muted

              Text {
                visible: listItem.entry.checked === true
                anchors.centerIn: parent
                text: "✓"
                textFormat: Text.PlainText
                color: root.app.accentText
                font.family: root.app.fontFamily
                font.pixelSize: Style.font.caption
                font.bold: true
              }
            }
          }

          Text {
            id: markerText
            visible: !listItem.hasCheckbox
            Layout.alignment: Qt.AlignTop
            Layout.preferredWidth: listItem.markerWidth
            elide: Text.ElideRight
            text: listItem.entry.label || "•"
            textFormat: Text.PlainText
            color: root.app.muted
            font.family: root.app.fontFamily
            font.pixelSize: Style.font.body
          }

          NestedBlocks {
            Layout.fillWidth: true
            subBlocks: listItem.entry.blocks || []
            subMaxWidth: Math.max(Style.space(60), root.maxWidth - listItem.markerWidth - Style.space(6))
            subKeyPrefix: root.keyPrefix + ":" + listBox.bIndex + ":" + listItem.index
          }
        }
      }
    }
  }

  Component {
    id: quoteComp
    Rectangle {
      id: quoteBox
      readonly property var b: parent ? parent.block : ({})
      readonly property int bIndex: parent ? parent.blockIndex : 0
      readonly property real stripe: Style.space(3)
      readonly property real padL: stripe + Style.space(8)
      readonly property real padR: Style.space(8)
      readonly property real padY: Style.space(6)
      implicitWidth: Math.min(root.maxWidth, quoteCol.implicitWidth + padL + padR)
      implicitHeight: quoteCol.implicitHeight + padY * 2
      radius: Style.cornerRadius
      color: Qt.rgba(root.app.accent.r, root.app.accent.g, root.app.accent.b, 0.06)

      Rectangle {
        width: quoteBox.stripe
        height: quoteBox.height
        radius: width / 2
        color: root.app.accent
      }

      ColumnLayout {
        id: quoteCol
        x: quoteBox.padL
        y: quoteBox.padY
        width: Math.max(0, quoteBox.width - quoteBox.padL - quoteBox.padR)
        spacing: Style.space(4)

        NestedBlocks {
          subBlocks: quoteBox.b.blocks || []
          subMaxWidth: Math.max(Style.space(60), root.maxWidth - quoteBox.padL - quoteBox.padR)
          subKeyPrefix: root.keyPrefix + ":" + quoteBox.bIndex
        }

        RichLine {
          visible: (quoteBox.b.credit || "") !== ""
          Layout.fillWidth: true
          prefixText: "— "
          sourceText: quoteBox.b.credit || ""
          sourceEntities: quoteBox.b.creditEntities || []
          color: root.app.muted
          font.pixelSize: Style.font.caption
          font.italic: true
        }
      }
    }
  }

  Component {
    id: expandableQuoteComp
    Rectangle {
      id: expBox
      readonly property var b: parent ? parent.block : ({})
      readonly property int bIndex: parent ? parent.blockIndex : 0
      readonly property string dKey: root.keyPrefix + ":eq:" + bIndex
      readonly property bool expanded: root.detailOpen(dKey, false)
      readonly property real stripe: Style.space(3)
      readonly property real padL: stripe + Style.space(8)
      readonly property real padR: Style.space(8)
      readonly property real padY: Style.space(6)
      readonly property real collapsedLimit: Math.ceil(bodyMetrics.lineSpacing * 3)
      readonly property bool clips: expText.implicitHeight > collapsedLimit + Style.space(4)

      implicitWidth: Math.min(root.maxWidth, expCol.implicitWidth + padL + padR)
      implicitHeight: expCol.implicitHeight + padY * 2
      radius: Style.cornerRadius
      color: Qt.rgba(root.app.accent.r, root.app.accent.g, root.app.accent.b, 0.06)

      Rectangle {
        width: expBox.stripe
        height: expBox.height
        radius: width / 2
        color: root.app.accent
      }

      ColumnLayout {
        id: expCol
        x: expBox.padL
        y: expBox.padY
        width: Math.max(0, expBox.width - expBox.padL - expBox.padR)
        spacing: Style.space(4)

        Item {
          Layout.fillWidth: true
          clip: true
          implicitWidth: expText.implicitWidth
          implicitHeight: expBox.expanded || !expBox.clips ? expText.implicitHeight : expBox.collapsedLimit

          RichLine {
            id: expText
            width: parent.width
            sourceText: expBox.b.text || ""
            sourceEntities: expBox.b.entities || []
          }
        }

        RichLine {
          visible: (expBox.b.credit || "") !== "" && (expBox.expanded || !expBox.clips)
          Layout.fillWidth: true
          prefixText: "— "
          sourceText: expBox.b.credit || ""
          sourceEntities: expBox.b.creditEntities || []
          color: root.app.muted
          font.pixelSize: Style.font.caption
          font.italic: true
        }

        Text {
          visible: expBox.clips
          text: expBox.expanded ? "Show less" : "Show more"
          textFormat: Text.PlainText
          color: root.app.accentText
          font.family: root.app.fontFamily
          font.pixelSize: Style.font.caption
          font.bold: true

          MouseArea {
            anchors.fill: parent
            anchors.margins: -Style.space(4)
            cursorShape: Qt.PointingHandCursor
            onClicked: root.toggleDetail(expBox.dKey, false)
          }
        }
      }
    }
  }

  Component {
    id: pullQuoteComp
    Item {
      id: pullBox
      readonly property var b: parent ? parent.block : ({})
      readonly property real padX: Style.space(10)
      readonly property real padY: Style.space(8)
      implicitWidth: Math.min(root.maxWidth, pullCol.implicitWidth + padX * 2)
      implicitHeight: pullCol.implicitHeight + padY * 2

      Rectangle {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        height: Style.space(2)
        color: Qt.rgba(root.app.accent.r, root.app.accent.g, root.app.accent.b, 0.45)
      }
      Rectangle {
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        height: Style.space(2)
        color: Qt.rgba(root.app.accent.r, root.app.accent.g, root.app.accent.b, 0.45)
      }

      ColumnLayout {
        id: pullCol
        x: pullBox.padX
        y: pullBox.padY
        width: Math.max(0, pullBox.width - pullBox.padX * 2)
        spacing: Style.space(4)

        RichLine {
          Layout.fillWidth: true
          sourceText: pullBox.b.text || ""
          sourceEntities: pullBox.b.entities || []
          font.pixelSize: Math.round(Style.font.body * 1.08)
          font.italic: true
        }

        RichLine {
          visible: (pullBox.b.credit || "") !== ""
          Layout.fillWidth: true
          prefixText: "— "
          sourceText: pullBox.b.credit || ""
          sourceEntities: pullBox.b.creditEntities || []
          color: root.app.muted
          font.pixelSize: Style.font.caption
          font.italic: true
        }
      }
    }
  }

  Component {
    id: tableComp
    ColumnLayout {
      id: tableBlock
      readonly property var b: parent ? parent.block : ({})
      readonly property int colCount: Math.max(0, typeof b.cols === "number" ? b.cols : 0)
      readonly property real padX: b.compact ? Style.space(5) : Style.space(8)
      readonly property real padY: b.compact ? Style.space(3) : Style.space(5)
      readonly property color lineColor: Qt.rgba(root.app.foreground.r, root.app.foreground.g, root.app.foreground.b, 0.2)
      spacing: Style.space(4)

      RichLine {
        id: tableCaption
        visible: (tableBlock.b.caption || "") !== ""
        Layout.fillWidth: true
        sourceText: tableBlock.b.caption || ""
        sourceEntities: tableBlock.b.captionEntities || []
        color: root.app.muted
        font.pixelSize: Style.font.caption
        font.italic: true
      }

      HScroll {
        visible: tableBlock.colCount > 0 && !!tableBlock.b.cells && typeof tableBlock.b.cells.length === "number" && tableBlock.b.cells.length > 0
        Layout.fillWidth: true
        implicitWidth: Math.min(root.maxWidth, tableOuter.width)
        contentWidth: tableOuter.width
        contentHeight: tableOuter.height

        Rectangle {
          id: tableOuter
          readonly property int borderPx: tableBlock.b.bordered ? 1 : 0
          width: tableGrid.implicitWidth + borderPx * 2
          height: tableGrid.implicitHeight + borderPx * 2
          radius: Style.cornerRadius / 2
          clip: true
          color: "transparent"
          border.width: borderPx
          border.color: tableBlock.lineColor

          GridLayout {
            id: tableGrid
            x: tableOuter.borderPx
            y: tableOuter.borderPx
            width: tableGrid.implicitWidth
            height: tableGrid.implicitHeight
            columns: Math.max(1, tableBlock.colCount)
            rowSpacing: 0
            columnSpacing: 0

            Repeater {
              model: tableBlock.b.cells && typeof tableBlock.b.cells.length === "number" ? tableBlock.b.cells : []
              delegate: Rectangle {
                id: cellBox
                required property var modelData
                readonly property var cell: modelData || ({})
                readonly property bool isHidden: cell.hidden === true
                readonly property int cSpan: Math.max(1, cell.colspan || 1)
                readonly property int rSpan: Math.max(1, cell.rowspan || 1)
                readonly property real maxCellText: Math.max(
                  Style.space(80),
                  (tableBlock.colCount > 1 ? Math.min(root.maxWidth * 0.65, Style.space(260)) : root.maxWidth - tableBlock.padX * 2) * cSpan
                )

                Layout.row: cell.row || 0
                Layout.column: cell.col || 0
                Layout.columnSpan: cSpan
                Layout.rowSpan: rSpan
                Layout.fillWidth: true
                Layout.fillHeight: true
                implicitWidth: Math.min(cellText.implicitWidth, maxCellText) + tableBlock.padX * 2
                implicitHeight: cellText.implicitHeight + tableBlock.padY * 2

                color: isHidden ? "transparent"
                     : (cell.header ? Qt.rgba(root.app.foreground.r, root.app.foreground.g, root.app.foreground.b, 0.08)
                                    : (tableBlock.b.striped && ((cell.row || 0) % 2 === 1)
                                       ? Qt.rgba(root.app.foreground.r, root.app.foreground.g, root.app.foreground.b, 0.04)
                                       : "transparent"))

                RichLine {
                  id: cellText
                  visible: !cellBox.isHidden
                  x: tableBlock.padX
                  y: cellBox.cell.valign === "top" ? tableBlock.padY
                   : (cellBox.cell.valign === "bottom" ? Math.max(tableBlock.padY, cellBox.height - height - tableBlock.padY)
                                                       : Math.max(tableBlock.padY, (cellBox.height - height) / 2))
                  width: Math.max(0, cellBox.width - tableBlock.padX * 2)
                  sourceText: cellBox.cell.text || ""
                  sourceEntities: cellBox.cell.entities || []
                  font.pixelSize: Style.font.bodySmall
                  font.bold: cellBox.cell.header === true
                  horizontalAlignment: cellBox.cell.align === "center" ? Text.AlignHCenter
                                     : (cellBox.cell.align === "right" ? Text.AlignRight : Text.AlignLeft)
                }

                Rectangle {
                  visible: !cellBox.isHidden && (tableBlock.b.bordered || cellBox.cell.header === true
                           || (cellBox.cell.row || 0) + cellBox.rSpan < (tableBlock.b.rowCount || 0))
                  anchors.left: parent.left
                  anchors.right: parent.right
                  anchors.bottom: parent.bottom
                  height: 1
                  color: cellBox.cell.header === true
                         ? Qt.rgba(root.app.foreground.r, root.app.foreground.g, root.app.foreground.b, 0.25)
                         : Qt.rgba(root.app.foreground.r, root.app.foreground.g, root.app.foreground.b, tableBlock.b.bordered ? 0.2 : 0.1)
                }

                Rectangle {
                  visible: !cellBox.isHidden && tableBlock.b.bordered === true
                           && (cellBox.cell.col || 0) + cellBox.cSpan < tableBlock.colCount
                  anchors.top: parent.top
                  anchors.bottom: parent.bottom
                  anchors.right: parent.right
                  width: 1
                  color: tableBlock.lineColor
                }
              }
            }
          }
        }
      }
    }
  }

  Component {
    id: detailsComp
    ColumnLayout {
      id: detBox
      readonly property var b: parent ? parent.block : ({})
      readonly property int bIndex: parent ? parent.blockIndex : 0
      readonly property string dKey: root.keyPrefix + ":d:" + bIndex
      readonly property bool open: root.detailOpen(dKey, b.open === true)
      spacing: Style.space(4)

      Rectangle {
        Layout.fillWidth: true
        implicitWidth: Math.min(root.maxWidth, detHeaderRow.implicitWidth + Style.space(16))
        implicitHeight: detHeaderRow.implicitHeight + Style.space(10)
        radius: Style.cornerRadius
        color: Qt.rgba(root.app.foreground.r, root.app.foreground.g, root.app.foreground.b, detArea.containsMouse ? 0.08 : 0.04)

        MouseArea {
          id: detArea
          anchors.fill: parent
          hoverEnabled: true
          cursorShape: Qt.PointingHandCursor
          onClicked: root.toggleDetail(detBox.dKey, detBox.b.open === true)
        }

        RowLayout {
          id: detHeaderRow
          anchors.left: parent.left
          anchors.right: parent.right
          anchors.verticalCenter: parent.verticalCenter
          anchors.leftMargin: Style.space(8)
          anchors.rightMargin: Style.space(8)
          spacing: Style.space(6)

          Text {
            Layout.alignment: Qt.AlignTop
            text: detBox.open ? "▾" : "▸"
            textFormat: Text.PlainText
            color: root.app.muted
            font.family: root.app.fontFamily
            font.pixelSize: Style.font.body
          }

          RichLine {
            Layout.fillWidth: true
            sourceText: detBox.b.header || "Details"
            sourceEntities: detBox.b.headerEntities || []
            font.bold: true
          }
        }
      }

      Item {
        visible: detBox.open
        Layout.fillWidth: true
        implicitWidth: detBody.implicitWidth + Style.space(12)
        implicitHeight: detBody.implicitHeight

        Rectangle {
          x: Style.space(4)
          width: 1
          height: parent.height
          color: Qt.rgba(root.app.foreground.r, root.app.foreground.g, root.app.foreground.b, 0.14)
        }

        NestedBlocks {
          id: detBody
          x: Style.space(12)
          width: Math.max(0, parent.width - Style.space(12))
          height: implicitHeight
          loadEnabled: detBox.open
          subBlocks: detBox.b.blocks || []
          subMaxWidth: Math.max(Style.space(60), root.maxWidth - Style.space(12))
          subKeyPrefix: detBox.dKey
        }
      }
    }
  }

  Component {
    id: dividerComp
    Item {
      implicitWidth: Style.space(80)
      implicitHeight: Style.space(9)

      Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        height: 1
        color: Qt.rgba(root.app.foreground.r, root.app.foreground.g, root.app.foreground.b, 0.18)
      }
    }
  }

  Component {
    id: footerComp
    RichLine {
      readonly property var b: parent ? parent.block : ({})
      sourceText: b.text || ""
      sourceEntities: b.entities || []
      color: root.app.muted
      font.pixelSize: Style.font.caption
    }
  }

  Component {
    id: thinkingComp
    RichLine {
      readonly property var b: parent ? parent.block : ({})
      sourceText: b.text || ""
      sourceEntities: b.entities || []
      color: root.app.muted
      font.pixelSize: Style.font.bodySmall
      font.italic: true
    }
  }

  Component {
    id: mutedComp
    RichLine {
      readonly property var b: parent ? parent.block : ({})
      sourceText: b.text || ""
      sourceEntities: b.entities || []
      color: root.app.muted
      font.pixelSize: Style.font.bodySmall
    }
  }

  Component {
    id: placeholderComp
    RichLine {
      readonly property var b: parent ? parent.block : ({})
      readonly property string label: b.label || "Unsupported block"
      readonly property string caption: b.text || ""
      prefixText: caption ? label + ": " : label
      sourceText: caption
      sourceEntities: b.entities || []
      color: root.app.muted
      font.pixelSize: Style.font.bodySmall
      font.italic: true
    }
  }
}
