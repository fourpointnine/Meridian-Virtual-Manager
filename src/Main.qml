import QtQuick
import QtQuick.Controls as Controls
import org.kde.kirigami as Kirigami

Kirigami.ApplicationWindow {
    title: "List of Plasma products"
    width: 600
    height: 400

    globalDrawer: Kirigami.GlobalDrawer {
    isMenu: true
    actions: [
        Kirigami.Action {
            text: i18n("Exposing to QML")
            icon.name: "kde"
            onTriggered: pageStack.push(Qt.createComponent("org.kde.tutorial.components", "ExposePage"))
        },

        Kirigami.Action {

            text: i18n("C++ models in QML")

            icon.name: "kde"

            onTriggered: pageStack.push(Qt.createComponent("org.kde.tutorial.components", "ModelsPage"))

        },

        Kirigami.Action {
            text: i18n("Quit")
            icon.name: "application-exit-symbolic"
            shortcut: StandardKey.Quit
            onTriggered: Qt.quit()
        }
    ]
    }

    pageStack.initialPage: Kirigami.ScrollablePage {
        ListView {
            anchors.fill: parent
            model: plasmaProductsModel
            delegate: listDelegate
        }
        ListModel {
            id: plasmaProductsModel
            ListElement { product: "Plasma Desktop"; target: "desktop" }
            ListElement { product: "Plasma Mobile";  target: "mobile" }
            ListElement { product: "Plasma Bigscreen"; target: "TVs" }
        }
        Component {
            id: listDelegate
            Controls.ItemDelegate {
                width: ListView.view.width
                text: `${model.product} is KDE software developed for ${model.target} stored at index ${model.index} of this list`
            }
        }
    }
}
