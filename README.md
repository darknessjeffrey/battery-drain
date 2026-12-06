# battery-drain

## The problem
Your laptop battery dies too fast and you don't know what is draining it.

## What it does
Shows battery health and state, then lists the 10 processes using the most CPU right now — usually the culprit behind fast battery drain.

## Requirements
- Linux
- `upower` (optional, for battery details) or `/sys/class/power_supply`
- `ps` (pre-installed)

## Usage
```bash
chmod +x battery-drain.sh
./battery-drain.sh
```

## Example output
```
== Battery ==
  state:               discharging
  percentage:          64%
  time to empty:       2.1 hours

== Top 10 CPU-hungry processes ==
USER   PID %CPU %MEM COMMAND
user  4821 98.0  1.2 node server.js
...
```

## License
MIT
