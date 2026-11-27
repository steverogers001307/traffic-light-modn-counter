# Traffic-light controller + mod-N counter

Capstone design doc (digital electronics, Verilog).

Live demo and write-up: https://claude.ai/artifact/75iFiDqrkPnSxXMi34Hfhh

## Overview
A Moore FSM drives red, yellow and green lamps. A parameterized mod-N counter
(default N = 10) measures time in the current state. When the count reaches the
state's duration, the FSM advances and the counter restarts.

## FSM
| State  | Lamps  | Ticks | Next   |
|--------|--------|-------|--------|
| GREEN  | green  | 5     | YELLOW |
| YELLOW | yellow | 2     | RED    |
| RED    | red    | 5     | GREEN  |

Synchronous active-high reset returns to GREEN with count 0. Full cycle = 12 ticks.

## Mod-N counter
Counts 0..N-1 then wraps. Ports: clk, rst, en, count[$clog2(N)-1:0], wrap.
N must be at least the longest state duration.

## Files
- modn_counter.v: parameterized counter
- traffic_light.v: FSM + counter
- tb.v: self-checking testbench (prints PASS or FAIL)

## Simulate
    iverilog -o sim tb.v traffic_light.v modn_counter.v && vvp sim
Open tb.vcd in GTKWave to view waveforms.
