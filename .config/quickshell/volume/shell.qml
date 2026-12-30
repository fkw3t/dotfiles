import QtQuick
import Quickshell
import Quickshell.Services.Pipewire

// show the volume bar briefly when the level changes
ShellRoot {
    id: shell

    readonly property int edgeGap: 55

    // track the default sink to receive volume updates
    PwObjectTracker {
        objects: [Pipewire.defaultAudioSink]
    }

    property real level: Pipewire.defaultAudioSink?.audio?.volume ?? 0
    property bool showing: false

    Connections {
        target: Pipewire.defaultAudioSink?.audio
        function onVolumeChanged() {
            shell.showing = true;
            hideTimer.restart();
        }
    }

    Timer {
        id: hideTimer
        interval: 1300
        onTriggered: shell.showing = false
    }

    PanelWindow {
        id: win
        anchors.right: true
        anchors.top: true
        anchors.bottom: true
        margins.right: shell.edgeGap
        implicitWidth: 14
        color: "transparent"
        exclusionMode: ExclusionMode.Ignore
        aboveWindows: true

        // slide the bar off the right edge when hidden
        Item {
            id: content
            width: parent.width
            height: Math.min(240, parent.height)
            anchors.verticalCenter: parent.verticalCenter
            x: shell.showing ? 0 : (win.width + shell.edgeGap)

            Behavior on x {
                NumberAnimation { duration: 260; easing.type: Easing.OutCubic }
            }

            Rectangle {
                id: track
                anchors.fill: parent
                radius: 5
                color: "#101010"

                Rectangle {
                    id: fill
                    anchors.bottom: parent.bottom
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: parent.width
                    radius: 5
                    color: "#ffffffff"
                    height: Math.round(parent.height * shell.level)

                    Behavior on height {
                        NumberAnimation { duration: 130; easing.type: Easing.OutQuad }
                    }
                }
            }
        }
    }
}
