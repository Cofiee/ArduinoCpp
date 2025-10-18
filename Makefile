# arduino uno cpu (written on cpu itself)
MCU = atmega328p 
F_CPU = 16000000UL # 16 MHz Default clock speed

# USB port
PORT = /dev/ttyACM0 # change if necessary (plug and unplug and ls /dev)
BAUD = 115200 # baud rate (standard for uno)

# Source files
SRC = src/main.cpp

# Output file name
OUT = main

# Compiler flags
CXXFLAGS = -mmcu=$(MCU) -DF_CPU=$(F_CPU) -Os -std=c++11

#Paths
AVR_TOOLS = /usr/bin

# Target: all (default)
all: $(OUT).hex

# Compile source files into object files
$(OUT).o: $(SRC)
	$(AVR_TOOLS)/avr-g++ $(CXXFLAGS) -c $(SRC) -o $(OUT).o

# Link object files into a final .elf executable
$(OUT).elf: $(OUT).o
	$(AVR_TOOLS)/avr-g++ $(CXXFLAGS) $(OUT).o -o $(OUT).elf

# Convert the .elf file into a .hex file
$(OUT).hex: $(OUT).elf
	$(AVR_TOOLS)/avr-objcopy -O ihex $(OUT).elf $(OUT).hex

# Upload the hex file to the Arduino using avrdude
upload: $(OUT).hex
	$(AVR_TOOLS)/avrdude -c arduino -p $(MCU) -P $(PORT) -b $(BAUD) -U flash:w:main.hex:i

# Clean up build files
clean:
	rm -f $(OUT).o $(OUT).elf $(OUT).hex

# Flash the program to the microcontroller and verify
flash: upload
	$(AVR_TOOLS)/avrdude -c arduino -p $(MCU) -P $(PORT) -b $(BAUD) -U flash:w:main.hex:i