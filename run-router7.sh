#!/bin/sh
sudo qemu-system-x86_64 \
  -boot order=d \
  -drive file=day06/router7.img,if=virtio,format=qcow2 \
  -nic user,model=virtio-net-pci,mac=52:55:00:d1:55:03 \
  -netdev socket,id=lan,mcast=230.0.0.1:12345,localaddr=127.0.0.1 \
  -device virtio-net-pci,netdev=lan,mac=52:55:00:d1:55:04 \
  -device i6300esb,id=watchdog0 -watchdog-action reset \
  -bios day06/OVMF.fd -smp 2 -m 4096 -nographic -enable-kvm
