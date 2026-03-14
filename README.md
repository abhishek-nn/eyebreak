# EyeBreak

EyeBreak is a tiny Bash break reminder for Linux desktops.

It waits for a configured work interval, pauses media playback with `playerctl`, and then shows a fullscreen `yad` popup that stays up for the full break duration.

## Features

- Simple Bash script with no build step
- Configurable work and break durations
- Fullscreen break popup using `yad`
- Attempts to pause active media before each break

## Requirements

- Bash
- `yad`
- `playerctl`

On Fedora:

```bash
sudo dnf install yad playerctl
```

## Configuration

Edit [`config.txt`](/home/ann/03-projects/eyebreak/config.txt):

```bash
WORK_SEC=1500
BREAK_SEC=300
```

- `WORK_SEC`: seconds to work before a break starts
- `BREAK_SEC`: seconds the break popup should remain on screen

The current repo values are short test values.

## Usage

Run the scheduler:

```bash
./break_scheduler.sh
```

If needed, make it executable first:

```bash
chmod +x break_scheduler.sh
```

Stop it with `Ctrl+C`.

## Files

- [`break_scheduler.sh`](/home/ann/03-projects/eyebreak/break_scheduler.sh): main loop and popup logic
- [`config.txt`](/home/ann/03-projects/eyebreak/config.txt): work and break timing settings

## Notes

- This project is intended for Linux environments with a graphical session.
- If `playerctl` cannot find an active media player, the script continues normally.
