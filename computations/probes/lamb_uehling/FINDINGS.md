# Lamb constant, vacuum-polarisation piece −1/5: findings

Preregistration `PREREGISTRATION.md` (pushed in its own commit before the probe and the Lean).
Probe `uehling_probe.py` (exact sympy), output `uehling_probe.out.txt`, witness
`uehling.witness.json`. Lean `QOU/StandardModel/LambUehling.lean`.

- **P1 held.** All ten statements compile lean-direct (exit 0, no sorry); each depends on
  propext, Classical.choice, Quot.sound only. Any commutative ring; no division.
- **P2 held.** Spin-½ moment ∫ ds ρ/s² = 1/5 (m = 1), both in s directly and after β; dispersive
  slope (1/3)(1/5) = 1/15 equals the Feynman slope 2 ∫ x²(1 − x)² = 1/15; certificates
  F(1) − F(0) = 4 and G(1) − G(0) = 1; Lamb bracket exactly −1/5.
- **P3 held.** Spin-0 pair: moment 1/40, ratio 1/8, bracket −1/40.
- **P4.** Premises U-a, U-b, U-c remain open; nothing here derives them.

## Reading

Given the three premises, the −1/5 has no free number left in it. It factors as
(1/3) · (1/4) · (4/5) · (−4) · (3/4):
the 1/3 of the pair weight's normalisation α/3π, the 1/4 of the threshold 4m², the 4/5 of
∫₀¹ β²(3 − β²) dβ, the −4π of the contact term, and the Bethe unit's 4/3. The 4/5 is where the spin
sits: the angle average of the spin-½ pair current is (2/3)(3 − β²) by the same 3⟨cos²θ⟩ = 1 trace
that gives the Bethe 2/3 (`PhotonModeLatticeTrace.three_avg_zz`), and a spin-0 pair gives
(2/3)β², which turns 4/5 into 1/10 and −1/5 into −1/40. So a corpus pair loop that reproduces the
Lamb shift must carry a spin-½ current with the helicity-flip term (1 − β²) sin²θ.

What would make it a derivation. U-c is the Bohr S-state density (thread "Derive Bohr hydrogen
and Zeeman from QOU"). U-a and U-b need the pair loop on the photon line: the electron propagator
(the 11/24 thread is adding a ring-level S = (𝔇 − m)(𝔇² − m²)⁻¹ from `oddDirac_sq`), its trace on
the photon current, and the subtraction at q² = 0. The α/3π normalisation should come out of the
same mode count as the Bethe 2α/3π (thread "Prove the photon mode norm 1/(2ω)").

Not used: the h_q/π ≈ 1/15 coincidence (PR 13809), which is recorded numerology. Nothing wired;
no paper block changes.
