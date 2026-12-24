import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCM

KCM.SimpleKCM {
    id: configPage

    property alias cfg_daemonUrl: urlField.text
    property alias cfg_accessToken: tokenField.text
    property alias cfg_pollIntervalMs: pollSpin.value
    property int cfg_panelDisplayMode: 0

    ColumnLayout {
        spacing: Kirigami.Units.largeSpacing

        Kirigami.FormLayout {
            Layout.fillWidth: true

            QQC2.TextField {
                id: urlField
                Kirigami.FormData.label: i18n("Daemon URL:")
                placeholderText: "http://localhost:11987"
                Layout.fillWidth: true
                Layout.minimumWidth: 0
            }

            RowLayout {
                Kirigami.FormData.label: i18n("Access Token:")
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                spacing: Kirigami.Units.smallSpacing

                QQC2.TextField {
                    id: tokenField
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    placeholderText: "cc_..."
                    echoMode: showTokenBtn.checked ? TextInput.Normal : TextInput.Password
                }

                QQC2.ToolButton {
                    id: showTokenBtn
                    checkable: true
                    icon.name: checked ? "password-show-off" : "password-show-on"
                    QQC2.ToolTip.text: checked ? i18n("Hide token") : i18n("Show token")
                    QQC2.ToolTip.visible: hovered
                }
            }

            QQC2.SpinBox {
                id: pollSpin
                Kirigami.FormData.label: i18n("Poll interval (ms):")
                from: 500
                to: 10000
                stepSize: 250
                editable: true
            }

            QQC2.ComboBox {
                id: modeCombo
                Kirigami.FormData.label: i18n("Panel display:")
                textRole: "label"
                valueRole: "modeValue"
                model: [
                    { modeValue: 0, label: i18n("Icon only") },
                    { modeValue: 1, label: i18n("Fan RPM") },
                    { modeValue: 2, label: i18n("Fan Duty (%)") }
                ]
                function syncIndex() {
                    for (let i = 0; i < model.length; ++i) {
                        if (model[i].modeValue === configPage.cfg_panelDisplayMode) {
                            if (currentIndex !== i) {
                                currentIndex = i
                            }
                            break
                        }
                    }
                }
                onActivated: function(idx) {
                    configPage.cfg_panelDisplayMode = model[idx].modeValue
                }
                Component.onCompleted: syncIndex()
                Connections {
                    target: configPage
                    function onCfg_panelDisplayModeChanged() {
                        modeCombo.syncIndex()
                    }
                }
            }
        }

        QQC2.Label {
            Layout.fillWidth: true
            Layout.preferredWidth: 0
            Layout.minimumWidth: 0
            wrapMode: Text.Wrap
            font: Kirigami.Theme.smallFont
            opacity: 0.75
            text: i18n("Create a token in CoolerControl: Access -> Access Tokens -> enable Write Access -> Create Token.")
        }

        Kirigami.InlineMessage {
            Layout.fillWidth: true
            Layout.preferredWidth: 0
            Layout.minimumWidth: 0
            visible: true
            type: Kirigami.MessageType.Warning
            text: i18n("Warning: This token is stored in plaintext inside Plasma's widget config (plasma-org.kde.plasma.desktop-appletsrc). Avoid sharing that file in dotfiles or backups.")
        }

        Kirigami.InlineMessage {
            Layout.fillWidth: true
            Layout.preferredWidth: 0
            Layout.minimumWidth: 0
            type: Kirigami.MessageType.Warning
            visible: {
                const u = urlField.text.trim()
                return /^http:\/\//i.test(u) && !/^http:\/\/(localhost|127\.0\.0\.1|\[::1\])(:|\/|$)/i.test(u)
            }
            text: i18n("Warning: Remote http:// connections send your Access Token unencrypted. Prefer https://.")
        }
    }
}
