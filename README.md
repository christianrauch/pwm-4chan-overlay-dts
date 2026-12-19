# PWM Device Tree Overlay for Raspberry Pi 5

This device tree overlay enables the four hardware RP1 PWM0 outputs on GPIO12, GPIO13,
GPIO18, and GPIO19.


## Installation

Run:
```sh
# install the Device Tree Compiler (`dtc`)
sudo apt install device-tree-compiler
make install
```

On Ubuntu, this will run `sudo flash-kernel` to set up the A/B partitions.

You can load the `pwm-4chan` overlay at runtime:
```sh
sudo dtoverlay pwm-4chan
```
or edit `/boot/firmware/config.txt` and add:
```ini
[pi5]
dtoverlay=pwm-4chan
```
to make this load on startup.

Reboot to apply the changes.


## Permissions

Add your user to group `gpio`:
```sh
sudo usermod -a -G gpio $USER
```

Raspberry Pi OS comes with udev rules that assignes the PWM subsystem to group `gpio`. On Ubuntu, you have to install the udev rules manually:
```sh
sudo curl -fsSL https://raw.githubusercontent.com/RPi-Distro/raspberrypi-sys-mods/refs/heads/pios/trixie/usr/lib/udev/rules.d/99-com.rules \
    -o /etc/udev/rules.d/99-com.rules

sudo udevadm control --reload-rules
sudo udevadm trigger
```


## Usage

Once the device tree overlay is loaded, you should see the PWM chip subsystem in the sysfs under `/sys/class/pwm/pwmchip0/`:
```sh
ls -l /sys/class/pwm/
cat /sys/class/pwm/pwmchip0/npwm # should show '4' PWM channels
```

See the "Using PWMs with the sysfs interface" documentation at  https://docs.kernel.org/driver-api/pwm.html#using-pwms-with-the-sysfs-interface for details on how to enable/disable PWM channels and set their duty cycle.


Run the [`servo_example.sh`](./servo_example.sh):
```sh
./servo_example.sh
```
