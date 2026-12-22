import QtQuick
import QtQuick.Controls
import QtQuick.Window
import QtQuick.Effects
import QtQuick.Layouts

Item {
    id:dashboard

    anchors.fill: parent

    property string username: ""
    property string currentPage: "panou"

    property int animationDuration: 250

    property var platformRepo: null
    property var pieseRepo: null
    property var contractRepo: null
    property var colaboratorRepo: null
    property var albumRepo: null
    property var distributieRepo: null

    Component.onCompleted: console.log("[DEBUG] DASHBOARD platform repo: ", platformRepo)

    Row {
        anchors.fill: parent

        ///Sidebar left
        Rectangle {
            id: sidebar
            width: 200
            height: parent.height
            color: "#2a0d16"

            Column {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.topMargin: 28
                spacing: 4

                Column {
                    anchors.left: parent.left
                    anchors.leftMargin: 24
                    spacing: 2
                    bottomPadding :24

                    Text {
                        text: "Spiros"
                        color: "#ecdad6"
                        font.pixelSize: 36
                        font.family: "Georgia"
                    }

                    Text {
                        text: "Official"
                        color: "#8f5c68"
                        font.pixelSize: 18
                        font.letterSpacing: 1.5
                        font.family: "Times new roman"
                    }
                }

                Repeater {
                    model: [
                        { label: "Panou", page: "panou"},
                        { label: "Colaboratori", page: "colaboratori"},
                        { label: "Piese", page: "piese"},
                        { label: "Albume", page: "albume"},
                        { label: "Contracte", page: "contracte"},
                        { label: "Distributie", page: "distributie"}

                    ]

                    Rectangle {
                        width: sidebar.width
                        height: 44
                        color: dashboard.currentPage === modelData.page ? "#3d1420" : "transparent"


                        Behavior on color {
                            ColorAnimation {
                                duration: animationDuration
                                easing.type: Easing.InOutQuad
                            }
                        }

                        Rectangle {
                            width: 2
                            height: parent.height
                            color: "#A04A5E"
                            opacity: dashboard.currentPage === modelData.page ? 1 : 0

                            Behavior on opacity {
                                NumberAnimation {
                                    duration: animationDuration
                                    easing.type: Easing.InOutQuad
                                }
                            }
                        }

                        Row {
                            anchors.left: parent.left
                            anchors.leftMargin: 24
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: 11

                            Text {
                                text: modelData.label

                                color: modelData.page === dashboard.currentPage ? "#F2E4E0" : "#B98C94"
                                Behavior on color {
                                    ColorAnimation {
                                        duration: animationDuration
                                    }
                                }

                                font.pixelSize: 15
                                anchors.verticalCenter: parent.verticalCenter
                            }
                        }

                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                dashboard.currentPage = modelData.page
                                console.log("Switched to page: ", modelData.page)
                            }
                        }
                    }
                }

            }
        }
        Rectangle {
            width: parent.width - sidebar.width
            height: parent.height

            color: "#F2EBE2"

            Loader {
                id:contentLoader

                anchors.fill: parent

                width: parent.width - sidebar.width
                height: parent.height

                sourceComponent: {
                    if(dashboard.currentPage === "panou")
                        return panouPage

                    if(dashboard.currentPage === "colaboratori")
                        return colaboratorPage

                    if(dashboard.currentPage === "piese")
                        return piesePage

                    if(dashboard.currentPage === "albume")
                        return albumePage

                    if(dashboard.currentPage === "distributie")
                        return distributiePage

                    return panouPage
                }

                onLoaded: {
                    if(item) {
                        item.opacity = 0
                        fadeIn.restart()
                    }
                }
                NumberAnimation {
                    id: fadeIn
                    target: contentLoader.item

                    property: "opacity"
                    from: 0
                    to: 1



                    duration: animationDuration
                    easing.type: Easing.InOutQuad
                }
            }
        }



    }

    ///Right Panel
    Component {
        id:panouPage

        Rectangle {
            color: "#F2EBE2"

            Column {
                anchors.fill: parent
                anchors.margins: 30
                spacing: 22


                Row {
                    width: parent.width

                    Column {
                        width: parent.width - 46
                        spacing: 2

                        Text {
                            text: {
                                var current_date = new Date().getHours()
                                var greeting = current_date < 12 && current_date > 5 ? "Buna dimineata" : (current_date < 18 ? "Buna ziua" : "Buna seara")
                                return greeting + ", " + dashboard.username
                            }
                            color: "#2a0d16"
                            font.pixelSize: 23
                            font.family: "Georgia"

                        }

                        Text {
                            text: Qt.formatDate(new Date(), "dddd, d MMMM yyyy")
                            color: "#8a6b70"
                            font.pixelSize: 13
                        }
                    }

                    Rectangle {
                        width: 38
                        height: 38
                        radius: 19
                        color: "#2a0d16"
                        Text {
                            anchors.centerIn: parent
                            text: dashboard.username.charAt(0).toUpperCase()
                            color: "#ECDAD6"
                            font.pixelSize: 14
                            font.family: "Georgia"
                        }
                    }
                }

                ///Stats Cards

                Row {
                    width: parent.width
                    spacing: 14


                    Rectangle {
                        width: (parent.width - 28) / 3
                        height: 90
                        radius: 10
                        color: "#ffffff"
                        border.color: "#E3D5C8"
                        border.width: 1

                        Column {
                            anchors.left: parent.left
                            anchors.top: parent.top
                            anchors.margins: 16
                            spacing: 8

                            Text {text: "ARTISTI"; color: "#8A6B70"; font.pixelSize: 11; font.letterSpacing: 0.5}
                            Text {text: colaboratorRepo ? colaboratorRepo.getCount() : "0"; color: "#2A0D16"; font.pixelSize: 30; font.family: "Georgia"}
                        }
                    }

                    Rectangle {
                        width: (parent.width - 28) / 3
                        height: 90
                        radius: 10
                        color: "#ffffff"
                        border.color: "#E3D5C8"
                        border.width: 1

                        Column {
                            anchors.left: parent.left
                            anchors.top: parent.top
                            anchors.margins: 16
                            spacing: 8

                            Text {text: "PIESE"; color: "#8A6B70"; font.pixelSize: 11; font.letterSpacing: 0.5}
                            Text {text: pieseRepo ? pieseRepo.getCount() : "0"; color: "#2A0D16"; font.pixelSize: 30; font.family: "Georgia"}
                        }
                    }


                    Rectangle {
                        width: (parent.width - 28) / 3
                        height: 90
                        radius: 10
                        color: "#ffffff"
                        border.color: "#E3D5C8"
                        border.width: 1

                        Column {
                            anchors.left: parent.left
                            anchors.top: parent.top
                            anchors.margins: 16
                            spacing: 8

                            Text {text: "CONTRACTE"; color: "#8A6B70"; font.pixelSize: 11; font.letterSpacing: 0.5}
                            Text {text: contractRepo ? contractRepo.getCount() : "0"; color: "#2A0D16"; font.pixelSize: 30; font.family: "Georgia"}
                        }
                    }


                }


                ///Distribution Panel
                Rectangle {
                    id: distributionPanel
                    width: parent.width
                    height: distColumn.height + 50
                    radius: 10
                    color: "#ffffff"
                    border.color: "#E3D5C8"
                    border.width: 1


                    Column {
                        id: distColumn
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.top: parent.top
                        anchors.margins: 18
                        spacing: 14

                        Row {
                            spacing: 8

                            Text{
                                text:"Distributie pe platforme"
                                color: "#2A0D16"
                                font.pixelSize: 13
                                font.bold: true

                            }
                        }

                        ///Slidere Platforme
                        Repeater {
                            model: platformRepo ? platformRepo.getTopPlatforms() : []

                            Column {
                                width: distributionPanel.width - 36
                                spacing: 5


                                Row {
                                    width: parent.width

                                    Text {
                                        text: modelData.nume
                                        color: "#2A0D16"
                                        font.pixelSize: 12
                                        width: parent.width - 60
                                    }


                                    Text {
                                        text: modelData.distribuite + " / " + modelData.total
                                        color: "#8A6B70"
                                        font.pixelSize: 12
                                        horizontalAlignment: Text.AlignRight
                                        width: 60
                                    }
                                }


                                Rectangle {
                                    width: parent.width
                                    height: 6
                                    radius: 3
                                    color: "#EFE5DA"
                                    Rectangle {
                                        width: parent.width * (Number(modelData.distribuite) / Number(modelData.total))
                                        height: parent.height
                                        radius: 3
                                        color: "#7A2438"
                                    }
                                }
                            }
                        }

                    }
                }

                Rectangle {
                    id: expAlert
                    width: parent.width
                    height: 52
                    radius: 10
                    color:"#ffffff"
                    border.color: "#E3D5C8"
                    border.width: 1
                    visible: true


                    Row {
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.leftMargin: 18
                        anchors.rightMargin: 18
                        spacing: 9


                        Image {
                            id: alertIcon
                            source:"icons/svgs/solid/exclamation-triangle.svg" ///"icons/svgs/regular/file-excel.svg"
                            anchors.verticalCenter: parent.verticalCenter
                            fillMode: Image.PreserveAspectFit
                            sourceSize.width: 15
                            sourceSize.height: 15


                            opacity: 0.8

                        }


                        Text {
                            text: "Contractul 123/12.03.2024 expira in 15 zile"
                            color: "#6E5058"
                            font.pixelSize: 15
                            anchors.verticalCenter: parent.verticalCenter
                            width: parent.width - 130

                        }

                        Text {
                            text: "Reinnoieste ->"
                            color: "#A04A5E"
                            font.pixelSize: 15
                            anchors.verticalCenter: parent.verticalCenter

                        }
                    }

                }

            }

        }
    }




    Component {
        id: colaboratorPage
        Rectangle {
            id:colaboratorRoot
            color: "#F2EBE2"

            property int selectedId: -1
            property int reloadFlag: 0

            property string searchText: ""
            property string typeFilter: ""
            property string selectedType: ""
            property string statusFilter: "true"

            property var artists: {
                reloadFlag
                return dashboard.colaboratorRepo ? dashboard.colaboratorRepo.listColaboratori(typeFilter, searchText, statusFilter) : []
            }

            Loader {
                anchors.fill: parent
                sourceComponent: {
                    if(colaboratorRoot.selectedId === -1) return listView

                    if(colaboratorRoot.selectedType === "Artist")
                        return artistDetailView

                    if(colaboratorRoot.selectedType === "SRL")
                        return srlDetailView

                    return colaboratorDetailView
                }
            }

            Rectangle {
                id:confirmOverlay

                property bool showCancel: true

                anchors.fill: parent
                color: "#732a0d16" ///dimmed burgundy
                visible: false
                z:100

                property string message: ""
                property string confirmLabel: "Confirma"
                property var onConfirm: (function(){})

                function openWith(msg, label, action) {
                    message = msg
                    confirmLabel = label
                    onConfirm = action
                    showCancel = true
                    visible = true
                }

                function openAcknowledge(msg, label, action) {
                    message = msg
                    confirmLabel = label
                    onConfirm = action
                    showCancel = false
                    visible = true
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: confirmOverlay.visible =  false
                }

                Rectangle {
                    anchors.centerIn: parent
                    width: 340
                    radius: 16
                    color: "#F2EBE2"
                    height: panelCol.height + 48

                    MouseArea {
                        anchors.fill: parent
                    }

                    Column {
                        id:panelCol

                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.top: parent.top
                        anchors.margins: 24
                        spacing: 14


                        ///Dialog Title
                        Row {
                            spacing: 10

                            Rectangle {
                                width: 34
                                height: 34
                                radius: 9
                                color: "#F3DEDE"

                                Text {
                                    anchors.centerIn: parent
                                    text: "!"
                                    color: "#9b2226"
                                    font.pixelSize: 18
                                    font.bold: true
                                }
                            }

                            Text {
                                text: confirmOverlay.showCancel ? "Confirmare" : "Atentie"
                                color: "#2A0D16"
                                font.pixelSize: 19
                                font.family: "Georgia"
                                anchors.verticalCenter: parent.verticalCenter
                            }
                        }

                        ///Message
                        Text {
                            width: parent.width
                            text: confirmOverlay.message
                            color: "#6E5058"
                            font.pixelSize: 13
                            wrapMode: Text.WordWrap
                            lineHeight: 1.3
                        }

                        ///Buttons
                        Row {
                            anchors.right: parent.right
                            spacing: 10

                            ///cancel button
                            Rectangle {
                                visible: confirmOverlay.showCancel
                                width: cancelText.width + 32;
                                height: 36
                                radius: 9

                                color: "transparent"
                                border.color: "#C9B8A8"
                                border.width: 1

                                Text {
                                    id:cancelText
                                    anchors.centerIn: parent;
                                    text: "Anuleaza"
                                    color: "#6E5058"
                                    font.pixelSize: 13
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: confirmOverlay.visible = false
                                }
                            }

                            ///Confirm
                            Rectangle {
                                width: confirmText.width + 32;
                                height: 36
                                radius: 9
                                color: "#4E1826"

                                Text {
                                    id: confirmText
                                    anchors.centerIn: parent;
                                    text: confirmOverlay.confirmLabel
                                    color: "#ECDAD6"
                                    font.pixelSize: 13
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: {
                                        confirmOverlay.onConfirm()
                                        confirmOverlay.visible = false
                                    }
                                }
                            }
                        }
                    }
                }
            }

            Component {
                id:listView

                Rectangle {
                    color: "#F2EBE2"

                    Column {
                        anchors.fill: parent
                        anchors.margins: 30
                        spacing: 18

                        Row {
                            width: parent.width

                            Text {
                                text: "Artisti"
                                color: "#2A0D16"

                                font.pixelSize: 24
                                font.family: "Georgia"

                                width: parent.width - 140
                            }

                            ///Top Buttons
                            Rectangle {
                                width: 130
                                height: 36
                                radius: 7

                                color: "#4E1826"
                                Text {
                                    anchors.centerIn: parent

                                    text: "+ Adauga artist"
                                    color: "#ECDAD6"
                                    font.pixelSize: 12
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: console.log("Add artist button clicked")
                                }
                            }
                        }

                        ///Filters
                        Row {
                            width: parent.width
                            spacing: 16

                            ///TypeFilters
                            Rectangle {
                                width: filterRow.width + 6
                                height: 34
                                radius: 9
                                color: "#E8DDD0"

                                Row {
                                    id: filterRow
                                    anchors.centerIn: parent

                                    spacing: 2

                                    Repeater {
                                        model: [
                                            {label: "Toti", value:  ""},
                                            {label: "Artisti", value: "artist"},
                                            {label: "Colaboratori", value: "colaborator"},
                                            {label: "Societati Comerciale", value: "srl"}
                                        ]


                                        Rectangle {
                                            width: segText.width + 28
                                            height: 28
                                            radius: 7
                                            color: colaboratorRoot.typeFilter === modelData.value ? "#2A0D16" : "transparent"

                                            Behavior on color {
                                                ColorAnimation {
                                                    duration: 150
                                                }
                                            }

                                            Text {
                                                id: segText
                                                anchors.centerIn: parent
                                                text: modelData.label
                                                font.pixelSize: 12

                                                color: colaboratorRoot.typeFilter === modelData.value ? "#F2E4E0" : "#6E5058"
                                                Behavior on color {

                                                    ColorAnimation {
                                                        duration: 150
                                                    }
                                                }
                                            }

                                            MouseArea {
                                                anchors.fill: parent
                                                cursorShape: Qt.PointingHandCursor
                                                onClicked: colaboratorRoot.typeFilter = modelData.value
                                            }
                                        }
                                    }
                                }
                            }

                            ///Active/Inactive Filter TODO
                            Rectangle {
                                width: statusRow.width + 6
                                height: 34
                                radius: 9
                                color: "#E8DDD0"

                                Row {
                                    id: statusRow

                                    anchors.centerIn: parent
                                    spacing: 2
                                    Repeater {
                                        model: [
                                            {label: "Activi", value: "true"},
                                            {label: "Inactivi", value: "false"}
                                        ]

                                        Rectangle {
                                            width: stText.width + 24
                                            height: 28
                                            radius: 7

                                            anchors.verticalCenter: parent.verticalCenter
                                            color: colaboratorRoot.statusFilter === modelData.value ? "#2A0D16" : "transparent"
                                            Behavior on color {
                                                ColorAnimation {
                                                    duration: 150
                                                }
                                            }

                                            Text {
                                                id:stText

                                                anchors.centerIn: parent
                                                text: modelData.label
                                                font.pixelSize: 12
                                                color: colaboratorRoot.statusFilter === modelData.value ? "#F2E4E0" : "#6E5058"
                                            }

                                            MouseArea {
                                                anchors.fill: parent
                                                cursorShape: Qt.PointingHandCursor
                                                onClicked: colaboratorRoot.statusFilter = modelData.value
                                            }
                                        }
                                    }
                                }
                            }
                        }


                        //Search Box
                        Rectangle {
                            width: parent.width
                            height: 40
                            radius: 8
                            color: "#ffffff"
                            border.color: "#E3D5C8"
                            border.width: 1


                            TextField {
                                id:searchField

                                anchors.fill: parent

                                anchors.leftMargin: 10
                                placeholderText: "Cauta dupa nume sau alias..."

                                font.pixelSize: 13
                                color: "#2A0D16"

                                background: null
                                verticalAlignment: TextInput.AlignVCenter

                                onTextChanged: colaboratorRoot.searchText = text
                            }
                        }

                        ///Column headers
                        RowLayout {
                            width: parent.width
                            spacing: 11

                            Item{
                                Layout.preferredWidth: 30
                            }

                            Text {
                                Layout.preferredWidth: 180
                                text: "NUME"

                                color: "#8A6B70"
                                font.pixelSize: 11
                            }

                            Text {
                                text: "TIP"
                                color: "#8A6B70"
                                font.pixelSize: 11
                                Layout.preferredWidth: 65
                                horizontalAlignment: Text.AlignHCenter

                            }

                            Item {
                                Layout.fillWidth: true
                            }

                            Text {
                                text: "PIESE"

                                color: "#8A6B70"
                                font.pixelSize: 11
                                Layout.preferredWidth:  50
                                horizontalAlignment: Text.AlignHCenter
                            }

                            Text {
                                text: "CONTRACTE"

                                color: "#8A6B70"
                                font.pixelSize: 11
                                Layout.preferredWidth: 100
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }

                        ///List
                        Rectangle {
                            width: parent.width
                            height: parent.height - 160

                            radius: 10
                            color: "#ffffff"
                            border.color: "#E3D5C8"
                            border.width: 1

                            clip: true

                            ListView {
                                anchors.fill: parent

                                anchors.margins: 1
                                model: artists
                                clip: true

                                delegate: Rectangle {
                                    width:ListView.view.width
                                    height: 50

                                    color: rowMouse.containsMouse ? "#FAF6F0" : "transparent"

                                    RowLayout {
                                        anchors.left: parent.left
                                        anchors.right: parent.right
                                        anchors.verticalCenter: parent.verticalCenter
                                        anchors.leftMargin: 14
                                        anchors.rightMargin: 14

                                        spacing: 11
                                        ///Avatar
                                        Rectangle {
                                            Layout.preferredWidth: 30
                                            Layout.preferredHeight: 30
                                            radius: 15
                                            color: "#E8D3D0"

                                            Layout.alignment: Qt.AlignVCenter

                                            Text {
                                                anchors.centerIn: parent
                                                text: modelData.nume ? modelData.nume.charAt(0).toUpperCase() : "?"
                                                color: "#5A1F2C"
                                                font.pixelSize: 12
                                            }
                                        }

                                        ///Name
                                        Text {
                                            Layout.preferredWidth: 180
                                            Layout.alignment: Qt.AlignVCenter
                                            text: modelData.nume ? modelData.nume : "(necunoscut)"
                                            color: "#2A0D16"
                                            font.pixelSize: 14
                                            elide: Text.ElideRight
                                        }

                                        ///Type Badge
                                        Rectangle {
                                            Layout.preferredWidth: badgeText.width + 16
                                            Layout.preferredHeight: 20
                                            radius: 10
                                            Layout.alignment: Qt.AlignVCenter

                                            color: {
                                                if(modelData.tip_afisat === "SRL")
                                                    return "#D0DAE0"
                                                else if(modelData.tip_afisat === "Artist")
                                                    return "#E3D0D5"

                                                return "#DAE0D0"
                                            }

                                            Text {
                                                id:badgeText
                                                anchors.centerIn: parent
                                                text: modelData.tip_afisat
                                                font.pixelSize: 10

                                                color: {
                                                    if(modelData.tip_afisat === "SRL")
                                                        return "#2C4A5A"
                                                    else if(modelData.tip_afisat === "Artist")
                                                        return "#7A2438"

                                                    return "#3A4A2C"
                                                }
                                            }
                                        }

                                        Item {
                                            Layout.fillWidth: true
                                        }

                                        ///Song Count
                                        Text {
                                            text: modelData.nr_piese
                                            color: "#6E5058"
                                            Layout.alignment: Qt.AlignVCenter
                                            font.pixelSize: 13
                                            Layout.preferredWidth: 60
                                            horizontalAlignment: Text.AlignHCenter
                                        }


                                        ///Contracte Count
                                        Text {
                                            text: modelData.nr_contracte

                                            color: "#6E5058"
                                            font.pixelSize: 13
                                            Layout.alignment: Qt.AlignVCenter
                                            Layout.preferredWidth:80
                                            horizontalAlignment: Text.AlignHCenter
                                        }
                                    }

                                    ///Separator Line
                                    Rectangle {
                                        anchors.bottom: parent.bottom
                                        width: parent.width
                                        height: 0.5
                                        color: "#EFE5DA"
                                    }

                                    MouseArea {
                                        id: rowMouse
                                        anchors.fill: parent
                                        cursorShape: Qt.PointingHandCursor
                                        hoverEnabled: true
                                        onClicked: {
                                            console.log("Open detail: ", modelData.id, modelData.nume)
                                            colaboratorRoot.selectedId = modelData.id
                                            colaboratorRoot.selectedType = modelData.tip_afisat
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }

            Component {
                id: artistDetailView

                Rectangle {
                    id: detailRoot
                    color: "#F2EBE2"

                    property bool editing: false

                    property int infoReload: 0

                    property string editNume: ""
                    property string editAdresa: ""
                    property string editObservatii: ""

                    property var info: {
                        infoReload
                        return dashboard.colaboratorRepo ? dashboard.colaboratorRepo.getArtistInfo(colaboratorRoot.selectedId) : []
                    }
                    property var songs: dashboard.colaboratorRepo ? dashboard.colaboratorRepo.getArtistSongs(colaboratorRoot.selectedId) : []
                    property var contracts: dashboard.colaboratorRepo ? dashboard.colaboratorRepo.getArtistContracts(colaboratorRoot.selectedId) : []
                    property var artist: info.length > 0 ? info[0] : ({})
                    property var representations: dashboard.colaboratorRepo ? dashboard.colaboratorRepo.getRepresentations(colaboratorRoot.selectedId) : []

                    property var aliases: []


                    function refreshInfo() {
                        infoReload++
                    }

                    function enterEdit() {
                        editNume = artist.nume ? artist.nume : ""
                        editAdresa = artist.adresa ? artist.adresa : ""
                        editObservatii = artist.observatii ? artist.observatii : ""
                        editing = true
                    }

                    function cancelEdit() {
                        editing = false
                    }

                    function saveEdit() {              
                        dashboard.colaboratorRepo.updateArtist(
                            colaboratorRoot.selectedId,
                            editNume,
                            editAdresa,
                            editObservatii
                        )
                        editing = false
                        refreshInfo()
                    }

                    function refreshAliases() {
                        aliases = []
                        aliases = dashboard.colaboratorRepo.getArtistAliases(colaboratorRoot.selectedId)
                    }

                    function addNewAlias() {
                        var a = newAliasField.text.trim()
                        console.log("Add alias button clicked, text: ", a, "name: ", artist.nume, "id: ", colaboratorRoot.selectedId)
                        if(a !== "") {
                            dashboard.colaboratorRepo.addAlias(colaboratorRoot.selectedId, a)
                            newAliasField.text = ""
                            detailRoot.refreshAliases()
                        }
                    }

                    Component.onCompleted: refreshAliases()

                    ScrollView {
                        id:detailScroll
                        anchors.fill: parent
                        anchors.rightMargin: 8
                        clip: true
                        contentWidth: availableWidth
                        ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
                        ScrollBar.vertical.policy: ScrollBar.AlwaysOff


                        Column {
                            width: detailScroll.availableWidth
                            anchors.fill: parent
                            leftPadding: 30
                            rightPadding: 40
                            topPadding: 20
                            bottomPadding: 30
                            spacing: 16

                            ///Top Bar Buttons
                            Item {
                                width: parent.width - 50
                                height: 30

                                ///Back Button
                                Text {
                                    text: "< Inapoi"
                                    color: "#8A6B70"
                                    anchors.left: parent.left
                                    font.pixelSize: 13
                                    width: parent.width - 250
                                    MouseArea {
                                        anchors.fill: parent
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: colaboratorRoot.selectedId = -1
                                    }
                                }

                                Row {
                                    spacing: 8
                                    anchors.right: parent.right
                                    anchors.verticalCenter: parent.verticalCenter

                                    Rectangle {
                                        visible: !detailRoot.editing
                                        width: 80
                                        height: 30
                                        radius: 6

                                        color: "transparent"
                                        border.color: "#C9B8A8"
                                        border.width: 1
                                        Text {
                                            anchors.centerIn: parent
                                            text: "Editeaza"
                                            color: "#6E5058"
                                            font.pixelSize: 12
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked:
                                            {
                                                console.log ("Edit button pressed on artist " + artist.nume + " detail page ")
                                                detailRoot.enterEdit()
                                            }
                                        }
                                    }

                                    Rectangle {
                                        visible: !detailRoot.editing
                                        width: toggleText.width + 24
                                        height: 30
                                        radius: 6

                                        property bool isActive: artist.activ === "t" || artist.activ === "true"

                                        color: "transparent"
                                        border.color: isActive ? "#C9B8A8" : "#2D6A4F"
                                        border.width: 1

                                        Text {
                                            id:toggleText
                                            anchors.centerIn: parent
                                            text: parent.isActive ? "Inactiv" : "Restabileste"
                                            color: parent.isActive ? "#6E5058" : "#2D6A4F"
                                            font.pixelSize: 12
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: {
                                                if(parent.isActive) {
                                                    console.log ("Inactive button pressed on " + artist.nume  + "'s detail page.")
                                                    confirmOverlay.openWith("Sigur vreti sa marcati acest artist ca inactiv?\n" + artist.nume +" va fi ascuns din lista.\nDupa confirmare veti fi redirectionat catre pagina 'Colaboratori'",
                                                                            "Seteaza inactiv",
                                                                            function (){
                                                                                dashboard.colaboratorRepo.setInactive(colaboratorRoot.selectedId)
                                                                                colaboratorRoot.reloadFlag++
                                                                                colaboratorRoot.selectedId = -1
                                                                            })
                                                } else {
                                                    console.log ("Reactivate button pressed on " + artist.nume  + "'s detail page.")
                                                    confirmOverlay.openWith("Sigur vreti sa restabiliti acest artist?\n" + "Dupa confirmare veti fi redirectionat catre pagina 'Colaboratori'",
                                                                            "Restabileste",
                                                                            function (){
                                                                                dashboard.colaboratorRepo.setActive(colaboratorRoot.selectedId)
                                                                                colaboratorRoot.reloadFlag++
                                                                                colaboratorRoot.selectedId = -1
                                                                            })
                                                }
                                            }
                                        }
                                    }

                                    Rectangle {
                                        visible: !detailRoot.editing
                                        width: 70
                                        height: 30
                                        radius: 6

                                        color: "transparent"
                                        border.color: "#D9A9A9"
                                        border.width: 1
                                        Text {
                                            anchors.centerIn: parent
                                            text: "Sterge"
                                            color: "#9B2226"
                                            font.pixelSize: 12
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: {
                                                console.log ("DELETE button pressed on artist " + artist.nume + " detail page.")


                                                function joinSi(arr) { ///Joining the parti[] with a 'si' before the last member of the array for gramatical purposes.
                                                    if(arr.length === 0)
                                                        return ""
                                                    if(arr.length === 1)
                                                        return arr[0]

                                                    return arr.slice(0, -1).join(", ") + " si " + arr[arr.length - 1]
                                                }

                                                var d = dashboard.colaboratorRepo.getDependencies(colaboratorRoot.selectedId)[0]
                                                var total = Number(d.nr_piese) + Number(d.nr_contracte) + Number(d.nr_semnate) + Number(d.nr_reprezentari)

                                                if(total === 0) {
                                                    confirmOverlay.openWith(
                                                        "Sigur vreti sa stergeti definitiv artistul " + artist.nume + "?\nAceasta actiune este permanenta si nu poate fi anulata.",
                                                        "Sterge definitiv",
                                                        function() {
                                                            dashboard.colaboratorRepo.deleteArtist(colaboratorRoot.selectedId)
                                                            colaboratorRoot.reloadFlag++
                                                            colaboratorRoot.selectedId = -1
                                                        }
                                                    )
                                                } else {
                                                    var parti = []
                                                    var isActive = artist.activ === "t" || artist.activ === "true"
                                                    if(Number(d.nr_piese) > 0)
                                                        parti.push(d.nr_piese + ((Number(d.nr_piese === 1)) ? " piesa" : " piese"))
                                                    if(Number(d.nr_contracte) > 0)
                                                        parti.push(d.nr_contracte + ((Number(d.nr_contracte) === 1) ? " contracte asociate" : " contract asociat"))
                                                    if(Number(d.nr_semnate) > 0)
                                                        parti.push(d.nr_semnate + ((Number(d.nr_semnate) === 1) ? " contracte semnate" : " contract semnat"))
                                                    if(Number(d.nr_reprezentari) > 0)
                                                        parti.push(d.nr_reprezentari + ((Number(d.nr_reprezentari) === 1) ? " pozitie de reprezentant intr-un SRL" : " pozitii de reprezentant in SRL-uri"))

                                                    if(isActive) {
                                                        confirmOverlay.openWith(
                                                            artist.nume + " nu poate fi sters/stearsa, deoarece are " + joinSi(parti) + ".\nArtistul poate fi dezactivat, datele acestuia fiind pastrate in siguranta.",
                                                            "Seteaza inactiv",
                                                            function() {
                                                                dashboard.colaboratorRepo.setInactive(colaboratorRoot.selectedId)
                                                                colaboratorRoot.reloadFlag++
                                                                colaboratorRoot.selectedId = -1
                                                            }
                                                        )
                                                    } else {
                                                        confirmOverlay.openAcknowledge(
                                                            artist.nume + " nu poate fi sters/stearsa, deoarece are " + joinSi(parti) + ".\n" + artist.nume + " este deja inactiv.",
                                                            "Am inteles",
                                                            function() {}
                                                        )
                                                    }
                                                }

                                            }
                                        }
                                    }


                                    ///Editing mode buttons
                                    Rectangle {
                                        visible: detailRoot.editing
                                        width: 90
                                        height: 30
                                        radius: 6

                                        color: "#4E1826"
                                        Text {
                                            anchors.centerIn: parent;
                                            text: "Salveaza"
                                            color: "#ECDAD6"
                                            font.pixelSize: 12
                                        }

                                        MouseArea {
                                            anchors.fill: parent;
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: {
                                                console.log("The following edits were saved for artist " + artist.nume + "\n\tNume: " + detailRoot.editNume + "\n\tAdresa: " + detailRoot.editAdresa + "\n\tObservatii: " + detailRoot.editObservatii)
                                                detailRoot.saveEdit()
                                            }
                                        }
                                    }

                                    Rectangle {
                                        visible: detailRoot.editing
                                        width: 90
                                        height: 30
                                        radius: 6

                                        color: "transparent"
                                        border.color: "#C9B8A8"
                                        border.width: 1
                                        Text {
                                            anchors.centerIn: parent;
                                            text: "Anlueaza"
                                            color: "#6E5058"
                                            font.pixelSize: 12
                                        }

                                        MouseArea {
                                            anchors.fill: parent;
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: {
                                                console.log("Edits for artist " + detailRoot.editNume + " have been canceled")
                                                detailRoot.cancelEdit()
                                            }
                                        }
                                    }
                                }
                            }


                            ///Artist Header
                            Row {
                                spacing: 14

                                Rectangle {
                                    width: 52
                                    height: 52
                                    radius: 26
                                    color: "#E8D3D0"

                                    Text {
                                        anchors.centerIn: parent
                                        text: artist.nume ? artist.nume.charAt(0).toUpperCase() : "?"
                                        color: "#5A1F2C"
                                        font.pixelSize: 19
                                        font.family: "Georgia"
                                    }
                                }

                                Column {
                                    spacing: 2

                                    Row {
                                        spacing: 9

                                        Item {
                                            width: detailRoot.editing ? 280 : 195
                                            height: 40

                                            ///VIEW-ONLY
                                            Text {
                                                anchors.verticalCenter: parent.verticalCenter
                                                text: artist.nume ? artist.nume : "(necunoscut)"
                                                color: "#2A0D16"
                                                font.pixelSize: 24
                                                font.family: "Georgia"
                                                opacity: detailRoot.editing ? 0 : 1
                                                visible: opacity > 0
                                                Behavior on opacity {
                                                    NumberAnimation {
                                                        duration: 200
                                                        easing.type: Easing.InOutQuad
                                                    }
                                                }
                                            }

                                            ///EDITING
                                            Rectangle {
                                                anchors.fill: parent
                                                radius: 7
                                                color: "#ffffff"
                                                border.color: "#A04A5E"
                                                border.width: 1.5
                                                opacity: detailRoot.editing ? 1: 0
                                                visible: opacity > 0
                                                Behavior on opacity {
                                                    NumberAnimation {
                                                        duration: 200
                                                        easing.type: Easing.InOutQuad
                                                    }
                                                }

                                                TextField {
                                                    anchors.fill: parent
                                                    anchors.margins:3
                                                    anchors.leftMargin: 10
                                                    text: detailRoot.editNume
                                                    font.pixelSize: 20
                                                    font.family: "Georgia"
                                                    color: "#2A0D16"
                                                    background: null
                                                    verticalAlignment: TextInput.AlignVCenter

                                                    enabled: detailRoot.editing
                                                    onTextChanged: detailRoot.editNume = text
                                                }
                                            }
                                        }

                                        ///Type Badge
                                        Rectangle {
                                            width: badgeText.width + 16
                                            height: 20
                                            radius: 10

                                            anchors.verticalCenter: parent.verticalCenter
                                            color: artist.tip_afisat === "SRL" ? "#D0DAE0" : (artist.tip_afisat === "Artist" ? "#E3D0D5" : (artist.tip_afiast === "Colaborator" ? "#DAE0D0" : "#E3D0D5"))
                                            Text {
                                                id: badgeText
                                                anchors.centerIn: parent
                                                text: artist.tip_afisat ? artist.tip_afisat : "STATUS MISMATCH"
                                                font.pixelSize: 10
                                                color: artist.tip_afisat === "SRL" ? "#2C4A5A" : (artist.tip_afisat === "Artist" ? "#7A2438" : (artist.tip_afisat === "Colaborator" ? "#3A4A2C" : "#7A2438"))

                                            }
                                        }
                                    }

                                    Text {
                                        text: songs.length + (songs.length === 1 ? " piesa · " : " piese · ") + contracts.length +  (contracts.length === 1 ? " contracte · " : " contracte · ") + aliases.length  + (aliases.length === 1 ? " alias" : " alias-uri")
                                        color: "#8A6B70"
                                        font.pixelSize: 14
                                    }

                                    Item {
                                        width: 400
                                        height: detailRoot.editing ? 28 : cuiRow.height

                                        Row {
                                            id: cuiRow
                                            spacing: 16
                                            opacity: detailRoot.editing ? 0 : 1
                                            visible: opacity > 0 && !!artist.adresa
                                            Behavior on opacity {
                                                NumberAnimation {
                                                    duration: 200
                                                    easing.type: Easing.InOutQuad
                                                }
                                            }

                                            Text {
                                                visible: artist.adresa ? true : false

                                                text: "Adresa: " + (!!artist.adresa ? artist.adresa : "")
                                                color: "#A8998A"
                                                font.pixelSize: 11
                                            }
                                        }

                                        ///EDIT MODE
                                        Row {
                                            spacing: 10
                                            opacity: detailRoot.editing ? 1 : 0
                                            visible: opacity > 0
                                            Behavior on opacity {
                                                NumberAnimation {
                                                    duration: 200
                                                    easing.type: Easing.InOutQuad
                                                }
                                            }

                                            Rectangle {
                                                width: 230
                                                height: 28

                                                radius: 6
                                                color: "#ffffff"
                                                border.color: "#A04A5E"
                                                border.width: 1

                                                TextField {
                                                    anchors.fill: parent
                                                    anchors.leftMargin: 8
                                                    text: detailRoot.editAdresa
                                                    placeholderText: "Adresa"
                                                    placeholderTextColor: "#B8A99A"
                                                    font.pixelSize: 11
                                                    color: "#2A0D16"
                                                    background: null
                                                    verticalAlignment: TextInput.AlignVCenter
                                                    enabled: detailRoot.editing
                                                    onTextChanged: detailRoot.editAdresa = text
                                                }
                                            }


                                        }
                                    }
                                }
                            }


                            ///Aliases
                            Rectangle {
                                width: parent.width - 50

                                height: aliasColumn.height + 32
                                radius: 10
                                color: "#ffffff"
                                border.color: "#E3D5C8"
                                border.width: 1

                                Column {
                                    id: aliasColumn

                                    anchors.left: parent.left
                                    anchors.right: parent.right
                                    anchors.top: parent.top
                                    anchors.margins: 16
                                    spacing: 12

                                    Text {
                                        text: "ALIAS-URI"
                                        color: "#8a6b70"
                                        font.pixelSize: 11
                                        font.letterSpacing: 0.5
                                    }

                                    Row {
                                        spacing: 8

                                        Rectangle {
                                            width: 130
                                            height: 26
                                            radius: 13

                                            color:"#F2EBE2"
                                            border.color: "#C9B8A8"
                                            border.width: 1

                                            TextField {
                                                id:newAliasField
                                                anchors.fill: parent
                                                anchors.leftMargin: 10
                                                placeholderText: "Alias nou..."
                                                font.pixelSize: 12
                                                color: "#2A0D16"
                                                placeholderTextColor: "#2A0D16"
                                                background: null
                                                verticalAlignment: TextInput.AlignVCenter

                                                onAccepted: detailRoot.addNewAlias()
                                            }
                                        }

                                        Rectangle {
                                            width: 30
                                            height: 26
                                            radius: 13
                                            color: "#4E1826"
                                            Text {
                                                anchors.centerIn: parent
                                                text: "+"
                                                color: "#ECDAD6"
                                                font.pixelSize: 16
                                            }

                                            MouseArea {
                                                anchors.fill: parent

                                                cursorShape: Qt.PointingHandCursor
                                                onClicked: {
                                                    detailRoot.addNewAlias();
                                                }
                                            }
                                        }
                                    }

                                    Flow {
                                        width: parent.width
                                        spacing: 8
                                        Repeater {
                                            model: aliases
                                            Rectangle {
                                                width: aliasRow.width + 20
                                                height: 26
                                                radius: 13
                                                color: "#F2EBE2"
                                                border.color: "#E3D5C8"
                                                border.width: 1

                                                Row {
                                                    id: aliasRow
                                                    anchors.centerIn: parent
                                                    spacing: 6
                                                    Text {
                                                        text: modelData.alias
                                                        color: "#2A0D16"
                                                        font.pixelSize: 12
                                                        anchors.verticalCenter: parent.verticalCenter
                                                    }

                                                    Text {
                                                        text: "ⓧ"
                                                        color: "#A8998A"
                                                        font.pixelSize: 15
                                                        anchors.verticalCenter: parent.verticalCenter

                                                        MouseArea {
                                                            anchors.fill: parent
                                                            cursorShape: Qt.PointingHandCursor

                                                            onClicked: {
                                                                dashboard.colaboratorRepo.deleteAlias(modelData.id)
                                                                detailRoot.refreshAliases()
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }

                            ///Songs + Contracts panels
                            Row {
                                width: parent.width - 50
                                height: 220
                                spacing: 14

                                Rectangle {
                                    width: (parent.width - 14) / 2
                                    height: parent.height
                                    radius: 10

                                    color: "#ffffff"
                                    border.color: "#E3D5C8"
                                    border.width: 1
                                    clip: true


                                    Column {
                                        anchors.fill: parent
                                        anchors.margins: 16
                                        spacing: 10

                                        Text {
                                            text: "Piese"
                                            color: "#2A0D16"
                                            font.pixelSize: 14
                                            font.bold: true
                                        }

                                        ListView {
                                            width: parent.width
                                            height: parent.height - 30
                                            model: songs
                                            clip: true

                                            delegate: Row {
                                                width: ListView.view.width

                                                Text {
                                                    text:modelData.titlu
                                                    color: "#6E5058"
                                                    font.pixelSize: 13
                                                    topPadding: 6
                                                    bottomPadding: 6
                                                    width: parent.width - 55
                                                    elide: Text.ElideRight
                                                }

                                                Text {
                                                    text: modelData.durata ? modelData.durata : ""
                                                    color: "#A8998A"
                                                    font.pixelSize: 12
                                                    topPadding: 6
                                                    bottomPadding: 6
                                                    width: 55
                                                    horizontalAlignment: Text.AlignRight
                                                }
                                            }
                                        }
                                    }
                                }

                                ///Contracts
                                Rectangle {
                                    width: (parent.width - 14) / 2
                                    height: parent.height
                                    radius: 10

                                    color: "#ffffff"
                                    border.color: "#E3D5C8"
                                    border.width: 1
                                    clip: true


                                    Column {
                                        anchors.fill: parent
                                        anchors.margins: 16
                                        spacing: 10

                                        Text {
                                            text: "Contracte"
                                            color: "#2A0D16"
                                            font.pixelSize: 14
                                            font.bold: true
                                        }

                                        ListView {
                                            width: parent.width
                                            height: parent.height - 30
                                            model: contracts
                                            clip: true

                                            delegate: Row {
                                                width: ListView.view.width
                                                Text {
                                                    text: modelData.numar
                                                    color: "#6E5058"
                                                    font.pixelSize: 13
                                                    topPadding: 6
                                                    bottomPadding: 6
                                                    width: parent.width - 90
                                                    elide: Text.ElideRight
                                                }

                                                Text {
                                                    text: modelData.valoare ? (modelData.valoare + " " + modelData.moneda) : "Referinta Document"
                                                    color: "#A8998A"
                                                    font.pixelSize: 12
                                                    topPadding: 6
                                                    bottomPadding: 6
                                                    width: 90
                                                    horizontalAlignment: Text.AlignRight
                                                }
                                            }
                                        }
                                    }
                                }
                            }


                            ///Representative panels
                            Rectangle {
                                width: parent.width - 50
                                height: 42
                                radius: 10

                                color: "#ffffff"
                                border.color: "#E3D5C8"
                                border.width: 1
                                visible: representations.length > 0

                                Row {
                                    anchors.left: parent.left
                                    anchors.verticalCenter: parent.verticalCenter
                                    anchors.leftMargin: 14
                                    anchors.right: parent.right

                                    anchors.rightMargin: 14
                                    spacing: 12

                                    Text {
                                        text: "REPREZINTA"
                                        color: "#8A6B70"
                                        font.pixelSize: 10
                                        font.letterSpacing: 0.5
                                        anchors.verticalCenter: parent.verticalCenter
                                    }

                                    Flow {
                                        width: parent.width - 110
                                        spacing: 6
                                        anchors.verticalCenter: parent.verticalCenter

                                        Repeater {
                                            model: representations

                                            Rectangle {
                                                width: chipRow.width + 20

                                                height: 22
                                                radius: 11

                                                color: "#F2EBE2"
                                                border.color: "#E3D5C8"
                                                border.width: 1

                                                Row {
                                                    id: chipRow

                                                    anchors.centerIn: parent
                                                    spacing: 4
                                                    Text {
                                                        text: modelData.srl_nume
                                                        color: "#2A0D16"
                                                        font.pixelSize: 11
                                                        anchors.verticalCenter: parent.verticalCenter
                                                    }


                                                    Text {
                                                        visible: !!modelData.functie
                                                        text: "· " + (modelData.functie ? modelData.functie : "")
                                                        color: "#A8998A"
                                                        font.pixelSize: 11
                                                        anchors.verticalCenter: parent.verticalCenter
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }

                            Rectangle {
                                width: parent.width - 50
                                height: obsContent.height + 28
                                radius: 10
                                color: "#ffffff"
                                border.color: "#E3D5C8"
                                border.width: 1

                                visible: detailRoot.editing || (artist.observatii ? true : false)

                                Item {
                                    id:obsContent
                                    anchors.left: parent.left
                                    anchors.right: parent.right

                                    anchors.top: parent.top
                                    anchors.margins: 14

                                    height: (detailRoot.editing ? obsEditBox.height : obsDisplay.height) + 24

                                    Text {
                                        text: "OBSERVATII"
                                        color: "#8A6B70"
                                        font.pixelSize: 10
                                        font.letterSpacing: 0.5
                                    }


                                    ///VIEW MODE
                                    Text {
                                        id:obsDisplay
                                        anchors.top: parent.top
                                        anchors.topMargin: 20
                                        width: parent.width

                                        text: artist.observatii ? artist.observatii : ""
                                        color: "#6E5058"
                                        font.pixelSize: 13
                                        wrapMode: Text.WordWrap
                                        opacity: detailRoot.editing ? 0 : 1
                                        visible: opacity > 0
                                        Behavior on opacity {
                                            NumberAnimation {
                                                duration: 200
                                                easing.type: Easing.InOutQuad
                                            }
                                        }
                                    }


                                    ///EDIT MODE
                                    Rectangle {
                                        id:obsEditBox
                                        anchors.top: parent.top
                                        anchors.topMargin: 20
                                        width: parent.width
                                        height: 70
                                        radius: 7

                                        color: "#ffffff"
                                        border.color: "#A04A5E"
                                        border.width: 1
                                        opacity: detailRoot.editing ? 1 : 0
                                        visible: opacity > 0
                                        Behavior on opacity {
                                            NumberAnimation {
                                                duration: 200
                                                easing.type: Easing.InOutQuad
                                            }
                                        }

                                        TextArea {
                                            anchors.fill: parent
                                            anchors.margins: 6
                                            text: detailRoot.editObservatii
                                            font.pixelSize: 13
                                            color: "#2A0D16"
                                            wrapMode: TextArea.Wrap
                                            background: null
                                            enabled: detailRoot.editing
                                            onTextChanged: {
                                                detailRoot.editObservatii = text
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }

            Component {
                id: srlDetailView

                Rectangle {
                    id: srlDetailRoot
                    color: "#F2EBE2"

                    property int infoReload: 0
                    property int repsReload: 0

                    property var info: {
                        infoReload
                        return dashboard.colaboratorRepo ? dashboard.colaboratorRepo.getArtistInfo(colaboratorRoot.selectedId) : []
                    }
                    property var srl: info.length > 0 ? info[0] : ({})

                    property var representatives: {
                        repsReload
                        return dashboard.colaboratorRepo ? dashboard.colaboratorRepo.getSrlRepresentatives(colaboratorRoot.selectedId) : []
                    }
                    property var eligiblePersons: {
                        repsReload
                        return dashboard.colaboratorRepo ? dashboard.colaboratorRepo.getEligiblePersons(colaboratorRoot.selectedId) : []
                    }
                    property var contracts: dashboard.colaboratorRepo ? dashboard.colaboratorRepo.getSrlContracts(colaboratorRoot.selectedId) : []

                    property bool editing: false
                    property bool addingRep: false

                    property string editNume: ""
                    property string editCUI: ""
                    property string editAdresa: ""
                    property string editObservatii: ""

                    function enterEdit() {
                        editNume = srl.nume ? srl.nume : ""
                        editCUI = srl.cui ? srl.cui : ""
                        editAdresa = srl.adresa ? srl.adresa : ""
                        editObservatii = srl.observatii ? srl.observatii : ""
                        editing = true
                    }

                    function cancelEdit() {
                        editing = false
                    }

                    function saveEdit() {
                        dashboard.colaboratorRepo.updateArtist(colaboratorRoot.selectedId, editNume, editCUI, editAdresa, editObservatii)
                        editing = false
                        infoReload++
                    }

                    function addRepresentative(personId, functie) {
                        dashboard.colaboratorRepo.addRepresentative(colaboratorRoot.selectedId, personId, functie)
                        addingRep = false
                        repsReload++
                        colaboratorRoot.reloadFlag++
                    }

                    function removeRepresentative(personId) {
                        dashboard.colaboratorRepo.removeRepresentative(colaboratorRoot.selectedId, personId)
                        repsReload++
                        colaboratorRoot.reloadFlag++
                    }

                    function openPerson(personId, tipAfisat) {
                        colaboratorRoot.selectedType = tipAfisat
                        colaboratorRoot.selectedId = personId
                    }

                    ScrollView {
                        id: srlDetailScroll
                        anchors.fill: parent
                        clip: true
                        contentWidth: availableWidth
                        ScrollBar.vertical.policy: ScrollBar.AlwaysOff
                        ScrollBar.horizontal.policy: ScrollBar.AlwaysOff

                        Column {
                            id: srlColumn
                            width: srlDetailScroll.availableWidth
                            leftPadding: 30
                            rightPadding: 40
                            topPadding: 20
                            bottomPadding: 30
                            spacing: 16

                            ///Top-bar buttons
                            Item {
                                width: parent.width - 70
                                height: 30

                                Text {
                                    text: "< Inapoi"
                                    color: "#8A6B70"
                                    font.pixelSize: 13
                                    anchors.left: parent.left
                                    anchors.verticalCenter: parent.verticalCenter
                                    MouseArea {
                                        anchors.fill: parent
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: colaboratorRoot.selectedId = -1
                                    }
                                }

                                Row {
                                    anchors.right: parent.right
                                    anchors.verticalCenter: parent.verticalCenter
                                    spacing: 8

                                    ///Edit
                                    Rectangle {
                                        visible: !srlDetailRoot.editing
                                        width: 90; height: 30; radius: 6
                                        color: "transparent"
                                        border.color: "#C9B8A8"; border.width: 1
                                        Text { anchors.centerIn: parent; text: "Editeaza"; color: "#6E5058"; font.pixelSize: 12 }
                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: srlDetailRoot.enterEdit()
                                        }
                                    }

                                    ///Archive / restore
                                    Rectangle {
                                        visible: !srlDetailRoot.editing
                                        width: 90; height: 30; radius: 6
                                        property bool isActive: srl.activ === "t" || srl.activ === "true"
                                        color: "transparent"
                                        border.color: isActive ? "#C9B8A8" : "#2D6A4F"; border.width: 1
                                        Text {
                                            anchors.centerIn: parent
                                            text: parent.isActive ? "Inactiv" : "Restabileste"
                                            color: parent.isActive ? "#6E5058" : "#2D6A4F"
                                            font.pixelSize: 12
                                        }
                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: {
                                                if(parent.isActive) {
                                                    confirmOverlay.openWith(
                                                        "Sigur vreti sa marcati aceasta societate ca inactiva?\n" + srl.nume + " va fi ascunsa din lista.\nDupa confirmare veti fi redirectionat catre pagina 'Colaboratori'",
                                                        "Seteaza inactiv",
                                                        function() {
                                                            dashboard.colaboratorRepo.setInactive(colaboratorRoot.selectedId)
                                                            colaboratorRoot.reloadFlag++
                                                            colaboratorRoot.selectedId = -1
                                                        })
                                                } else {
                                                    confirmOverlay.openWith(
                                                        "Sigur vreti sa restabiliti aceasta societate?\n" + srl.nume + " va reaparea in lista.\nDupa confirmare veti fi redirectionat catre pagina 'Colaboratori'",
                                                        "Restabileste",
                                                        function() {
                                                            dashboard.colaboratorRepo.setActive(colaboratorRoot.selectedId)
                                                            colaboratorRoot.reloadFlag++
                                                            colaboratorRoot.selectedId = -1
                                                        })
                                                }
                                            }
                                        }
                                    }

                                    ///Delete
                                    Rectangle {
                                        visible: !srlDetailRoot.editing
                                        width: 90; height: 30; radius: 6
                                        color: "transparent"
                                        border.color: "#D9A9A9"; border.width: 1
                                        Text { anchors.centerIn: parent; text: "Sterge"; color: "#9B2226"; font.pixelSize: 12 }
                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: {
                                                function joinSi(arr) {
                                                    if(arr.length === 0) return ""
                                                    if(arr.length === 1) return arr[0]
                                                    return arr.slice(0, -1).join(", ") + " si " + arr[arr.length - 1]
                                                }

                                                var d = dashboard.colaboratorRepo.getSrlDependencies(colaboratorRoot.selectedId)[0]
                                                var nReps = Number(d.nr_reprezentanti)
                                                var nSemnate = Number(d.nr_semnate)
                                                var nContracte = Number(d.nr_contracte)
                                                var total = nReps + nSemnate + nContracte

                                                if(total === 0) {
                                                    confirmOverlay.openWith(
                                                        "Sigur vreti sa stergeti definitiv societatea " + srl.nume + "?\nAceasta actiune este permanenta si nu poate fi anulata.",
                                                        "Sterge definitiv",
                                                        function() {
                                                            dashboard.colaboratorRepo.deleteArtist(colaboratorRoot.selectedId)
                                                            colaboratorRoot.reloadFlag++
                                                            colaboratorRoot.selectedId = -1
                                                        })
                                                    return
                                                }

                                                var parti = []
                                                if(nReps > 0) parti.push(nReps + (nReps === 1 ? " reprezentant" : " reprezentanti"))
                                                if(nSemnate > 0) parti.push(nSemnate + (nSemnate === 1 ? " contract semnat" : " contracte semnate"))
                                                if(nContracte > 0) parti.push(nContracte + (nContracte === 1 ? " contract asociat" : " contracte asociate"))

                                                var isActive = srl.activ === "t" || srl.activ === "true"
                                                if(isActive) {
                                                    confirmOverlay.openWith(
                                                        srl.nume + " nu poate fi stearsa, deoarece are " + joinSi(parti) + ".\nSocietatea poate fi dezactivata, datele fiind pastrate in siguranta.",
                                                        "Seteaza inactiv",
                                                        function() {
                                                            dashboard.colaboratorRepo.setInactive(colaboratorRoot.selectedId)
                                                            colaboratorRoot.reloadFlag++
                                                            colaboratorRoot.selectedId = -1
                                                        })
                                                } else {
                                                    confirmOverlay.openAcknowledge(
                                                        srl.nume + " nu poate fi stearsa, deoarece are " + joinSi(parti) + ".\n" + srl.nume + " este deja inactiva.",
                                                        "Am inteles",
                                                        function() {})
                                                }
                                            }
                                        }
                                    }

                                    ///Save
                                    Rectangle {
                                        visible: srlDetailRoot.editing
                                        width: 90; height: 30; radius: 6
                                        color: "#4E1826"
                                        Text { anchors.centerIn: parent; text: "Salveaza"; color: "#ECDAD6"; font.pixelSize: 12 }
                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: srlDetailRoot.saveEdit()
                                        }
                                    }

                                    ///Cancel
                                    Rectangle {
                                        visible: srlDetailRoot.editing
                                        width: 90; height: 30; radius: 6
                                        color: "transparent"
                                        border.color: "#C9B8A8"; border.width: 1
                                        Text { anchors.centerIn: parent; text: "Anuleaza"; color: "#6E5058"; font.pixelSize: 12 }
                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: srlDetailRoot.cancelEdit()
                                        }
                                    }
                                }
                            }

                            ///Header
                            Row {
                                spacing: 14

                                ///Square SRL avatar
                                Rectangle {
                                    width: 52
                                    height: 52
                                    radius: 10
                                    color: "#D0DAE0"

                                    Text {
                                        anchors.centerIn: parent
                                        text: srl.nume ? srl.nume.charAt(0).toUpperCase() : "?"
                                        color: "#2C4A5A"
                                        font.pixelSize: 19
                                        font.family: "Georgia"
                                    }
                                }

                                Column {
                                    spacing: 2

                                    Row {
                                        spacing: 9

                                        Item {
                                            width: srlDetailRoot.editing ? 320 : nameDisplay.implicitWidth
                                            height: 40

                                            ///VIEW-ONLY
                                            Text {
                                                id: nameDisplay
                                                anchors.verticalCenter: parent.verticalCenter
                                                text: srl.nume ? srl.nume : "(necunoscut)"
                                                color: "#2A0D16"
                                                font.pixelSize: 24
                                                font.family: "Georgia"
                                                opacity: srlDetailRoot.editing ? 0 : 1
                                                visible: opacity > 0
                                                Behavior on opacity {
                                                    NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                                                }
                                            }

                                            ///EDITING
                                            Rectangle {
                                                anchors.fill: parent
                                                radius: 7
                                                color: "#ffffff"
                                                border.color: "#A04A5E"
                                                border.width: 1.5
                                                opacity: srlDetailRoot.editing ? 1 : 0
                                                visible: opacity > 0
                                                Behavior on opacity {
                                                    NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                                                }

                                                TextField {
                                                    anchors.fill: parent
                                                    anchors.margins: 3
                                                    anchors.leftMargin: 10
                                                    text: srlDetailRoot.editNume
                                                    font.pixelSize: 20
                                                    font.family: "Georgia"
                                                    color: "#2A0D16"
                                                    background: null
                                                    verticalAlignment: TextInput.AlignVCenter
                                                    enabled: srlDetailRoot.editing
                                                    onTextChanged: srlDetailRoot.editNume = text
                                                }
                                            }
                                        }

                                        ///SRL type badge
                                        Rectangle {
                                            width: badgeText.width + 16
                                            height: 20
                                            radius: 10
                                            anchors.verticalCenter: parent.verticalCenter
                                            color: "#D0DAE0"

                                            Text {
                                                id: badgeText
                                                anchors.centerIn: parent
                                                text: "SRL"
                                                font.pixelSize: 10
                                                color: "#2C4A5A"
                                            }
                                        }
                                    }

                                    ///Summary line
                                    Text {
                                        text: representatives.length + (representatives.length === 1 ? " reprezentant · " : " reprezentanti · ")
                                            + contracts.length + (contracts.length === 1 ? " contract" : " contracte")
                                        color: "#8A6B70"
                                        font.pixelSize: 14
                                    }

                                    ///CUI + Adresa — prominent for a company
                                    Item {
                                        width: 420
                                        height: srlDetailRoot.editing ? 28 : cuiRow.height

                                        ///VIEW MODE
                                        Row {
                                            id: cuiRow
                                            spacing: 16
                                            opacity: srlDetailRoot.editing ? 0 : 1
                                            visible: opacity > 0 && (!!srl.cui || !!srl.adresa)
                                            Behavior on opacity {
                                                NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                                            }

                                            Text {
                                                visible: !!srl.cui
                                                text: "CUI: " + (srl.cui ? srl.cui : "")
                                                color: "#6E5058"
                                                font.pixelSize: 12
                                            }
                                            Text {
                                                visible: !!srl.adresa
                                                text: "Adresa: " + (srl.adresa ? srl.adresa : "")
                                                color: "#6E5058"
                                                font.pixelSize: 12
                                            }
                                        }

                                        ///EDIT MODE
                                        Row {
                                            spacing: 10
                                            opacity: srlDetailRoot.editing ? 1 : 0
                                            visible: opacity > 0
                                            Behavior on opacity {
                                                NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                                            }

                                            Rectangle {
                                                width: 150
                                                height: 28
                                                radius: 6
                                                color: "#ffffff"
                                                border.color: "#A04A5E"
                                                border.width: 1

                                                TextField {
                                                    anchors.fill: parent
                                                    anchors.leftMargin: 8
                                                    text: srlDetailRoot.editCUI
                                                    placeholderText: "CUI"
                                                    placeholderTextColor: "#B8A99A"
                                                    background: null
                                                    font.pixelSize: 11
                                                    color: "#2A0D16"
                                                    verticalAlignment: TextInput.AlignVCenter
                                                    enabled: srlDetailRoot.editing
                                                    onTextChanged: srlDetailRoot.editCUI = text
                                                }
                                            }

                                            Rectangle {
                                                width: 250
                                                height: 28
                                                radius: 6
                                                color: "#ffffff"
                                                border.color: "#A04A5E"
                                                border.width: 1

                                                TextField {
                                                    anchors.fill: parent
                                                    anchors.leftMargin: 8
                                                    text: srlDetailRoot.editAdresa
                                                    placeholderText: "Adresa"
                                                    placeholderTextColor: "#B8A99A"
                                                    font.pixelSize: 11
                                                    color: "#2A0D16"
                                                    background: null
                                                    verticalAlignment: TextInput.AlignVCenter
                                                    enabled: srlDetailRoot.editing
                                                    onTextChanged: srlDetailRoot.editAdresa = text
                                                }
                                            }
                                        }
                                    }
                                }
                            }

                            ///STAGE 3
                            ///Reprezentanti panel
                            Rectangle {
                                width: parent.width - 70
                                height: repColumn.height + 32
                                radius: 10
                                color: "#ffffff"
                                border.color: "#E3D5C8"
                                border.width: 1

                                Column {
                                    id: repColumn
                                    width: parent.width - 32
                                    anchors.left: parent.left
                                    anchors.top: parent.top
                                    anchors.margins: 16
                                    spacing: 4

                                    ///Header row: title + add button
                                    Item {
                                        width: parent.width
                                        height: 24

                                        Text {
                                            text: "REPREZENTANTI"
                                            color: "#8A6B70"
                                            font.pixelSize: 11
                                            font.letterSpacing: 0.5
                                            anchors.left: parent.left
                                            anchors.verticalCenter: parent.verticalCenter
                                        }

                                        Rectangle {
                                            anchors.right: parent.right
                                            anchors.verticalCenter: parent.verticalCenter
                                            width: addRepText.width + 24
                                            height: 24
                                            radius: 12
                                            color: "#4E1826"
                                            opacity: srlDetailRoot.addingRep ? 0 : 1
                                            visible: opacity > 0

                                            Behavior on opacity {
                                                NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                                            }


                                            Text {
                                                id: addRepText
                                                anchors.centerIn: parent
                                                text: "+ Adauga reprezentant"
                                                color: "#ECDAD6"
                                                font.pixelSize: 11
                                            }

                                            MouseArea {
                                                anchors.fill: parent
                                                cursorShape: Qt.PointingHandCursor
                                                onClicked: srlDetailRoot.addingRep = true
                                            }
                                        }
                                    }

                                    ///Empty state
                                    Text {
                                        visible: representatives.length === 0 && !srlDetailRoot.addingRep
                                        text: "Nicio persoana nu reprezinta aceasta societate."
                                        color: "#A8998A"
                                        font.pixelSize: 13
                                        topPadding: 8
                                    }

                                    ///Representative rows
                                    Repeater {
                                        model: representatives

                                        Rectangle {
                                            width: repColumn.width
                                            height: 44
                                            radius: 7
                                            color: repHover.containsMouse ? "#FAF6F0" : "transparent"
                                            MouseArea {
                                                id: repHover
                                                anchors.fill: parent
                                                hoverEnabled: true
                                                acceptedButtons: Qt.NoButton
                                            }

                                            RowLayout {
                                                anchors.fill: parent
                                                spacing: 12
                                                anchors.leftMargin: 8
                                                anchors.rightMargin: 8

                                                ///Avatar
                                                Rectangle {
                                                    Layout.preferredWidth: 30
                                                    Layout.preferredHeight: 30
                                                    radius: 15
                                                    color: "#E8D3D0"
                                                    Text {
                                                        anchors.centerIn: parent
                                                        text: modelData.nume ? modelData.nume.charAt(0).toUpperCase() : "?"
                                                        color: "#5A1F2C"
                                                        font.pixelSize: 13
                                                    }
                                                }

                                                ///Name — click opens their detail page
                                                Text {
                                                    Layout.fillWidth: true
                                                    text: modelData.nume
                                                    color: "#2A0D16"
                                                    font.pixelSize: 14
                                                    elide: Text.ElideRight

                                                    MouseArea {
                                                        anchors.fill: parent
                                                        cursorShape: Qt.PointingHandCursor
                                                        hoverEnabled: false
                                                        onClicked: srlDetailRoot.openPerson(modelData.id, modelData.tip_afisat)
                                                    }
                                                }

                                                ///Functie
                                                Text {
                                                    visible: !!modelData.functie
                                                    text: modelData.functie ? modelData.functie : ""
                                                    color: "#8A6B70"
                                                    font.pixelSize: 12
                                                }

                                                ///Remove ×
                                                Text {
                                                    text: "ⓧ"
                                                    color: "#A8998A"
                                                    font.pixelSize: 16
                                                    Layout.alignment: Qt.AlignVCenter

                                                    MouseArea {
                                                        anchors.fill: parent
                                                        hoverEnabled: false
                                                        cursorShape: Qt.PointingHandCursor
                                                        onClicked: {
                                                            confirmOverlay.openWith(
                                                                "Sigur vreti sa eliminati pe " + modelData.nume + " ca reprezentant al societatii " + srl.nume + "?",
                                                                "Elimina",
                                                                function() {
                                                                    srlDetailRoot.removeRepresentative(modelData.id)
                                                                })
                                                        }
                                                    }
                                                }
                                            }

                                            Rectangle {
                                                visible: index < representatives.length - 1
                                                anchors.bottom: parent.bottom
                                                width: parent.width
                                                height: 0.5
                                                color: "#EFE5DA"
                                            }
                                        }
                                    }

                                    ///Add-representative row
                                    Item {
                                        width: repColumn.width
                                        height: srlDetailRoot.addingRep ? 42 : 0
                                        visible: srlDetailRoot.addingRep
                                        clip: true

                                        Behavior on height {
                                               NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                                           }

                                        Behavior on opacity {
                                           NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                                        }

                                        property int pickedId: -1

                                        Row {
                                            anchors.verticalCenter: parent.verticalCenter
                                            spacing: 10

                                            ///Person picker
                                            Rectangle {
                                                width: 240
                                                height: 30
                                                radius: 6
                                                color: "#ffffff"
                                                border.color: "#A04A5E"
                                                border.width: 1

                                                ComboBox {
                                                    id: personPicker
                                                    width: 240
                                                    height: 30
                                                    model: eligiblePersons
                                                    textRole: "nume"
                                                    valueRole: "id"
                                                    currentIndex: -1
                                                    font.pixelSize: 12

                                                    ///The field itself
                                                    background: Rectangle {
                                                        radius: 6
                                                        color: "#ffffff"
                                                        border.color: personPicker.activeFocus || personPicker.popup.visible ? "#A04A5E" : "#C9B8A8"
                                                        border.width: 1
                                                        Behavior on border.color { ColorAnimation { duration: 150 } }
                                                    }

                                                    ///Selected text / placeholder
                                                    contentItem: Text {
                                                        leftPadding: 10
                                                        rightPadding: personPicker.indicator.width + 4
                                                        text: personPicker.currentIndex === -1 ? "Cauta persoana..." : personPicker.currentText
                                                        color: personPicker.currentIndex === -1 ? "#B8A99A" : "#2A0D16"
                                                        font: personPicker.font
                                                        verticalAlignment: Text.AlignVCenter
                                                        elide: Text.ElideRight
                                                    }

                                                    ///Chevron
                                                    indicator: Text {
                                                        x: personPicker.width - width - 10
                                                        y: personPicker.topPadding + (personPicker.availableHeight - height) / 2
                                                        text: "⌄"
                                                        color: "#8A6B70"
                                                        font.pixelSize: 14
                                                    }

                                                    ///The dropdown panel
                                                    popup: Popup {
                                                        y: personPicker.height + 4
                                                        width: personPicker.width
                                                        implicitHeight: Math.min(contentItem.implicitHeight + 8, 200)
                                                        padding: 4

                                                        background: Rectangle {
                                                            radius: 8
                                                            color: "#ffffff"
                                                            border.color: "#E3D5C8"
                                                            border.width: 1
                                                        }

                                                        ///Fade + slide in
                                                        enter: Transition {
                                                            NumberAnimation { property: "opacity"; from: 0; to: 1; duration: 150; easing.type: Easing.OutQuad }
                                                            NumberAnimation { property: "y"; from: personPicker.height - 4; to: personPicker.height + 4; duration: 150; easing.type: Easing.OutQuad }
                                                        }
                                                        exit: Transition {
                                                            NumberAnimation { property: "opacity"; from: 1; to: 0; duration: 120 }
                                                        }

                                                        contentItem: ListView {
                                                            clip: true
                                                            implicitHeight: contentHeight
                                                            model: personPicker.popup.visible ? personPicker.delegateModel : null
                                                            currentIndex: personPicker.highlightedIndex
                                                            ScrollBar.vertical: ScrollBar { }
                                                        }
                                                    }

                                                    ///Each row in the dropdown
                                                    delegate: ItemDelegate {
                                                        width: personPicker.width - 8
                                                        height: 32

                                                        contentItem: Text {
                                                            text: modelData.nume
                                                            color: "#2A0D16"
                                                            font.pixelSize: 12
                                                            verticalAlignment: Text.AlignVCenter
                                                            elide: Text.ElideRight
                                                        }

                                                        background: Rectangle {
                                                            radius: 5
                                                            color: hovered ? "#FAF0EE" : "transparent"
                                                        }
                                                    }
                                                }
                                            }

                                            ///Functie
                                            Rectangle {
                                                width: 180
                                                height: 30
                                                radius: 6
                                                color: "#ffffff"
                                                border.color: "#A04A5E"
                                                border.width: 1

                                                TextField {
                                                    id: functieField
                                                    anchors.fill: parent
                                                    anchors.leftMargin: 8
                                                    placeholderText: "Functie (ex. Administrator)"
                                                    placeholderTextColor: "#B8A99A"
                                                    font.pixelSize: 11
                                                    color: "#2A0D16"
                                                    background: null
                                                    verticalAlignment: TextInput.AlignVCenter
                                                }
                                            }

                                            ///Confirm add
                                            Rectangle {
                                                width: 70
                                                height: 30
                                                radius: 6
                                                color: personPicker.currentIndex === -1 ? "#C9B8A8" : "#4E1826"

                                                Text { anchors.centerIn: parent; text: "Adauga"; color: "#ECDAD6"; font.pixelSize: 12 }

                                                MouseArea {
                                                    anchors.fill: parent
                                                    cursorShape: personPicker.currentIndex === -1 ? Qt.ArrowCursor : Qt.PointingHandCursor
                                                    onClicked: {
                                                        if(personPicker.currentIndex === -1)
                                                            return
                                                        srlDetailRoot.addRepresentative(personPicker.currentValue, functieField.text.trim())
                                                        functieField.text = ""
                                                        personPicker.currentIndex = -1
                                                    }
                                                }
                                            }

                                            ///Cancel add
                                            Rectangle {
                                                width: 70
                                                height: 30
                                                radius: 6
                                                color: "transparent"
                                                border.color: "#C9B8A8"
                                                border.width: 1

                                                Text { anchors.centerIn: parent; text: "Anuleaza"; color: "#6E5058"; font.pixelSize: 12 }

                                                MouseArea {
                                                    anchors.fill: parent
                                                    cursorShape: Qt.PointingHandCursor
                                                    onClicked: {
                                                        functieField.text = ""
                                                        personPicker.currentIndex = -1
                                                        srlDetailRoot.addingRep = false
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }

                            ///Contracts panel
                            Rectangle {
                                width: parent.width - 70
                                height: contractColumn.height + 32
                                radius: 10
                                color: "#ffffff"
                                border.color: "#E3D5C8"
                                border.width: 1

                                Column {
                                    id: contractColumn
                                    anchors.left: parent.left
                                    anchors.top: parent.top
                                    anchors.margins: 16
                                    width: parent.width - 32
                                    spacing: 4

                                    Text {
                                        text: "CONTRACTE"
                                        color: "#8A6B70"
                                        font.pixelSize: 11
                                        font.letterSpacing: 0.5
                                        bottomPadding: 8
                                    }

                                    Text {
                                        visible: contracts.length === 0
                                        text: "Niciun contract asociat."
                                        color: "#A8998A"
                                        font.pixelSize: 13
                                    }

                                    Repeater {
                                        model: contracts

                                        Rectangle {
                                            width: contractColumn.width
                                            height: 40
                                            color: "transparent"

                                            RowLayout {
                                                anchors.fill: parent
                                                spacing: 12

                                                Text {
                                                    Layout.fillWidth: true
                                                    text: modelData.numar
                                                    color: "#2A0D16"
                                                    font.pixelSize: 14
                                                    elide: Text.ElideRight
                                                }

                                                Text {
                                                    text: modelData.valoare
                                                        ? (modelData.valoare + " " + modelData.moneda)
                                                        : (modelData.referinta_factura ? "Document Contabil " + modelData.referinta_factura : "Documentul Contabil nu a putut fi gasit")
                                                    color: "#8A6B70"
                                                    font.pixelSize: 12
                                                }
                                            }

                                            Rectangle {
                                                visible: index < contracts.length - 1
                                                anchors.bottom: parent.bottom
                                                width: parent.width
                                                height: 0.5
                                                color: "#EFE5DA"
                                            }
                                        }
                                    }
                                }
                            }

                            ///Observatii panel
                            Rectangle {
                                width: parent.width - 70
                                height: obsContent.height + 28
                                radius: 10
                                color: "#ffffff"
                                border.color: "#E3D5C8"
                                border.width: 1

                                visible: srlDetailRoot.editing || (srl.observatii ? true : false)

                                Item {
                                    id: obsContent
                                    anchors.left: parent.left
                                    anchors.right: parent.right
                                    anchors.top: parent.top
                                    anchors.margins: 14

                                    height: (srlDetailRoot.editing ? obsEditBox.height : obsDisplay.height) + 20

                                    Text {
                                        id: obsLabel
                                        text: "OBSERVATII"
                                        color: "#8A6B70"
                                        font.pixelSize: 10
                                        font.letterSpacing: 0.5
                                    }

                                    ///VIEW MODE
                                    Text {
                                        id: obsDisplay
                                        anchors.top: obsLabel.bottom
                                        anchors.topMargin: 10
                                        width: parent.width
                                        text: srl.observatii ? srl.observatii : ""
                                        color: "#6E5058"
                                        font.pixelSize: 13
                                        wrapMode: Text.WordWrap
                                        opacity: srlDetailRoot.editing ? 0 : 1
                                        visible: opacity > 0
                                        Behavior on opacity {
                                            NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                                        }
                                    }

                                    ///EDIT MODE
                                    Rectangle {
                                        id: obsEditBox
                                        anchors.top: obsLabel.bottom
                                        anchors.topMargin: 10
                                        width: parent.width
                                        height: 70
                                        radius: 7
                                        color: "#ffffff"
                                        border.color: "#A04A5E"
                                        border.width: 1
                                        opacity: srlDetailRoot.editing ? 1 : 0
                                        visible: opacity > 0
                                        Behavior on opacity {
                                            NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                                        }

                                        TextArea {
                                            anchors.fill: parent
                                            anchors.margins: 6
                                            text: srlDetailRoot.editObservatii
                                            font.pixelSize: 13
                                            color: "#2A0D16"
                                            wrapMode: TextArea.Wrap
                                            background: null
                                            enabled: srlDetailRoot.editing
                                            onTextChanged: srlDetailRoot.editObservatii = text
                                        }
                                    }
                                }
                            }

                        }
                    }
                }
            }


            ///TODO: COLABORATOR VIEW
            Component {
                id: colaboratorDetailView

                Rectangle {
                    id: colaboratorDetailRoot
                    color: "#F2EBE2"

                    property var info: {
                        infoReload
                        return dashboard.colaboratorRepo ? dashboard.colaboratorRepo.getArtistInfo(colaboratorRoot.selectedId) : []
                    }

                    property var contracts: dashboard.colaboratorRepo ? dashboard.colaboratorRepo.getArtistContracts(colaboratorRoot.selectedId) : []
                    property var representations: dashboard.colaboratorRepo ? dashboard.colaboratorRepo.getRepresentations(colaboratorRoot.selectedId) : []
                    property var person: info.length > 0 ? info[0] : ({})

                    property bool editing: false

                    property int infoReload: 0

                    property string editNume: ""
                    property string editAdresa: ""
                    property string editObservatii: ""


                    function enterEdit() {
                        editNume = person.nume ? person.nume : ""
                        editAdresa = person.adresa ? person.adresa : ""
                        editObservatii = person.observatii ? person.observatii : ""

                        editing = true
                    }

                    function cancelEdit() {
                        editing = false
                    }

                    function saveEdit() {
                        dashboard.colaboratorRepo.updateArtist(colaboratorRoot.selectedId, editNume, '', editAdresa, editObservatii)
                        editing = false
                        infoReload++
                    }


                    ScrollView {
                        id: colaboratorDetailScroll
                        anchors.fill: parent
                        clip: true
                        contentWidth: availableWidth
                        ScrollBar.vertical.policy: ScrollBar.AlwaysOff
                        ScrollBar.horizontal.policy: ScrollBar.AlwaysOff


                        Column {
                            width: colaboratorDetailScroll.availableWidth
                            leftPadding: 30
                            rightPadding: 40
                            topPadding: 20
                            bottomPadding: 30
                            spacing: 16


                            ///Top-bar buttons
                            Item {
                                width: parent.width - 70
                                height: 30

                                Text {
                                    text: "< Inapoi"
                                    color: "#8A6B70"
                                    font.pixelSize: 13
                                    anchors.left: parent.left
                                    anchors.verticalCenter: parent.verticalCenter
                                    MouseArea {
                                        anchors.fill: parent
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: colaboratorRoot.selectedId = -1
                                    }
                                }

                                Row {
                                    anchors.right: parent.right
                                    anchors.verticalCenter: parent.verticalCenter
                                    spacing: 8

                                    Rectangle {
                                        visible:!colaboratorDetailRoot.editing
                                        width: 90
                                        height: 30
                                        radius: 6

                                        color: "transparent"
                                        border.color: "#C9B8A8"
                                        border.width: 1

                                        Text {
                                            anchors.centerIn: parent
                                            text: "Editează"
                                            color: "#6E5058"
                                            font.pixelSize: 12
                                        }

                                        MouseArea {
                                            anchors.fill: parent;
                                            cursorShape: Qt.PointingHandCursor;
                                            onClicked: {
                                                console.log("Edit button pressed on colaborator " + person.nume + " detail page.")
                                                colaboratorDetailRoot.enterEdit()
                                            }
                                        }
                                    }

                                    Rectangle {
                                        visible: !colaboratorDetailRoot.editing
                                        width: 90;
                                        height: 30;
                                        radius: 6

                                        property bool isActive: person.activ === "t" || person.activ === "true"

                                        color: "transparent"
                                        border.color: isActive ? "#C9B8A8" : "#2d6a4f"
                                        border.width: 1

                                        Text {
                                            anchors.centerIn: parent
                                            text: parent.isActive ? "Inactiv" : "Restabileste"
                                            color: parent.isActive ? "#6E5058" : "#2d6a4f"
                                            font.pixelSize: 12
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor

                                            onClicked: {
                                                if (parent.isActive) {
                                                    console.log ("Inactive button pressed on " + person.nume  + "'s detail page.")

                                                    confirmOverlay.openWith(
                                                        "Sigur vreti sa marcati acest colaborator ca inactiv?\n" + person.nume + " va fi ascuns din lista.\nDupa confirmare veti fi redirectionat catre pagina 'Colaboratori'",
                                                        "Seteaza inactiv",

                                                        function() {
                                                            dashboard.colaboratorRepo.setInactive(colaboratorRoot.selectedId)
                                                            colaboratorRoot.reloadFlag++
                                                            colaboratorRoot.selectedId = -1
                                                        }
                                                    )
                                                } else {
                                                    console.log ("Inactive button pressed on " + person.nume  + "'s detail page.")
                                                    confirmOverlay.openWith(
                                                        "Sigur vreti sa restabiliti acest colaborator?\n" + person.nume + " va reaparea în lista.\nDupa confirmare veti fi redirectionat catre pagina 'Colaboratori'",
                                                        "Restabileste",

                                                        function() {
                                                            dashboard.colaboratorRepo.setActive(colaboratorRoot.selectedId)
                                                            colaboratorRoot.reloadFlag++
                                                            colaboratorRoot.selectedId = -1
                                                        }
                                                    )
                                                }
                                            }
                                        }
                                    }

                                    ///Delete Button View Mode
                                    Rectangle {
                                        visible: !colaboratorDetailRoot.editing
                                        width: 90
                                        height: 30
                                        radius: 6

                                        color: "transparent"
                                        border.color: "#D9A9A9"
                                        border.width: 1

                                        Text {
                                            anchors.centerIn: parent
                                            text: "Sterge"
                                            color: "#9B2226"
                                            font.pixelSize: 12
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor

                                            onClicked: {
                                                console.log("DELETE button pressed on colaborator " + person.nume + " detail page.")

                                                function joinSi(arr) { ///Joining parti[] with a 'si' before the last member for gramatical purposes.
                                                    if(arr.length === 0)
                                                        return ""
                                                    if(arr.length === 1)
                                                        return arr[0]

                                                    return arr.slice(0, -1).join(", ") + " si " + arr[arr.length - 1]
                                                }

                                                var d = dashboard.colaboratorRepo.getDependencies(colaboratorRoot.selectedId)[0]
                                                var total = Number(d.nr_piese) + Number(d.nr_contracte)
                                                          + Number(d.nr_semnate) + Number(d.nr_reprezentari)

                                                if(total === 0) {
                                                    confirmOverlay.openWith(
                                                        "Sigur vreti sa stergeti definitiv colaboratorul " + person.nume + "?\nAceasta actiune este permanenta si nu poate fi anulata.",
                                                        "Sterge definitiv",
                                                        function() {
                                                            dashboard.colaboratorRepo.deleteArtist(colaboratorRoot.selectedId)
                                                            colaboratorRoot.reloadFlag++
                                                            colaboratorRoot.selectedId = -1
                                                        }
                                                    )
                                                } else {
                                                    var parti = []
                                                    var isActive = person.activ === "t" || person.activ === "true"

                                                    if(Number(d.nr_contracte) > 0)
                                                        parti.push(d.nr_contracte + ((Number(d.nr_contracte) === 1) ? " contract asociat" : " contracte asociate"))
                                                    if(Number(d.nr_semnate) > 0)
                                                        parti.push(d.nr_semnate + ((Number(d.nr_semnate) === 1) ? " contract semnat" : " contracte semnate"))
                                                    if(Number(d.nr_reprezentari) > 0)
                                                        parti.push(d.nr_reprezentari + ((Number(d.nr_reprezentari) === 1) ? " pozitie de reprezentant intr-un SRL" : " pozitii de reprezentant in SRL-uri"))

                                                    if(isActive) {
                                                        confirmOverlay.openWith(
                                                            person.nume + " nu poate fi sters/stearsa, deoarece are " + joinSi(parti) + ".\nColaboratorul poate fi dezactivat, datele acestuia fiind pastrate in siguranta.",
                                                            "Seteaza inactiv",
                                                            function() {
                                                                dashboard.colaboratorRepo.setInactive(colaboratorRoot.selectedId)
                                                                colaboratorRoot.reloadFlag++
                                                                colaboratorRoot.selectedId = -1
                                                            }
                                                        )
                                                    } else {
                                                        confirmOverlay.openAcknowledge(
                                                            person.nume + " nu poate fi sters/stearsa, deoarece are " + joinSi(parti) + ".\n" + person.nume + " este deja inactiv.",
                                                            "Am inteles",
                                                            function() {}
                                                        )
                                                    }
                                                }
                                            }
                                        }
                                    }

                                    ///EDIT MODE: Save BUTTON
                                    Rectangle {
                                        visible: colaboratorDetailRoot.editing
                                        width: 90
                                        height: 30
                                        radius: 6
                                        color: "#4E1826"

                                        Text {
                                            anchors.centerIn: parent

                                            text: "Salveaza"
                                            color: "#ECDAD6"
                                            font.pixelSize: 12
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor

                                            onClicked: {
                                                console.log("The following edits were saved for colaborator " + person.nume + "\n\tNume: " + colaboratorDetailRoot.editNume + "\n\tAdresa: " + colaboratorDetailRoot.editAdresa + "\n\tCUI: " + colaboratorDetailRoot.editCUI + "\n\tObservatii: " + colaboratorDetailRoot.editObservatii)
                                                colaboratorDetailRoot.saveEdit()
                                            }
                                        }
                                    }

                                    ///EDIT MODE: Cancel button
                                    Rectangle {
                                        visible: colaboratorDetailRoot.editing
                                        width: 90
                                        height: 30
                                        radius: 6

                                        color: "transparent"
                                        border.color: "#C9B8A8"
                                        border.width: 1

                                        Text {
                                            anchors.centerIn: parent

                                            text: "Anuleaza"
                                            color: "#6E5058"
                                            font.pixelSize: 12
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor

                                            onClicked: {
                                                console.log("Edits for colaborator " + colaboratorDetailRoot.editNume + " have been canceled")
                                                colaboratorDetailRoot.cancelEdit()
                                            }
                                        }
                                    }
                                }
                            }

                            ///Colaborator Header
                            Row {
                                spacing: 14

                                Rectangle {
                                    width: 52
                                    height: 52
                                    radius: 26
                                    color: "#E8D3D0"

                                    Text {
                                        anchors.centerIn: parent
                                        text: person.nume ? person.nume.charAt(0).toUpperCase() : "?"
                                        color: "#5A1F2C"
                                        font.pixelSize: 19
                                        font.family: "Georgia"
                                    }
                                }

                                Column {
                                    spacing: 2

                                    Row {
                                        spacing: 9

                                        Item {
                                            width: colaboratorDetailRoot.editing ? 280 : 195
                                            height: 40

                                            ///VIEW-ONLY
                                            Text {
                                                anchors.verticalCenter: parent.verticalCenter
                                                text: person.nume ? person.nume : "(necunoscut)"
                                                color: "#2A0D16"
                                                font.pixelSize: 24
                                                font.family: "Georgia"
                                                opacity: colaboratorDetailRoot.editing ? 0 : 1
                                                visible: opacity > 0
                                                Behavior on opacity {
                                                    NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                                                }
                                            }

                                            ///EDITING
                                            Rectangle {
                                                anchors.fill: parent
                                                radius: 7
                                                color: "#ffffff"
                                                border.color: "#A04A5E"
                                                border.width: 1.5
                                                opacity: colaboratorDetailRoot.editing ? 1 : 0
                                                visible: opacity > 0
                                                Behavior on opacity {
                                                    NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                                                }

                                                TextField {
                                                    anchors.fill: parent
                                                    anchors.margins: 3
                                                    anchors.leftMargin: 10
                                                    text: colaboratorDetailRoot.editNume
                                                    font.pixelSize: 20
                                                    font.family: "Georgia"
                                                    color: "#2A0D16"
                                                    background: null
                                                    verticalAlignment: TextInput.AlignVCenter
                                                    enabled: colaboratorDetailRoot.editing
                                                    onTextChanged: colaboratorDetailRoot.editNume = text
                                                }
                                            }
                                        }

                                        ///Type Badge
                                        Rectangle {
                                            width: badgeText.width + 16
                                            height: 20
                                            radius: 10
                                            anchors.verticalCenter: parent.verticalCenter
                                            color: person.tip_afisat === "SRL" ? "#D0DAE0" : (person.tip_afisat === "Artist" ? "#E3D0D5" : "#DAE0D0")

                                            Text {
                                                id: badgeText
                                                anchors.centerIn: parent
                                                text: person.tip_afisat ? person.tip_afisat : "STATUS MISMATCH"
                                                font.pixelSize: 10
                                                color: person.tip_afisat === "SRL" ? "#2C4A5A" : (person.tip_afisat === "Artist" ? "#7A2438" : "#3A4A2C")
                                            }
                                        }
                                    }

                                    ///Summary line
                                    Text {
                                        text: representations.length + (representations.length === 1 ? " reprezentare · " : " reprezentari · ")
                                            + contracts.length + (contracts.length === 1 ? " contract" : " contracte")
                                        color: "#8A6B70"
                                        font.pixelSize: 14
                                    }

                                    ///Adresa line
                                    Item {
                                        width: 400
                                        height: colaboratorDetailRoot.editing ? 28 : adresaText.height

                                        ///VIEW MODE
                                        Text {
                                            id: adresaText
                                            text: person.adresa ? "Adresa: " + person.adresa : ""
                                            color: "#A8998A"
                                            font.pixelSize: 11
                                            opacity: colaboratorDetailRoot.editing ? 0 : 1
                                            visible: opacity > 0 && !!person.adresa
                                            Behavior on opacity {
                                                NumberAnimation { duration: 200;
                                                    easing.type: Easing.InOutQuad
                                                }
                                            }
                                        }

                                        ///EDIT MODE
                                        Rectangle {
                                            width: 230
                                            height: 28
                                            radius: 6
                                            color: "#ffffff"
                                            border.color: "#A04A5E"
                                            border.width: 1
                                            opacity: colaboratorDetailRoot.editing ? 1 : 0
                                            visible: opacity > 0
                                            Behavior on opacity {
                                                NumberAnimation { duration: 200;
                                                    easing.type: Easing.InOutQuad
                                                }
                                            }

                                            TextField {
                                                anchors.fill: parent
                                                anchors.leftMargin: 8
                                                text: colaboratorDetailRoot.editAdresa
                                                placeholderText: "Adresa"
                                                placeholderTextColor: "#B8A99A"
                                                font.pixelSize: 11
                                                color: "#2A0D16"
                                                background: null
                                                verticalAlignment: TextInput.AlignVCenter
                                                enabled: colaboratorDetailRoot.editing
                                                onTextChanged: colaboratorDetailRoot.editAdresa = text
                                            }
                                        }
                                    }
                                }
                            }

                            ///Representations panel (prominent)
                            Rectangle {
                                width: parent.width - 70
                                height: repColumn.height + 32
                                radius: 10
                                color: "#ffffff"
                                border.color: "#E3D5C8"
                                border.width: 1

                                Column {
                                    id: repColumn
                                    anchors.left: parent.left
                                    anchors.right: parent.right
                                    anchors.top: parent.top
                                    anchors.margins: 16
                                    spacing: 4

                                    Text {
                                        text: "REPREZINTA"
                                        color: "#8A6B70"
                                        font.pixelSize: 11
                                        font.letterSpacing: 0.5
                                        bottomPadding: 8
                                    }

                                    Text {
                                        visible: representations.length === 0
                                        text: "Nu reprezinta nicio societate comerciala."
                                        color: "#A8998A"
                                        font.pixelSize: 13
                                    }

                                    Repeater {
                                        model: representations

                                        Rectangle {
                                            width: repColumn.width
                                            height: 44
                                            color: "transparent"

                                            RowLayout {
                                                anchors.fill: parent
                                                spacing: 12

                                                ///SRL icon
                                                Rectangle {
                                                    Layout.preferredWidth: 30
                                                    Layout.preferredHeight: 30
                                                    radius: 7
                                                    color: "#D0DAE0"
                                                    Text {
                                                        anchors.centerIn: parent
                                                        text: modelData.srl_nume ? modelData.srl_nume.charAt(0).toUpperCase() : "?"
                                                        color: "#2C4A5A"
                                                        font.pixelSize: 13
                                                        font.family: "Georgia"
                                                    }
                                                }

                                                Text {
                                                    Layout.fillWidth: true
                                                    text: modelData.srl_nume
                                                    color: "#2A0D16"
                                                    font.pixelSize: 14
                                                    elide: Text.ElideRight
                                                }

                                                Text {
                                                    visible: !!modelData.functie
                                                    text: modelData.functie ? modelData.functie : ""
                                                    color: "#8A6B70"
                                                    font.pixelSize: 12
                                                }
                                            }

                                            ///Separator, skipped after the last row
                                            Rectangle {
                                                visible: index < representations.length - 1
                                                anchors.bottom: parent.bottom
                                                width: parent.width
                                                height: 0.5
                                                color: "#EFE5DA"
                                            }
                                        }
                                    }
                                }
                            }

                            ///Contracts panel
                            Rectangle {
                                width: parent.width - 70
                                height: contractColumn.height + 32
                                radius: 10
                                color: "#ffffff"
                                border.color: "#E3D5C8"
                                border.width: 1

                                Column {
                                    id: contractColumn
                                    anchors.left: parent.left
                                    anchors.right: parent.right
                                    anchors.top: parent.top
                                    anchors.margins: 16
                                    spacing: 4

                                    Text {
                                        text: "CONTRACTE"
                                        color: "#8A6B70"
                                        font.pixelSize: 11
                                        font.letterSpacing: 0.5
                                        bottomPadding: 8
                                    }

                                    Text {
                                        visible: contracts.length === 0
                                        text: "Niciun contract asociat."
                                        color: "#A8998A"
                                        font.pixelSize: 13
                                    }

                                    Repeater {
                                        model: contracts

                                        Rectangle {
                                            width: contractColumn.width
                                            height: 40
                                            color: "transparent"

                                            RowLayout {
                                                anchors.fill: parent
                                                spacing: 12

                                                Text {
                                                    Layout.fillWidth: true
                                                    text: modelData.numar
                                                    color: "#2A0D16"
                                                    font.pixelSize: 14
                                                    elide: Text.ElideRight
                                                }

                                                Text {
                                                    text: modelData.valoare
                                                        ? (modelData.valoare + " " + modelData.moneda)
                                                        : (modelData.referinta_factura ? "Document Contabil " + modelData.referinta_factura : "Documentul Contabil nu a putut fi gasit")
                                                    color: "#8A6B70"
                                                    font.pixelSize: 12
                                                }
                                            }

                                            Rectangle {
                                                visible: index < contracts.length - 1
                                                anchors.bottom: parent.bottom
                                                width: parent.width
                                                height: 0.5
                                                color: "#EFE5DA"
                                            }
                                        }
                                    }
                                }
                            }

                            ///Observatii panel
                            Rectangle {
                                width: parent.width - 70
                                height: obsContent.height + 28
                                radius: 10
                                color: "#ffffff"
                                border.color: "#E3D5C8"
                                border.width: 1

                                visible: colaboratorDetailRoot.editing || (person.observatii ? true : false)

                                Item {
                                    id: obsContent
                                    anchors.left: parent.left
                                    anchors.right: parent.right
                                    anchors.top: parent.top
                                    anchors.margins: 14

                                    height: (colaboratorDetailRoot.editing ? obsEditBox.height : obsDisplay.height) + 20

                                    Text {
                                        id: obsLabel
                                        text: "OBSERVATII"
                                        color: "#8A6B70"
                                        font.pixelSize: 10
                                        font.letterSpacing: 0.5
                                    }

                                    ///VIEW MODE
                                    Text {
                                        id: obsDisplay
                                        anchors.top: obsLabel.bottom
                                        anchors.topMargin: 10
                                        width: parent.width
                                        text: person.observatii ? person.observatii : ""
                                        color: "#6E5058"
                                        font.pixelSize: 13
                                        wrapMode: Text.WordWrap
                                        opacity: colaboratorDetailRoot.editing ? 0 : 1
                                        visible: opacity > 0
                                        Behavior on opacity {
                                            NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                                        }
                                    }

                                    ///EDIT MODE
                                    Rectangle {
                                        id: obsEditBox
                                        anchors.top: obsLabel.bottom
                                        anchors.topMargin: 10
                                        width: parent.width
                                        height: 70
                                        radius: 7
                                        color: "#ffffff"
                                        border.color: "#A04A5E"
                                        border.width: 1
                                        opacity: colaboratorDetailRoot.editing ? 1 : 0
                                        visible: opacity > 0
                                        Behavior on opacity {
                                            NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                                        }

                                        TextArea {
                                            anchors.fill: parent
                                            anchors.margins: 6
                                            text: colaboratorDetailRoot.editObservatii
                                            font.pixelSize: 13
                                            color: "#2A0D16"
                                            wrapMode: TextArea.Wrap
                                            background: null
                                            enabled: colaboratorDetailRoot.editing
                                            onTextChanged: colaboratorDetailRoot.editObservatii = text
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    Component {
        id: piesePage

        Rectangle {
            id: pieseRoot
            color: "#F2EBE2"

            readonly property int colAvatar: 34
            readonly property int colTitlu: 120
            readonly property int colPlatforme: 130
            readonly property int colContract: 110
            readonly property int colGap: 12


            property int selectedId: -1
            property int reloadFlag: 0

            property string searchText: ""
            property string platformaFilter: ""
            property string statusFilter: "toate"
            property string contractFilter: ""

            property var piese: {
                reloadFlag
                return dashboard.pieseRepo ? dashboard.pieseRepo.listPiese(searchText, platformaFilter, statusFilter, contractFilter) : []
            }
            property var stats: {
                reloadFlag
                return dashboard.pieseRepo ? dashboard.pieseRepo.getPieseStats() : []
            }
            property var platforme: dashboard.pieseRepo ? dashboard.pieseRepo.getPlatformeFiltru() : []


            Rectangle {
                id:confirmOverlay

                property bool showCancel: true

                anchors.fill: parent
                color: "#732a0d16"
                visible: false
                z: 100

                property string message: ""
                property string confirmLabel: "Confirma"
                property var onConfirm: (function(){})

                function openWith(msg, label, action) {
                    message = msg
                    confirmLabel = label
                    onConfirm = action
                    showCancel = true
                    visible = true
                }

                function openAcknowledge(msg, label, action) {
                    message = msg
                    confirmLabel = label
                    onConfirm = action
                    showCancel = false
                    visible = true
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: confirmOverlay.visible = false
                }

                Rectangle {
                    anchors.centerIn: parent
                    width: 340
                    radius: 16
                    color: "#F2EBE2"
                    height: panelCol.height + 48

                    MouseArea { anchors.fill: parent }

                    Column {
                        id: panelCol
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.top: parent.top
                        anchors.margins: 24
                        spacing: 14

                        Row {
                            spacing: 10

                            Rectangle {
                                width: 34; height: 34; radius: 9
                                color: "#F3DEDE"
                                Text {
                                    anchors.centerIn: parent
                                    text: "!"
                                    color: "#9b2226"
                                    font.pixelSize: 18
                                    font.bold: true
                                }
                            }

                            Text {
                                text: confirmOverlay.showCancel ? "Confirmare" : "Atentie"
                                color: "#2A0D16"
                                font.pixelSize: 19
                                font.family: "Georgia"
                                anchors.verticalCenter: parent.verticalCenter
                            }
                        }

                        Text {
                            width: parent.width
                            text: confirmOverlay.message
                            color: "#6E5058"
                            font.pixelSize: 13
                            wrapMode: Text.WordWrap
                            lineHeight: 1.3
                        }

                        Row {
                            anchors.right: parent.right
                            spacing: 10

                            Rectangle {
                                visible: confirmOverlay.showCancel
                                width: cancelText.width + 32
                                height: 36
                                radius: 9
                                color: "transparent"
                                border.color: "#C9B8A8"
                                border.width: 1

                                Text {
                                    id: cancelText
                                    anchors.centerIn: parent
                                    text: "Anuleaza"
                                    color: "#6E5058"
                                    font.pixelSize: 13
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: confirmOverlay.visible = false
                                }
                            }

                            Rectangle {
                                width: confirmText.width + 32
                                height: 36
                                radius: 9
                                color: "#4E1826"

                                Text {
                                    id: confirmText
                                    anchors.centerIn: parent
                                    text: confirmOverlay.confirmLabel
                                    color: "#ECDAD6"
                                    font.pixelSize: 13
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: {
                                        confirmOverlay.onConfirm()
                                        confirmOverlay.visible = false
                                    }
                                }
                            }
                        }
                    }
                }
            }

            Loader {
                anchors.fill: parent
                sourceComponent: {
                    if(pieseRoot.selectedId === -1)
                        return listView

                    return pieseDetailView
                }
            }

            Component {
                id: listView

                Rectangle {
                    color: "#F2EBE2"

                    Column {
                        anchors.fill: parent
                        anchors.margins: 30
                        spacing: 18

                        ///Title + add button
                        Item {
                            width: parent.width
                            height: 36

                            Text {
                                text: "Piese"
                                color: "#2A0D16"
                                font.pixelSize: 24
                                font.family: "Georgia"
                                anchors.left: parent.left
                                anchors.verticalCenter: parent.verticalCenter
                            }

                            Rectangle {
                                anchors.right: parent.right
                                anchors.verticalCenter: parent.verticalCenter
                                width: addText.width + 28
                                height: 36
                                radius: 7
                                color: "#4E1826"

                                Text {
                                    id: addText
                                    anchors.centerIn: parent
                                    text: "+ Adauga piesa"
                                    color: "#ECDAD6"
                                    font.pixelSize: 12
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: console.log("Add piesa clicked")
                                }
                            }
                        }

                        ///Stat cards
                        Row {
                            width: parent.width
                            spacing: 14

                            Repeater {
                                model: [
                                    {label: "TOTAL PIESE", key: "total", accent: "#2A0D16"},
                                    {label: "COMPLET DISTRIBUITE", key: "complet", accent: "#2D6A4F"},
                                    {label: "LIPSA PE O PLATFORMA", key: "lipsa", accent: "#9B6A2A"},
                                    {label: "FARA CONTRACT", key: "fara_contract", accent: "#9B2226"}
                                ]

                                Rectangle {
                                    width: (pieseRoot.width - 60 - 42) / 4 + 5
                                    height: 82
                                    radius: 10
                                    color: "#ffffff"
                                    border.color: "#E3D5C8"
                                    border.width: 1

                                    Column {
                                        anchors.left: parent.left
                                        anchors.top: parent.top
                                        anchors.margins: 16
                                        spacing: 6

                                        Text {
                                            text: modelData.label
                                            color: "#8A6B70"
                                            font.pixelSize: 10
                                            font.letterSpacing: 0.5
                                        }

                                        Text {
                                            text: {
                                                var s = pieseRoot.stats.length > 0 ? pieseRoot.stats[0] : ({})
                                                return s[modelData.key] !== undefined ? s[modelData.key] : "0"
                                            }
                                            color: modelData.accent
                                            font.pixelSize: 28
                                            font.family: "Georgia"
                                        }
                                    }
                                }
                            }
                        }

                        ///Filters + search
                        Row {
                            width: parent.width
                            spacing: 12

                            ///Platform + status filter
                            Item {
                                id: platFilter
                                width: 220
                                height: 38

                                readonly property string platNume: {
                                    if(pieseRoot.platformaFilter === "")
                                        return ""
                                    for(var i = 0; i < pieseRoot.platforme.length; i++)
                                        if(String(pieseRoot.platforme[i].id) === pieseRoot.platformaFilter)
                                            return pieseRoot.platforme[i].nume
                                    return ""
                                }
                                readonly property string statusLabel: {
                                    if(pieseRoot.statusFilter === "live") return "Live"
                                    if(pieseRoot.statusFilter === "privat") return "Privat"
                                    if(pieseRoot.statusFilter === "lipsa") return "Lipsa"
                                    return "Toate"
                                }

                                ///Field
                                Rectangle {
                                    id: field
                                    anchors.fill: parent
                                    radius: 8
                                    color: "#ffffff"
                                    border.color: popup.visible ? "#A04A5E" : "#E3D5C8"
                                    border.width: 1
                                    Behavior on border.color { ColorAnimation { duration: 150 } }

                                    Text {
                                        anchors.left: parent.left
                                        anchors.leftMargin: 12
                                        anchors.right: chev.left
                                        anchors.verticalCenter: parent.verticalCenter
                                        text: platFilter.platNume === ""
                                            ? "Toate platformele"
                                            : platFilter.platNume + "  ·  " + platFilter.statusLabel
                                        color: platFilter.platNume === "" ? "#8A6B70" : "#2A0D16"
                                        font.pixelSize: 12
                                        elide: Text.ElideRight
                                    }

                                    Text {
                                        id: chev
                                        anchors.right: parent.right
                                        anchors.rightMargin: 12
                                        anchors.verticalCenter: parent.verticalCenter
                                        text: "⌄"
                                        color: "#8A6B70"
                                        font.pixelSize: 14
                                    }

                                    MouseArea {
                                        anchors.fill: parent
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: popup.visible ? popup.close() : popup.open()
                                    }
                                }

                                Popup {
                                    id: popup
                                    y: platFilter.height + 4
                                    width: platFilter.width
                                    padding: 6

                                    background: Rectangle {
                                        radius: 8
                                        color: "#ffffff"
                                        border.color: "#E3D5C8"
                                        border.width: 1
                                    }

                                    enter: Transition {
                                        NumberAnimation { property: "opacity"; from: 0; to: 1; duration: 150; easing.type: Easing.OutQuad }
                                        NumberAnimation { property: "y"; from: platFilter.height - 4; to: platFilter.height + 4; duration: 150; easing.type: Easing.OutQuad }
                                    }
                                    exit: Transition {
                                        NumberAnimation { property: "opacity"; from: 1; to: 0; duration: 120 }
                                    }

                                    contentItem: Column {
                                        spacing: 4

                                        ///Platform list
                                        Text {
                                            text: "PLATFORMA"
                                            color: "#8A6B70"
                                            font.pixelSize: 9
                                            font.letterSpacing: 0.5
                                            leftPadding: 6
                                            bottomPadding: 2
                                        }

                                        ///"Toate platformele" option
                                        Rectangle {
                                            width: parent.width
                                            height: 30
                                            radius: 6
                                            color: toateMouse.containsMouse ? "#FAF0EE" : (pieseRoot.platformaFilter === "" ? "#F3E7E4" : "transparent")

                                            Text {
                                                anchors.left: parent.left
                                                anchors.leftMargin: 8
                                                anchors.verticalCenter: parent.verticalCenter
                                                text: "Toate platformele"
                                                color: "#2A0D16"
                                                font.pixelSize: 12
                                            }

                                            MouseArea {
                                                id: toateMouse
                                                anchors.fill: parent
                                                hoverEnabled: true
                                                cursorShape: Qt.PointingHandCursor
                                                onClicked: {
                                                    pieseRoot.platformaFilter = ""
                                                    pieseRoot.statusFilter = "toate"
                                                }
                                            }
                                        }

                                        Repeater {
                                            model: pieseRoot.platforme

                                            Rectangle {
                                                required property var modelData
                                                width: parent.width
                                                height: 30
                                                radius: 6
                                                color: pMouse.containsMouse ? "#FAF0EE" : (pieseRoot.platformaFilter === String(modelData.id) ? "#F3E7E4" : "transparent")

                                                Row {
                                                    anchors.left: parent.left
                                                    anchors.leftMargin: 8
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    spacing: 6

                                                    Text {
                                                        text: modelData.nume
                                                        color: "#2A0D16"
                                                        font.pixelSize: 12
                                                        anchors.verticalCenter: parent.verticalCenter
                                                    }
                                                    Rectangle {
                                                        visible: modelData.majora
                                                        width: 5; height: 5; radius: 2.5
                                                        color: "#A04A5E"
                                                        anchors.verticalCenter: parent.verticalCenter
                                                    }
                                                }

                                                MouseArea {
                                                    id: pMouse
                                                    anchors.fill: parent
                                                    hoverEnabled: true
                                                    cursorShape: Qt.PointingHandCursor
                                                    onClicked: pieseRoot.platformaFilter = String(modelData.id)
                                                }
                                            }
                                        }

                                        ///Divider
                                        Rectangle {
                                            width: parent.width
                                            height: 1
                                            color: "#EFE5DA"
                                        }

                                        ///Status segment
                                        Text {
                                            text: "STATUS"
                                            color: "#8A6B70"
                                            font.pixelSize: 9
                                            font.letterSpacing: 0.5
                                            leftPadding: 6
                                            topPadding: 4
                                            bottomPadding: 2
                                            opacity: pieseRoot.platformaFilter === "" ? 0.4 : 1
                                        }

                                        Rectangle {
                                            width: parent.width
                                            height: 32
                                            radius: 7
                                            color: "#E8DDD0"
                                            opacity: pieseRoot.platformaFilter === "" ? 0.4 : 1

                                            Row {
                                                anchors.centerIn: parent
                                                spacing: 2

                                                Repeater {
                                                    model: [
                                                        {label: "Toate", value: "toate"},
                                                        {label: "Live", value: "live"},
                                                        {label: "Privat", value: "privat"},
                                                        {label: "Lipsa", value: "lipsa"}
                                                    ]

                                                    Rectangle {
                                                        required property var modelData
                                                        width: sText.width + 16
                                                        height: 26
                                                        radius: 6
                                                        color: pieseRoot.statusFilter === modelData.value ? "#2A0D16" : "transparent"
                                                        Behavior on color { ColorAnimation { duration: 150 } }

                                                        Text {
                                                            id: sText
                                                            anchors.centerIn: parent
                                                            text: modelData.label
                                                            font.pixelSize: 11
                                                            color: pieseRoot.statusFilter === modelData.value ? "#F2E4E0" : "#6E5058"
                                                        }

                                                        MouseArea {
                                                            anchors.fill: parent
                                                            enabled: pieseRoot.platformaFilter !== ""
                                                            cursorShape: Qt.PointingHandCursor
                                                            onClicked: pieseRoot.statusFilter = modelData.value
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }

                            ///Contract segmented
                            Rectangle {
                                width: contractRow.width + 6
                                height: 38
                                radius: 8
                                color: "#E8DDD0"

                                Row {
                                    id: contractRow
                                    anchors.centerIn: parent
                                    spacing: 2

                                    Repeater {
                                        model: [
                                            {label: "Toate", value: ""},
                                            {label: "Contract valabil", value: "acoperite"},
                                            {label: "Fara contract", value: "neacoperite"}
                                        ]

                                        Rectangle {
                                            width: ctText.width + 24
                                            height: 30
                                            radius: 7
                                            color: pieseRoot.contractFilter === modelData.value ? "#2A0D16" : "transparent"
                                            Behavior on color { ColorAnimation { duration: 150 } }

                                            Text {
                                                id: ctText
                                                anchors.centerIn: parent
                                                text: modelData.label
                                                font.pixelSize: 12
                                                color: pieseRoot.contractFilter === modelData.value ? "#F2E4E0" : "#6E5058"
                                                Behavior on color { ColorAnimation { duration: 150 } }
                                            }

                                            MouseArea {
                                                anchors.fill: parent
                                                cursorShape: Qt.PointingHandCursor
                                                onClicked: pieseRoot.contractFilter = modelData.value
                                            }
                                        }
                                    }
                                }
                            }
                        }

                        ///Search
                        Rectangle {
                            width: parent.width
                            height: 40
                            radius: 8
                            color: "#ffffff"
                            border.color: "#E3D5C8"
                            border.width: 1

                            TextField {
                                anchors.fill: parent
                                anchors.leftMargin: 10
                                placeholderText: "Cauta dupa titlu, artist, alias, compilatie sau album..."
                                placeholderTextColor: "#B8A99A"
                                font.pixelSize: 13
                                color: "#2A0D16"
                                background: null
                                verticalAlignment: TextInput.AlignVCenter
                                onTextChanged: pieseRoot.searchText = text
                            }
                        }

                        ///Column headers
                        RowLayout {
                            width: parent.width - 14
                            x: 14
                            spacing: pieseRoot.colGap

                            Item { Layout.preferredWidth: pieseRoot.colAvatar }

                            Text {
                                Layout.preferredWidth: pieseRoot.colTitlu
                                text: "TITLU"
                                color: "#8A6B70"
                                font.pixelSize: 11
                                font.letterSpacing: 0.5
                            }

                            Text {
                                Layout.fillWidth: true
                                Layout.minimumWidth: 120
                                Layout.maximumWidth: 460
                                text: "ARTISTI"
                                color: "#8A6B70"
                                font.pixelSize: 11
                                font.letterSpacing: 0.5
                            }

                            Text {
                                Layout.preferredWidth: pieseRoot.colPlatforme
                                Layout.minimumWidth: 105
                                text: "PLATFORME"
                                color: "#8A6B70"
                                font.pixelSize: 11
                                font.letterSpacing: 0.5
                            }

                            Text {
                                Layout.preferredWidth: pieseRoot.colContract
                                Layout.minimumWidth: 125
                                text: "CONTRACT"
                                color: "#8A6B70"
                                font.pixelSize: 11
                                font.letterSpacing: 0.5
                            }
                        }

                        ///List container
                        Rectangle {
                            width: parent.width
                            height: parent.height - 260
                            radius: 10
                            color: "#ffffff"
                            border.color: "#E3D5C8"
                            border.width: 1
                            clip: true

                            ListView {
                                anchors.fill: parent
                                anchors.margins: 1
                                model: pieseRoot.piese
                                clip: true

                                delegate: Rectangle {
                                    property var piesa: modelData


                                    width: ListView.view.width
                                    height: 64
                                    radius: 7
                                    color: rowHover.containsMouse ? "#FAF6F0" : "transparent"

                                    MouseArea {
                                        id: rowHover
                                        anchors.fill: parent
                                        hoverEnabled: true
                                        acceptedButtons: Qt.NoButton
                                    }

                                    RowLayout {
                                        anchors.fill: parent
                                        anchors.leftMargin: 14
                                        anchors.rightMargin: 14
                                        spacing: pieseRoot.colGap

                                        ///Note-icon avatar
                                        Rectangle {
                                            Layout.preferredWidth: pieseRoot.colAvatar
                                            Layout.preferredHeight: 34
                                            radius: 8
                                            color: "#E3D0D5"

                                            Text {
                                                anchors.centerIn: parent
                                                text: "\u266A"
                                                color: "#7A2438"
                                                font.pixelSize: 15
                                            }
                                        }

                                        ///Title + ID
                                        Column {
                                            Layout.preferredWidth: pieseRoot.colTitlu
                                            spacing: 1

                                            Text {
                                                text: piesa.titlu ? piesa.titlu : "(fara titlu)"
                                                color: "#2A0D16"
                                                font.pixelSize: 14
                                                elide: Text.ElideRight
                                                width: parent.width
                                            }

                                            Text {
                                                text: "#" + piesa.id + (piesa.durata ? "  ·  " + piesa.durata : "")
                                                color: "#B8A99A"
                                                font.pixelSize: 10
                                            }
                                        }


                                        ///Artists
                                        Text {
                                            Layout.fillWidth: true
                                            Layout.minimumWidth: 120
                                            Layout.maximumWidth: 460
                                            text: piesa.artisti ? piesa.artisti : "—"
                                            color: "#6E5058"
                                            font.pixelSize: 13
                                            elide: Text.ElideRight
                                        }

                                        ///Platform icons column (fixed — holds 3 majors + room for +X)
                                        Row {
                                            id: platRow
                                            Layout.preferredWidth: pieseRoot.colPlatforme
                                            spacing: 8

                                            Repeater {
                                                model: [
                                                    {nume: "Spotify", icon: "icons/platforms/spotify.svg", culoare: "#1DB954"},
                                                    {nume: "Apple Music", icon: "icons/platforms/applemusic.svg", culoare: "#FA243C"},
                                                    {nume: "YouTube", icon: "icons/platforms/youtube.svg", culoare: "#FF0000"}
                                                ]

                                                delegate: Item {
                                                    id: platItem
                                                    required property var modelData
                                                    width: 20
                                                    height: 20

                                                    property bool live: (piesa.majore_live ? piesa.majore_live.split(",") : []).indexOf(platItem.modelData.nume) !== -1
                                                    property bool privat: (piesa.majore_private ? piesa.majore_private.split(",") : []).indexOf(platItem.modelData.nume) !== -1

                                                    Image {
                                                        id: platIcon
                                                        anchors.fill: parent
                                                        source: platItem.modelData.icon
                                                        fillMode: Image.PreserveAspectFit
                                                        sourceSize.width: 20
                                                        sourceSize.height: 20
                                                        visible: false
                                                    }

                                                    MultiEffect {
                                                        anchors.fill: platIcon
                                                        source: platIcon
                                                        brightness: 1.0
                                                        colorization: 1.0
                                                        colorizationColor: platItem.live || platItem.privat ? platItem.modelData.culoare : "#C9B8A8"
                                                        opacity: platItem.live ? 1 : (platItem.privat ? 0.55 : 0.4)
                                                        Behavior on opacity { NumberAnimation { duration: 150 } }
                                                    }
                                                }
                                            }

                                            ///+X minor platforms chip
                                            Rectangle {
                                                visible: (piesa.minore_live ? piesa.minore_live.split(", ").length : 0) > 0
                                                width: plusText.width + 12
                                                height: 20
                                                radius: 10
                                                color: "#EDE4D8"
                                                anchors.verticalCenter: parent.verticalCenter

                                                Text {
                                                    id: plusText
                                                    anchors.centerIn: parent
                                                    text: "+" + (piesa.minore_live ? piesa.minore_live.split(", ").length : 0)
                                                    color: "#8A6B70"
                                                    font.pixelSize: 10
                                                    font.bold: true
                                                }
                                            }
                                        }

                                        ///Contract marker
                                        Item {
                                            Layout.preferredWidth: pieseRoot.colContract
                                            Layout.preferredHeight: 40

                                            property real ron: piesa.total_ron ? Number(piesa.total_ron) : 0
                                            property real eur: piesa.total_eur ? Number(piesa.total_eur) : 0
                                            property int nrContracte: piesa.nr_contracte ? Number(piesa.nr_contracte) : 0
                                            property bool hasValue: ron > 0 || eur > 0
                                            property bool covered: nrContracte > 0

                                            ///Covered with a value
                                            Row {
                                                anchors.verticalCenter: parent.verticalCenter
                                                spacing: 5
                                                visible: parent.hasValue

                                                Text {
                                                    text: {
                                                        var main = parent.parent.ron >= parent.parent.eur
                                                            ? (parent.parent.ron > 0 ? Number(parent.parent.ron).toLocaleString(Qt.locale("ro_RO"), 'f', 0) + " RON" : "")
                                                            : (parent.parent.eur > 0 ? Number(parent.parent.eur).toLocaleString(Qt.locale("ro_RO"), 'f', 0) + " EUR" : "")
                                                        return main
                                                    }
                                                    color: "#2D6A4F"
                                                    font.pixelSize: 13
                                                    anchors.verticalCenter: parent.verticalCenter
                                                }

                                                ///+1 when there's a second currency
                                                Rectangle {
                                                    visible: parent.parent.ron > 0 && parent.parent.eur > 0
                                                    width: 20
                                                    height: 16
                                                    radius: 8
                                                    color: "#DCEDE4"
                                                    anchors.verticalCenter: parent.verticalCenter

                                                    Text {
                                                        anchors.centerIn: parent
                                                        text: "+1"
                                                        color: "#2D6A4F"
                                                        font.pixelSize: 9
                                                        font.bold: true
                                                    }
                                                }
                                            }

                                            ///Covered by invoice only (no value)
                                            Rectangle {
                                                anchors.verticalCenter: parent.verticalCenter
                                                visible: !parent.hasValue && parent.covered
                                                width: factText.width + 16
                                                height: 20
                                                radius: 10
                                                color: "#EDE4D8"

                                                Text {
                                                    id: factText
                                                    anchors.centerIn: parent
                                                    text: "Factura"
                                                    color: "#6E5058"
                                                    font.pixelSize: 11
                                                }
                                            }

                                            ///Not covered
                                            Text {
                                                anchors.verticalCenter: parent.verticalCenter
                                                visible: !parent.covered
                                                text: "Fara contract"
                                                color: "#a89c91"
                                                font.pixelSize: 11
                                                font.italic: true
                                            }
                                        }
                                    }

                                    Rectangle {
                                        anchors.bottom: parent.bottom
                                        width: parent.width
                                        height: 0.5
                                        color: "#EFE5DA"
                                    }

                                    MouseArea {
                                        anchors.fill: parent
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: {
                                            console.log("Open piesa:", modelData.id, modelData.titlu)
                                            pieseRoot.selectedId = modelData.id
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }



            Component {
                id: pieseDetailView

                Rectangle {
                    id: piesaDetailRoot
                    color: "#F2EBE2"

                    property int infoReload: 0
                    property int perfReload: 0
                    property int distReload: 0

                    property var info: {
                        infoReload
                        return dashboard.pieseRepo ? dashboard.pieseRepo.getPiesaInfo(pieseRoot.selectedId) : []
                    }
                    property var piesa: info.length > 0 ? info[0] : ({})

                    property var performers: {
                        perfReload
                        return dashboard.pieseRepo ? dashboard.pieseRepo.getPiesaPerformers(pieseRoot.selectedId) : []
                    }
                    property var distribution: {
                        distReload
                        return dashboard.pieseRepo ? dashboard.pieseRepo.getPiesaDistribution(pieseRoot.selectedId) : []
                    }
                    property var contracts: dashboard.pieseRepo ? dashboard.pieseRepo.getPiesaContracts(pieseRoot.selectedId) : []
                    property var albums: dashboard.pieseRepo ? dashboard.pieseRepo.getPiesaAlbums(pieseRoot.selectedId) : []
                    property var compilations: dashboard.pieseRepo ? dashboard.pieseRepo.getPiesaCompilations(pieseRoot.selectedId) : []

                    property bool editing: false
                    property string editTitlu: ""
                    property string editObservatii: ""

                    function enterEdit() {
                        editTitlu = piesa.titlu ? piesa.titlu : ""
                        editObservatii = piesa.observatii ? piesa.observatii : ""
                        editing = true
                    }

                    function cancelEdit() {
                        editing = false
                    }

                    function saveEdit() {
                        dashboard.pieseRepo.updatePiesa(pieseRoot.selectedId, editTitlu, editObservatii)
                        editing = false
                        infoReload++
                        pieseRoot.reloadFlag++
                    }

                    function addPerformer(partiId, aliasId) {
                        dashboard.pieseRepo.addPerformer(pieseRoot.selectedId, partiId, aliasId)
                        perfReload++
                        pieseRoot.reloadFlag++
                    }

                    function removePerformer(ppId) {
                        dashboard.pieseRepo.removePerformer(ppId)
                        perfReload++
                        pieseRoot.reloadFlag++
                    }

                    function setDistribution(platformaId, status, link) {
                        dashboard.pieseRepo.setDistribution(pieseRoot.selectedId, platformaId, status, link)
                        distReload++
                        pieseRoot.reloadFlag++
                    }

                    ScrollView {
                        id: piesaScroll
                        anchors.fill: parent
                        clip: true
                        contentWidth: availableWidth
                        ScrollBar.vertical.policy: ScrollBar.AsNeeded
                        ScrollBar.horizontal.policy: ScrollBar.AlwaysOff

                        Column {
                            id: piesaColumn
                            width: piesaScroll.availableWidth
                            leftPadding: 30
                            rightPadding: 40
                            topPadding: 20
                            bottomPadding: 30
                            spacing: 16

                            ///Top bar
                            Item {
                                width: parent.width - 70
                                height: 32

                                Text {
                                    text: "< Inapoi"
                                    color: "#8A6B70"
                                    font.pixelSize: 13
                                    anchors.left: parent.left
                                    anchors.verticalCenter: parent.verticalCenter
                                    MouseArea {
                                        anchors.fill: parent
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: pieseRoot.selectedId = -1
                                    }
                                }

                                Row {
                                    anchors.right: parent.right
                                    anchors.verticalCenter: parent.verticalCenter
                                    spacing: 8

                                    ///Edit
                                    Rectangle {
                                        visible: !piesaDetailRoot.editing
                                        width: 92; height: 32; radius: 6
                                        color: "transparent"
                                        border.color: "#C9B8A8"; border.width: 1
                                        Text { anchors.centerIn: parent; text: "Editeaza"; color: "#6E5058"; font.pixelSize: 12 }
                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: piesaDetailRoot.enterEdit()
                                        }
                                    }

                                    ///Delete TODO
                                    Rectangle {
                                        visible: !piesaDetailRoot.editing
                                        width: 80; height: 32; radius: 6
                                        color: "transparent"
                                        border.color: "#D9A9A9"; border.width: 1
                                        Text { anchors.centerIn: parent; text: "Sterge"; color: "#9B2226"; font.pixelSize: 12 }
                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: {
                                                confirmOverlay.openWith(
                                                    "Sigur vreti sa stergeti definitiv piesa " + piesa.titlu + "?\nAceasta actiune este permanenta si va sterge si distributia, contractele asociate si creditele.",
                                                    "Sterge definitiv",
                                                    function() {
                                                        dashboard.pieseRepo.deletePiesa(pieseRoot.selectedId)
                                                        pieseRoot.reloadFlag++
                                                        pieseRoot.selectedId = -1
                                                    })
                                            }
                                        }
                                    }

                                    ///Save
                                    Rectangle {
                                        visible: piesaDetailRoot.editing
                                        width: 92; height: 32; radius: 6
                                        color: "#4E1826"
                                        Text { anchors.centerIn: parent; text: "Salveaza"; color: "#ECDAD6"; font.pixelSize: 12 }
                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: piesaDetailRoot.saveEdit()
                                        }
                                    }

                                    ///Cancel
                                    Rectangle {
                                        visible: piesaDetailRoot.editing
                                        width: 92; height: 32; radius: 6
                                        color: "transparent"
                                        border.color: "#C9B8A8"; border.width: 1
                                        Text { anchors.centerIn: parent; text: "Anuleaza"; color: "#6E5058"; font.pixelSize: 12 }
                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: piesaDetailRoot.cancelEdit()
                                        }
                                    }
                                }
                            }

                            ///Header
                            Row {
                                spacing: 14

                                ///Note-square avatar
                                Rectangle {
                                    width: 56
                                    height: 56
                                    radius: 12
                                    color: "#E3D0D5"

                                    Text {
                                        anchors.centerIn: parent
                                        text: "\u266A"
                                        color: "#7A2438"
                                        font.pixelSize: 22
                                    }
                                }

                                Column {
                                    spacing: 3

                                    ///Title (view / edit cross-fade)
                                    Item {
                                        width: piesaDetailRoot.editing ? 360 : titleDisplay.implicitWidth
                                        height: 38

                                        Text {
                                            id: titleDisplay
                                            anchors.verticalCenter: parent.verticalCenter
                                            text: piesa.titlu ? piesa.titlu : "(fara titlu)"
                                            color: "#2A0D16"
                                            font.pixelSize: 26
                                            font.family: "Georgia"
                                            opacity: piesaDetailRoot.editing ? 0 : 1
                                            visible: opacity > 0
                                            Behavior on opacity {
                                                NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                                            }
                                        }

                                        Rectangle {
                                            anchors.fill: parent
                                            radius: 7
                                            color: "#ffffff"
                                            border.color: "#A04A5E"
                                            border.width: 1.5
                                            opacity: piesaDetailRoot.editing ? 1 : 0
                                            visible: opacity > 0
                                            Behavior on opacity {
                                                NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                                            }

                                            TextField {
                                                anchors.fill: parent
                                                anchors.margins: 3
                                                anchors.leftMargin: 10
                                                text: piesaDetailRoot.editTitlu
                                                font.pixelSize: 22
                                                font.family: "Georgia"
                                                color: "#2A0D16"
                                                background: null
                                                verticalAlignment: TextInput.AlignVCenter
                                                enabled: piesaDetailRoot.editing
                                                onTextChanged: piesaDetailRoot.editTitlu = text
                                            }
                                        }
                                    }

                                    ///Summary line
                                    Text {
                                        text: {
                                            var bits = []
                                            bits.push("#" + pieseRoot.selectedId)
                                            if(piesa.durata)
                                                bits.push(piesa.durata)
                                            var names = []
                                            for(var i = 0; i < performers.length; i++) {
                                                var p = performers[i]
                                                names.push(p.alias ? p.nume + " (" + p.alias + ")" : p.nume)
                                            }
                                            if(names.length > 0)
                                                bits.push(names.join(", "))
                                            return bits.join("  ·  ")
                                        }
                                        color: "#8A6B70"
                                        font.pixelSize: 13
                                        width: piesaColumn.width - 160
                                        wrapMode: Text.WordWrap
                                    }
                                }
                            }


                            ///Performers panel
                            Rectangle {
                                id: perfPanel
                                width: parent.width - 70
                                height: perfColumn.height + 32
                                radius: 10
                                color: "#ffffff"
                                border.color: "#E3D5C8"
                                border.width: 1

                                property bool addingPerformer: false
                                property int pickedPersonId: -1

                                property var pickedAliases: {
                                    piesaDetailRoot.perfReload
                                    return pickedPersonId > 0 && dashboard.pieseRepo ? dashboard.pieseRepo.getPersonAliases(pickedPersonId) : []
                                }
                                property var eligible: {
                                    piesaDetailRoot.perfReload
                                    return dashboard.pieseRepo ? dashboard.pieseRepo.getEligiblePersonsForPiesa(pieseRoot.selectedId) : []
                                }

                                function resetAdd() {
                                    pickedPersonId = -1
                                    addingPerformer = false
                                }

                                Column {
                                    id: perfColumn
                                    anchors.left: parent.left
                                    anchors.top: parent.top
                                    anchors.margins: 16
                                    width: parent.width - 32
                                    spacing: 4

                                    ///Header: title + add button
                                    Item {
                                        width: parent.width
                                        height: 24

                                        Text {
                                            text: "ARTISTI / INTERPRETI"
                                            color: "#8A6B70"
                                            font.pixelSize: 11
                                            font.letterSpacing: 0.5
                                            anchors.left: parent.left
                                            anchors.verticalCenter: parent.verticalCenter
                                        }

                                        Rectangle {
                                            anchors.right: parent.right
                                            anchors.verticalCenter: parent.verticalCenter
                                            width: addPerfText.width + 24
                                            height: 24
                                            radius: 12
                                            color: "#4E1826"
                                            opacity: perfPanel.addingPerformer ? 0 : 1
                                            visible: opacity > 0
                                            Behavior on opacity { NumberAnimation { duration: 200; easing.type: Easing.InOutQuad } }

                                            Text {
                                                id: addPerfText
                                                anchors.centerIn: parent
                                                text: "+ Adauga interpret"
                                                color: "#ECDAD6"
                                                font.pixelSize: 11
                                            }

                                            MouseArea {
                                                anchors.fill: parent
                                                cursorShape: Qt.PointingHandCursor
                                                onClicked: perfPanel.addingPerformer = true
                                            }
                                        }
                                    }

                                    ///Empty state
                                    Text {
                                        visible: performers.length === 0 && !perfPanel.addingPerformer
                                        text: "Nicio persoana creditata pe aceasta piesa."
                                        color: "#A8998A"
                                        font.pixelSize: 13
                                        topPadding: 8
                                    }

                                    ///Performer rows
                                    Repeater {
                                        model: performers

                                        Rectangle {
                                            required property var modelData
                                            required property int index
                                            width: perfColumn.width
                                            height: 46
                                            radius: 7
                                            color: perfHover.containsMouse ? "#FAF6F0" : "transparent"

                                            MouseArea {
                                                id: perfHover
                                                anchors.fill: parent
                                                hoverEnabled: true
                                                acceptedButtons: Qt.NoButton
                                            }

                                            RowLayout {
                                                anchors.fill: parent
                                                anchors.leftMargin: 8
                                                anchors.rightMargin: 8
                                                spacing: 12

                                                Rectangle {
                                                    Layout.preferredWidth: 30
                                                    Layout.preferredHeight: 30
                                                    radius: 15
                                                    color: "#E8D3D0"
                                                    Text {
                                                        anchors.centerIn: parent
                                                        text: modelData.nume ? modelData.nume.charAt(0).toUpperCase() : "?"
                                                        color: "#5A1F2C"
                                                        font.pixelSize: 13
                                                    }
                                                }

                                                Text {
                                                    text: modelData.nume
                                                    color: "#2A0D16"
                                                    font.pixelSize: 14
                                                }

                                                Rectangle {
                                                    Layout.preferredWidth: aliasPillText.width + 18
                                                    Layout.preferredHeight: 22
                                                    radius: 11
                                                    color: modelData.alias ? "#F2EBE2" : "transparent"
                                                    border.color: modelData.alias ? "#E3D5C8" : "transparent"
                                                    border.width: 1

                                                    Text {
                                                        id: aliasPillText
                                                        anchors.centerIn: parent
                                                        text: modelData.alias ? modelData.alias : "— nume real —"
                                                        color: modelData.alias ? "#6E5058" : "#A8998A"
                                                        font.pixelSize: 11
                                                        font.italic: !modelData.alias
                                                    }
                                                }

                                                Item { Layout.fillWidth: true }

                                                Text {
                                                    text: "\u24E7"
                                                    color: "#A8998A"
                                                    font.pixelSize: 16

                                                    MouseArea {
                                                        anchors.fill: parent
                                                        cursorShape: Qt.PointingHandCursor
                                                        onClicked: {
                                                            confirmOverlay.openWith(
                                                                "Eliminati pe " + modelData.nume + " din creditele piesei " + piesa.titlu + "?",
                                                                "Elimina",
                                                                function() {
                                                                    piesaDetailRoot.removePerformer(modelData.pp_id)
                                                                })
                                                        }
                                                    }
                                                }
                                            }

                                            Rectangle {
                                                visible: index < performers.length - 1
                                                anchors.bottom: parent.bottom
                                                width: parent.width
                                                height: 0.5
                                                color: "#EFE5DA"
                                            }
                                        }
                                    }

                                    ///Add-performer row
                                    Item {
                                        width: perfColumn.width
                                        height: perfPanel.addingPerformer ? 44 : 0
                                        opacity: perfPanel.addingPerformer ? 1 : 0
                                        clip: true
                                        Behavior on height { NumberAnimation { duration: 200; easing.type: Easing.InOutQuad } }
                                        Behavior on opacity { NumberAnimation { duration: 200; easing.type: Easing.InOutQuad } }

                                        Row {
                                            anchors.verticalCenter: parent.verticalCenter
                                            spacing: 10

                                            ///Person picker
                                            ComboBox {
                                                id: personPicker
                                                width: 220
                                                height: 32
                                                model: perfPanel.eligible
                                                textRole: "nume"
                                                valueRole: "id"
                                                currentIndex: -1
                                                font.pixelSize: 12

                                                onActivated: {
                                                    perfPanel.pickedPersonId = currentValue !== undefined ? currentValue : -1
                                                    aliasPicker.currentIndex = 0
                                                }

                                                background: Rectangle {
                                                    radius: 6
                                                    color: "#ffffff"
                                                    border.color: personPicker.popup.visible ? "#A04A5E" : "#C9B8A8"
                                                    border.width: 1
                                                    Behavior on border.color { ColorAnimation { duration: 150 } }
                                                }
                                                contentItem: Text {
                                                    leftPadding: 10
                                                    rightPadding: personPicker.indicator.width + 4
                                                    text: personPicker.currentIndex === -1 ? "Alege persoana..." : personPicker.currentText
                                                    color: personPicker.currentIndex === -1 ? "#B8A99A" : "#2A0D16"
                                                    font: personPicker.font
                                                    verticalAlignment: Text.AlignVCenter
                                                    elide: Text.ElideRight
                                                }
                                                indicator: Text {
                                                    x: personPicker.width - width - 10
                                                    y: personPicker.topPadding + (personPicker.availableHeight - height) / 2
                                                    text: "⌄"
                                                    color: "#8A6B70"
                                                    font.pixelSize: 14
                                                }
                                                popup: Popup {
                                                    y: personPicker.height + 4
                                                    width: personPicker.width
                                                    implicitHeight: Math.min(contentItem.implicitHeight + 8, 200)
                                                    padding: 4
                                                    background: Rectangle { radius: 8; color: "#ffffff"; border.color: "#E3D5C8"; border.width: 1 }
                                                    contentItem: ListView {
                                                        clip: true
                                                        implicitHeight: contentHeight
                                                        model: personPicker.popup.visible ? personPicker.delegateModel : null
                                                        currentIndex: personPicker.highlightedIndex
                                                        ScrollBar.vertical: ScrollBar { }
                                                    }
                                                }
                                                delegate: ItemDelegate {
                                                    required property var model
                                                    width: personPicker.width - 8
                                                    height: 32
                                                    contentItem: Text {
                                                        text: model.nume
                                                        color: "#2A0D16"
                                                        font.pixelSize: 12
                                                        verticalAlignment: Text.AlignVCenter
                                                        elide: Text.ElideRight
                                                    }
                                                    background: Rectangle { radius: 5; color: hovered ? "#FAF0EE" : "transparent" }
                                                }
                                            }

                                            ///Alias picker (depends on chosen person)
                                            ComboBox {
                                                id: aliasPicker
                                                width: 180
                                                height: 32
                                                enabled: perfPanel.pickedPersonId > 0
                                                opacity: enabled ? 1 : 0.4
                                                font.pixelSize: 12

                                                textRole: "alias"
                                                valueRole: "id"
                                                currentIndex: 0

                                                model: {
                                                    var base = [{ id: "", alias: "— nume real —" }]
                                                    return base.concat(perfPanel.pickedAliases)
                                                }

                                                background: Rectangle {
                                                    radius: 6
                                                    color: "#ffffff"
                                                    border.color: aliasPicker.popup.visible ? "#A04A5E" : "#C9B8A8"
                                                    border.width: 1
                                                    Behavior on border.color { ColorAnimation { duration: 150 } }
                                                }
                                                contentItem: Text {
                                                    leftPadding: 10
                                                    rightPadding: aliasPicker.indicator.width + 4
                                                    text: aliasPicker.displayText
                                                    color: "#2A0D16"
                                                    font: aliasPicker.font
                                                    verticalAlignment: Text.AlignVCenter
                                                    elide: Text.ElideRight
                                                }
                                                indicator: Text {
                                                    x: aliasPicker.width - width - 10
                                                    y: aliasPicker.topPadding + (aliasPicker.availableHeight - height) / 2
                                                    text: "⌄"
                                                    color: "#8A6B70"
                                                    font.pixelSize: 14
                                                }
                                                popup: Popup {
                                                    y: aliasPicker.height + 4
                                                    width: aliasPicker.width
                                                    implicitHeight: Math.min(contentItem.implicitHeight + 8, 200)
                                                    padding: 4
                                                    background: Rectangle { radius: 8; color: "#ffffff"; border.color: "#E3D5C8"; border.width: 1 }
                                                    contentItem: ListView {
                                                        clip: true
                                                        implicitHeight: contentHeight
                                                        model: aliasPicker.popup.visible ? aliasPicker.delegateModel : null
                                                        currentIndex: aliasPicker.highlightedIndex
                                                        ScrollBar.vertical: ScrollBar { }
                                                    }
                                                }
                                                delegate: ItemDelegate {
                                                    required property var model
                                                    width: aliasPicker.width - 8
                                                    height: 32
                                                    contentItem: Text {
                                                        text: model.alias
                                                        color: "#2A0D16"
                                                        font.pixelSize: 12
                                                        verticalAlignment: Text.AlignVCenter
                                                        elide: Text.ElideRight
                                                    }
                                                    background: Rectangle { radius: 5; color: hovered ? "#FAF0EE" : "transparent" }
                                                }
                                            }

                                            ///Confirm add
                                            Rectangle {
                                                width: 70
                                                height: 32
                                                radius: 6
                                                color: personPicker.currentIndex === -1 ? "#C9B8A8" : "#4E1826"
                                                Text { anchors.centerIn: parent; text: "Adauga"; color: "#ECDAD6"; font.pixelSize: 12 }
                                                MouseArea {
                                                    anchors.fill: parent
                                                    cursorShape: personPicker.currentIndex === -1 ? Qt.ArrowCursor : Qt.PointingHandCursor
                                                    onClicked: {
                                                        if(personPicker.currentIndex === -1)
                                                            return
                                                        var aliasId = aliasPicker.currentValue !== undefined ? String(aliasPicker.currentValue) : ""
                                                        piesaDetailRoot.addPerformer(personPicker.currentValue, aliasId)
                                                        personPicker.currentIndex = -1
                                                        aliasPicker.currentIndex = 0
                                                        perfPanel.resetAdd()
                                                    }
                                                }
                                            }

                                            ///Cancel add
                                            Rectangle {
                                                width: 70
                                                height: 32
                                                radius: 6
                                                color: "transparent"
                                                border.color: "#C9B8A8"
                                                border.width: 1
                                                Text { anchors.centerIn: parent; text: "Anuleaza"; color: "#6E5058"; font.pixelSize: 12 }
                                                MouseArea {
                                                    anchors.fill: parent
                                                    cursorShape: Qt.PointingHandCursor
                                                    onClicked: {
                                                        personPicker.currentIndex = -1
                                                        aliasPicker.currentIndex = 0
                                                        perfPanel.resetAdd()
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }


                            ///Distribution panel
                            Rectangle {
                                id: distPanel
                                width: parent.width - 70
                                height: distColumn.height + 32
                                radius: 10
                                color: "#ffffff"
                                border.color: "#E3D5C8"
                                border.width: 1

                                property string editingPlatformId: ""
                                property string editStatus: "none"
                                property string editLink: ""

                                property string pendingPlatId: ""
                                property string pendingStatus: ""
                                property string pendingLink: ""

                                Timer {
                                    id: saveTimer
                                    interval: 200
                                    onTriggered: piesaDetailRoot.setDistribution(distPanel.pendingPlatId, distPanel.pendingStatus, distPanel.pendingLink)
                                }

                                function platIcon(nume) {
                                    return "icons/platforms/" + nume.toLowerCase().replace(/ /g, "") + ".svg"
                                }

                                function platColor(nume) {
                                    if(nume === "Spotify") return "#1DB954"
                                    if(nume === "Apple Music") return "#FA243C"
                                    if(nume === "YouTube") return "#FF0000"
                                    if(nume === "Deezer") return "#A238FF"
                                    if(nume === "Amazon Music") return "#00A8E1"
                                    return "#8A6B70"
                                }

                                function startEdit(platformaId, status, link) {
                                    editStatus = status ? status : "none"
                                    editLink = link ? link : ""
                                    editingPlatformId = String(platformaId)
                                }

                                Column {
                                    id: distColumn
                                    anchors.left: parent.left
                                    anchors.top: parent.top
                                    anchors.margins: 16
                                    width: parent.width - 32
                                    spacing: 4

                                    Text {
                                        text: "DISTRIBUTIE"
                                        color: "#8A6B70"
                                        font.pixelSize: 11
                                        font.letterSpacing: 0.5
                                        bottomPadding: 8
                                    }

                                    Repeater {
                                        model: distribution

                                        Rectangle {
                                            required property var modelData
                                            required property int index

                                            width: distColumn.width
                                            height: distPanel.editingPlatformId === String(modelData.platforma_id) ? 84 : 48
                                            radius: 7
                                            color: rowH.containsMouse && distPanel.editingPlatformId !== String(modelData.platforma_id) ? "#FAF6F0" : "transparent"
                                            Behavior on height { NumberAnimation { duration: 180; easing.type: Easing.InOutQuad } }
                                            clip: true

                                            MouseArea {
                                                id: rowH
                                                anchors.fill: parent
                                                hoverEnabled: true
                                                acceptedButtons: Qt.NoButton
                                            }

                                            ///Top line: dot, name, status, link, edit
                                            Item {
                                                width: parent.width
                                                height: 48

                                                Item {
                                                    id: dot
                                                    width: 22
                                                    height: 22
                                                    anchors.left: parent.left
                                                    anchors.leftMargin: 8
                                                    anchors.verticalCenter: parent.verticalCenter

                                                    Image {
                                                        id: dIcon
                                                        anchors.fill: parent
                                                        source: distPanel.platIcon(modelData.nume)
                                                        fillMode: Image.PreserveAspectFit
                                                        sourceSize.width: 22
                                                        sourceSize.height: 22
                                                        visible: false
                                                    }

                                                    MultiEffect {
                                                        anchors.fill: dIcon
                                                        source: dIcon
                                                        brightness: 1.0
                                                        colorization: 1.0
                                                        colorizationColor: modelData.status === "none" ? "#C9B8A8" : distPanel.platColor(modelData.nume)
                                                        opacity: modelData.status === "public" ? 1 : (modelData.status === "private" ? 0.6 : 0.4)
                                                        visible: dIcon.status === Image.Ready
                                                        Behavior on opacity { NumberAnimation { duration: 150 } }
                                                    }

                                                    Rectangle {
                                                        anchors.centerIn: parent
                                                        width: 16
                                                        height: 16
                                                        radius: 8
                                                        color: "#C9B8A8"
                                                        visible: dIcon.status === Image.Error || dIcon.status === Image.Null
                                                    }
                                                }

                                                Text {
                                                    id: platName
                                                    anchors.left: dot.right
                                                    anchors.leftMargin: 12
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    text: modelData.nume
                                                    color: "#2A0D16"
                                                    font.pixelSize: 14
                                                    width: 150
                                                    elide: Text.ElideRight
                                                }

                                                ///Status
                                                Text {
                                                    anchors.left: platName.right
                                                    anchors.leftMargin: 10
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    text: {
                                                        if(modelData.status === "public") return "Public"
                                                        if(modelData.status === "private") return "Privat"
                                                        return "Nedistribuit"
                                                    }
                                                    color: {
                                                        if(modelData.status === "public") return "#2D6A4F"
                                                        if(modelData.status === "private") return "#9B6A2A"
                                                        return "#A8998A"
                                                    }
                                                    font.pixelSize: 12
                                                    font.italic: modelData.status === "none"
                                                }

                                                ///Link
                                                Text {
                                                    anchors.right: editBtn.left
                                                    anchors.rightMargin: 16
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    width: 220
                                                    text: modelData.link ? modelData.link : ""
                                                    color: "#A04A5E"
                                                    font.pixelSize: 11
                                                    elide: Text.ElideRight
                                                    horizontalAlignment: Text.AlignRight
                                                    visible: !!modelData.link

                                                    MouseArea {
                                                        anchors.fill: parent
                                                        cursorShape: Qt.PointingHandCursor
                                                        onClicked: Qt.openUrlExternally(modelData.link)
                                                    }
                                                }

                                                ///Edit button
                                                Text {
                                                    id: editBtn
                                                    anchors.right: parent.right
                                                    anchors.rightMargin: 8
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    text: "\u270E"
                                                    color: "#A8998A"
                                                    font.pixelSize: 15
                                                    visible: distPanel.editingPlatformId !== String(modelData.platforma_id)

                                                    MouseArea {
                                                        anchors.fill: parent
                                                        cursorShape: Qt.PointingHandCursor
                                                        onClicked: distPanel.startEdit(modelData.platforma_id, modelData.status, modelData.link)
                                                    }
                                                }
                                            }

                                            ///Edit controls (shown when this row is being edited)
                                            Row {
                                                anchors.left: parent.left
                                                anchors.leftMargin: 0
                                                anchors.top: parent.top
                                                anchors.topMargin: 48
                                                spacing: 10
                                                visible: distPanel.editingPlatformId === String(modelData.platforma_id)

                                                ///Status segment
                                                Rectangle {
                                                    width: statusSeg.width + 6
                                                    height: 30
                                                    radius: 7
                                                    color: "#E8DDD0"
                                                    anchors.verticalCenter: parent.verticalCenter

                                                    Row {
                                                        id: statusSeg
                                                        anchors.centerIn: parent
                                                        spacing: 2

                                                        Repeater {
                                                            model: [
                                                                {label: "Public", value: "public"},
                                                                {label: "Privat", value: "private"},
                                                                {label: "Nedistribuit", value: "none"}
                                                            ]

                                                            Rectangle {
                                                                required property var modelData
                                                                width: segT.width + 18
                                                                height: 24
                                                                radius: 6
                                                                color: distPanel.editStatus === modelData.value ? "#2A0D16" : "transparent"
                                                                Behavior on color { ColorAnimation { duration: 150 } }

                                                                Text {
                                                                    id: segT
                                                                    anchors.centerIn: parent
                                                                    text: modelData.label
                                                                    font.pixelSize: 11
                                                                    color: distPanel.editStatus === modelData.value ? "#F2E4E0" : "#6E5058"
                                                                }

                                                                MouseArea {
                                                                    anchors.fill: parent
                                                                    cursorShape: Qt.PointingHandCursor
                                                                    onClicked: distPanel.editStatus = modelData.value
                                                                }
                                                            }
                                                        }
                                                    }
                                                }

                                                ///Link field
                                                Rectangle {
                                                    width: 220
                                                    height: 30
                                                    radius: 6
                                                    color: "#ffffff"
                                                    border.color: "#A04A5E"
                                                    border.width: 1
                                                    anchors.verticalCenter: parent.verticalCenter

                                                    TextField {
                                                        anchors.fill: parent
                                                        anchors.leftMargin: 8
                                                        text: distPanel.editLink
                                                        placeholderText: "Link..."
                                                        placeholderTextColor: "#B8A99A"
                                                        font.pixelSize: 11
                                                        color: "#2A0D16"
                                                        background: null
                                                        verticalAlignment: TextInput.AlignVCenter
                                                        onTextChanged: distPanel.editLink = text
                                                    }
                                                }

                                                ///Save
                                                Rectangle {
                                                    width: 64
                                                    height: 30
                                                    radius: 6
                                                    color: "#4E1826"
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    Text { anchors.centerIn: parent; text: "Salveaza"; color: "#ECDAD6"; font.pixelSize: 11 }
                                                    MouseArea {
                                                        anchors.fill: parent
                                                        cursorShape: Qt.PointingHandCursor

                                                        onClicked: {
                                                            distPanel.pendingPlatId = modelData.platforma_id
                                                            distPanel.pendingStatus = distPanel.editStatus
                                                            distPanel.pendingLink = distPanel.editLink
                                                            distPanel.editingPlatformId = ""
                                                            saveTimer.restart()
                                                        }
                                                    }
                                                }

                                                ///Cancel
                                                Rectangle {
                                                    width: 64
                                                    height: 30
                                                    radius: 6
                                                    color: "transparent"
                                                    border.color: "#C9B8A8"
                                                    border.width: 1
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    Text { anchors.centerIn: parent; text: "Anuleaza"; color: "#6E5058"; font.pixelSize: 11 }
                                                    MouseArea {
                                                        anchors.fill: parent
                                                        cursorShape: Qt.PointingHandCursor
                                                        onClicked: distPanel.editingPlatformId = ""
                                                    }
                                                }
                                            }

                                            Rectangle {
                                                visible: index < distribution.length - 1 && distPanel.editingPlatformId !== String(modelData.platforma_id)
                                                anchors.bottom: parent.bottom
                                                width: parent.width
                                                height: 0.5
                                                color: "#EFE5DA"
                                            }
                                        }
                                    }
                                }
                            }


                            ///Contracts + Albums/Compilations (two columns)
                            Row {
                                width: parent.width - 70
                                spacing: 14

                                ///Contracts
                                Rectangle {
                                    width: (parent.width - 14) / 2
                                    height: contractCol.height + 32
                                    radius: 10
                                    color: "#ffffff"
                                    border.color: "#E3D5C8"
                                    border.width: 1

                                    Column {
                                        id: contractCol
                                        anchors.left: parent.left
                                        anchors.top: parent.top
                                        anchors.margins: 16
                                        width: parent.width - 32
                                        spacing: 4

                                        Text {
                                            text: "CONTRACTE"
                                            color: "#8A6B70"
                                            font.pixelSize: 11
                                            font.letterSpacing: 0.5
                                            bottomPadding: 8
                                        }

                                        Text {
                                            visible: contracts.length === 0
                                            text: "Niciun contract."
                                            color: "#A8998A"
                                            font.pixelSize: 13
                                        }

                                        Repeater {
                                            model: contracts

                                            Rectangle {
                                                required property var modelData
                                                required property int index
                                                width: contractCol.width
                                                height: 40
                                                radius: 6
                                                color: ctrHover.containsMouse ? "#FAF6F0" : "transparent"

                                                MouseArea {
                                                    id: ctrHover
                                                    anchors.fill: parent
                                                    hoverEnabled: true
                                                    cursorShape: Qt.PointingHandCursor
                                                    onClicked: console.log("Open contract:", modelData.id, modelData.numar)
                                                }

                                                Text {
                                                    anchors.left: parent.left
                                                    anchors.leftMargin: 8
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    text: modelData.numar
                                                    color: "#2A0D16"
                                                    font.pixelSize: 13
                                                    width: parent.width - 120
                                                    elide: Text.ElideRight
                                                }

                                                Text {
                                                    anchors.right: parent.right
                                                    anchors.rightMargin: 8
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    text: modelData.valoare
                                                        ? (Number(modelData.valoare).toLocaleString(Qt.locale("ro_RO"), 'f', 0) + " " + modelData.moneda)
                                                        : (modelData.referinta_factura ? "Factura" : "—")
                                                    color: modelData.valoare ? "#2D6A4F" : "#8A6B70"
                                                    font.pixelSize: 12
                                                }

                                                Rectangle {
                                                    visible: index < contracts.length - 1
                                                    anchors.bottom: parent.bottom
                                                    width: parent.width
                                                    height: 0.5
                                                    color: "#EFE5DA"
                                                }
                                            }
                                        }
                                    }
                                }

                                ///Albums + Compilations
                                Rectangle {
                                    width: (parent.width - 14) / 2
                                    height: albumCol.height + 32
                                    radius: 10
                                    color: "#ffffff"
                                    border.color: "#E3D5C8"
                                    border.width: 1

                                    Column {
                                        id: albumCol
                                        anchors.left: parent.left
                                        anchors.top: parent.top
                                        anchors.margins: 16
                                        width: parent.width - 32
                                        spacing: 4

                                        Text {
                                            text: "ALBUME / COMPILATII"
                                            color: "#8A6B70"
                                            font.pixelSize: 11
                                            font.letterSpacing: 0.5
                                            bottomPadding: 8
                                        }

                                        Text {
                                            visible: albums.length === 0 && compilations.length === 0
                                            text: "Pe niciun album sau compilatie."
                                            color: "#A8998A"
                                            font.pixelSize: 13
                                        }

                                        Repeater {
                                            model: albums

                                            Rectangle {
                                                required property var modelData
                                                width: albumCol.width
                                                height: 36
                                                radius: 6
                                                color: albHover.containsMouse ? "#FAF6F0" : "transparent"

                                                MouseArea {
                                                    id: albHover
                                                    anchors.fill: parent
                                                    hoverEnabled: true
                                                    cursorShape: Qt.PointingHandCursor
                                                    onClicked: console.log("Open album:", modelData.id, modelData.nume)
                                                }

                                                Text {
                                                    anchors.left: parent.left
                                                    anchors.leftMargin: 8
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    text: modelData.nume
                                                    color: "#2A0D16"
                                                    font.pixelSize: 13
                                                    width: parent.width - 90
                                                    elide: Text.ElideRight
                                                }

                                                Rectangle {
                                                    anchors.right: parent.right
                                                    anchors.rightMargin: 8
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    width: 54
                                                    height: 20
                                                    radius: 10
                                                    color: "#E3D0D5"
                                                    Text {
                                                        anchors.centerIn: parent
                                                        text: "Album"
                                                        color: "#7A2438"
                                                        font.pixelSize: 10
                                                    }
                                                }
                                            }
                                        }

                                        Repeater {
                                            model: compilations

                                            Rectangle {
                                                required property var modelData
                                                width: albumCol.width
                                                height: 36
                                                radius: 6
                                                color: compHover.containsMouse ? "#FAF6F0" : "transparent"

                                                MouseArea {
                                                    id: compHover
                                                    anchors.fill: parent
                                                    hoverEnabled: true
                                                    cursorShape: Qt.PointingHandCursor
                                                    onClicked: console.log("Open compilation:", modelData.id, modelData.nume)
                                                }

                                                Text {
                                                    anchors.left: parent.left
                                                    anchors.leftMargin: 8
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    text: modelData.nume
                                                    color: "#2A0D16"
                                                    font.pixelSize: 13
                                                    width: parent.width - 90
                                                    elide: Text.ElideRight
                                                }

                                                Rectangle {
                                                    anchors.right: parent.right
                                                    anchors.rightMargin: 8
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    width: 72
                                                    height: 20
                                                    radius: 10
                                                    color: "#DAE0D0"
                                                    Text {
                                                        anchors.centerIn: parent
                                                        text: "Compilatie"
                                                        color: "#3A4A2C"
                                                        font.pixelSize: 10
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }


                            ///Observatii panel
                            Rectangle {
                                width: parent.width - 70
                                height: obsContent.height + 28
                                radius: 10
                                color: "#ffffff"
                                border.color: "#E3D5C8"
                                border.width: 1

                                visible: piesaDetailRoot.editing || (piesa.observatii ? true : false)

                                Item {
                                    id: obsContent
                                    anchors.left: parent.left
                                    anchors.right: parent.right
                                    anchors.top: parent.top
                                    anchors.margins: 14

                                    height: (piesaDetailRoot.editing ? obsEditBox.height : obsDisplay.height) + 20

                                    Text {
                                        id: obsLabel
                                        text: "OBSERVATII"
                                        color: "#8A6B70"
                                        font.pixelSize: 10
                                        font.letterSpacing: 0.5
                                    }

                                    ///VIEW MODE
                                    Text {
                                        id: obsDisplay
                                        anchors.top: obsLabel.bottom
                                        anchors.topMargin: 10
                                        width: parent.width
                                        text: piesa.observatii ? piesa.observatii : ""
                                        color: "#6E5058"
                                        font.pixelSize: 13
                                        wrapMode: Text.WordWrap
                                        opacity: piesaDetailRoot.editing ? 0 : 1
                                        visible: opacity > 0
                                        Behavior on opacity {
                                            NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                                        }
                                    }

                                    ///EDIT MODE
                                    Rectangle {
                                        id: obsEditBox
                                        anchors.top: obsLabel.bottom
                                        anchors.topMargin: 10
                                        width: parent.width
                                        height: 70
                                        radius: 7
                                        color: "#ffffff"
                                        border.color: "#A04A5E"
                                        border.width: 1
                                        opacity: piesaDetailRoot.editing ? 1 : 0
                                        visible: opacity > 0
                                        Behavior on opacity {
                                            NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
                                        }

                                        TextArea {
                                            anchors.fill: parent
                                            anchors.margins: 6
                                            text: piesaDetailRoot.editObservatii
                                            font.pixelSize: 13
                                            color: "#2A0D16"
                                            wrapMode: TextArea.Wrap
                                            background: null
                                            enabled: piesaDetailRoot.editing
                                            onTextChanged: piesaDetailRoot.editObservatii = text
                                        }
                                    }
                                }
                            }





                        }
                    }
                }
            }
        }
    }


    ///Albume page
    Component {
        id: albumePage

        Rectangle {
            id: albumeRoot
            color: "#F2EBE2"

            readonly property int colAvatar: 34
            readonly property int colTitlu: Math.max(120, Math.min(220, (width - 400) / 2)) ///shrinking with the window so the columns never overlap
            readonly property int colPiese: 60
            readonly property int colPlatforme: 130
            readonly property int colTip: 90
            readonly property int colGap: 12

            property int selectedId: -1
            property string selectedTip: ""
            property int reloadFlag: 0

            property string searchText: ""
            property string tipFilter: ""

            property var lansari: {
                reloadFlag
                return dashboard.albumRepo ? dashboard.albumRepo.listLansari(tipFilter, searchText) : []
            }
            property var stats: {
                reloadFlag
                return dashboard.albumRepo ? dashboard.albumRepo.getLansariStats() : []
            }


            function dataValida(text) { ///Same shapes as the column check (aaaa, ll.aaaa, zz.ll.aaaa), plus a range check the regex can't do
                if(text === "")
                    return true
                if(!/^(\d{2}\.){0,2}\d{4}$/.test(text))
                    return false

                var parts = text.split(".")
                if(parts.length >= 2) {
                    var luna = Number(parts[parts.length - 2])
                    if(luna < 1 || luna > 12)
                        return false
                }
                if(parts.length === 3) {
                    var zi = Number(parts[0])
                    if(zi < 1 || zi > 31)
                        return false
                }
                return true
            }

            function openLansare(id, tip) {
                selectedTip = tip
                selectedId = id
            }


            Loader {
                id: albumeLoader

                anchors.fill: parent

                sourceComponent: albumeRoot.selectedId === -1 ? albumeListView : albumeDetailView

                onLoaded: {
                    if(item) {
                        item.opacity = 0
                        albumeFadeIn.restart()
                    }
                }

                NumberAnimation {
                    id: albumeFadeIn
                    target: albumeLoader.item

                    property: "opacity"
                    from: 0
                    to: 1

                    duration: dashboard.animationDuration
                    easing.type: Easing.InOutQuad
                }
            }


            ///Confirm dialog
            Rectangle {
                id: confirmOverlay

                property bool shown: false
                property bool showCancel: true

                property string message: ""
                property string confirmLabel: "Confirma"
                property var onConfirm: (function() {})

                function openWith(msg, label, action) {
                    message = msg
                    confirmLabel = label
                    onConfirm = action
                    showCancel = true
                    shown = true
                }

                function openAcknowledge(msg, label, action) {
                    message = msg
                    confirmLabel = label
                    onConfirm = action
                    showCancel = false
                    shown = true
                }

                anchors.fill: parent
                color: "#732A0D16" ///dimmed burgundy
                opacity: shown ? 1 : 0
                visible: opacity > 0
                z: 100

                Behavior on opacity {
                    NumberAnimation {
                        duration: dashboard.animationDuration
                        easing.type: Easing.InOutQuad
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: confirmOverlay.shown = false
                }

                Rectangle {
                    anchors.centerIn: parent
                    width: 340
                    height: confirmCol.height + 48

                    radius: 16
                    color: "#F2EBE2"

                    scale: confirmOverlay.shown ? 1 : 0.94

                    Behavior on scale {
                        NumberAnimation {
                            duration: dashboard.animationDuration
                            easing.type: Easing.InOutQuad
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                    }

                    Column {
                        id: confirmCol

                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.top: parent.top
                        anchors.margins: 24
                        spacing: 14

                        ///Dialog Title
                        Row {
                            spacing: 10

                            Rectangle {
                                width: 34
                                height: 34
                                radius: 9
                                color: "#F3DEDE"

                                Text {
                                    anchors.centerIn: parent
                                    text: "!"
                                    color: "#9B2226"
                                    font.pixelSize: 18
                                    font.bold: true
                                }
                            }

                            Text {
                                text: confirmOverlay.showCancel ? "Confirmare" : "Atentie"
                                color: "#2A0D16"
                                font.pixelSize: 19
                                font.family: "Georgia"
                                anchors.verticalCenter: parent.verticalCenter
                            }
                        }

                        ///Message
                        Text {
                            width: parent.width
                            text: confirmOverlay.message
                            color: "#6E5058"
                            font.pixelSize: 13
                            wrapMode: Text.WordWrap
                            lineHeight: 1.3
                        }

                        ///Buttons
                        Row {
                            anchors.right: parent.right
                            spacing: 10

                            ///Cancel
                            Rectangle {
                                visible: confirmOverlay.showCancel
                                width: confirmCancelText.width + 32
                                height: 36
                                radius: 9

                                color: "transparent"
                                border.color: "#C9B8A8"
                                border.width: 1

                                Text {
                                    id: confirmCancelText
                                    anchors.centerIn: parent
                                    text: "Anuleaza"
                                    color: "#6E5058"
                                    font.pixelSize: 13
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: confirmOverlay.shown = false
                                }
                            }

                            ///Confirm
                            Rectangle {
                                width: confirmOkText.width + 32
                                height: 36
                                radius: 9
                                color: "#4E1826"

                                Text {
                                    id: confirmOkText
                                    anchors.centerIn: parent
                                    text: confirmOverlay.confirmLabel
                                    color: "#ECDAD6"
                                    font.pixelSize: 13
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: {
                                        confirmOverlay.onConfirm()
                                        confirmOverlay.shown = false
                                    }
                                }
                            }
                        }
                    }
                }
            }


            ///Create dialog
            Rectangle {
                id: createOverlay

                property bool shown: false

                property string nume: ""
                property string dataLansare: ""
                property string tip: "album"

                property bool poateSalva: nume.trim() !== "" && albumeRoot.dataValida(dataLansare.trim())

                function open() {
                    nume = ""
                    dataLansare = ""
                    numeField.text = ""
                    dataField.text = ""
                    tip = albumeRoot.tipFilter === "compilatie" ? "compilatie" : "album"
                    shown = true
                    numeField.forceActiveFocus()
                }

                function close() {
                    shown = false
                    numeField.focus = false
                    dataField.focus = false
                }

                function save() {
                    if(!poateSalva)
                        return

                    var n = nume.trim()
                    var d = dataLansare.trim()
                    console.log("Save button pressed on create " + tip + " dialog. Nume: " + n + ", data: " + d)

                    var id = tip === "album" ? dashboard.albumRepo.addAlbum(n, d) : dashboard.albumRepo.addCompilatie(n, d)
                    if(id > 0) {
                        var t = tip
                        albumeRoot.reloadFlag++
                        close()
                        albumeRoot.openLansare(id, t)
                    } else {
                        console.log("[ALBUME]: Insert failed for " + n + ".")
                    }
                }

                anchors.fill: parent
                color: "#732A0D16" ///dimmed burgundy
                opacity: shown ? 1 : 0
                visible: opacity > 0
                z: 100

                Behavior on opacity {
                    NumberAnimation {
                        duration: dashboard.animationDuration
                        easing.type: Easing.InOutQuad
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: createOverlay.close()
                }

                Rectangle {
                    anchors.centerIn: parent
                    width: 380
                    height: createCol.height + 48

                    radius: 16
                    color: "#F2EBE2"

                    scale: createOverlay.shown ? 1 : 0.94

                    Behavior on scale {
                        NumberAnimation {
                            duration: dashboard.animationDuration
                            easing.type: Easing.InOutQuad
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                    }

                    Column {
                        id: createCol

                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.top: parent.top
                        anchors.margins: 24
                        spacing: 14

                        ///Dialog Title
                        Text {
                            text: "Adauga album / compilatie"
                            color: "#2A0D16"
                            font.pixelSize: 19
                            font.family: "Georgia"
                        }

                        ///Type toggle
                        Rectangle {
                            width: createTipRow.width + 6
                            height: 34
                            radius: 8
                            color: "#E8DDD0"

                            Row {
                                id: createTipRow
                                anchors.centerIn: parent
                                spacing: 2

                                Repeater {
                                    model: [
                                        {label: "Album", value: "album"},
                                        {label: "Compilatie", value: "compilatie"}
                                    ]

                                    Rectangle {
                                        required property var modelData

                                        width: createTipText.width + 28
                                        height: 28
                                        radius: 7
                                        color: createOverlay.tip === modelData.value ? "#2A0D16" : "transparent"

                                        Behavior on color {
                                            ColorAnimation {
                                                duration: 150
                                                easing.type: Easing.InOutQuad
                                            }
                                        }

                                        Text {
                                            id: createTipText
                                            anchors.centerIn: parent
                                            text: modelData.label
                                            color: createOverlay.tip === modelData.value ? "#F2E4E0" : "#6E5058"
                                            font.pixelSize: 12

                                            Behavior on color {
                                                ColorAnimation {
                                                    duration: 150
                                                    easing.type: Easing.InOutQuad
                                                }
                                            }
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: createOverlay.tip = modelData.value
                                        }
                                    }
                                }
                            }
                        }

                        ///Nume field
                        Column {
                            width: parent.width
                            spacing: 6

                            Text {text: "NUME"; color: "#8A6B70"; font.pixelSize: 10; font.letterSpacing: 0.5}

                            Rectangle {
                                width: parent.width
                                height: 38
                                radius: 8
                                color: "#FFFFFF"
                                border.color: numeField.activeFocus ? "#A04A5E" : "#E3D5C8"
                                border.width: 1

                                Behavior on border.color {
                                    ColorAnimation {
                                        duration: 150
                                        easing.type: Easing.InOutQuad
                                    }
                                }

                                TextField {
                                    id: numeField
                                    anchors.fill: parent
                                    anchors.leftMargin: 10
                                    placeholderText: createOverlay.tip === "album" ? "Numele albumului..." : "Numele compilatiei..."
                                    placeholderTextColor: "#B8A99A"
                                    font.pixelSize: 13
                                    color: "#2A0D16"
                                    background: null
                                    verticalAlignment: TextInput.AlignVCenter
                                    onTextChanged: createOverlay.nume = text
                                    onAccepted: createOverlay.save()
                                }
                            }
                        }

                        ///Release date field
                        Column {
                            width: parent.width
                            spacing: 6

                            Text {text: "DATA LANSARII (OPTIONAL)"; color: "#8A6B70"; font.pixelSize: 10; font.letterSpacing: 0.5}

                            Rectangle {
                                width: parent.width
                                height: 38
                                radius: 8
                                color: "#FFFFFF"
                                border.color: {
                                    if(!albumeRoot.dataValida(createOverlay.dataLansare.trim()))
                                        return "#9B2226"
                                    return dataField.activeFocus ? "#A04A5E" : "#E3D5C8"
                                }
                                border.width: 1

                                Behavior on border.color {
                                    ColorAnimation {
                                        duration: 150
                                        easing.type: Easing.InOutQuad
                                    }
                                }

                                TextField {
                                    id: dataField
                                    anchors.fill: parent
                                    anchors.leftMargin: 10
                                    placeholderText: "zz.ll.aaaa, ll.aaaa sau aaaa"
                                    placeholderTextColor: "#B8A99A"
                                    font.pixelSize: 13
                                    color: "#2A0D16"
                                    background: null
                                    verticalAlignment: TextInput.AlignVCenter
                                    maximumLength: 10
                                    onTextChanged: createOverlay.dataLansare = text
                                    onAccepted: createOverlay.save()
                                }
                            }

                            ///Format hint
                            Text {
                                text: "Format invalid. Exemple: 2024, 03.2024, 15.03.2024"
                                color: "#9B2226"
                                font.pixelSize: 11
                                opacity: albumeRoot.dataValida(createOverlay.dataLansare.trim()) ? 0 : 1

                                Behavior on opacity {
                                    NumberAnimation {
                                        duration: 150
                                        easing.type: Easing.InOutQuad
                                    }
                                }
                            }
                        }

                        ///Buttons
                        Row {
                            anchors.right: parent.right
                            spacing: 10

                            ///Cancel
                            Rectangle {
                                width: createCancelText.width + 32
                                height: 36
                                radius: 9

                                color: "transparent"
                                border.color: "#C9B8A8"
                                border.width: 1

                                Text {
                                    id: createCancelText
                                    anchors.centerIn: parent
                                    text: "Anuleaza"
                                    color: "#6E5058"
                                    font.pixelSize: 13
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: {
                                        console.log("Create " + createOverlay.tip + " dialog canceled.")
                                        createOverlay.close()
                                    }
                                }
                            }

                            ///Save
                            Rectangle {
                                width: createSaveText.width + 32
                                height: 36
                                radius: 9
                                color: createOverlay.poateSalva ? "#4E1826" : "#C9B8A8"

                                Behavior on color {
                                    ColorAnimation {
                                        duration: 150
                                        easing.type: Easing.InOutQuad
                                    }
                                }

                                Text {
                                    id: createSaveText
                                    anchors.centerIn: parent
                                    text: "Salveaza"
                                    color: "#ECDAD6"
                                    font.pixelSize: 13
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: createOverlay.poateSalva ? Qt.PointingHandCursor : Qt.ArrowCursor
                                    onClicked: createOverlay.save()
                                }
                            }
                        }
                    }
                }
            }


            Component {
                id: albumeListView

                Rectangle {
                    color: "#F2EBE2"

                    Connections {
                        target: albumeRoot

                        function onLansariChanged() {
                            lansariFade.restart()
                        }
                    }

                    Column {
                        anchors.fill: parent
                        anchors.margins: 30
                        spacing: 18

                        ///Title + add button
                        Item {
                            width: parent.width
                            height: 36

                            Text {
                                text: "Albume"
                                color: "#2A0D16"
                                font.pixelSize: 24
                                font.family: "Georgia"
                                anchors.left: parent.left
                                anchors.verticalCenter: parent.verticalCenter
                            }

                            Rectangle {
                                anchors.right: parent.right
                                anchors.verticalCenter: parent.verticalCenter
                                width: addAlbumText.width + 28
                                height: 36

                                radius: 7
                                color: addAlbumMouse.containsMouse ? "#5A1F2C" : "#4E1826"

                                Behavior on color {
                                    ColorAnimation {
                                        duration: 150
                                        easing.type: Easing.InOutQuad
                                    }
                                }

                                Text {
                                    id: addAlbumText
                                    anchors.centerIn: parent
                                    text: "+ Adauga album"
                                    color: "#ECDAD6"
                                    font.pixelSize: 12
                                }

                                MouseArea {
                                    id: addAlbumMouse
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: {
                                        console.log("Add album button pressed on albume page.")
                                        createOverlay.open()
                                    }
                                }
                            }
                        }

                        ///Stat cards
                        Row {
                            width: parent.width
                            spacing: 14

                            Repeater {
                                model: [
                                    {label: "TOTAL LANSARI", key: "total", accent: "#2A0D16"},
                                    {label: "ALBUME", key: "albume", accent: "#7A2438"},
                                    {label: "COMPILATII", key: "compilatii", accent: "#3A4A2C"},
                                    {label: "FARA PIESE", key: "fara_piese", accent: "#9B2226"}
                                ]

                                Rectangle {
                                    required property var modelData

                                    width: (albumeRoot.width - 60 - 42) / 4
                                    height: 82

                                    radius: 10
                                    color: "#FFFFFF"
                                    border.color: "#E3D5C8"
                                    border.width: 1

                                    Column {
                                        anchors.left: parent.left
                                        anchors.top: parent.top
                                        anchors.margins: 16
                                        spacing: 6

                                        Text {
                                            text: modelData.label
                                            color: "#8A6B70"
                                            font.pixelSize: 10
                                            font.letterSpacing: 0.5
                                        }

                                        Text {
                                            text: {
                                                var s = albumeRoot.stats.length > 0 ? albumeRoot.stats[0] : ({})
                                                return s[modelData.key] !== undefined ? s[modelData.key] : "0"
                                            }
                                            color: modelData.accent
                                            font.pixelSize: 28
                                            font.family: "Georgia"
                                        }
                                    }
                                }
                            }
                        }

                        ///Type segment + search
                        Row {
                            width: parent.width
                            spacing: 12

                            Rectangle {
                                id: tipSegment
                                width: tipRow.width + 6
                                height: 38

                                radius: 8
                                color: "#E8DDD0"

                                Row {
                                    id: tipRow
                                    anchors.centerIn: parent
                                    spacing: 2

                                    Repeater {
                                        model: [
                                            {label: "Toate", value: ""},
                                            {label: "Albume", value: "album"},
                                            {label: "Compilatii", value: "compilatie"}
                                        ]

                                        Rectangle {
                                            required property var modelData

                                            width: tipText.width + 24
                                            height: 30
                                            radius: 7
                                            color: albumeRoot.tipFilter === modelData.value ? "#2A0D16" : "transparent"

                                            Behavior on color {
                                                ColorAnimation {
                                                    duration: 150
                                                    easing.type: Easing.InOutQuad
                                                }
                                            }

                                            Text {
                                                id: tipText
                                                anchors.centerIn: parent
                                                text: modelData.label
                                                color: albumeRoot.tipFilter === modelData.value ? "#F2E4E0" : "#6E5058"
                                                font.pixelSize: 12

                                                Behavior on color {
                                                    ColorAnimation {
                                                        duration: 150
                                                        easing.type: Easing.InOutQuad
                                                    }
                                                }
                                            }

                                            MouseArea {
                                                anchors.fill: parent
                                                cursorShape: Qt.PointingHandCursor
                                                onClicked: albumeRoot.tipFilter = modelData.value
                                            }
                                        }
                                    }
                                }
                            }

                            ///Search
                            Rectangle {
                                width: parent.width - tipSegment.width - 12
                                height: 38

                                radius: 8
                                color: "#FFFFFF"
                                border.color: lansariSearch.activeFocus ? "#A04A5E" : "#E3D5C8"
                                border.width: 1

                                Behavior on border.color {
                                    ColorAnimation {
                                        duration: 150
                                        easing.type: Easing.InOutQuad
                                    }
                                }

                                TextField {
                                    id: lansariSearch
                                    anchors.fill: parent
                                    anchors.leftMargin: 10
                                    text: albumeRoot.searchText
                                    placeholderText: "Cauta dupa titlu, artist sau piesa..."
                                    placeholderTextColor: "#B8A99A"
                                    font.pixelSize: 13
                                    color: "#2A0D16"
                                    background: null
                                    verticalAlignment: TextInput.AlignVCenter
                                    onTextChanged: albumeRoot.searchText = text
                                }
                            }
                        }

                        ///Column headers
                        RowLayout {
                            width: parent.width - 28
                            x: 14
                            spacing: albumeRoot.colGap

                            Item {
                                Layout.preferredWidth: albumeRoot.colAvatar
                            }

                            Text {
                                Layout.preferredWidth: albumeRoot.colTitlu
                                text: "TITLU"
                                color: "#8A6B70"
                                font.pixelSize: 11
                                font.letterSpacing: 0.5
                            }

                            Text {
                                Layout.fillWidth: true
                                Layout.minimumWidth: 80
                                Layout.maximumWidth: 360
                                text: "ARTIST"
                                color: "#8A6B70"
                                font.pixelSize: 11
                                font.letterSpacing: 0.5
                            }

                            Text {
                                Layout.preferredWidth: albumeRoot.colPiese
                                text: "PIESE"
                                color: "#8A6B70"
                                font.pixelSize: 11
                                font.letterSpacing: 0.5
                                horizontalAlignment: Text.AlignHCenter
                            }

                            Text {
                                Layout.preferredWidth: albumeRoot.colPlatforme
                                text: "PLATFORME"
                                color: "#8A6B70"
                                font.pixelSize: 11
                                font.letterSpacing: 0.5
                            }

                            Text {
                                Layout.preferredWidth: albumeRoot.colTip
                                text: "TIP"
                                color: "#8A6B70"
                                font.pixelSize: 11
                                font.letterSpacing: 0.5
                                horizontalAlignment: Text.AlignHCenter
                            }

                            Item {
                                Layout.fillWidth: true
                            }
                        }

                        ///List container
                        Rectangle {
                            width: parent.width
                            height: parent.height - 250

                            radius: 10
                            color: "#FFFFFF"
                            border.color: "#E3D5C8"
                            border.width: 1

                            clip: true

                            ///Empty state
                            Text {
                                anchors.centerIn: parent
                                text: "Nicio lansare gasita."
                                color: "#A8998A"
                                font.pixelSize: 13
                                opacity: albumeRoot.lansari.length === 0 ? 1 : 0
                                visible: opacity > 0

                                Behavior on opacity {
                                    NumberAnimation {
                                        duration: dashboard.animationDuration
                                        easing.type: Easing.InOutQuad
                                    }
                                }
                            }

                            ListView {
                                id: lansariList
                                anchors.fill: parent
                                anchors.margins: 1
                                model: albumeRoot.lansari
                                clip: true

                                NumberAnimation {
                                    id: lansariFade
                                    target: lansariList

                                    property: "opacity"
                                    from: 0.25
                                    to: 1

                                    duration: 200
                                    easing.type: Easing.InOutQuad
                                }

                                delegate: Item {
                                    id: lansareRow

                                    required property var modelData

                                    property bool isAlbum: modelData.tip === "album"

                                    width: ListView.view.width
                                    height: 64

                                    ///Hover highlight
                                    Rectangle {
                                        anchors.fill: parent
                                        anchors.margins: 2
                                        radius: 7
                                        color: "#FAF6F0"
                                        opacity: lansareMouse.containsMouse ? 1 : 0

                                        Behavior on opacity {
                                            NumberAnimation {
                                                duration: 120
                                                easing.type: Easing.InOutQuad
                                            }
                                        }
                                    }

                                    RowLayout {
                                        anchors.fill: parent
                                        anchors.leftMargin: 14
                                        anchors.rightMargin: 14
                                        spacing: albumeRoot.colGap

                                        ///Note avatar
                                        Rectangle {
                                            Layout.preferredWidth: albumeRoot.colAvatar
                                            Layout.preferredHeight: 34
                                            radius: 8
                                            color: lansareRow.isAlbum ? "#E3D0D5" : "#DAE0D0"

                                            Text {
                                                anchors.centerIn: parent
                                                text: "♪"
                                                color: lansareRow.isAlbum ? "#7A2438" : "#3A4A2C"
                                                font.pixelSize: 15
                                            }
                                        }

                                        ///Title + ID + release date
                                        Column {
                                            Layout.preferredWidth: albumeRoot.colTitlu
                                            spacing: 1

                                            Text {
                                                width: parent.width
                                                text: modelData.nume
                                                color: "#2A0D16"
                                                font.pixelSize: 14
                                                elide: Text.ElideRight
                                            }

                                            Text {
                                                text: "#" + modelData.id + (modelData.data_lansare ? "  ·  " + modelData.data_lansare : "")
                                                color: "#B8A99A"
                                                font.pixelSize: 10
                                            }
                                        }

                                        ///Artist
                                        Text {
                                            Layout.fillWidth: true
                                            Layout.minimumWidth: 80
                                            Layout.maximumWidth: 360
                                            text: modelData.artisti ? modelData.artisti : "-"
                                            color: "#6E5058"
                                            font.pixelSize: 13
                                            elide: Text.ElideRight
                                        }

                                        ///Track count
                                        Text {
                                            Layout.preferredWidth: albumeRoot.colPiese
                                            text: modelData.nr_piese ? modelData.nr_piese : "0"
                                            color: Number(modelData.nr_piese) > 0 ? "#6E5058" : "#9B2226"
                                            font.pixelSize: 13
                                            horizontalAlignment: Text.AlignHCenter
                                        }

                                        ///Platform icons
                                        Row {
                                            Layout.preferredWidth: albumeRoot.colPlatforme
                                            spacing: 8

                                            Repeater {
                                                model: [
                                                    {nume: "Spotify", icon: "icons/platforms/spotify.svg", culoare: "#1DB954"},
                                                    {nume: "Apple Music", icon: "icons/platforms/applemusic.svg", culoare: "#FA243C"},
                                                    {nume: "YouTube", icon: "icons/platforms/youtube.svg", culoare: "#FF0000"}
                                                ]

                                                delegate: Item {
                                                    id: lansarePlat

                                                    required property var modelData

                                                    property bool live: (lansareRow.modelData.majore_live ? lansareRow.modelData.majore_live.split(",") : []).indexOf(lansarePlat.modelData.nume) !== -1
                                                    property bool privat: (lansareRow.modelData.majore_private ? lansareRow.modelData.majore_private.split(",") : []).indexOf(lansarePlat.modelData.nume) !== -1

                                                    width: 20
                                                    height: 20

                                                    Image {
                                                        id: lansarePlatIcon
                                                        anchors.fill: parent
                                                        source: lansarePlat.modelData.icon
                                                        fillMode: Image.PreserveAspectFit
                                                        sourceSize.width: 20
                                                        sourceSize.height: 20
                                                        visible: false
                                                    }

                                                    MultiEffect {
                                                        anchors.fill: lansarePlatIcon
                                                        source: lansarePlatIcon
                                                        brightness: 1.0 ///without it colorization can't tint the black svg
                                                        colorization: 1.0
                                                        colorizationColor: lansarePlat.live || lansarePlat.privat ? lansarePlat.modelData.culoare : "#C9B8A8"
                                                        opacity: lansarePlat.live ? 1 : (lansarePlat.privat ? 0.55 : 0.4)

                                                        Behavior on opacity {
                                                            NumberAnimation {
                                                                duration: 150
                                                                easing.type: Easing.InOutQuad
                                                            }
                                                        }
                                                    }
                                                }
                                            }

                                            ///+X minor platforms chip
                                            Rectangle {
                                                visible: Number(lansareRow.modelData.nr_minore) > 0
                                                width: lansareMinoreText.width + 12
                                                height: 20
                                                radius: 10
                                                color: "#EDE4D8"
                                                anchors.verticalCenter: parent.verticalCenter

                                                Text {
                                                    id: lansareMinoreText
                                                    anchors.centerIn: parent
                                                    text: "+" + Number(lansareRow.modelData.nr_minore)
                                                    color: "#8A6B70"
                                                    font.pixelSize: 10
                                                    font.bold: true
                                                }
                                            }
                                        }

                                        ///Type badge
                                        Item {
                                            Layout.preferredWidth: albumeRoot.colTip
                                            Layout.preferredHeight: 22

                                            Rectangle {
                                                anchors.centerIn: parent
                                                width: lansareTipText.width + 20
                                                height: 22
                                                radius: 11
                                                color: lansareRow.isAlbum ? "#E3D0D5" : "#DAE0D0"

                                                Text {
                                                    id: lansareTipText
                                                    anchors.centerIn: parent
                                                    text: lansareRow.isAlbum ? "Album" : "Compilatie"
                                                    color: lansareRow.isAlbum ? "#7A2438" : "#3A4A2C"
                                                    font.pixelSize: 11
                                                }
                                            }
                                        }

                                        Item {
                                            Layout.fillWidth: true
                                        }
                                    }

                                    ///Separator Line
                                    Rectangle {
                                        anchors.bottom: parent.bottom
                                        width: parent.width
                                        height: 0.5
                                        color: "#EFE5DA"
                                    }

                                    MouseArea {
                                        id: lansareMouse
                                        anchors.fill: parent
                                        hoverEnabled: true
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: {
                                            console.log("Open " + modelData.tip + ": " + modelData.id + " " + modelData.nume)
                                            albumeRoot.openLansare(Number(modelData.id), modelData.tip)
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }

            Component {
                id: albumeDetailView

                Rectangle {
                    id: lansareRoot
                    color: "#F2EBE2"

                    property bool isAlbum: albumeRoot.selectedTip === "album"

                    property int infoReload: 0
                    property int trackReload: 0
                    property int artistReload: 0
                    property int distReload: 0

                    property var info: {
                        infoReload
                        if(!dashboard.albumRepo)
                            return []
                        return isAlbum ? dashboard.albumRepo.getAlbumInfo(albumeRoot.selectedId) : dashboard.albumRepo.getCompilatieInfo(albumeRoot.selectedId)
                    }
                    property var lansare: info.length > 0 ? info[0] : ({})

                    property var tracks: {
                        trackReload
                        if(!dashboard.albumRepo)
                            return []
                        return isAlbum ? dashboard.albumRepo.getAlbumTracks(albumeRoot.selectedId) : dashboard.albumRepo.getCompilatieTracks(albumeRoot.selectedId)
                    }
                    property var artists: {
                        artistReload
                        return dashboard.albumRepo && isAlbum ? dashboard.albumRepo.getAlbumArtists(albumeRoot.selectedId) : []
                    }
                    property var distribution: {
                        distReload
                        if(!dashboard.albumRepo)
                            return []
                        return isAlbum ? dashboard.albumRepo.getAlbumDistribution(albumeRoot.selectedId) : dashboard.albumRepo.getCompilatieDistribution(albumeRoot.selectedId)
                    }
                    property var contracts: {
                        if(!dashboard.albumRepo)
                            return []
                        return isAlbum ? dashboard.albumRepo.getAlbumContracts(albumeRoot.selectedId) : dashboard.albumRepo.getCompilatieContracts(albumeRoot.selectedId)
                    }

                    property bool editing: false
                    property string editNume: ""
                    property string editData: ""
                    property string editObservatii: ""

                    property bool dataInvalida: !albumeRoot.dataValida(editData.trim())
                    property bool canSave: editNume.trim() !== "" && !dataInvalida


                    function enterEdit() {
                        editNume = lansare.nume ? lansare.nume : ""
                        editData = lansare.data_lansare ? lansare.data_lansare : ""
                        editObservatii = lansare.observatii ? lansare.observatii : ""
                        editing = true
                    }

                    function cancelEdit() {
                        console.log("Edits for " + (isAlbum ? "album " : "compilatie ") + lansare.nume + " have been canceled")
                        editing = false
                    }

                    function saveEdit() {
                        if(!canSave)
                            return

                        if(isAlbum)
                            dashboard.albumRepo.updateAlbum(albumeRoot.selectedId, editNume.trim(), editData.trim(), editObservatii)
                        else
                            dashboard.albumRepo.updateCompilatie(albumeRoot.selectedId, editNume.trim(), editData.trim(), editObservatii)

                        console.log("The following edits were saved for " + (isAlbum ? "album " : "compilatie ") + lansare.nume + "\n\tNume: " + editNume + "\n\tData lansare: " + editData + "\n\tObservatii: " + editObservatii)
                        editing = false
                        infoReload++
                        albumeRoot.reloadFlag++
                    }

                    function addTrack(piesaId) {
                        if(isAlbum)
                            dashboard.albumRepo.addAlbumTrack(albumeRoot.selectedId, Number(piesaId))
                        else
                            dashboard.albumRepo.addCompilatieTrack(albumeRoot.selectedId, Number(piesaId))
                        trackReload++
                        albumeRoot.reloadFlag++
                    }

                    function removeTrack(piesaId) {
                        if(isAlbum)
                            dashboard.albumRepo.removeAlbumTrack(albumeRoot.selectedId, Number(piesaId))
                        else
                            dashboard.albumRepo.removeCompilatieTrack(albumeRoot.selectedId, Number(piesaId))
                        trackReload++
                        albumeRoot.reloadFlag++
                    }

                    function addArtist(partiId) {
                        dashboard.albumRepo.addAlbumArtist(albumeRoot.selectedId, Number(partiId))
                        artistReload++
                        albumeRoot.reloadFlag++
                    }

                    function removeArtist(partiId) {
                        dashboard.albumRepo.removeAlbumArtist(albumeRoot.selectedId, Number(partiId))
                        artistReload++
                        albumeRoot.reloadFlag++
                    }

                    function setDistribution(platformaId, status, link) {
                        if(isAlbum)
                            dashboard.albumRepo.setAlbumDistribution(albumeRoot.selectedId, Number(platformaId), status, link)
                        else
                            dashboard.albumRepo.setCompilatieDistribution(albumeRoot.selectedId, Number(platformaId), status, link)
                        distReload++
                        albumeRoot.reloadFlag++
                    }


                    ScrollView {
                        id: lansareScroll
                        anchors.fill: parent
                        clip: true
                        contentWidth: availableWidth
                        ScrollBar.vertical.policy: ScrollBar.AsNeeded
                        ScrollBar.horizontal.policy: ScrollBar.AlwaysOff

                        Column {
                            id: lansareColumn
                            width: lansareScroll.availableWidth
                            leftPadding: 30
                            rightPadding: 40
                            topPadding: 20
                            bottomPadding: 30
                            spacing: 16

                            ///Top bar
                            Item {
                                width: parent.width - 70
                                height: 32

                                ///Back button
                                Text {
                                    text: "< Inapoi"
                                    color: "#8A6B70"
                                    font.pixelSize: 13
                                    anchors.left: parent.left
                                    anchors.verticalCenter: parent.verticalCenter

                                    MouseArea {
                                        anchors.fill: parent
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: albumeRoot.selectedId = -1
                                    }
                                }

                                ///VIEW MODE
                                Row {
                                    anchors.right: parent.right
                                    anchors.verticalCenter: parent.verticalCenter
                                    spacing: 8

                                    opacity: lansareRoot.editing ? 0 : 1
                                    visible: opacity > 0

                                    Behavior on opacity {
                                        NumberAnimation {
                                            duration: 200
                                            easing.type: Easing.InOutQuad
                                        }
                                    }

                                    ///Edit
                                    Rectangle {
                                        width: 92
                                        height: 32
                                        radius: 6

                                        color: "transparent"
                                        border.color: "#C9B8A8"
                                        border.width: 1

                                        Text {
                                            anchors.centerIn: parent
                                            text: "Editeaza"
                                            color: "#6E5058"
                                            font.pixelSize: 12
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: {
                                                console.log("Edit button pressed on " + (lansareRoot.isAlbum ? "album " : "compilatie ") + lansare.nume + " detail page.")
                                                lansareRoot.enterEdit()
                                            }
                                        }
                                    }

                                    ///Delete
                                    Rectangle {
                                        width: 80
                                        height: 32
                                        radius: 6

                                        color: "transparent"
                                        border.color: "#D9A9A9"
                                        border.width: 1

                                        Text {
                                            anchors.centerIn: parent
                                            text: "Sterge"
                                            color: "#9B2226"
                                            font.pixelSize: 12
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: {
                                                console.log("DELETE button pressed on " + (lansareRoot.isAlbum ? "album " : "compilatie ") + lansare.nume + " detail page.")
                                                confirmOverlay.openWith(
                                                    "Sigur vreti sa stergeti definitiv " + (lansareRoot.isAlbum ? "albumul " : "compilatia ") + lansare.nume + "?\nPiesele raman in catalog. Se vor sterge doar tracklist-ul, artistii, distributia si legaturile cu contractele.",
                                                    "Sterge definitiv",
                                                    function() {
                                                        if(lansareRoot.isAlbum)
                                                            dashboard.albumRepo.deleteAlbum(albumeRoot.selectedId)
                                                        else
                                                            dashboard.albumRepo.deleteCompilatie(albumeRoot.selectedId)
                                                        albumeRoot.reloadFlag++
                                                        albumeRoot.selectedId = -1
                                                    })
                                            }
                                        }
                                    }
                                }

                                ///EDIT MODE
                                Row {
                                    anchors.right: parent.right
                                    anchors.verticalCenter: parent.verticalCenter
                                    spacing: 8

                                    opacity: lansareRoot.editing ? 1 : 0
                                    visible: opacity > 0

                                    Behavior on opacity {
                                        NumberAnimation {
                                            duration: 200
                                            easing.type: Easing.InOutQuad
                                        }
                                    }

                                    ///Save
                                    Rectangle {
                                        width: 92
                                        height: 32
                                        radius: 6
                                        color: lansareRoot.canSave ? "#4E1826" : "#C9B8A8"

                                        Behavior on color {
                                            ColorAnimation {
                                                duration: 150
                                            }
                                        }

                                        Text {
                                            anchors.centerIn: parent
                                            text: "Salveaza"
                                            color: "#ECDAD6"
                                            font.pixelSize: 12
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: lansareRoot.canSave ? Qt.PointingHandCursor : Qt.ArrowCursor
                                            onClicked: lansareRoot.saveEdit()
                                        }
                                    }

                                    ///Cancel
                                    Rectangle {
                                        width: 92
                                        height: 32
                                        radius: 6

                                        color: "transparent"
                                        border.color: "#C9B8A8"
                                        border.width: 1

                                        Text {
                                            anchors.centerIn: parent
                                            text: "Anuleaza"
                                            color: "#6E5058"
                                            font.pixelSize: 12
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: lansareRoot.cancelEdit()
                                        }
                                    }
                                }
                            }


                            ///Header
                            Row {
                                spacing: 14

                                ///Cover
                                Rectangle {
                                    width: 56
                                    height: 56
                                    radius: 12
                                    color: lansareRoot.isAlbum ? "#E3D0D5" : "#DAE0D0"

                                    Text {
                                        anchors.centerIn: parent
                                        text: "♪"
                                        color: lansareRoot.isAlbum ? "#7A2438" : "#3A4A2C"
                                        font.pixelSize: 22
                                    }
                                }

                                Column {
                                    spacing: 3

                                    ///Title + badge
                                    Row {
                                        spacing: 10

                                        ///Title (view / edit cross-fade)
                                        Item {
                                            width: lansareRoot.editing ? 360 : lansareTitle.implicitWidth
                                            height: 38

                                            Behavior on width {
                                                NumberAnimation {
                                                    duration: 200
                                                    easing.type: Easing.InOutQuad
                                                }
                                            }

                                            Text {
                                                id: lansareTitle
                                                anchors.verticalCenter: parent.verticalCenter
                                                text: lansare.nume ? lansare.nume : "(fara nume)"
                                                color: "#2A0D16"
                                                font.pixelSize: 26
                                                font.family: "Georgia"
                                                opacity: lansareRoot.editing ? 0 : 1
                                                visible: opacity > 0

                                                Behavior on opacity {
                                                    NumberAnimation {
                                                        duration: 200
                                                        easing.type: Easing.InOutQuad
                                                    }
                                                }
                                            }

                                            Rectangle {
                                                anchors.fill: parent
                                                radius: 7
                                                color: "#ffffff"
                                                border.color: lansareRoot.editNume.trim() === "" ? "#9B2226" : "#A04A5E"
                                                border.width: 1.5

                                                opacity: lansareRoot.editing ? 1 : 0
                                                visible: opacity > 0

                                                Behavior on opacity {
                                                    NumberAnimation {
                                                        duration: 200
                                                        easing.type: Easing.InOutQuad
                                                    }
                                                }

                                                Behavior on border.color {
                                                    ColorAnimation {
                                                        duration: 150
                                                    }
                                                }

                                                TextField {
                                                    anchors.fill: parent
                                                    anchors.margins: 3
                                                    anchors.leftMargin: 10
                                                    text: lansareRoot.editNume
                                                    font.pixelSize: 22
                                                    font.family: "Georgia"
                                                    color: "#2A0D16"
                                                    background: null
                                                    verticalAlignment: TextInput.AlignVCenter
                                                    enabled: lansareRoot.editing
                                                    onTextChanged: lansareRoot.editNume = text
                                                }
                                            }
                                        }

                                        ///Type Badge
                                        Rectangle {
                                            anchors.verticalCenter: parent.verticalCenter
                                            width: badgeText.width + 18
                                            height: 22
                                            radius: 11
                                            color: lansareRoot.isAlbum ? "#E3D0D5" : "#DAE0D0"

                                            Text {
                                                id: badgeText
                                                anchors.centerIn: parent
                                                text: lansareRoot.isAlbum ? "Album" : "Compilatie"
                                                color: lansareRoot.isAlbum ? "#7A2438" : "#3A4A2C"
                                                font.pixelSize: 11
                                            }
                                        }
                                    }

                                    ///Summary line
                                    Text {
                                        text: {
                                            var bits = []
                                            bits.push("#" + albumeRoot.selectedId)
                                            if(lansare.data_lansare)
                                                bits.push(lansare.data_lansare)
                                            bits.push(tracks.length + (tracks.length === 1 ? " piesa" : " piese"))

                                            var names = []
                                            if(lansareRoot.isAlbum) {
                                                for(var i = 0; i < artists.length; i++)
                                                    names.push(artists[i].nume)
                                            } else {
                                                for(var j = 0; j < tracks.length; j++) { ///Compilation artists come from its songs, each name once
                                                    var parts = tracks[j].artisti ? tracks[j].artisti.split(", ") : []
                                                    for(var k = 0; k < parts.length; k++)
                                                        if(names.indexOf(parts[k]) === -1)
                                                            names.push(parts[k])
                                                }
                                            }
                                            if(names.length > 0)
                                                bits.push(names.join(", "))

                                            return bits.join("  ·  ")
                                        }
                                        color: "#8A6B70"
                                        font.pixelSize: 13
                                        width: lansareColumn.width - 160
                                        wrapMode: Text.WordWrap
                                    }

                                    ///Release date (edit only)
                                    Item {
                                        width: 520
                                        height: lansareRoot.editing ? 58 : 0
                                        opacity: lansareRoot.editing ? 1 : 0
                                        clip: true

                                        Behavior on height {
                                            NumberAnimation {
                                                duration: 200
                                                easing.type: Easing.InOutQuad
                                            }
                                        }

                                        Behavior on opacity {
                                            NumberAnimation {
                                                duration: 200
                                                easing.type: Easing.InOutQuad
                                            }
                                        }

                                        Text {
                                            id: dataLabel
                                            anchors.top: parent.top
                                            anchors.topMargin: 6
                                            text: "DATA LANSARII"
                                            color: "#8A6B70"
                                            font.pixelSize: 10
                                            font.letterSpacing: 0.5
                                        }

                                        Rectangle {
                                            id: dataField
                                            anchors.top: dataLabel.bottom
                                            anchors.topMargin: 6
                                            width: 200
                                            height: 30
                                            radius: 6
                                            color: "#ffffff"
                                            border.color: lansareRoot.dataInvalida ? "#9B2226" : "#A04A5E"
                                            border.width: 1

                                            Behavior on border.color {
                                                ColorAnimation {
                                                    duration: 150
                                                }
                                            }

                                            TextField {
                                                anchors.fill: parent
                                                anchors.leftMargin: 8
                                                text: lansareRoot.editData
                                                placeholderText: "zz.ll.aaaa, ll.aaaa sau aaaa"
                                                placeholderTextColor: "#B8A99A"
                                                font.pixelSize: 12
                                                color: "#2A0D16"
                                                background: null
                                                verticalAlignment: TextInput.AlignVCenter
                                                enabled: lansareRoot.editing
                                                onTextChanged: lansareRoot.editData = text
                                            }
                                        }

                                        ///Format hint
                                        Text {
                                            anchors.left: dataField.right
                                            anchors.leftMargin: 10
                                            anchors.verticalCenter: dataField.verticalCenter
                                            text: "Format acceptat: zz.ll.aaaa, ll.aaaa sau aaaa"
                                            color: "#9B2226"
                                            font.pixelSize: 11
                                            opacity: lansareRoot.dataInvalida ? 1 : 0

                                            Behavior on opacity {
                                                NumberAnimation {
                                                    duration: 150
                                                }
                                            }
                                        }
                                    }
                                }
                            }


                            ///Artists panel (album only)
                            Rectangle {
                                id: artistPanel
                                width: parent.width - 70
                                height: artistColumn.height + 32
                                radius: 10
                                color: "#ffffff"
                                border.color: "#E3D5C8"
                                border.width: 1

                                visible: lansareRoot.isAlbum

                                property bool adding: false
                                property string removingId: ""
                                property string pendingRemoveId: ""
                                property string lastAddedId: ""

                                property var eligible: {
                                    lansareRoot.artistReload
                                    return dashboard.albumRepo && lansareRoot.isAlbum ? dashboard.albumRepo.getAlbumEligibleArtists(albumeRoot.selectedId) : []
                                }

                                function resetAdd() {
                                    artistPicker.currentIndex = -1
                                    adding = false
                                }

                                Timer {
                                    id: artistRemoveTimer
                                    interval: 200 ///just past the row collapse
                                    onTriggered: {
                                        lansareRoot.removeArtist(artistPanel.pendingRemoveId)
                                        artistPanel.removingId = ""
                                    }
                                }

                                Column {
                                    id: artistColumn
                                    anchors.left: parent.left
                                    anchors.top: parent.top
                                    anchors.margins: 16
                                    width: parent.width - 32
                                    spacing: 4

                                    ///Header: title + add button
                                    Item {
                                        width: parent.width
                                        height: 24

                                        Text {
                                            text: "ARTISTI"
                                            color: "#8A6B70"
                                            font.pixelSize: 11
                                            font.letterSpacing: 0.5
                                            anchors.left: parent.left
                                            anchors.verticalCenter: parent.verticalCenter
                                        }

                                        Rectangle {
                                            anchors.right: parent.right
                                            anchors.verticalCenter: parent.verticalCenter
                                            width: addArtistText.width + 24
                                            height: 24
                                            radius: 12
                                            color: "#4E1826"

                                            opacity: artistPanel.adding ? 0 : 1
                                            visible: opacity > 0

                                            Behavior on opacity {
                                                NumberAnimation {
                                                    duration: 200
                                                    easing.type: Easing.InOutQuad
                                                }
                                            }

                                            Text {
                                                id: addArtistText
                                                anchors.centerIn: parent
                                                text: "+ Adauga artist"
                                                color: "#ECDAD6"
                                                font.pixelSize: 11
                                            }

                                            MouseArea {
                                                anchors.fill: parent
                                                cursorShape: Qt.PointingHandCursor
                                                onClicked: artistPanel.adding = true
                                            }
                                        }
                                    }

                                    ///Empty state
                                    Item {
                                        width: parent.width
                                        height: artists.length === 0 && !artistPanel.adding ? 30 : 0
                                        opacity: artists.length === 0 && !artistPanel.adding ? 1 : 0
                                        clip: true

                                        Behavior on height {
                                            NumberAnimation {
                                                duration: 200
                                                easing.type: Easing.InOutQuad
                                            }
                                        }

                                        Behavior on opacity {
                                            NumberAnimation {
                                                duration: 200
                                                easing.type: Easing.InOutQuad
                                            }
                                        }

                                        Text {
                                            anchors.bottom: parent.bottom
                                            text: "Niciun artist pe acest album."
                                            color: "#A8998A"
                                            font.pixelSize: 13
                                        }
                                    }

                                    ///Artist rows
                                    Repeater {
                                        model: artists

                                        Item {
                                            id: artistRow
                                            required property var modelData
                                            required property int index

                                            property bool removing: artistPanel.removingId === String(modelData.id)
                                            property bool appeared: String(modelData.id) !== artistPanel.lastAddedId

                                            width: artistColumn.width
                                            height: removing || !appeared ? 0 : 46
                                            opacity: removing || !appeared ? 0 : 1
                                            clip: true

                                            Behavior on height {
                                                NumberAnimation {
                                                    duration: 180
                                                    easing.type: Easing.InOutQuad
                                                }
                                            }

                                            Behavior on opacity {
                                                NumberAnimation {
                                                    duration: 180
                                                    easing.type: Easing.InOutQuad
                                                }
                                            }

                                            Component.onCompleted: {
                                                if(!appeared) {
                                                    appeared = true
                                                    artistPanel.lastAddedId = ""
                                                }
                                            }

                                            ///Hover highlight
                                            Rectangle {
                                                anchors.fill: parent
                                                radius: 7
                                                color: "#FAF6F0"
                                                opacity: artistHover.containsMouse ? 1 : 0

                                                Behavior on opacity {
                                                    NumberAnimation {
                                                        duration: 120
                                                    }
                                                }
                                            }

                                            MouseArea {
                                                id: artistHover
                                                anchors.fill: parent
                                                hoverEnabled: true
                                                acceptedButtons: Qt.NoButton
                                            }

                                            RowLayout {
                                                anchors.fill: parent
                                                anchors.leftMargin: 8
                                                anchors.rightMargin: 8
                                                spacing: 12

                                                ///Avatar
                                                Rectangle {
                                                    Layout.preferredWidth: 30
                                                    Layout.preferredHeight: 30
                                                    radius: 15
                                                    color: "#E8D3D0"

                                                    Text {
                                                        anchors.centerIn: parent
                                                        text: artistRow.modelData.nume ? artistRow.modelData.nume.charAt(0).toUpperCase() : "?"
                                                        color: "#5A1F2C"
                                                        font.pixelSize: 13
                                                    }
                                                }

                                                Text {
                                                    Layout.fillWidth: true
                                                    text: artistRow.modelData.nume
                                                    color: "#2A0D16"
                                                    font.pixelSize: 14
                                                    elide: Text.ElideRight
                                                }

                                                ///Remove
                                                Text {
                                                    text: "ⓧ"
                                                    color: "#A8998A"
                                                    font.pixelSize: 16

                                                    MouseArea {
                                                        anchors.fill: parent
                                                        cursorShape: Qt.PointingHandCursor
                                                        onClicked: {
                                                            confirmOverlay.openWith(
                                                                "Eliminati pe " + artistRow.modelData.nume + " din artistii albumului " + lansare.nume + "?",
                                                                "Elimina",
                                                                function() {
                                                                    artistPanel.pendingRemoveId = String(artistRow.modelData.id)
                                                                    artistPanel.removingId = String(artistRow.modelData.id)
                                                                    artistRemoveTimer.restart()
                                                                })
                                                        }
                                                    }
                                                }
                                            }

                                            ///Separator Line
                                            Rectangle {
                                                visible: artistRow.index < artists.length - 1
                                                anchors.bottom: parent.bottom
                                                width: parent.width
                                                height: 0.5
                                                color: "#EFE5DA"
                                            }
                                        }
                                    }

                                    ///Add-artist row
                                    Item {
                                        width: artistColumn.width
                                        height: artistPanel.adding ? 44 : 0
                                        opacity: artistPanel.adding ? 1 : 0
                                        clip: true

                                        Behavior on height {
                                            NumberAnimation {
                                                duration: 200
                                                easing.type: Easing.InOutQuad
                                            }
                                        }

                                        Behavior on opacity {
                                            NumberAnimation {
                                                duration: 200
                                                easing.type: Easing.InOutQuad
                                            }
                                        }

                                        Row {
                                            anchors.verticalCenter: parent.verticalCenter
                                            spacing: 10

                                            ///Person picker
                                            ComboBox {
                                                id: artistPicker
                                                width: 240
                                                height: 32
                                                model: artistPanel.eligible
                                                textRole: "nume"
                                                valueRole: "id"
                                                currentIndex: -1
                                                font.pixelSize: 12

                                                background: Rectangle {
                                                    radius: 6
                                                    color: "#ffffff"
                                                    border.color: artistPicker.popup.visible ? "#A04A5E" : "#C9B8A8"
                                                    border.width: 1

                                                    Behavior on border.color {
                                                        ColorAnimation {
                                                            duration: 150
                                                        }
                                                    }
                                                }

                                                contentItem: Text {
                                                    leftPadding: 10
                                                    rightPadding: artistPicker.indicator.width + 4
                                                    text: artistPicker.currentIndex === -1 ? "Alege persoana..." : artistPicker.currentText
                                                    color: artistPicker.currentIndex === -1 ? "#B8A99A" : "#2A0D16"
                                                    font: artistPicker.font
                                                    verticalAlignment: Text.AlignVCenter
                                                    elide: Text.ElideRight
                                                }

                                                indicator: Text {
                                                    x: artistPicker.width - width - 10
                                                    y: artistPicker.topPadding + (artistPicker.availableHeight - height) / 2
                                                    text: "⌄"
                                                    color: "#8A6B70"
                                                    font.pixelSize: 14
                                                }

                                                popup: Popup {
                                                    y: artistPicker.height + 4
                                                    width: artistPicker.width
                                                    implicitHeight: Math.min(contentItem.implicitHeight + 8, 200)
                                                    padding: 4

                                                    background: Rectangle {
                                                        radius: 8
                                                        color: "#ffffff"
                                                        border.color: "#E3D5C8"
                                                        border.width: 1
                                                    }

                                                    enter: Transition {
                                                        NumberAnimation {
                                                            property: "opacity"
                                                            from: 0
                                                            to: 1
                                                            duration: 150
                                                            easing.type: Easing.OutQuad
                                                        }
                                                        NumberAnimation {
                                                            property: "y"
                                                            from: artistPicker.height - 4
                                                            to: artistPicker.height + 4
                                                            duration: 150
                                                            easing.type: Easing.OutQuad
                                                        }
                                                    }

                                                    exit: Transition {
                                                        NumberAnimation {
                                                            property: "opacity"
                                                            from: 1
                                                            to: 0
                                                            duration: 120
                                                        }
                                                    }

                                                    contentItem: ListView {
                                                        clip: true
                                                        implicitHeight: contentHeight
                                                        model: artistPicker.popup.visible ? artistPicker.delegateModel : null
                                                        currentIndex: artistPicker.highlightedIndex
                                                        ScrollBar.vertical: ScrollBar { }
                                                    }
                                                }

                                                delegate: ItemDelegate {
                                                    required property var model
                                                    width: artistPicker.width - 8
                                                    height: 32

                                                    contentItem: Text {
                                                        text: model.nume
                                                        color: "#2A0D16"
                                                        font.pixelSize: 12
                                                        verticalAlignment: Text.AlignVCenter
                                                        elide: Text.ElideRight
                                                    }

                                                    background: Rectangle {
                                                        radius: 5
                                                        color: "#FAF0EE"
                                                        opacity: hovered ? 1 : 0

                                                        Behavior on opacity {
                                                            NumberAnimation {
                                                                duration: 120
                                                            }
                                                        }
                                                    }
                                                }
                                            }

                                            ///Confirm add
                                            Rectangle {
                                                width: 70
                                                height: 32
                                                radius: 6
                                                color: artistPicker.currentIndex === -1 ? "#C9B8A8" : "#4E1826"

                                                Behavior on color {
                                                    ColorAnimation {
                                                        duration: 150
                                                    }
                                                }

                                                Text {
                                                    anchors.centerIn: parent
                                                    text: "Adauga"
                                                    color: "#ECDAD6"
                                                    font.pixelSize: 12
                                                }

                                                MouseArea {
                                                    anchors.fill: parent
                                                    cursorShape: artistPicker.currentIndex === -1 ? Qt.ArrowCursor : Qt.PointingHandCursor
                                                    onClicked: {
                                                        if(artistPicker.currentIndex === -1)
                                                            return
                                                        var partiId = String(artistPicker.currentValue)
                                                        console.log("Add artist " + artistPicker.currentText + " to album " + lansare.nume)
                                                        artistPanel.lastAddedId = partiId
                                                        lansareRoot.addArtist(partiId)
                                                        artistPanel.resetAdd()
                                                    }
                                                }
                                            }

                                            ///Cancel add
                                            Rectangle {
                                                width: 70
                                                height: 32
                                                radius: 6

                                                color: "transparent"
                                                border.color: "#C9B8A8"
                                                border.width: 1

                                                Text {
                                                    anchors.centerIn: parent
                                                    text: "Anuleaza"
                                                    color: "#6E5058"
                                                    font.pixelSize: 12
                                                }

                                                MouseArea {
                                                    anchors.fill: parent
                                                    cursorShape: Qt.PointingHandCursor
                                                    onClicked: artistPanel.resetAdd()
                                                }
                                            }
                                        }
                                    }
                                }
                            }


                            ///Tracklist panel
                            Rectangle {
                                id: trackPanel
                                width: parent.width - 70
                                height: trackColumn.height + 32
                                radius: 10
                                color: "#ffffff"
                                border.color: "#E3D5C8"
                                border.width: 1

                                property bool adding: false
                                property string removingId: ""
                                property string pendingRemoveId: ""
                                property string lastAddedId: ""

                                property var eligible: {
                                    lansareRoot.trackReload
                                    if(!dashboard.albumRepo)
                                        return []
                                    return lansareRoot.isAlbum ? dashboard.albumRepo.getAlbumEligibleTracks(albumeRoot.selectedId) : dashboard.albumRepo.getCompilatieEligibleTracks(albumeRoot.selectedId)
                                }

                                function resetAdd() {
                                    trackPicker.currentIndex = -1
                                    adding = false
                                }

                                Timer {
                                    id: trackRemoveTimer
                                    interval: 200 ///just past the row collapse
                                    onTriggered: {
                                        lansareRoot.removeTrack(trackPanel.pendingRemoveId)
                                        trackPanel.removingId = ""
                                    }
                                }

                                Column {
                                    id: trackColumn
                                    anchors.left: parent.left
                                    anchors.top: parent.top
                                    anchors.margins: 16
                                    width: parent.width - 32
                                    spacing: 4

                                    ///Header: title + add button
                                    Item {
                                        width: parent.width
                                        height: 24

                                        Text {
                                            text: "PIESE"
                                            color: "#8A6B70"
                                            font.pixelSize: 11
                                            font.letterSpacing: 0.5
                                            anchors.left: parent.left
                                            anchors.verticalCenter: parent.verticalCenter
                                        }

                                        Rectangle {
                                            anchors.right: parent.right
                                            anchors.verticalCenter: parent.verticalCenter
                                            width: addTrackText.width + 24
                                            height: 24
                                            radius: 12
                                            color: "#4E1826"

                                            opacity: trackPanel.adding ? 0 : 1
                                            visible: opacity > 0

                                            Behavior on opacity {
                                                NumberAnimation {
                                                    duration: 200
                                                    easing.type: Easing.InOutQuad
                                                }
                                            }

                                            Text {
                                                id: addTrackText
                                                anchors.centerIn: parent
                                                text: "+ Adauga piesa"
                                                color: "#ECDAD6"
                                                font.pixelSize: 11
                                            }

                                            MouseArea {
                                                anchors.fill: parent
                                                cursorShape: Qt.PointingHandCursor
                                                onClicked: trackPanel.adding = true
                                            }
                                        }
                                    }

                                    ///Empty state
                                    Item {
                                        width: parent.width
                                        height: tracks.length === 0 && !trackPanel.adding ? 30 : 0
                                        opacity: tracks.length === 0 && !trackPanel.adding ? 1 : 0
                                        clip: true

                                        Behavior on height {
                                            NumberAnimation {
                                                duration: 200
                                                easing.type: Easing.InOutQuad
                                            }
                                        }

                                        Behavior on opacity {
                                            NumberAnimation {
                                                duration: 200
                                                easing.type: Easing.InOutQuad
                                            }
                                        }

                                        Text {
                                            anchors.bottom: parent.bottom
                                            text: lansareRoot.isAlbum ? "Nicio piesa pe acest album." : "Nicio piesa pe aceasta compilatie."
                                            color: "#A8998A"
                                            font.pixelSize: 13
                                        }
                                    }

                                    ///Track rows
                                    Repeater {
                                        model: tracks

                                        Item {
                                            id: trackRow
                                            required property var modelData
                                            required property int index

                                            property bool removing: trackPanel.removingId === String(modelData.id)
                                            property bool appeared: String(modelData.id) !== trackPanel.lastAddedId

                                            width: trackColumn.width
                                            height: removing || !appeared ? 0 : 46
                                            opacity: removing || !appeared ? 0 : 1
                                            clip: true

                                            Behavior on height {
                                                NumberAnimation {
                                                    duration: 180
                                                    easing.type: Easing.InOutQuad
                                                }
                                            }

                                            Behavior on opacity {
                                                NumberAnimation {
                                                    duration: 180
                                                    easing.type: Easing.InOutQuad
                                                }
                                            }

                                            Component.onCompleted: {
                                                if(!appeared) {
                                                    appeared = true
                                                    trackPanel.lastAddedId = ""
                                                }
                                            }

                                            ///Hover highlight
                                            Rectangle {
                                                anchors.fill: parent
                                                radius: 7
                                                color: "#FAF6F0"
                                                opacity: trackHover.containsMouse ? 1 : 0

                                                Behavior on opacity {
                                                    NumberAnimation {
                                                        duration: 120
                                                    }
                                                }
                                            }

                                            MouseArea {
                                                id: trackHover
                                                anchors.fill: parent
                                                hoverEnabled: true
                                                acceptedButtons: Qt.NoButton
                                            }

                                            RowLayout {
                                                anchors.fill: parent
                                                anchors.leftMargin: 8
                                                anchors.rightMargin: 8
                                                spacing: 12

                                                ///Track number
                                                Text {
                                                    Layout.preferredWidth: 18
                                                    text: trackRow.index + 1
                                                    color: "#B8A99A"
                                                    font.pixelSize: 12
                                                    horizontalAlignment: Text.AlignRight
                                                }

                                                ///Avatar
                                                Rectangle {
                                                    Layout.preferredWidth: 30
                                                    Layout.preferredHeight: 30
                                                    radius: 15
                                                    color: "#E8D3D0"

                                                    Text {
                                                        anchors.centerIn: parent
                                                        text: trackRow.modelData.titlu ? trackRow.modelData.titlu.charAt(0).toUpperCase() : "?"
                                                        color: "#5A1F2C"
                                                        font.pixelSize: 13
                                                    }
                                                }

                                                ///Title + artists
                                                Column {
                                                    Layout.fillWidth: true
                                                    spacing: 1

                                                    Text {
                                                        width: parent.width
                                                        text: trackRow.modelData.titlu
                                                        color: "#2A0D16"
                                                        font.pixelSize: 14
                                                        elide: Text.ElideRight
                                                    }

                                                    Text {
                                                        width: parent.width
                                                        visible: !!trackRow.modelData.artisti
                                                        text: trackRow.modelData.artisti ? trackRow.modelData.artisti : ""
                                                        color: "#8A6B70"
                                                        font.pixelSize: 11
                                                        elide: Text.ElideRight
                                                    }
                                                }

                                                ///Duration
                                                Text {
                                                    text: trackRow.modelData.durata ? trackRow.modelData.durata : ""
                                                    color: "#8A6B70"
                                                    font.pixelSize: 12
                                                }

                                                ///Remove
                                                Text {
                                                    Layout.leftMargin: 8
                                                    text: "ⓧ"
                                                    color: "#A8998A"
                                                    font.pixelSize: 16

                                                    MouseArea {
                                                        anchors.fill: parent
                                                        cursorShape: Qt.PointingHandCursor
                                                        onClicked: {
                                                            confirmOverlay.openWith(
                                                                "Eliminati piesa " + trackRow.modelData.titlu + " din " + (lansareRoot.isAlbum ? "albumul " : "compilatia ") + lansare.nume + "?\nPiesa ramane in catalog.",
                                                                "Elimina",
                                                                function() {
                                                                    trackPanel.pendingRemoveId = String(trackRow.modelData.id)
                                                                    trackPanel.removingId = String(trackRow.modelData.id)
                                                                    trackRemoveTimer.restart()
                                                                })
                                                        }
                                                    }
                                                }
                                            }

                                            ///Separator Line
                                            Rectangle {
                                                visible: trackRow.index < tracks.length - 1
                                                anchors.bottom: parent.bottom
                                                width: parent.width
                                                height: 0.5
                                                color: "#EFE5DA"
                                            }
                                        }
                                    }

                                    ///Add-track row
                                    Item {
                                        width: trackColumn.width
                                        height: trackPanel.adding ? 44 : 0
                                        opacity: trackPanel.adding ? 1 : 0
                                        clip: true

                                        Behavior on height {
                                            NumberAnimation {
                                                duration: 200
                                                easing.type: Easing.InOutQuad
                                            }
                                        }

                                        Behavior on opacity {
                                            NumberAnimation {
                                                duration: 200
                                                easing.type: Easing.InOutQuad
                                            }
                                        }

                                        Row {
                                            anchors.verticalCenter: parent.verticalCenter
                                            spacing: 10

                                            ///Track picker
                                            ComboBox {
                                                id: trackPicker
                                                width: 280
                                                height: 32
                                                model: trackPanel.eligible
                                                textRole: "titlu"
                                                valueRole: "id"
                                                currentIndex: -1
                                                font.pixelSize: 12

                                                background: Rectangle {
                                                    radius: 6
                                                    color: "#ffffff"
                                                    border.color: trackPicker.popup.visible ? "#A04A5E" : "#C9B8A8"
                                                    border.width: 1

                                                    Behavior on border.color {
                                                        ColorAnimation {
                                                            duration: 150
                                                        }
                                                    }
                                                }

                                                contentItem: Text {
                                                    leftPadding: 10
                                                    rightPadding: trackPicker.indicator.width + 4
                                                    text: trackPicker.currentIndex === -1 ? "Alege piesa..." : trackPicker.currentText
                                                    color: trackPicker.currentIndex === -1 ? "#B8A99A" : "#2A0D16"
                                                    font: trackPicker.font
                                                    verticalAlignment: Text.AlignVCenter
                                                    elide: Text.ElideRight
                                                }

                                                indicator: Text {
                                                    x: trackPicker.width - width - 10
                                                    y: trackPicker.topPadding + (trackPicker.availableHeight - height) / 2
                                                    text: "⌄"
                                                    color: "#8A6B70"
                                                    font.pixelSize: 14
                                                }

                                                popup: Popup {
                                                    y: trackPicker.height + 4
                                                    width: trackPicker.width
                                                    implicitHeight: Math.min(contentItem.implicitHeight + 8, 240)
                                                    padding: 4

                                                    background: Rectangle {
                                                        radius: 8
                                                        color: "#ffffff"
                                                        border.color: "#E3D5C8"
                                                        border.width: 1
                                                    }

                                                    enter: Transition {
                                                        NumberAnimation {
                                                            property: "opacity"
                                                            from: 0
                                                            to: 1
                                                            duration: 150
                                                            easing.type: Easing.OutQuad
                                                        }
                                                        NumberAnimation {
                                                            property: "y"
                                                            from: trackPicker.height - 4
                                                            to: trackPicker.height + 4
                                                            duration: 150
                                                            easing.type: Easing.OutQuad
                                                        }
                                                    }

                                                    exit: Transition {
                                                        NumberAnimation {
                                                            property: "opacity"
                                                            from: 1
                                                            to: 0
                                                            duration: 120
                                                        }
                                                    }

                                                    contentItem: ListView {
                                                        clip: true
                                                        implicitHeight: contentHeight
                                                        model: trackPicker.popup.visible ? trackPicker.delegateModel : null
                                                        currentIndex: trackPicker.highlightedIndex
                                                        ScrollBar.vertical: ScrollBar { }
                                                    }
                                                }

                                                delegate: ItemDelegate {
                                                    required property var model
                                                    width: trackPicker.width - 8
                                                    height: 32

                                                    contentItem: Text {
                                                        text: model.titlu
                                                        color: "#2A0D16"
                                                        font.pixelSize: 12
                                                        verticalAlignment: Text.AlignVCenter
                                                        elide: Text.ElideRight
                                                    }

                                                    background: Rectangle {
                                                        radius: 5
                                                        color: "#FAF0EE"
                                                        opacity: hovered ? 1 : 0

                                                        Behavior on opacity {
                                                            NumberAnimation {
                                                                duration: 120
                                                            }
                                                        }
                                                    }
                                                }
                                            }

                                            ///Confirm add
                                            Rectangle {
                                                width: 70
                                                height: 32
                                                radius: 6
                                                color: trackPicker.currentIndex === -1 ? "#C9B8A8" : "#4E1826"

                                                Behavior on color {
                                                    ColorAnimation {
                                                        duration: 150
                                                    }
                                                }

                                                Text {
                                                    anchors.centerIn: parent
                                                    text: "Adauga"
                                                    color: "#ECDAD6"
                                                    font.pixelSize: 12
                                                }

                                                MouseArea {
                                                    anchors.fill: parent
                                                    cursorShape: trackPicker.currentIndex === -1 ? Qt.ArrowCursor : Qt.PointingHandCursor
                                                    onClicked: {
                                                        if(trackPicker.currentIndex === -1)
                                                            return
                                                        var piesaId = String(trackPicker.currentValue)
                                                        console.log("Add piesa " + trackPicker.currentText + " to " + (lansareRoot.isAlbum ? "album " : "compilatie ") + lansare.nume)
                                                        trackPanel.lastAddedId = piesaId
                                                        lansareRoot.addTrack(piesaId)
                                                        trackPanel.resetAdd()
                                                    }
                                                }
                                            }

                                            ///Cancel add
                                            Rectangle {
                                                width: 70
                                                height: 32
                                                radius: 6

                                                color: "transparent"
                                                border.color: "#C9B8A8"
                                                border.width: 1

                                                Text {
                                                    anchors.centerIn: parent
                                                    text: "Anuleaza"
                                                    color: "#6E5058"
                                                    font.pixelSize: 12
                                                }

                                                MouseArea {
                                                    anchors.fill: parent
                                                    cursorShape: Qt.PointingHandCursor
                                                    onClicked: trackPanel.resetAdd()
                                                }
                                            }
                                        }
                                    }
                                }
                            }


                            ///Distribution panel
                            Rectangle {
                                id: distPanel
                                width: parent.width - 70
                                height: distColumn.height + 32
                                radius: 10
                                color: "#ffffff"
                                border.color: "#E3D5C8"
                                border.width: 1

                                property string editingPlatformId: ""
                                property string editStatus: "none"
                                property string editLink: ""

                                property string pendingPlatId: ""
                                property string pendingStatus: ""
                                property string pendingLink: ""

                                Timer {
                                    id: distSaveTimer
                                    interval: 200 ///just past the 180ms collapse
                                    onTriggered: lansareRoot.setDistribution(distPanel.pendingPlatId, distPanel.pendingStatus, distPanel.pendingLink)
                                }

                                function platIcon(nume) {
                                    return "icons/platforms/" + nume.toLowerCase().replace(/ /g, "") + ".svg"
                                }

                                function platColor(nume) {
                                    if(nume === "Spotify") return "#1DB954"
                                    if(nume === "Apple Music") return "#FA243C"
                                    if(nume === "YouTube") return "#FF0000"
                                    if(nume === "Deezer") return "#A238FF"
                                    if(nume === "Amazon Music") return "#00A8E1"
                                    return "#8A6B70"
                                }

                                function startEdit(platformaId, status, link) {
                                    editStatus = status ? status : "none"
                                    editLink = link ? link : ""
                                    editingPlatformId = String(platformaId)
                                }

                                Column {
                                    id: distColumn
                                    anchors.left: parent.left
                                    anchors.top: parent.top
                                    anchors.margins: 16
                                    width: parent.width - 32
                                    spacing: 4

                                    Text {
                                        text: lansareRoot.isAlbum ? "DISTRIBUTIE (LA NIVEL DE ALBUM)" : "DISTRIBUTIE (LA NIVEL DE COMPILATIE)"
                                        color: "#8A6B70"
                                        font.pixelSize: 11
                                        font.letterSpacing: 0.5
                                        bottomPadding: 8
                                    }

                                    Repeater {
                                        model: distribution

                                        Item {
                                            id: distRow
                                            required property var modelData
                                            required property int index

                                            property bool editingThis: distPanel.editingPlatformId === String(modelData.platforma_id)

                                            width: distColumn.width
                                            height: editingThis ? 84 : 48
                                            clip: true

                                            Behavior on height {
                                                NumberAnimation {
                                                    duration: 180
                                                    easing.type: Easing.InOutQuad
                                                }
                                            }

                                            ///Hover highlight
                                            Rectangle {
                                                anchors.fill: parent
                                                radius: 7
                                                color: "#FAF6F0"
                                                opacity: distHover.containsMouse && !distRow.editingThis ? 1 : 0

                                                Behavior on opacity {
                                                    NumberAnimation {
                                                        duration: 120
                                                    }
                                                }
                                            }

                                            MouseArea {
                                                id: distHover
                                                anchors.fill: parent
                                                hoverEnabled: true
                                                acceptedButtons: Qt.NoButton
                                            }

                                            ///Top line: icon, name, status, link, edit
                                            Item {
                                                width: parent.width
                                                height: 48

                                                Item {
                                                    id: platDot
                                                    width: 22
                                                    height: 22
                                                    anchors.left: parent.left
                                                    anchors.leftMargin: 8
                                                    anchors.verticalCenter: parent.verticalCenter

                                                    Image {
                                                        id: platImage
                                                        anchors.fill: parent
                                                        source: distPanel.platIcon(distRow.modelData.nume)
                                                        fillMode: Image.PreserveAspectFit
                                                        sourceSize.width: 22
                                                        sourceSize.height: 22
                                                        visible: false
                                                    }

                                                    MultiEffect {
                                                        anchors.fill: platImage
                                                        source: platImage
                                                        brightness: 1.0 ///without it colorization can't tint the black svg
                                                        colorization: 1.0
                                                        colorizationColor: distRow.modelData.status === "none" ? "#C9B8A8" : distPanel.platColor(distRow.modelData.nume)
                                                        opacity: distRow.modelData.status === "public" ? 1 : (distRow.modelData.status === "private" ? 0.6 : 0.4)
                                                        visible: platImage.status === Image.Ready

                                                        Behavior on opacity {
                                                            NumberAnimation {
                                                                duration: 150
                                                            }
                                                        }
                                                    }

                                                    Rectangle {
                                                        anchors.centerIn: parent
                                                        width: 16
                                                        height: 16
                                                        radius: 8
                                                        color: "#C9B8A8"
                                                        visible: platImage.status === Image.Error || platImage.status === Image.Null
                                                    }
                                                }

                                                Text {
                                                    id: platLabel
                                                    anchors.left: platDot.right
                                                    anchors.leftMargin: 12
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    width: 150
                                                    text: distRow.modelData.nume
                                                    color: "#2A0D16"
                                                    font.pixelSize: 14
                                                    elide: Text.ElideRight
                                                }

                                                ///Status
                                                Text {
                                                    anchors.left: platLabel.right
                                                    anchors.leftMargin: 10
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    text: {
                                                        if(distRow.modelData.status === "public") return "Public"
                                                        if(distRow.modelData.status === "private") return "Privat"
                                                        return "Nedistribuit"
                                                    }
                                                    color: {
                                                        if(distRow.modelData.status === "public") return "#2D6A4F"
                                                        if(distRow.modelData.status === "private") return "#9B6A2A"
                                                        return "#A8998A"
                                                    }
                                                    font.pixelSize: 12
                                                    font.italic: distRow.modelData.status === "none"

                                                    Behavior on color {
                                                        ColorAnimation {
                                                            duration: 150
                                                        }
                                                    }
                                                }

                                                ///Link
                                                Text {
                                                    anchors.right: distEditBtn.left
                                                    anchors.rightMargin: 16
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    width: 220
                                                    text: distRow.modelData.link ? distRow.modelData.link : ""
                                                    color: "#A04A5E"
                                                    font.pixelSize: 11
                                                    elide: Text.ElideRight
                                                    horizontalAlignment: Text.AlignRight
                                                    visible: !!distRow.modelData.link

                                                    MouseArea {
                                                        anchors.fill: parent
                                                        cursorShape: Qt.PointingHandCursor
                                                        onClicked: Qt.openUrlExternally(distRow.modelData.link)
                                                    }
                                                }

                                                ///Edit button
                                                Text {
                                                    id: distEditBtn
                                                    anchors.right: parent.right
                                                    anchors.rightMargin: 8
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    text: "✎"
                                                    color: "#A8998A"
                                                    font.pixelSize: 15

                                                    opacity: distRow.editingThis ? 0 : 1
                                                    visible: opacity > 0

                                                    Behavior on opacity {
                                                        NumberAnimation {
                                                            duration: 150
                                                        }
                                                    }

                                                    MouseArea {
                                                        anchors.fill: parent
                                                        cursorShape: Qt.PointingHandCursor
                                                        onClicked: distPanel.startEdit(distRow.modelData.platforma_id, distRow.modelData.status, distRow.modelData.link)
                                                    }
                                                }
                                            }

                                            ///EDIT MODE
                                            Row {
                                                anchors.left: parent.left
                                                anchors.top: parent.top
                                                anchors.topMargin: 48
                                                spacing: 10

                                                opacity: distRow.editingThis ? 1 : 0
                                                visible: opacity > 0

                                                Behavior on opacity {
                                                    NumberAnimation {
                                                        duration: 180
                                                        easing.type: Easing.InOutQuad
                                                    }
                                                }

                                                ///Status segment
                                                Rectangle {
                                                    width: distStatusSeg.width + 6
                                                    height: 30
                                                    radius: 7
                                                    color: "#E8DDD0"
                                                    anchors.verticalCenter: parent.verticalCenter

                                                    Row {
                                                        id: distStatusSeg
                                                        anchors.centerIn: parent
                                                        spacing: 2

                                                        Repeater {
                                                            model: [
                                                                {label: "Public", value: "public"},
                                                                {label: "Privat", value: "private"},
                                                                {label: "Nedistribuit", value: "none"}
                                                            ]

                                                            Rectangle {
                                                                required property var modelData
                                                                width: distSegText.width + 18
                                                                height: 24
                                                                radius: 6
                                                                color: distPanel.editStatus === modelData.value ? "#2A0D16" : "transparent"

                                                                Behavior on color {
                                                                    ColorAnimation {
                                                                        duration: 150
                                                                    }
                                                                }

                                                                Text {
                                                                    id: distSegText
                                                                    anchors.centerIn: parent
                                                                    text: modelData.label
                                                                    color: distPanel.editStatus === modelData.value ? "#F2E4E0" : "#6E5058"
                                                                    font.pixelSize: 11

                                                                    Behavior on color {
                                                                        ColorAnimation {
                                                                            duration: 150
                                                                        }
                                                                    }
                                                                }

                                                                MouseArea {
                                                                    anchors.fill: parent
                                                                    cursorShape: Qt.PointingHandCursor
                                                                    onClicked: distPanel.editStatus = modelData.value
                                                                }
                                                            }
                                                        }
                                                    }
                                                }

                                                ///Link field
                                                Rectangle {
                                                    width: 220
                                                    height: 30
                                                    radius: 6
                                                    color: "#ffffff"
                                                    border.color: "#A04A5E"
                                                    border.width: 1
                                                    anchors.verticalCenter: parent.verticalCenter

                                                    TextField {
                                                        anchors.fill: parent
                                                        anchors.leftMargin: 8
                                                        text: distPanel.editLink
                                                        placeholderText: "Link..."
                                                        placeholderTextColor: "#B8A99A"
                                                        font.pixelSize: 11
                                                        color: "#2A0D16"
                                                        background: null
                                                        verticalAlignment: TextInput.AlignVCenter
                                                        enabled: distRow.editingThis
                                                        onTextChanged: distPanel.editLink = text
                                                    }
                                                }

                                                ///Save
                                                Rectangle {
                                                    width: 64
                                                    height: 30
                                                    radius: 6
                                                    color: "#4E1826"
                                                    anchors.verticalCenter: parent.verticalCenter

                                                    Text {
                                                        anchors.centerIn: parent
                                                        text: "Salveaza"
                                                        color: "#ECDAD6"
                                                        font.pixelSize: 11
                                                    }

                                                    MouseArea {
                                                        anchors.fill: parent
                                                        cursorShape: Qt.PointingHandCursor
                                                        onClicked: {
                                                            distPanel.pendingPlatId = String(distRow.modelData.platforma_id)
                                                            distPanel.pendingStatus = distPanel.editStatus
                                                            distPanel.pendingLink = distPanel.editLink
                                                            distPanel.editingPlatformId = ""
                                                            distSaveTimer.restart()
                                                        }
                                                    }
                                                }

                                                ///Cancel
                                                Rectangle {
                                                    width: 64
                                                    height: 30
                                                    radius: 6
                                                    color: "transparent"
                                                    border.color: "#C9B8A8"
                                                    border.width: 1
                                                    anchors.verticalCenter: parent.verticalCenter

                                                    Text {
                                                        anchors.centerIn: parent
                                                        text: "Anuleaza"
                                                        color: "#6E5058"
                                                        font.pixelSize: 11
                                                    }

                                                    MouseArea {
                                                        anchors.fill: parent
                                                        cursorShape: Qt.PointingHandCursor
                                                        onClicked: distPanel.editingPlatformId = ""
                                                    }
                                                }
                                            }

                                            ///Separator Line
                                            Rectangle {
                                                anchors.bottom: parent.bottom
                                                width: parent.width
                                                height: 0.5
                                                color: "#EFE5DA"
                                                visible: distRow.index < distribution.length - 1
                                                opacity: distRow.editingThis ? 0 : 1

                                                Behavior on opacity {
                                                    NumberAnimation {
                                                        duration: 150
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }


                            ///Contracts + Observatii (two columns)
                            Row {
                                width: parent.width - 70
                                spacing: 14

                                ///Contracts
                                Rectangle {
                                    width: (parent.width - 14) / 2
                                    height: lansareContractCol.height + 32
                                    radius: 10
                                    color: "#ffffff"
                                    border.color: "#E3D5C8"
                                    border.width: 1

                                    Column {
                                        id: lansareContractCol
                                        anchors.left: parent.left
                                        anchors.top: parent.top
                                        anchors.margins: 16
                                        width: parent.width - 32
                                        spacing: 4

                                        Text {text: "CONTRACTE"; color: "#8A6B70"; font.pixelSize: 11; font.letterSpacing: 0.5; bottomPadding: 8}

                                        Text {
                                            visible: contracts.length === 0
                                            text: "Niciun contract."
                                            color: "#A8998A"
                                            font.pixelSize: 13
                                        }

                                        Repeater {
                                            model: contracts

                                            Item {
                                                id: contractRow
                                                required property var modelData
                                                required property int index

                                                width: lansareContractCol.width
                                                height: 40

                                                ///Hover highlight
                                                Rectangle {
                                                    anchors.fill: parent
                                                    radius: 6
                                                    color: "#FAF6F0"
                                                    opacity: contractHover.containsMouse ? 1 : 0

                                                    Behavior on opacity {
                                                        NumberAnimation {
                                                            duration: 120
                                                        }
                                                    }
                                                }

                                                MouseArea {
                                                    id: contractHover
                                                    anchors.fill: parent
                                                    hoverEnabled: true
                                                    cursorShape: Qt.PointingHandCursor
                                                    onClicked: console.log("Open contract:", contractRow.modelData.id, contractRow.modelData.numar)
                                                }

                                                Text {
                                                    anchors.left: parent.left
                                                    anchors.leftMargin: 8
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    width: parent.width - 120
                                                    text: contractRow.modelData.numar
                                                    color: "#2A0D16"
                                                    font.pixelSize: 13
                                                    elide: Text.ElideRight
                                                }

                                                Text {
                                                    anchors.right: parent.right
                                                    anchors.rightMargin: 8
                                                    anchors.verticalCenter: parent.verticalCenter
                                                    text: contractRow.modelData.valoare
                                                        ? (Number(contractRow.modelData.valoare).toLocaleString(Qt.locale("ro_RO"), 'f', 0) + " " + contractRow.modelData.moneda)
                                                        : (contractRow.modelData.referinta_factura ? "Factura" : "-")
                                                    color: contractRow.modelData.valoare ? "#2D6A4F" : "#8A6B70"
                                                    font.pixelSize: 12
                                                }

                                                ///Separator Line
                                                Rectangle {
                                                    visible: contractRow.index < contracts.length - 1
                                                    anchors.bottom: parent.bottom
                                                    width: parent.width
                                                    height: 0.5
                                                    color: "#EFE5DA"
                                                }
                                            }
                                        }
                                    }
                                }

                                ///Observatii
                                Rectangle {
                                    width: (parent.width - 14) / 2
                                    height: lansareObsContent.height + 28
                                    radius: 10
                                    color: "#ffffff"
                                    border.color: "#E3D5C8"
                                    border.width: 1

                                    Behavior on height {
                                        NumberAnimation {
                                            duration: 200
                                            easing.type: Easing.InOutQuad
                                        }
                                    }

                                    Item {
                                        id: lansareObsContent
                                        anchors.left: parent.left
                                        anchors.right: parent.right
                                        anchors.top: parent.top
                                        anchors.margins: 14

                                        height: (lansareRoot.editing ? lansareObsEdit.height : lansareObsText.height) + 20

                                        Text {
                                            id: lansareObsLabel
                                            text: "OBSERVATII"
                                            color: "#8A6B70"
                                            font.pixelSize: 11
                                            font.letterSpacing: 0.5
                                        }

                                        ///VIEW MODE
                                        Text {
                                            id: lansareObsText
                                            anchors.top: lansareObsLabel.bottom
                                            anchors.topMargin: 10
                                            width: parent.width
                                            text: lansare.observatii ? lansare.observatii : "Nicio observatie."
                                            color: lansare.observatii ? "#6E5058" : "#A8998A"
                                            font.pixelSize: 13
                                            font.italic: !lansare.observatii
                                            wrapMode: Text.WordWrap

                                            opacity: lansareRoot.editing ? 0 : 1
                                            visible: opacity > 0

                                            Behavior on opacity {
                                                NumberAnimation {
                                                    duration: 200
                                                    easing.type: Easing.InOutQuad
                                                }
                                            }
                                        }

                                        ///EDIT MODE
                                        Rectangle {
                                            id: lansareObsEdit
                                            anchors.top: lansareObsLabel.bottom
                                            anchors.topMargin: 10
                                            width: parent.width
                                            height: 80
                                            radius: 7
                                            color: "#ffffff"
                                            border.color: "#A04A5E"
                                            border.width: 1

                                            opacity: lansareRoot.editing ? 1 : 0
                                            visible: opacity > 0

                                            Behavior on opacity {
                                                NumberAnimation {
                                                    duration: 200
                                                    easing.type: Easing.InOutQuad
                                                }
                                            }

                                            TextArea {
                                                anchors.fill: parent
                                                anchors.margins: 6
                                                text: lansareRoot.editObservatii
                                                font.pixelSize: 13
                                                color: "#2A0D16"
                                                wrapMode: TextArea.Wrap
                                                background: null
                                                enabled: lansareRoot.editing
                                                onTextChanged: lansareRoot.editObservatii = text
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }


    ///Distributie page
    Component {
        id: distributiePage

        Rectangle {
            id: distributieRoot
            color: "#F2EBE2"

            readonly property int colAvatar: 30
            readonly property int colTitlu: Math.max(140, Math.min(260, (width - 300) * 0.3)) ///shrinking with the window so the columns never overlap
            readonly property int colStatus: 110
            readonly property int colLink: Math.max(110, Math.min(220, (width - 300) * 0.22))
            readonly property int colEdit: 24
            readonly property int colGap: 12

            property int reloadFlag: 0
            property bool quietReload: false

            property var platforme: dashboard.pieseRepo ? dashboard.pieseRepo.getPlatformeFiltru() : []
            property string platformaId: platforme.length > 0 ? String(platforme[0].id) : ""
            property string tipFilter: "piese"
            property string statusFilter: "toate"
            property string searchText: ""

            property var items: {
                reloadFlag
                return dashboard.distributieRepo && platformaId !== "" ? dashboard.distributieRepo.listDistributie(platformaId, tipFilter, statusFilter, searchText) : []
            }
            property var counts: {
                reloadFlag
                return dashboard.distributieRepo && platformaId !== "" ? dashboard.distributieRepo.getDistributieCounts(platformaId, tipFilter) : []
            }

            property string editingId: ""
            property string editStatus: "none"
            property string editLink: ""

            property string leavingId: ""
            property string pendingId: ""
            property string pendingStatus: ""
            property string pendingLink: ""


            onPlatformaIdChanged: editingId = ""
            onTipFilterChanged: editingId = ""
            onStatusFilterChanged: editingId = ""

            onItemsChanged: {
                if(quietReload) {
                    quietReload = false
                    return
                }
                listFade.restart()
            }

            Timer {
                id: saveTimer
                interval: 200
                onTriggered: distributieRoot.saveDistribution()
            }

            function platIcon(nume) {
                return "icons/platforms/" + nume.toLowerCase().replace(/ /g, "") + ".svg"
            }

            function platColor(nume) {
                if(nume === "Spotify") return "#1DB954"
                if(nume === "Apple Music") return "#FA243C"
                if(nume === "YouTube") return "#FF0000"
                if(nume === "Deezer") return "#A238FF"
                if(nume === "Amazon Music") return "#00A8E1"
                return "#8A6B70"
            }

            function startEdit(id, status, link) {
                editStatus = status ? status : "none"
                editLink = link ? link : ""
                editingId = String(id)
            }

            function matchesFilter(status) { ///Checking if the row still belongs in the list after its status changed
                if(statusFilter === "toate")
                    return true
                if(statusFilter === "live")
                    return status === "public"
                if(statusFilter === "privat")
                    return status === "private"
                return status === "none"
            }

            function commitEdit(id) {
                pendingId = String(id)
                pendingStatus = editStatus
                pendingLink = editLink
                editingId = ""
                if(!matchesFilter(editStatus))
                    leavingId = String(id)
                saveTimer.restart()
            }

            function saveDistribution() {
                var id = Number(pendingId)
                var platId = Number(platformaId)

                if(tipFilter === "piese")
                    dashboard.pieseRepo.setDistribution(id, platId, pendingStatus, pendingLink)
                else if(tipFilter === "albume")
                    dashboard.albumRepo.setAlbumDistribution(id, platId, pendingStatus, pendingLink)
                else
                    dashboard.albumRepo.setCompilatieDistribution(id, platId, pendingStatus, pendingLink)

                console.log("Distribution saved on Distributie page for " + tipFilter + " #" + pendingId + ": " + pendingStatus)

                quietReload = true
                reloadFlag++
                leavingId = ""
            }


            Column {
                anchors.fill: parent
                anchors.margins: 30
                spacing: 18

                ///Title
                Item {
                    width: parent.width
                    height: 36

                    Text {
                        text: "Distributie"
                        color: "#2A0D16"
                        font.pixelSize: 24
                        font.family: "Georgia"
                        anchors.left: parent.left
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }

                ///Platform tabs
                Row {
                    width: parent.width
                    height: 44
                    spacing: 10

                    Repeater {
                        model: distributieRoot.platforme

                        Rectangle {
                            id: platTab
                            required property var modelData

                            property bool active: distributieRoot.platformaId === String(modelData.id)

                            width: tabContent.width + 28
                            height: 44

                            radius: 9
                            color: active ? "#FFFFFF" : (tabHover.containsMouse ? "#FAF6F0" : "transparent")
                            border.color: active ? "#A04A5E" : "#E3D5C8"
                            border.width: 1

                            Behavior on color {
                                ColorAnimation {
                                    duration: 150
                                    easing.type: Easing.InOutQuad
                                }
                            }

                            Behavior on border.color {
                                ColorAnimation {
                                    duration: 150
                                    easing.type: Easing.InOutQuad
                                }
                            }

                            Row {
                                id: tabContent
                                anchors.centerIn: parent
                                spacing: 9

                                ///Platform icon
                                Item {
                                    width: 22
                                    height: 22
                                    anchors.verticalCenter: parent.verticalCenter

                                    Image {
                                        id: tabIcon
                                        anchors.fill: parent
                                        source: distributieRoot.platIcon(platTab.modelData.nume)
                                        fillMode: Image.PreserveAspectFit
                                        sourceSize.width: 22
                                        sourceSize.height: 22
                                        visible: false
                                    }

                                    MultiEffect {
                                        anchors.fill: tabIcon
                                        source: tabIcon
                                        brightness: 1.0
                                        colorization: 1.0
                                        colorizationColor: distributieRoot.platColor(platTab.modelData.nume)
                                        opacity: platTab.active ? 1 : 0.6
                                        visible: tabIcon.status === Image.Ready

                                        Behavior on opacity {
                                            NumberAnimation {
                                                duration: 150
                                                easing.type: Easing.InOutQuad
                                            }
                                        }
                                    }

                                    ///Fallback dot
                                    Rectangle {
                                        anchors.centerIn: parent
                                        width: 14
                                        height: 14
                                        radius: 7
                                        color: distributieRoot.platColor(platTab.modelData.nume)
                                        opacity: platTab.active ? 1 : 0.6
                                        visible: tabIcon.status === Image.Error || tabIcon.status === Image.Null
                                    }
                                }

                                Text {
                                    text: platTab.modelData.nume
                                    color: platTab.active ? "#2A0D16" : "#6E5058"
                                    font.pixelSize: 13
                                    anchors.verticalCenter: parent.verticalCenter

                                    Behavior on color {
                                        ColorAnimation {
                                            duration: 150
                                            easing.type: Easing.InOutQuad
                                        }
                                    }
                                }
                            }

                            MouseArea {
                                id: tabHover
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: {
                                    console.log("Platform tab " + platTab.modelData.nume + " selected on Distributie page.")
                                    distributieRoot.platformaId = String(platTab.modelData.id)
                                }
                            }
                        }
                    }
                }

                ///Count tiles
                Row {
                    id: countsRow
                    width: parent.width
                    spacing: 14

                    Repeater {
                        model: [
                            {label: "LIVE (PUBLIC)", key: "live", accent: "#2D6A4F"},
                            {label: "PRIVAT", key: "privat", accent: "#9B6A2A"},
                            {label: "LIPSA", key: "lipsa", accent: "#9B2226"},
                            {label: "TOTAL IN CATALOG", key: "total", accent: "#2A0D16"}
                        ]

                        Rectangle {
                            required property var modelData

                            width: (countsRow.width - 42) / 4
                            height: 82

                            radius: 10
                            color: "#FFFFFF"
                            border.color: "#E3D5C8"
                            border.width: 1

                            Column {
                                anchors.left: parent.left
                                anchors.top: parent.top
                                anchors.margins: 16
                                spacing: 6

                                Text {
                                    text: modelData.label
                                    color: "#8A6B70"
                                    font.pixelSize: 10
                                    font.letterSpacing: 0.5
                                }

                                Text {
                                    text: {
                                        var c = distributieRoot.counts.length > 0 ? distributieRoot.counts[0] : ({})
                                        return c[modelData.key] !== undefined ? c[modelData.key] : "0"
                                    }
                                    color: modelData.accent
                                    font.pixelSize: 28
                                    font.family: "Georgia"
                                }
                            }
                        }
                    }
                }

                ///Filters + search
                Row {
                    width: parent.width
                    height: 38
                    spacing: 12

                    ///Tip segment
                    Rectangle {
                        id: tipSeg
                        width: tipRow.width + 6
                        height: 38
                        radius: 8
                        color: "#E8DDD0"

                        Row {
                            id: tipRow
                            anchors.centerIn: parent
                            spacing: 2

                            Repeater {
                                model: [
                                    {label: "Piese", value: "piese"},
                                    {label: "Albume", value: "albume"},
                                    {label: "Compilatii", value: "compilatii"}
                                ]

                                Rectangle {
                                    required property var modelData

                                    width: tipText.width + 24
                                    height: 30
                                    radius: 7
                                    color: distributieRoot.tipFilter === modelData.value ? "#2A0D16" : "transparent"

                                    Behavior on color {
                                        ColorAnimation {
                                            duration: 150
                                            easing.type: Easing.InOutQuad
                                        }
                                    }

                                    Text {
                                        id: tipText
                                        anchors.centerIn: parent
                                        text: modelData.label
                                        color: distributieRoot.tipFilter === modelData.value ? "#F2E4E0" : "#6E5058"
                                        font.pixelSize: 12

                                        Behavior on color {
                                            ColorAnimation {
                                                duration: 150
                                                easing.type: Easing.InOutQuad
                                            }
                                        }
                                    }

                                    MouseArea {
                                        anchors.fill: parent
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: distributieRoot.tipFilter = modelData.value
                                    }
                                }
                            }
                        }
                    }

                    ///Status segment
                    Rectangle {
                        id: statusSeg
                        width: statusRow.width + 6
                        height: 38
                        radius: 8
                        color: "#E8DDD0"

                        Row {
                            id: statusRow
                            anchors.centerIn: parent
                            spacing: 2

                            Repeater {
                                model: [
                                    {label: "Toate", value: "toate"},
                                    {label: "Live", value: "live"},
                                    {label: "Privat", value: "privat"},
                                    {label: "Lipsa", value: "lipsa"}
                                ]

                                Rectangle {
                                    required property var modelData

                                    width: statusText.width + 24
                                    height: 30
                                    radius: 7
                                    color: distributieRoot.statusFilter === modelData.value ? "#2A0D16" : "transparent"

                                    Behavior on color {
                                        ColorAnimation {
                                            duration: 150
                                            easing.type: Easing.InOutQuad
                                        }
                                    }

                                    Text {
                                        id: statusText
                                        anchors.centerIn: parent
                                        text: modelData.label
                                        color: distributieRoot.statusFilter === modelData.value ? "#F2E4E0" : "#6E5058"
                                        font.pixelSize: 12

                                        Behavior on color {
                                            ColorAnimation {
                                                duration: 150
                                                easing.type: Easing.InOutQuad
                                            }
                                        }
                                    }

                                    MouseArea {
                                        anchors.fill: parent
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: distributieRoot.statusFilter = modelData.value
                                    }
                                }
                            }
                        }
                    }

                    ///Search
                    Rectangle {
                        width: parent.width - tipSeg.width - statusSeg.width - 24
                        height: 38
                        radius: 8
                        color: "#FFFFFF"
                        border.color: searchField.activeFocus ? "#A04A5E" : "#E3D5C8"
                        border.width: 1

                        Behavior on border.color {
                            ColorAnimation {
                                duration: 150
                                easing.type: Easing.InOutQuad
                            }
                        }

                        TextField {
                            id: searchField
                            anchors.fill: parent
                            anchors.leftMargin: 10
                            placeholderText: "Cauta dupa titlu sau artist..."
                            placeholderTextColor: "#B8A99A"
                            font.pixelSize: 13
                            color: "#2A0D16"
                            background: null
                            verticalAlignment: TextInput.AlignVCenter
                            onTextChanged: distributieRoot.searchText = text
                        }
                    }
                }

                ///Column headers
                RowLayout {
                    x: 14
                    width: parent.width - 28
                    height: 14
                    spacing: distributieRoot.colGap

                    Item { Layout.preferredWidth: distributieRoot.colAvatar }

                    Text {
                        Layout.preferredWidth: distributieRoot.colTitlu
                        text: "TITLU"
                        color: "#8A6B70"
                        font.pixelSize: 11
                        font.letterSpacing: 0.5
                    }

                    Text {
                        Layout.fillWidth: true
                        Layout.minimumWidth: 80
                        Layout.maximumWidth: 360
                        text: "ARTIST"
                        color: "#8A6B70"
                        font.pixelSize: 11
                        font.letterSpacing: 0.5
                    }

                    Text {
                        Layout.preferredWidth: distributieRoot.colStatus
                        text: "STATUS"
                        color: "#8A6B70"
                        font.pixelSize: 11
                        font.letterSpacing: 0.5
                    }

                    Text {
                        Layout.preferredWidth: distributieRoot.colLink
                        text: "LINK"
                        color: "#8A6B70"
                        font.pixelSize: 11
                        font.letterSpacing: 0.5
                    }

                    Item {
                        Layout.fillWidth: true
                    }

                    Item { Layout.preferredWidth: distributieRoot.colEdit }
                }

                ///List container
                Rectangle {
                    width: parent.width
                    height: parent.height - 304

                    radius: 10
                    color: "#FFFFFF"
                    border.color: "#E3D5C8"
                    border.width: 1

                    clip: true

                    ///Empty state
                    Text {
                        anchors.centerIn: parent
                        text: "Nimic de afisat pentru acest filtru."
                        color: "#A8998A"
                        font.pixelSize: 13
                        opacity: distributieRoot.items.length === 0 ? 1 : 0
                        visible: opacity > 0

                        Behavior on opacity {
                            NumberAnimation {
                                duration: dashboard.animationDuration
                                easing.type: Easing.InOutQuad
                            }
                        }
                    }

                    ListView {
                        id: distList
                        anchors.fill: parent
                        anchors.margins: 1
                        model: distributieRoot.items
                        clip: true

                        ParallelAnimation {
                            id: listFade

                            NumberAnimation {
                                target: distList
                                property: "opacity"
                                from: 0.25
                                to: 1
                                duration: 200
                                easing.type: Easing.InOutQuad
                            }

                            NumberAnimation {
                                target: countsRow
                                property: "opacity"
                                from: 0.25
                                to: 1
                                duration: 200
                                easing.type: Easing.InOutQuad
                            }
                        }

                        delegate: Item {
                            id: distRow
                            required property var modelData
                            required property int index

                            property bool editing: distributieRoot.editingId === String(modelData.id)
                            property bool leaving: distributieRoot.leavingId === String(modelData.id)

                            width: ListView.view.width
                            height: leaving ? 0 : (editing ? 88 : 48)
                            opacity: leaving ? 0 : 1
                            clip: true

                            Behavior on height {
                                NumberAnimation {
                                    duration: 180
                                    easing.type: Easing.InOutQuad
                                }
                            }

                            Behavior on opacity {
                                NumberAnimation {
                                    duration: 180
                                    easing.type: Easing.InOutQuad
                                }
                            }

                            ///Hover highlight
                            Rectangle {
                                anchors.fill: parent
                                anchors.margins: 2
                                radius: 7
                                color: "#FAF6F0"
                                opacity: rowHover.containsMouse && !distRow.editing ? 1 : 0

                                Behavior on opacity {
                                    NumberAnimation {
                                        duration: 120
                                        easing.type: Easing.InOutQuad
                                    }
                                }
                            }

                            MouseArea {
                                id: rowHover
                                anchors.fill: parent
                                hoverEnabled: true
                                acceptedButtons: Qt.NoButton
                            }

                            ///Top line
                            RowLayout {
                                x: 14
                                width: parent.width - 28
                                height: 48
                                spacing: distributieRoot.colGap

                                ///Note avatar
                                Rectangle {
                                    Layout.preferredWidth: distributieRoot.colAvatar
                                    Layout.preferredHeight: 30
                                    radius: 8
                                    color: distributieRoot.tipFilter === "compilatii" ? "#DAE0D0" : "#E3D0D5"

                                    Text {
                                        anchors.centerIn: parent
                                        text: "♪"
                                        color: distributieRoot.tipFilter === "compilatii" ? "#3A4A2C" : "#7A2438"
                                        font.pixelSize: 14
                                    }
                                }

                                ///Title
                                Text {
                                    Layout.preferredWidth: distributieRoot.colTitlu
                                    text: distRow.modelData.titlu ? distRow.modelData.titlu : "(fara titlu)"
                                    color: "#2A0D16"
                                    font.pixelSize: 14
                                    elide: Text.ElideRight
                                }

                                ///Artist
                                Text {
                                    Layout.fillWidth: true
                                    Layout.minimumWidth: 80
                                    Layout.maximumWidth: 360
                                    text: distRow.modelData.artisti ? distRow.modelData.artisti : "-"
                                    color: "#6E5058"
                                    font.pixelSize: 13
                                    elide: Text.ElideRight
                                }

                                ///Status pill
                                Item {
                                    Layout.preferredWidth: distributieRoot.colStatus
                                    Layout.preferredHeight: 48

                                    Rectangle {
                                        anchors.left: parent.left
                                        anchors.verticalCenter: parent.verticalCenter
                                        width: pillText.width + 16
                                        height: 22
                                        radius: 11
                                        color: {
                                            if(distRow.modelData.status === "public") return "#DCEDE4"
                                            if(distRow.modelData.status === "private") return "#F3E6D3"
                                            return "#F6E4E2"
                                        }

                                        Text {
                                            id: pillText
                                            anchors.centerIn: parent
                                            text: {
                                                if(distRow.modelData.status === "public") return "● Public"
                                                if(distRow.modelData.status === "private") return "● Privat"
                                                return "○ Lipsa"
                                            }
                                            color: {
                                                if(distRow.modelData.status === "public") return "#2D6A4F"
                                                if(distRow.modelData.status === "private") return "#9B6A2A"
                                                return "#9B2226"
                                            }
                                            font.pixelSize: 11
                                            font.italic: distRow.modelData.status === "none"
                                        }
                                    }
                                }

                                ///Link
                                Text {
                                    Layout.preferredWidth: distributieRoot.colLink
                                    text: distRow.modelData.link ? distRow.modelData.link : ""
                                    color: "#A04A5E"
                                    font.pixelSize: 11
                                    elide: Text.ElideRight

                                    MouseArea {
                                        anchors.fill: parent
                                        enabled: !!distRow.modelData.link
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: Qt.openUrlExternally(distRow.modelData.link)
                                    }
                                }

                                Item {
                                    Layout.fillWidth: true
                                }

                                ///Edit button
                                Item {
                                    Layout.preferredWidth: distributieRoot.colEdit
                                    Layout.preferredHeight: 48

                                    Text {
                                        anchors.centerIn: parent
                                        text: "✎"
                                        color: "#A8998A"
                                        font.pixelSize: 15
                                        opacity: distRow.editing ? 0 : 1
                                        visible: opacity > 0

                                        Behavior on opacity {
                                            NumberAnimation {
                                                duration: 180
                                                easing.type: Easing.InOutQuad
                                            }
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: {
                                                console.log("Edit distribution pressed for " + distRow.modelData.titlu + " on Distributie page.")
                                                distributieRoot.startEdit(distRow.modelData.id, distRow.modelData.status, distRow.modelData.link)
                                            }
                                        }
                                    }
                                }
                            }

                            ///EDIT MODE
                            Row {
                                x: 14 ///aligned with the row icon
                                y: 50
                                height: 30
                                spacing: 10
                                opacity: distRow.editing ? 1 : 0
                                visible: opacity > 0

                                Behavior on opacity {
                                    NumberAnimation {
                                        duration: 180
                                        easing.type: Easing.InOutQuad
                                    }
                                }

                                ///Status segment
                                Rectangle {
                                    width: editSeg.width + 6
                                    height: 30
                                    radius: 7
                                    color: "#E8DDD0"

                                    Row {
                                        id: editSeg
                                        anchors.centerIn: parent
                                        spacing: 2

                                        Repeater {
                                            model: [
                                                {label: "Public", value: "public"},
                                                {label: "Privat", value: "private"},
                                                {label: "Nedistribuit", value: "none"}
                                            ]

                                            Rectangle {
                                                required property var modelData

                                                width: segText.width + 18
                                                height: 24
                                                radius: 6
                                                color: distributieRoot.editStatus === modelData.value ? "#2A0D16" : "transparent"

                                                Behavior on color {
                                                    ColorAnimation {
                                                        duration: 150
                                                        easing.type: Easing.InOutQuad
                                                    }
                                                }

                                                Text {
                                                    id: segText
                                                    anchors.centerIn: parent
                                                    text: modelData.label
                                                    color: distributieRoot.editStatus === modelData.value ? "#F2E4E0" : "#6E5058"
                                                    font.pixelSize: 11

                                                    Behavior on color {
                                                        ColorAnimation {
                                                            duration: 150
                                                            easing.type: Easing.InOutQuad
                                                        }
                                                    }
                                                }

                                                MouseArea {
                                                    anchors.fill: parent
                                                    cursorShape: Qt.PointingHandCursor
                                                    onClicked: distributieRoot.editStatus = modelData.value
                                                }
                                            }
                                        }
                                    }
                                }

                                ///Link field
                                Rectangle {
                                    width: Math.max(120, Math.min(240, distRow.width - 28 - (editSeg.width + 6) - 72 * 2 - 30)) ///shrinking so Anuleaza stays inside the row
                                    height: 30
                                    radius: 6
                                    color: "#FFFFFF"
                                    border.color: "#A04A5E"
                                    border.width: 1

                                    TextField {
                                        anchors.fill: parent
                                        anchors.leftMargin: 8
                                        text: distributieRoot.editLink
                                        placeholderText: "Link..."
                                        placeholderTextColor: "#B8A99A"
                                        font.pixelSize: 11
                                        color: "#2A0D16"
                                        background: null
                                        verticalAlignment: TextInput.AlignVCenter
                                        enabled: distRow.editing
                                        onTextChanged: {
                                            if(distRow.editing)
                                                distributieRoot.editLink = text
                                        }
                                    }
                                }

                                ///Save
                                Rectangle {
                                    width: 72
                                    height: 30
                                    radius: 6
                                    color: "#4E1826"

                                    Text {
                                        anchors.centerIn: parent
                                        text: "Salveaza"
                                        color: "#ECDAD6"
                                        font.pixelSize: 11
                                    }

                                    MouseArea {
                                        anchors.fill: parent
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: distributieRoot.commitEdit(distRow.modelData.id)
                                    }
                                }

                                ///Cancel
                                Rectangle {
                                    width: 72
                                    height: 30
                                    radius: 6
                                    color: "transparent"
                                    border.color: "#C9B8A8"
                                    border.width: 1

                                    Text {
                                        anchors.centerIn: parent
                                        text: "Anuleaza"
                                        color: "#6E5058"
                                        font.pixelSize: 11
                                    }

                                    MouseArea {
                                        anchors.fill: parent
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: distributieRoot.editingId = ""
                                    }
                                }
                            }

                            ///Separator Line
                            Rectangle {
                                anchors.bottom: parent.bottom
                                width: parent.width
                                height: 0.5
                                color: "#EFE5DA"
                                visible: distRow.index < distributieRoot.items.length - 1
                            }
                        }
                    }
                }
            }
        }
    }
}
