# Big Face

A large-text Garmin watch face for the Venu 4 45mm: date, temperature (°F), battery life left, time, heart rate and steps. Always-on mode shows a dim time and date that move each minute.

## Requirements

- Garmin Connect IQ SDK, installed with the [SDK Manager](https://developer.garmin.com/connect-iq/sdk/), plus the Venu 4 45mm device files
- Java 17 at `/opt/homebrew/opt/openjdk@17`, or set `CIQ_JAVA_HOME`

## Commands

```bash
./ciq run      # live data in the simulator
./ciq sample   # widest values, to check the layout
./ciq test     # unit tests, run in the simulator
./ciq build    # release build in bin/
```

## Changing sizes

All sizes and positions are in `source/Layout.mc`. `./ciq test` fails if the two icon rows would run off the round screen.

## Good to know

- Temperature comes from Garmin weather through the phone, and shows `--` when there is none.
- Battery is the watch's own estimate, in days, then hours below one day.
- Steps from 10,000 up are shortened, such as `12.3k`.
- `developer_key.der` signs the builds and is ignored by git. Back it up before publishing.

## License

MIT
