# Preregistration: absolute α formation amplitude (κ) from the oscillator four-body overlap

Written 2026-12-11, before any code for this test exists or runs. Bean qou-q0gw.

## Why

The quasi-spin law S = κ·W_p·W_n fits ratios on four elements, but κ cancels in every
ratio and has only been read off ²¹⁰Po (comparison only). Literature (Mang 1960;
Tonozuka–Arima 1979; Varga–Lovas–Liotta 1992) says a single shell-model configuration
gives a formation probability 1–2 orders of magnitude too small. This test computes it
in the model's own geometry, with no new parameter, to measure that gap exactly. The
same overlap machinery is what a proton–neutron mixing amplitude across N = 126
(audit 2026-12-11 §7–8) would need.

## Model (fixed now)

- Spherical oscillator. ħω from the equal-⟨r²⟩ ball with radius c_fcc·λ̄_π·A^{1/3}
  (Bohr–Mottelson eq. 2-154), as in `alpha_radial_overlap_probe.py`; b = ħc/√(m c² ħω).
- Parent ²¹²Po: ²⁰⁸Pb core ⊗ π(0h9/2)²_{J=0} ⊗ ν(1g9/2)²_{J=0}.
- α internal state: four 0s oscillator orbitals with the same b, spin 0, isospin 0.
- The overlap is taken in exact arithmetic (rationals and square roots, symbolic
  Gaussian integrals), not by quadrature: jj→LS recoupling, projection of each pair
  onto relative 0s, then of the two pair centres of mass onto relative 0s, leaving the
  α–core relative motion in the 22-quantum L = 0 state φ_{11,0}.
- Output: the spectroscopic amplitude c, and the formation amplitude
  F(R) = c·R_{11,0}(R; b_rel), where b_rel = b/√(4·208/212) carries the core recoil.
  Amended before any run (2026-12-11): the probability compared with S_req is the
  reduced width in Wigner units, S_th = R³F(R)²/3 at the touching radius R_t. The plain
  spectroscopic factor |c|² is also reported.

## Checks

- **F0 (sanity):** for (0s)⁴ the code returns c = 1.
- **F1 (sanity, amended before any run, 2026-12-11):** the bracket table is not available
  offline, so the check is internal instead. Projecting a pair onto relative 0s must
  leave exactly one centre-of-mass oscillator state, because oscillator quanta are
  conserved. So the squared norm of the projected cm function must equal the squared
  bracket, exactly.
- **F2 (the gap):** d = log10(S_th / S_req(²¹²Po)) is reported. Expected from the
  literature: −2 ≤ d ≤ −1.
- **F3:** κ counts as derived only if |d| ≤ 0.3. Otherwise the result is a scope-(a)
  negative that measures how much configuration mixing has to supply.

Nothing is tuned after the run; b and the touching radius come from the corpus.
