sudo qemu-system-x86_64 -m 512 -enable-kvm -nographic \
  -hda alpine.qcow2 \
  -netdev socket,id=lan,mcast=230.0.0.1:12345,localaddr=127.0.0.1 \
  -device virtio-net-pci,netdev=lan,mac=52:55:00:aa:00:11
