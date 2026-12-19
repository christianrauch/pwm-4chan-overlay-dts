#!/usr/bin/env bash

# use PWM controller 0
C=/sys/class/pwm/pwmchip0

# wait 500ms after setting duty cycle
W=0.5

# enable channel 0
echo 0 > $C/export

# wait 50ms
sleep 0.05

# set period to 20 ms (50 Hz)
echo 20'000'000 > $C/pwm0/period

# start
echo 1 > $C/pwm0/enable


# loop over PWM duty cycles in range 1ms .. 2ms
for value in 1000 1500 2000 1500; do
    echo "$value"000 > $C/pwm0/duty_cycle
    sleep $W
done

# stop
echo 0 > $C/pwm0/enable

# disable channel 0
echo 0 > $C/unexport
