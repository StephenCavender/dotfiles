// Turn on "Automatically hide and show the menu bar" immediately.
//
// `defaults write -g _HIHideMenuBar -bool true` only takes effect at the next
// login, so until then the native menu bar keeps the top row and SketchyBar
// sits underneath it (below the notch). This asks the window server directly,
// the same way System Settings does. It uses a private SkyLight call, so it
// fails soft: a nonzero exit means "log out and back in instead".
//
// Run: swift macos/menubar-autohide.swift

import Foundation

guard let skylight = dlopen("/System/Library/PrivateFrameworks/SkyLight.framework/SkyLight", RTLD_NOW),
      let connSym = dlsym(skylight, "SLSMainConnectionID"),
      let setSym = dlsym(skylight, "SLSSetMenuBarAutohideEnabled") else {
    FileHandle.standardError.write("SkyLight menu bar API not available\n".data(using: .utf8)!)
    exit(1)
}

typealias ConnectionFn = @convention(c) () -> Int32
typealias SetAutohideFn = @convention(c) (Int32, Bool) -> Int32

let connection = unsafeBitCast(connSym, to: ConnectionFn.self)()
let err = unsafeBitCast(setSym, to: SetAutohideFn.self)(connection, true)
exit(err == 0 ? 0 : 1)
