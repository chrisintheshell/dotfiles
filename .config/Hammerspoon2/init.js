// Hammerspoon 2 config, ported from ~/.hammerspoon/init.lua

const altHyper = ["cmd", "ctrl"]
const hyper = ["cmd", "alt", "ctrl"]

// --- App launchers (v2's launchOrFocus takes bundle IDs, not names) ---

const appHotkeys = [
  [altHyper, "1", "org.mozilla.firefox"],                // Firefox
  [altHyper, "2", "com.apple.mail"],                     // Mail
  [altHyper, "3", "com.mimestream.Mimestream"],          // Mimestream
  [altHyper, "4", "net.shinyfrog.bear"],                 // Bear
  [altHyper, "5", "com.culturedcode.ThingsMac"],         // Things 3
  [hyper,    "A", "com.ampcode.amp.macos"],              // Amp
  [altHyper, "C", "com.flexibits.fantastical2.mac"],     // Fantastical
  [altHyper, "D", "com.hnc.Discord"],                    // Discord
  [altHyper, "E", "dev.zed.Zed"],                        // Zed
  [altHyper, "N", "com.ranchero.NetNewsWire-Evergreen"], // NetNewsWire
  [altHyper, "P", "com.1password.1password"],            // 1Password
  [altHyper, "T", "com.microsoft.teams2"],               // Microsoft Teams
]

for (const [mods, key, bundleID] of appHotkeys) {
  hs.hotkey.bind(mods, key, () => hs.application.launchOrFocus(bundleID), null)
}

// --- Firefox tab search: focus Firefox, open the address bar, type "% " ---

function openFirefoxTabSearch() {
  hs.application.launchOrFocus("org.mozilla.firefox").then(() => {
    hs.timer.doAfter(0.3, () => {
      hs.eventtap.keyStroke(["cmd"], "l")
      hs.timer.doAfter(0.1, () => hs.eventtap.keyStrokes("% "))
    })
  })
}

hs.hotkey.bind(altHyper, "F", openFirefoxTabSearch, null)

// --- Copy a message:// link for the selected Mail message ---

const getMessageInfo = `
tell application "Mail"
  set selMessages to selection
  if (count selMessages) is 0 then return missing value
  set thisMsg to item 1 of selMessages
  return {msgURL:"message://%3c" & (message id of thisMsg) & "%3e", msgSender:(sender of thisMsg), msgSubject:(subject of thisMsg)}
end tell`

hs.hotkey.bind(altHyper, "M", () => {
  hs.osascript.applescript(getMessageInfo).then(r => {
    if (!r.success) {
      console.error("Mail link failed: " + r.raw)
      hs.ui.alert("Couldn't read Mail selection").duration(2).show()
    } else if (!r.result) {
      hs.ui.alert("Nothing selected.").duration(2).show()
    } else {
      hs.pasteboard.writeString(r.result.msgURL)
      hs.ui.alert(`Message Copied\n${r.result.msgSender}: ${r.result.msgSubject}`).duration(3).show()
    }
  })
}, null)

// --- Optional machine-local overrides ---

const localFile = hs.appinfo.configDir + "/init-local.js"
if (hs.fs.exists(localFile)) require(localFile)

hs.ui.alert("Hammerspoon Config Loaded").duration(2).show()
