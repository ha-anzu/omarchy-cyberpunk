# Slate

For an agent. This is the ROG Flow Z13 GZ301ZE only. The product name contains `GZ301ZE`. Other machines do not install the slate blocks. Do not paste these device names onto a different model.

Name the model only. Do not read or write a serial, a UUID, a hostname, a home path, a MAC, a machine id, an output name, or a panel scale.

## What it does

Deck means the folio keyboard is attached. The marker is an input whose name contains `N-KEY Device Touchpad`. The panel stays landscape. fcitx stays up. The touch keyboard stays down unless it was pinned.

Slate means that touchpad is gone. The panel follows the accelerometer. squeekboard replaces fcitx until the folio returns. The pen and the glass use the same transform as the panel.

Rotation, the pen, palm rejection, and the touch keyboard run on AC and on battery. Battery waits for 3 steady samples before a turn. AC waits for 2. The SLATE, DECK, and turn notices are AC only.

`Super+Alt+R` locks rotation. `Super+Shift+K` pins the touch keyboard. Do not take `Super+K`. That opens the keybindings menu. A three-finger tap also locks rotation. A swipe up from the bottom edge pins the keyboard. A three-finger horizontal swipe changes workspace. One-finger column scroll is a different gesture. Leave it.

## Pen

The glass and the stylus are ELAN9008, `04F3:2ED7`. Hyprland names them `elan9008:00-04f3:2ed7` and `elan9008:00-04f3:2ed7-stylus`. They share a libinput group, so a pen near the glass mutes fingers. Do not add a palm-rejection process. Pressure and tilt are already `ABS_PRESSURE`, `ABS_TILT_X`, and `ABS_TILT_Y`.

Set the monitor transform and both device transforms to the same value, 0 through 3. Binding the device to the panel does not copy the panel's rotation by itself.

Do not give that transform to any other tablet. A phone used as a drawing tablet is a separate device.

The script finds the internal panel at runtime and writes its name to `~/.local/state/omarchy/panel-output`. That name stays on the machine. Do not copy it into the repo.

## Tilt

The accelerometer is `accel_3d` on the sensor hub, USB `0416:5020`. `iio-sensor-proxy` logs that the buffer has no data. Leave that service enabled. Do not use it as the orientation source.

Read `in_accel_x_raw`, `in_accel_y_raw`, and `in_accel_z_raw` yourself. One child, left alive until its read returns. It waits on stdin and reads one sample per request. Deck mode does not request a sample, so a folio-on machine does not sit on the hub. A sample that finishes after the folio is back is discarded. Never wrap that read in `timeout`, and never kill the child. A killed read leaves the hub waiting, and every later read sticks.

If the reads stick, rebind the `hid-sensor-hub` interface whose id contains `0416:5020`. Do not unbind the `hid-generic` interface on the same USB device. Do not unbind the folio.

With the folio open and the screen upright, gravity is about `-1 g` on Y. That is transform 0. Positive X is the right edge. `x_sign` in `~/.config/omarchy/slate.conf` is `1`. Set `-1` if portrait comes up mirrored. `install.sh` does not replace that file once it exists. Flat, or near 45 degrees, holds the last angle.

## Touch keyboard

`squeekboard` comes from the distro repos. While the folio is off, stop `omarchy-fcitx5.service` and start squeekboard. When the folio returns, stop squeekboard and start fcitx again. Do not call `SetVisible false` on every pass. That fights the keyboard showing itself for a text field.

## Power

A program that changes the panel mode has to pass `transform` from `~/.local/state/omarchy/panel-transform`. Dropping it snaps the glass back to landscape. The rate still comes from `display-hz`. This theme does not replace that power script.

`extras/slate-monitors.lua` is installed only on this model. It matches the panel by description, reads the saved rate and the saved transform, and leaves scale on `auto`.

## Install

`bin/cp2077-slate` is copied with the other scripts. It exits immediately unless the product name contains `GZ301ZE`. The marked blocks are written only on that model. One process. The lock is `~/.local/state/omarchy/rog-slate.lock`.
