#!/bin/sh

pip3 install gdown

wget https://qemu-advent-calendar.org/2023/download/day06.tar.gz
tar zxf day06.tar.gz

gdown 1jE1WIeQJI1T8GkTi9Id8atU7OiAcpDWT
gdown 1HB8pfECZeItb-YvxsD4DbAtVFoxdGYII

sudo apt update && sudo apt install qemu-system-x86 -y