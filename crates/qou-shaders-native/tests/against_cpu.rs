//! The compute shaders against their CPU twins.
//!
//! These need a Vulkan, Metal or DirectX 12 device. In a container, install a
//! software one (`apt-get install mesa-vulkan-drivers`). Without a device the
//! tests fail; they do not pass by skipping.

use qou_shaders::cpu;
use qou_shaders_native::{Csr, Gpu};

/// xorshift64, so that the inputs are the same on every run.
struct Rng(u64);

impl Rng {
    fn next(&mut self) -> u64 {
        self.0 ^= self.0 << 13;
        self.0 ^= self.0 >> 7;
        self.0 ^= self.0 << 17;
        self.0
    }
    fn below(&mut self, n: u32) -> u32 {
        (self.next() % u64::from(n)) as u32
    }
}

#[test]
fn sweep_steps_match_word_for_word() {
    let gpu = Gpu::open().unwrap();
    println!("adapter: {}", gpu.adapter);
    let mut rng = Rng(0x5eed_1234_9876_0001);
    // The largest and the smallest primes the kernel accepts, and one between.
    for p in [2_147_483_647u32, 1_000_003, 2] {
        for rows in [1usize, 63, 64, 65, 5_000] {
            let mut row_ptr = vec![0u32];
            let (mut col_idx, mut vals) = (Vec::new(), Vec::new());
            for _ in 0..rows {
                for _ in 0..rng.below(4) {
                    col_idx.push(rng.below(rows as u32));
                    // Favour residues near p, where u32 additions come closest to overflow.
                    vals.push(if rng.below(2) == 0 { p - 1 } else { rng.below(p) });
                }
                row_ptr.push(col_idx.len() as u32);
            }
            let mut a: Vec<u32> = (0..rows).map(|_| rng.below(p)).collect();
            let mut b = a.clone();
            for _ in 0..3 {
                a = cpu::sweep_step_mod_p(&row_ptr, &col_idx, &vals, &a, p);
                let m = Csr { row_ptr: &row_ptr, col_idx: &col_idx, vals: &vals };
                b = gpu.sweep_step_mod_p(m, &b, p).unwrap();
                assert_eq!(a, b, "p = {p}, rows = {rows}");
            }
        }
    }
}

#[test]
fn subdivision_matches_to_f32_rounding() {
    let gpu = Gpu::open().unwrap();
    let mut rng = Rng(42);
    let mut coord = || rng.below(1 << 20) as f32 / (1 << 20) as f32;
    let tris: Vec<cpu::Tri> = (0..1_000).map(|_| [[0; 3]; 3].map(|v| v.map(|_: i32| coord()))).collect();
    let w = [0.25, 0.4, 0.35];
    let want = cpu::subdivide_expand(&tris, w);
    let got = gpu.subdivide_expand(&tris, w).unwrap();
    assert_eq!(want.len(), got.len());
    // Coordinates are below 1; three products and two sums stay within 4 rounding steps,
    // with or without fused multiply-add.
    for (a, b) in want.iter().flatten().flatten().zip(got.iter().flatten().flatten()) {
        assert!((a - b).abs() <= 4.0 * f32::EPSILON, "{a} {b}");
    }
}
