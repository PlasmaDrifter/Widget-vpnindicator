import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCM

KCM.SimpleKCM {
    id: page

    property alias cfg_vpnInterface: vpnInterfaceField.text
    property string cfg_vpnInterfaceDefault
    property alias cfg_vpnConnectionName: vpnConnectionNameField.text
    property string cfg_vpnConnectionNameDefault
    property alias cfg_checkInterval: checkIntervalSpin.value
    property int cfg_checkIntervalDefault
    property alias cfg_activeIcon: activeIconField.text
    property string cfg_activeIconDefault
    property alias cfg_inactiveIcon: inactiveIconField.text
    property string cfg_inactiveIconDefault

    Kirigami.FormLayout {

    TextField {
        id: vpnInterfaceField
        Kirigami.FormData.label: i18n("VPN Interface (e.g. wg0):")
        placeholderText: "wg0"
    }

    TextField {
        id: vpnConnectionNameField
        Kirigami.FormData.label: i18n("NetworkManager Connection Name:")
        placeholderText: "PureVPN"
    }

    SpinBox {
        id: checkIntervalSpin
        Kirigami.FormData.label: i18n("Check Interval (seconds):")
        from: 1
        to: 60
        stepSize: 1
    }

    TextField {
        id: activeIconField
        Kirigami.FormData.label: i18n("Active Icon:")
        placeholderText: "network-vpn-activated"
    }

    TextField {
        id: inactiveIconField
        Kirigami.FormData.label: i18n("Inactive Icon:")
        placeholderText: "network-vpn-disconnected"
    }
    }
}
