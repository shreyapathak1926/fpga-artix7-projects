# 01 - LED Blink (Arty A7, Vivado)

Blinks an LED at 1 Hz by dividing the board clock with a counter.

## Concepts
- Parameterised counter as a clock divider
- Synchronising an asynchronous button input
- Self-checking testbench

## Files
- `led_blink.v`: design
- `tb_led_blink.v`: testbench
- `arty_a7.xdc`: pin and clock constraints

## Simulate
Add both files in Vivado and run Behavioral Simulation. The console should print `PASS`.

## Status
- [ ] Simulation
- [x] Constraints (.xdc)
- [ ] Tested on board
