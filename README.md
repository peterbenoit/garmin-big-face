# Big Face

A large-text Garmin watch face for the Venu 4 45mm: date, time, heart rate and temperature (°F), with two rings around the edge. The left ring is battery charge and the right ring is steps toward your daily goal. Both fill from the bottom up. Always-on mode shows a dim time and date that move each minute.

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

All sizes and positions are in `source/Layout.mc`. `./ciq test` fails if the date, time or icon row would run into the rings. Ring colors are in `source/Rings.mc`.

## Good to know

- Temperature comes from Garmin weather through the phone, and shows `--` when there is none.
- The steps ring uses the goal set on the watch, and stays full once you pass it.
- `developer_key.der` signs the builds and is ignored by git. Back it up before publishing.

## License

MIT
