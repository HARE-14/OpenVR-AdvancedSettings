import QtQuick 2.7
import QtQuick.Controls.Basic
import QtQuick.Layouts 1.3
import ovras.advsettings 1.0
import "../../common"

SettingsGroupBox {
    id: spaceTurnGroupBox
    Layout.fillWidth: true

    title: qsTr("Space Turn (for manual redirected walking)")

    ColumnLayout {
        spacing: 0
        anchors.fill: parent

        RowLayout {
            Layout.preferredHeight: rowHeight
            Layout.fillWidth: true

            MyToggleButton {
                id: turnBindLeft
                text: qsTr("Left Hand")
                onCheckedChanged: {
                    MoveCenterTabController.turnBindLeft = this.checked
                }
            }

            MyToggleButton {
                id: turnBindRight
                text: qsTr("Right Hand")
                onCheckedChanged: {
                    MoveCenterTabController.turnBindRight = this.checked
                }
            }

            Item {
                Layout.fillWidth: true
            }

            MyText {
                text: qsTr("Comfort Mode")
                horizontalAlignment: Text.AlignRight
                Layout.rightMargin: 10
            }

            MySlider {
                id: turnComfortSlider
                from: 0
                to: 10
                stepSize: 1
                value: 0
                Layout.preferredWidth: 180
                Layout.alignment: Qt.AlignVCenter | Qt.AlignRight
                onValueChanged: {
                    turnComfortText.text = turnComfortSlider.value
                    MoveCenterTabController.turnComfortFactor = turnComfortSlider.value
                }
            }

            MyText {
                id: turnComfortText
                text: "0"
                horizontalAlignment: Text.AlignRight
                Layout.preferredWidth: 30
                Layout.rightMargin: 10
            }

            MyToggleButton {
                id: turnBounds
                text: qsTr("Force Bounds")
                onCheckedChanged: {
                    MoveCenterTabController.turnBounds = this.checked
                }
            }
        }

        LineSeparator {
        }

        RowLayout {
            Layout.preferredHeight: rowHeight
            Layout.fillWidth: true

            MyToggleButton {
                id: turnMomentum
                text: qsTr("Turn Momentum")
                onCheckedChanged: {
                    MoveCenterTabController.turnMomentum = this.checked
                }
            }

            Item {
                Layout.fillWidth: true
            }

            MyText {
                text: qsTr("Friction")
                horizontalAlignment: Text.AlignRight
                Layout.rightMargin: 10
            }

            MySlider {
                id: turnFrictionSlider
                from: 0
                to: 100
                stepSize: 1
                value: 10
                enabled: turnMomentum.checked
                Layout.preferredWidth: 300
                Layout.alignment: Qt.AlignVCenter | Qt.AlignRight
                onValueChanged: {
                    turnFrictionText.text = turnFrictionSlider.value + "%"
                    MoveCenterTabController.turnFrictionPercent = turnFrictionSlider.value
                }
            }

            MyText {
                id: turnFrictionText
                text: "10%"
                horizontalAlignment: Text.AlignRight
                Layout.preferredWidth: 70
                Layout.rightMargin: 10
            }
        }
    }

    Component.onCompleted: {
        turnBindLeft.checked = MoveCenterTabController.turnBindLeft
        turnBindRight.checked = MoveCenterTabController.turnBindRight
        turnComfortSlider.value = MoveCenterTabController.turnComfortFactor
        turnBounds.checked = MoveCenterTabController.turnBounds
        turnMomentum.checked = MoveCenterTabController.turnMomentum
        turnFrictionSlider.value = MoveCenterTabController.turnFrictionPercent
    }

    Connections {
        target: MoveCenterTabController

        function onTurnBindLeftChanged() {
            turnBindLeft.checked = MoveCenterTabController.turnBindLeft
        }
        function onTurnBindRightChanged() {
            turnBindRight.checked = MoveCenterTabController.turnBindRight
        }
        function onTurnComfortFactorChanged() {
            turnComfortSlider.value = MoveCenterTabController.turnComfortFactor
        }
        function onTurnBoundsChanged() {
            turnBounds.checked = MoveCenterTabController.turnBounds
        }
        function onTurnMomentumChanged() {
            turnMomentum.checked = MoveCenterTabController.turnMomentum
        }
        function onTurnFrictionPercentChanged() {
            turnFrictionSlider.value = MoveCenterTabController.turnFrictionPercent
        }
    }
}
