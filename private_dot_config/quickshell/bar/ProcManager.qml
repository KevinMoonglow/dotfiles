pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick


Singleton {
	id: root
	readonly property string time: {
		Qt.formatDateTime(clock.date, "hh:mm")
	}
	readonly property string time_long: {
		Qt.formatDateTime(clock.date, "hh:mm:ss yyyy-MM-dd")
	}
	readonly property string monthDay: {
		Qt.formatDateTime(clock.date, "d")
	}
	property string ramPercent
	property string calData
	readonly property string osLogo: osGetter.logo
	readonly property string osName: osGetter.osName
	readonly property string osColor: osGetter.color

	SystemClock {
		id: clock
		precision: SystemClock.Seconds
	}
	property Process calendar: Process {
		id: calendar
		command: ["cal"]
		running: true
		stdout: StdioCollector {
			onStreamFinished: {
				calData = this.text.replace(/\s*$/, "")
			}
		}
	}

	function playSound(fileName: string) {
		audio.audioFile = fileName
		audio.startDetached()
	}
	Process {
		id: audio
		property string audioFile
		command: ['pw-play', `${audioFile}`]
	}


	Process {
		id: memProc
		command: ["free"]
		running: true
		stdout: StdioCollector {
			onStreamFinished: {
				let lines = this.text.split("\n").filter(x => x.match(/Mem/))
				let fields = lines[0].split(/\s+/)
				root.ramPercent = `${Math.round(fields[2] / fields[1] * 100)}%`
			}
		}
	}
	Timer {
		interval: 1000
		running: true
		repeat: true
	}
	Timer {
		interval: 30000
		running: true
		repeat: true
		onTriggered: memProc.running = true
	}
	Process {
		id: osGetter
		property string logo: "?"
		property string osName: "?"
		property string color: "#ffffff"
		command: ['cat', '/etc/os-release']
		running: true
		stdout: StdioCollector {
			onStreamFinished: {
				let m = this.text.match(/^NAME=(.*)/m)
				if(m) {
					osGetter.osName = m[1]
				}

				m = this.text.match(/^LOGO=(.*)/m)
				if(m) {
					let logoName
					if(m[1][0] == '"') {
						let mm = m[1].match(/^"(.*)"$/)
						if(mm) logoName = mm[1]
					}
					else
						logoName = m[1]
					switch(logoName) {
						case "nix-snowflake":
							osGetter.logo = "" 
							osGetter.color = "#88aaff"
							break
						case "cachyos":
							osGetter.logo = ""
							osGetter.color = "#80ff96"
							break
						case "archlinux-logo":
							osGetter.logo = ""
							osGetter.color = "#2966b9"
							break
						case "gentoo":
							osGetter.logo = ""
							osGetter.color = "#9e72ff"
							break
						case "artixlinux-logo":
							osGetter.logo = ""
							osGetter.color = "#76d1ff"
							break
						default:
							osGetter.logo = "";
							osGetter.color = "#ffffff"
					}
				}
			}
		}
	}
}
