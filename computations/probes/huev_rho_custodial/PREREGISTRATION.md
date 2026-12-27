# Preregistration — huev_rho_custodial probe (bean qou-huev)

Written 2026-12-25, committed before the probe's first run.

## What the probe does

Exact symbolic arithmetic only (sympy over ℤ[g, g', v, h, W1, W2, W3, B, ...]; integer
enumeration). No measured physical value enters; no floats.

1. **Bidoublet kinetic word.** The Higgs bidoublet is a quaternion Φ (real form of
   `End V = V ⊗ V*`), the vacuum is `Φ₀ = φ·1` (coevaluation). The covariant word is
   `D Φ = L Φ − Φ (g' B k)` with `L = g (W1 i + W2 j + W3 k)`. The probe expands
   `normSq(D(φ·1))` with `φ = v + h` by explicit quaternion multiplication.
2. **Neutral rotation (division-free).** `W3 = g Z + g' A`, `B = −g' Z + g A`,
   `N = g² + g'²`.
3. **Higgs-triplet contrast.** Adds a real `Y = 0` triplet `Δ = v_T k` with word `[L, Δ]`.
4. **Single-multiplet table.** Over `1 ≤ n ≤ 400`, `0 ≤ m ≤ 400` (`n = 2T+1`, `m = 2|Y|`,
   `n ≡ m + 1 mod 2`), lists the pairs with `n² − 1 = 3 m²` (tree-level ρ = 1 for one multiplet
   whose neutral component takes the vev).

## Expected outputs (committed before the first run)

- E1: `normSq(D(φ·1)) − φ²·(g²W1² + g²W2² + (gW3 − g'B)²) = 0` identically.
- E2: after the rotation, `gW3 − g'B = N·Z` exactly, and `W3² + B² = N(Z² + A²)`; the photon
  `A` has zero coefficient in every vertex word.
- E3: the six vertex-word coefficients are
  `m_W²: v²g²`, `HWW: 2vg²`, `HHWW: g²` (per real W1, W2 component, kinetic weight 1) and
  `m_Z²: v²N²`, `HZZ: 2vN²`, `HHZZ: N²` (on the unnormalised Z, kinetic weight N).
- E4: ρ in ring form: `m_W² · N · N − m_Z² · g² = 0` (doublet alone).
- E5: with the triplet: `m_W² · N · N − m_Z² · g² = 4 g² v_T² N²`.
- E6: the Pell list is exactly `(n, m) ∈ {(2, 1), (7, 4), (26, 15), (97, 56), (362, 209)}`;
  triplet `(3, 0)` and `(3, 2)` fail.

Any deviation is reported as is; the expectation is not edited after the run.
