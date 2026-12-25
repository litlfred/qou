# Lamb constant, vacuum-polarisation piece −1/5: findings

Preregistration `PREREGISTRATION.md` (pushed in its own commit before the probe and the Lean).
Probe `uehling_probe.py` (exact sympy), output `uehling_probe.out.txt`, witness
`uehling.witness.json`. Lean `QOU/StandardModel/LambUehling.lean`.

- **P1 held.** All eleven statements compile lean-direct (exit 0, no sorry); each depends on
  propext, Classical.choice, Quot.sound only. Any commutative ring; no division.
- **P2 held.** Spin-½ moment ∫ ds ρ/s² = 1/5 (m = 1), both in s directly and after β; dispersive
  slope (1/3)(1/5) = 1/15 equals the Feynman slope 2 ∫ x²(1 − x)² = 1/15; certificates
  F(1) − F(0) = 4 and G(1) − G(0) = 1; Lamb bracket exactly −1/5.
- **P3 held.** Spin-0 pair: moment 1/40, ratio 1/8, bracket −1/40.
- **P4.** Premises U-a, U-b, U-c remain open; nothing here derives them.

## Reading

Given the three premises, the −1/5 has no free number left in it; each algebraic step is
certified separately (`uehling_chain` composes the last four), and the link from an
antiderivative certificate to its integral is the informal step. It factors as
(1/3) · (1/4) · (4/5) · (−4) · (3/4):
the 1/3 of the pair weight's normalisation α/3π, the 1/4 of the threshold 4m², the 4/5 of
∫₀¹ β²(3 − β²) dβ, the −4π of the contact term, and the Bethe unit's 4/3. The 4/5 is where the spin
sits: the angle average of the spin-½ pair current is (2/3)(3 − β²), from 3⟨cos²θ⟩ = 1
(`three_avg_cos_sq`, the argument of `PhotonModeLatticeTrace.three_avg_zz`), and the weight is
ρ = (3/4) β ⟨current⟩ (the 3/4 is part of premise U-b, with the α/3π). The spin-0 current is
(1/2) β² sin²θ in the same normalisation, average (1/3)β², so ρ₀ = β³/4, which turns 4/5 into 1/10
and −1/5 into −1/40. So a corpus pair loop that reproduces the
Lamb shift must carry a spin-½ current with the helicity-flip term (1 − β²) sin²θ.

What would make it a derivation. U-c is the Bohr S-state density (thread "Derive Bohr hydrogen
and Zeeman from QOU"). U-a and U-b need the pair loop on the photon line: the electron propagator
(the 11/24 thread is adding a ring-level S = (𝔇 − m)(𝔇² − m²)⁻¹ from `oddDirac_sq`), its trace on
the photon current, and the subtraction at q² = 0. The α/3π normalisation should come out of the
same mode count as the Bethe 2α/3π (thread "Prove the photon mode norm 1/(2ω)").

A sharper route for U-a and U-b together: the vacuum polarisation is the A-quadratic part of
log det(D_A + m). Its F² term (heat-kernel a₂) gives the α/3π, and its F□F term (a₃) gives the
slope 1/15. The spin-½ curvature term ½c(F) in D_A² is what turns −1/40 into −1/5. The operator
identity is now in Lean (PR 14740: `TwistedCellDirac.dirac_sq_clifford`, `dirac_sq_spin`;
`OddDirac.oddDirac_hodge_sq_curved`). The heat-kernel coefficients themselves are not, so U-a and
U-b would reduce to one premise: "the Uehling slope is the a₃ F□F coefficient of D_A²".

Scope. The contact form is leading order in Zα (the next Uehling terms are O(α(Zα)⁵)), it is
for S states only, and reduced-mass factors are left out, as in the Bethe unit itself.

Review. An independent reviewer re-derived every number (verdict: sound with fixes). Fixed: the
spin-0 normalisation (a factor 2 between the Lean angle average and ρ₀), the unstated 3/4 in U-b,
the claim that the cos² trace came from `three_avg_zz` (now proved here), the uncomposed chain
(`uehling_chain`), the sign convention of Π and these scope caveats.

Amendments to the preregistration's wording (it is left unedited): U-b includes the factor 3/4 in
ρ = (3/4) β ⟨current⟩; the sign of Π(q²) quoted there is the BLP § 114 convention (q² < 0
spacelike), and only δV < 0, an extra attraction, is used.

Not used: the h_q/π ≈ 1/15 coincidence (PR 13809), which is recorded numerology. Nothing wired;
no paper block changes.
