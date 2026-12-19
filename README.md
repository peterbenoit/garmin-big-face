# Half Rings

A large-text watch face for the Garmin Venu 4 45mm, built to be read at a glance.

<img src="docs/half-rings.png" width="320" alt="Half Rings watch face showing Sat 19, 10:09, heart rate 64 and 72 degrees, with a green battery ring on the left and a cyan steps ring on the right">

- **Big numbers:** date, time, heart rate and temperature
- **Left ring:** battery charge
- **Right ring:** steps toward your daily goal
- **Always-on mode:** a dim date and time that move each minute to protect the screen

Both rings fill from the bottom up, with an icon beside the start of each, so you don't need to tell the colors apart.

## Install

You need a Venu 4 45mm and a USB cable that carries data.

1. Download `HalfRings-venu445mm.prg` from the [latest release](https://github.com/peterbenoit/garmin-half-rings/releases/latest).
2. Plug the watch into your computer. On a Mac, use a file transfer app such as [OpenMTP](https://openmtp.ganeshrvel.com/), because macOS can't open the watch's storage by itself.
3. Copy the file into `GARMIN/APPS` on the watch.
4. Unplug the watch, press and hold the current watch face, and pick **Half Rings**.

If your computer doesn't see the watch, check that it is in MTP mode and that the cable isn't charge-only.

## Good to know

- Only the Venu 4 45mm is supported. Sizes and positions are fixed for its 454 x 454 round screen.
- Temperature comes from Garmin weather through your phone, in the units set on the watch. It shows `--` when there is none.
- The steps ring uses the goal set on the watch, and stays full once you pass it.
- Time follows the watch's 12 or 24-hour setting.

## Build it yourself

Requirements:

- macOS
- Garmin Connect IQ SDK, installed with the [SDK Manager](https://developer.garmin.com/connect-iq/sdk/), plus the Venu 4 45mm device files
- Java 17 at `/opt/homebrew/opt/openjdk@17`, or set `CIQ_JAVA_HOME`

```bash
./ciq run      # live data in the simulator
./ciq sample   # widest values, to check the layout
./ciq test     # unit tests, run in the simulator
./ciq build    # release build in bin/
```

The first build creates `developer_key.der`, which signs your builds. Git ignores it. Keep it private and back it up, because updates to a published app must be signed with the same key.

Sizes and positions are in `source/Layout.mc`, and ring colors are in `source/Rings.mc`. `./ciq test` fails if the date, time or icon row would run into the rings.

## License

[MIT](LICENSE). Not affiliated with or endorsed by Garmin.
