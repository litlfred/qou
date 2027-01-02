# Lamb shift, vacuum-polarisation term 5π/48 at order α(Zα)⁵: findings

Preregistration `PREREGISTRATION.md` (its own commit, before the probe and the Lean). Probe
`uehling_a50_probe.py` (exact sympy, plus an mpmath size check), output
`uehling_a50_probe.out.txt`, witness `uehling-a50.witness.json`. Lean
`QOU/StandardModel/LambUehlingCusp.lean`.

- **P1 held.** All seven statements compile lean-direct (`lean -DautoImplicit=false`, exit 0, no
  sorry); each depends on propext, Quot.sound and at most Classical.choice. Any commutative ring;
  no division; π is any ring element.
- **P2 held, with one correction to the preregistration.** J = ∫₁^∞ w(u)/u⁵ du = 5π/64 exactly,
  both directly and after u = 1/s; the two pieces are ∫₀¹ s²√(1 − s²) = π/16 and
  ∫₀¹ s⁴√(1 − s²) = π/32; the contact moment is 2/5 (the existing −4/15, i.e. −1/5 of the Bethe
  unit). From the exact Schrödinger–Coulomb densities, the (Zα)⁵ coefficient is exactly 5π/48 for
  1S, 2S and 3S, and both coefficients vanish for 2P. **Correction:** the antiderivative written
  in the preregistration for ∫ s⁴c², 24θ − 12(sc³ − s³c) − 64s³c³, is wrong (an algebra slip; its
  endpoint value 12π was right). The probe checks it and reports it failed
  (`cert_L2_F2_as_preregistered: false`); the probe and the Lean use the correct one,
  24θ + 64s⁵c − 32sc + 8(sc³ − s³c). The first certificate held as written.
- **P3 held.** For 2S₁/₂ − 2P₁/₂ in hydrogen the term is +0.242547 MHz (comparison-scale
  constants, reduced mass cubed). The repo-derived Lamb shift moves from 1050.559 to
  1050.802 MHz against 1057.845(9) MHz: the gap goes from −7.29 to −7.04 MHz.
- **P4.** U-a, U-b, U-c, U-d remain premises. The self-energy term at the same order,
  (139/32 − 2 ln 2)π ≈ +6.89 MHz, stays the largest missing piece; it is a virtual-photon loop
  and out under the 2026-11-16 ruling.

## Reading

Given the premises, 5π/48 has no free number left in it. It factors as
(2/3π) · 2 · π · (5π/64) = (4/3)(5π/64): the 2/3π of the spectral form, the 2 of the cusp
(|ψ|² = |ψ(0)|²(1 − 2Zαm r)), the π/(m³u³) of the radial moment ∫ 4πr² e^{−2mur} dr against the
1/π of the S-state density, and J. The π in J comes from the half-circle s = sin θ; the 5/64 is
1/16 + (1/2)(1/32), the second term from the helicity-flip part 1/(2u²) of the spin-½ weight, so
spin again fixes the number. The term needs no new premise about the photon beyond those of the
−1/5: the one addition is the cusp, which the exact Coulomb densities satisfy for every n tested.

Nothing here enters the paper (owner ruling 2026-12-14). The scorecard row for the hydrogen Lamb
shift is unchanged by this step.
