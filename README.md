# happ-ios (sing-box-for-apple)

The Happ iOS source code is not public, so this repository carries
[SagerNet/sing-box-for-apple](https://github.com/SagerNet/sing-box-for-apple)
(with its full history) as an open-source iOS proxy client supporting
VLESS (Reality), VMess, Trojan, Shadowsocks and Socks.

## Build and run in the iOS Simulator

The app links `Frameworks/Libbox`, which is built from the Go sources of
[SagerNet/sing-box](https://github.com/SagerNet/sing-box) and is not committed.

```bash
git submodule update --init
scripts/build_libbox.sh            # builds Frameworks/Libbox for the simulator
scripts/run_simulator.sh           # builds SFI and launches it in a simulator
```

Requirements: Xcode 27, Go 1.27.5.

The iOS Simulator cannot run the Network Extension, so the VPN does not
connect there; use a real device signed with your own Apple developer team.

---

# sing-box-for-apple

Experimental iOS/macOS/tvOS client for sing-box, the universal proxy platform.

## Documentation

[SFI](https://sing-box.sagernet.org/en/docs/clients/apple/) | [SFM](https://sing-box.sagernet.org/en/docs/clients/apple/)

## License

```
Copyright (C) 2022 by nekohasekai <contact-sagernet@sekai.icu>

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program. If not, see <http://www.gnu.org/licenses/>.
```
