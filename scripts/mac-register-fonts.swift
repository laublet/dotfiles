// Register ~/Library/Fonts with macOS. Fonts installed by Homebrew on a fresh
// machine may stay invisible to apps (WezTerm) until registered or re-login.
import CoreText
import Foundation

let dir = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent("Library/Fonts")
let files = (try? FileManager.default.contentsOfDirectory(at: dir, includingPropertiesForKeys: nil)) ?? []
let fonts = files.filter { ["ttf", "otf", "ttc"].contains($0.pathExtension.lowercased()) }

// Already-registered fonts return an error: harmless, so only count new ones.
let added = fonts.filter { CTFontManagerRegisterFontsForURL($0 as CFURL, .persistent, nil) }.count
print("fonts: \(fonts.count) found, \(added) newly registered")
