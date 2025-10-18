# Prerequisites
```bash
sudo apt install gcc-avr avr-libc avrdude
```
# Compile & Upload
```bash
cd "<projectRootDir>"
make
```

## Find your usb port connected to arduino
```bash
ls /dev
```
Unplug arduino
```bash
ls /dev
```
look for change in files something like `ttyACM0`

Open make file and edit this line:
```bash
...

# USB port
PORT = /dev/ttyACM0

...
```

## Upload
```bash
make upload
```

Enjoy that you uploaded code to arduino UNO