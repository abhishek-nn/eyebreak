# EyeBreak

EyeBreak is a tiny Bash break reminder for Fedora desktops.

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
- `systemd` user services

Install dependencies on Fedora:

```bash
sudo dnf install yad playerctl
```

## Configuration

For an installed setup, edit `~/.config/eyebreak/config.txt`.

The repo also includes a sample config in [`config.txt`](/home/ann/03-projects/eyebreak/config.txt):

```bash
WORK_SEC=1500
BREAK_SEC=300
```

- `WORK_SEC`: seconds to work before a break starts
- `BREAK_SEC`: seconds the break popup should remain on screen

The current repo values are short test values.

## Usage

Run the scheduler from the repo:

```bash
./break_scheduler.sh
```

If needed, make it executable first:

```bash
chmod +x break_scheduler.sh
```

Stop it with `Ctrl+C`.

## Start On Login With systemctl

Use the included service template, and install the real files in standard user locations:

- Script: `~/.local/bin/eyebreak`
- Config: `~/.config/eyebreak/config.txt`
- Service: `~/.config/systemd/user/eyebreak.service`

Use `systemctl --user`, not plain `systemctl`, because this script shows a GUI popup and should run inside your logged-in desktop session.

1. Create the install directories:

```bash
mkdir -p ~/.local/bin ~/.config/eyebreak ~/.config/systemd/user
```

2. Install the script, config, and service:

```bash
install -m 755 /home/ann/03-projects/eyebreak/break_scheduler.sh ~/.local/bin/eyebreak
install -m 644 /home/ann/03-projects/eyebreak/config.txt ~/.config/eyebreak/config.txt
install -m 644 /home/ann/03-projects/eyebreak/systemd/eyebreak.service ~/.config/systemd/user/eyebreak.service
```

3. Reload the user service manager:

```bash
systemctl --user daemon-reload
```

4. Enable and start EyeBreak:

```bash
systemctl --user enable --now eyebreak.service
```

5. Check status:

```bash
systemctl --user status eyebreak.service
```

6. Follow logs:

```bash
journalctl --user -u eyebreak.service -f
```

To restart it:

```bash
systemctl --user restart eyebreak.service
```

To stop it:

```bash
systemctl --user stop eyebreak.service
```

To disable startup and stop it immediately:

```bash
systemctl --user disable --now eyebreak.service
```

## Files

- [`break_scheduler.sh`](/home/ann/03-projects/eyebreak/break_scheduler.sh): main loop and popup logic
- [`config.txt`](/home/ann/03-projects/eyebreak/config.txt): work and break timing settings
- [`systemd/eyebreak.service`](/home/ann/03-projects/eyebreak/systemd/eyebreak.service): template service file to copy into `~/.config/systemd/user/`

## Notes

- This project is intended for Fedora systems with a graphical session.
- Recommended installed locations are `~/.local/bin/eyebreak`, `~/.config/eyebreak/config.txt`, and `~/.config/systemd/user/eyebreak.service`.
- After installing to those locations, moving the project folder will not affect the service.
- If `playerctl` cannot find an active media player, the script continues normally.
