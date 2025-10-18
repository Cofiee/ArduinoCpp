#include <avr/io.h> // it imports iom328p.h if macro is defined "__AVR_ATmega328P__" (look c_cpp_properties)
#include <util/delay.h>

int main() {
    // Set pin 13 (PORTB5) as output
    DDRB |= (1 << DDB5);  // or DDRB |= (1 << 5);

    while (1) {
        // Turn LED on
        PORTB |= (1 << PORTB5);  // or PORTB |= (1 << 5);
        _delay_ms(1000);

        // Turn LED off
        PORTB &= ~(1 << PORTB5);  // or PORTB &= ~(1 << 5);
        _delay_ms(1000);
    }
}
