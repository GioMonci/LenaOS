import QtQuick

Item {
    id: gauge

    required property string label
    required property url icon
    required property int temperature
    required property int maximum

    width: 300
    height: 290

    Canvas {
        anchors.fill: parent
        readonly property real fraction: Math.min(gauge.temperature / gauge.maximum, 1)
        onFractionChanged: requestPaint()

        onPaint: {
            const ctx = getContext("2d")
            ctx.reset()
            ctx.translate(width / 2, 155)
            const radius = 134
            // Sweep 270 degrees clockwise from the lower left.
            const start = 0.75 * Math.PI
            const sweep = 1.5 * Math.PI
            const end = start + sweep * fraction

            ctx.lineWidth = 12
            ctx.lineCap = "round"
            ctx.strokeStyle = "#393b3d"
            ctx.beginPath()
            ctx.arc(0, 0, radius, start, start + sweep)
            ctx.stroke()

            const heat = ctx.createLinearGradient(0, radius, 0, -radius)
            heat.addColorStop(0, "#c44b12")
            heat.addColorStop(1, "#ff8937")
            ctx.strokeStyle = heat
            ctx.beginPath()
            ctx.arc(0, 0, radius, start, end)
            ctx.stroke()

            const intervals = 40
            ctx.lineWidth = 2
            for (let i = 0; i <= intervals; ++i) {
                const angle = start + sweep * i / intervals
                const x = Math.cos(angle)
                const y = Math.sin(angle)
                const inner = i % 5 === 0 ? 108 : 114
                ctx.strokeStyle = angle <= end ? "#e67230" : "#67696b"
                ctx.beginPath()
                ctx.moveTo(inner * x, inner * y)
                ctx.lineTo(119 * x, 119 * y)
                ctx.stroke()
            }

            ctx.beginPath()
            ctx.arc(radius * Math.cos(end), radius * Math.sin(end), 9, 0, 2 * Math.PI)
            ctx.fillStyle = "#fff5e8"
            ctx.fill()
            ctx.lineWidth = 4
            ctx.strokeStyle = "#ff802f"
            ctx.stroke()
        }
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        y: 78
        text: gauge.label
        color: "#eceae6"
        font.pixelSize: 22
        font.bold: true
        font.letterSpacing: 3
    }

    Row {
        anchors.horizontalCenter: parent.horizontalCenter
        y: 105
        spacing: 4

        Text {
            objectName: gauge.label + "Reading"
            text: gauge.temperature
            color: "#faf9f6"
            font.pixelSize: 86
            font.bold: true
            font.letterSpacing: -3
            width: Math.min(implicitWidth, 162)
            fontSizeMode: Text.HorizontalFit
        }

        Text {
            y: 14
            text: "°F"
            font.pixelSize: 30
            font.bold: true
            color: "#bdbebf"
        }
    }

    Image {
        anchors.horizontalCenter: parent.horizontalCenter
        y: 216
        source: gauge.icon
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.horizontalCenterOffset: -95
        y: 264
        text: "0"
        color: "#b5b6b7"
        font.pixelSize: 16
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.horizontalCenterOffset: 95
        y: 264
        text: gauge.maximum
        color: "#b5b6b7"
        font.pixelSize: 16
    }
}
