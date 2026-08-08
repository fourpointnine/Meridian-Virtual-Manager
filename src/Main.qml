// Includes relevant modules used by the QML
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as Controls
import org.kde.kirigami as Kirigami

// Provides basic features needed for all kirigami applications
Kirigami.ApplicationWindow {
    // Unique identifier to reference this object
    id: root

    width: 400
    height: 300

    // Window title
    // i18nc() makes a string translatable
    // and provides additional context for the translators
    title: i18nc("@title:window", "GUI goes here")

    // Set the first page that will be loaded when the app opens
    // This can also be set to an id of a Kirigami.Page
    //
    pageStack.globalToolBar.style: Kirigami.ApplicationHeaderStyle.ToolBar


    pageStack.initialPage: Kirigami.ScrollablePage {
        // Other page properties...
        actions: [
            Kirigami.Action {
                id: createAction
                icon.name: "list-add-symbolic"
                text: i18nc("@action:button", "Create")
                onTriggered: kountdownModel.append({
                    name: "Create new virtual machine",
                    description: "Congratulations, your Kirigami Action works!",
                    date: 1000
                })
            }
        ]

        actions: [
            Kirigami.Action {
                id: configureAction
                icon.name: "list-add-symbolic"
                text: i18nc("@action:button", "Configure")
                onTriggered: kountdownModel.append({
                    name: "Configure virtual machine",
                    description: "Congratulations, your Kirigami Action works!",
                    date: 1000
                })
            }
        ]

        actions: [
            Kirigami.Action {
                id: importAction
                icon.name: "list-add-symbolic"
                text: i18nc("@action:button", "Import")
                onTriggered: kountdownModel.append({
                    name: "Import virtual machine",
                    description: "Congratulations, your Kirigami Action works!",
                    date: 1000
                })
            }
        ]

        actions: [
            Kirigami.Action {
                id: importAction
                icon.name: "list-add-symbolic"
                text: i18nc("@action:button", "Export")
                onTriggered: kountdownModel.append({
                    name: "Export virtual machine",
                    description: "Congratulations, your Kirigami Action works!",
                    date: 1000
                })
            }
        ]

        ListModel {
            id: virtualMachineListModel
            ListElement {
                name: "Virtual Machine 1"
                description: "This is a test virtual machine for the list"
                date: 100
            }
            ListElement {
                name: "Virtual Machine 2"
                description: "This is a test virtual machine for the list"
                date: 100
            }
        }
    }
}
