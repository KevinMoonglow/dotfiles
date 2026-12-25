import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower
import Quickshell.Io
import Quickshell.Widgets

ModuleTab {
	id: root
	border.color: "#76d1ff"
	RowLayout {
		spacing: 2
		SText {
			color: ProcManager.osColor

			text: `${ProcManager.osLogo}`
		}
		IconImage {
			id: hostIcon
			Layout.preferredWidth: 24
			Layout.preferredHeight: 24
			source: {
				switch(hostnameGetter.hostname) {
					case "eevee": "root:assets/eevee-icon.png"; break;
					case "shaymin": "root:assets/shaymin-icon.png"; break;
					default: "";
				}
			}
			visible: { hostIcon.source != "" }
		}
		SText {
			color: "#76d1ff"
			text: `${hostnameGetter.hostname}`
		}
	}
	Process {
		id: hostnameGetter
		property string hostname
		command: ['hostname']
		running: true
		stdout: StdioCollector {
			onStreamFinished: {
				hostnameGetter.hostname = this.text.replace("\n", "")
			}
		}
	}
}
