# qou-shaders-native

Runs the compute shaders of [`qou-shaders`](../qou-shaders) through `wgpu` and
checks them against the CPU kernels (design note §10.3; bean `qou-89ez`).

It is outside the root workspace because `wgpu` is a large dependency:

```sh
cd crates/qou-shaders-native && cargo test
```

The tests need a Vulkan, Metal or DirectX 12 device. A container has none, so
install Mesa's software driver first: `apt-get install mesa-vulkan-drivers`.
Without a device the tests fail rather than skip.
