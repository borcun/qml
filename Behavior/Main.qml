import QtQuick

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")

    Rectangle {
        id: page
        x: 20
        y: 20
        width: 600
        height: 440
        color: "lightgray"

        Text {
            id: helloText
            text: "Hello world!"
            y: 30
            anchors.horizontalCenter: page.horizontalCenter
            anchors.verticalCenter: page.verticalCenter
            font.pointSize: 24
            font.bold: true

            Behavior on rotation {
                NumberAnimation {
                    duration: 250
                }
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: helloText.rotation += 90
    }
}
