sudo qemu-system-x86_64 -enable-kvm -nographic -smp 2 -m 2048 \
  -drive file=debian.qcow2,if=virtio,format=qcow2 \
  -netdev socket,id=lan,mcast=230.0.0.1:12345,localaddr=127.0.0.1 \
  -device virtio-net-pci,netdev=lan,mac=52:55:00:aa:00:10
