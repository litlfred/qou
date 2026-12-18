# Form C: the second-loop insertion is a massless plane field's free-energy shift (2026-12-11)

Bean `qou-l4t2`. Follows [`2026-12-04-formc-c2-structure.md`](2026-12-04-formc-c2-structure.md),
[`2026-12-04-formc-hfact.md`](2026-12-04-formc-hfact.md) and
[`2026-12-04-formc-mellin-order.md`](2026-12-04-formc-mellin-order.md).

Lean: [`QOU/Transcendental/MassTheory/FormCThermalInsertion.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/FormCThermalInsertion.lean)
and its chain of step modules under `FormCThermalInsertion/` (one archimedean step each; the free-energy shift is stated inline as its Bose sum, with no `tsum`-valued definition). No sorry, no axiom, no
instance; nothing is wired into compute; no measured value enters any statement. Form C, the core
definitions, the axioms and q₀ are unchanged. Opened on Carl's tap ("Open PR, Lean + audit, no
wiring", 2026-12-11 14:28Z).

## Question

Form C: c₂ = [2]_q · μ₁ · (μ₁ Δ_B3), with μ₁ = 1/(8π) = 1/(2π g), g = 4, and
Δ_B3 = ζ(3) − Li₃(q⁻²). The earlier audits left three named steps: H-fact-1 (per-loop channel
share), H-rate (the slot is H times a rate-free insertion) and H-mellin (why Li₃). They also showed
that the Clause-A Laplacian on one plane gives Mellin order k = 1 by default. The fit window
cannot decide this. The −0.16σ hit fixes c₂ only to ±42 % ([5.46, 13.34]·10⁻⁴). This audit asks
what fixes the normalisation and the order of the second-loop insertion μ₁ Δ_B3.

## Results (human statements of the Lean)

Write F(z) = ∫_{ℝ²} d²p/(2π)² log(1 − z e^{−|p|}). This is the free-energy density at modular
β = 1 of one Bose oscillator per plane momentum p, with energy |p| and fugacity z on its
occupation number.

1. `planeFreeEnergyShift_eq`: for q > 0, F(q⁻²) − F(1) = Δ_B3(q)/(2π). Lean states the termwise
   Bose sum, using the existing `deltaB3_eq_plane_linear`.
2. `perLoop_measure_angle`: (2π)⁻² · 2π = g · μ₁. The 1/(2π) in μ₁ = 1/(2π g) is the per-loop
   momentum measure, one (2π)^{−d} per loop as in Itzykson–Zuber, times the plane's angular 2π.
   This is the same 2π per-loop period share as in the owner ruling on Kohno dx/y.
3. `insertion_eq_mu1_deltaB3`: [F(q⁻²) − F(1)]/g = μ₁ · Δ_B3(q) exactly, with no leftover factor.
   `formCc2_eq_rate_mu1_insertion`: c₂ = [2]_q · μ₁ · (this insertion).
4. `matsubara_winding_D3`: ∫₀^∞ (4πs)^{−3/2} e^{−n²/(4s)} ds/s = 1/(2π n³). This is the winding-n
   term of the Clause-A heat kernel on S¹ × ℝ² with D = 3 and β = 1.
   `matsubara_eq_plane_linear`: this term equals (2π)⁻² · n⁻¹ · ∫ e^{−n|p|} d²p.
   So the second-order operator on S¹ × plane produces the linear plane energy (the Matsubara sum).
   Candidates (a) and (b1) of the Mellin-order audit are therefore one statement, not two, and no
   first-order operator has to be postulated.

## What stays open (named)

- **T1.** The second-loop insertion is the modular (β = 1) free-energy shift of a massless field on
  the per-loop plane. Its one-particle energy is √Δ of the Clause-A Laplacian, and its Euclidean
  operator lives on S¹_mod × plane. This replaces H-mellin. It is a physical identification, not a
  corpus definition.
- **T2.** q⁻² is a fugacity on the occupation number only. A charged relativistic field would also
  carry an antiparticle term Li₃(q²), which diverges for q > 1. So T2 needs a one-sided charge,
  such as a holomorphic H^{1,0} charge. This is the reading already used in `FormCThermalCharge`.
- **H-fact-1** (1/g per loop) and **H-rate** are unchanged.

Lean carries T1 and T2 as the class `ThermalInsertionIsModularField`, with no instance.
`insertion_of_modularField` gives μ₁ Δ_B3 under it.

## After main of 2026-12-18 (FSC-4 #15387, CR-1 #15398)

- `insertion_matches_haarSunset_connected`: μ₁ times the insertion here is the connected part
  κ = μ₁² Δ_B3 of FSC-4's `haarKmsSunsetLoopMeasure`. The plane-field reading and the flat-torus
  KMS sunset therefore fill the same slot.
- T2 (one-sided fugacity q⁻²) is answered by FSC-4's `two_sided_haar_modular_eigenvalue_factorization`:
  the Haar modular automorphism gives q^{−2n} on the positive-winding power u₁₁ⁿ.
- CR-1's O(ħ_q) π²-cancellation filter separates Li₃ (rational slope 1/96) from the k = 1 Li₂
  alternative, whose O(ħ) term carries log ħ. That gives a second route to the order, independent
  of T1.
- What is left of c₂ is one identification step: the 1/α two-loop connected slot is this thermal
  object. This audit names it T1, and FSC-4 names it `HaarModularSunsetIdentificationPremise`.

## Alternatives recorded, not chosen

With the same measure, a heat-equation insertion (energy |p|², k = 1) gives Δ_B2/(4π) per loop, so
c₂' = [2]_q Δ_B2/(128π²). This was not compared by its miss. For orientation only, at the q₀ pin:
Form C gives c₂ = 8.778·10⁻⁴, the horizontal-plane q² weight gives 1.082·10⁻³, and c₂' = 8.70·10⁻⁴.
All three lie in the ±1σ window. The data cannot choose among them, so only the derivation can.

## Literature

- C. Itzykson, J.-B. Zuber, *Quantum Field Theory* (1980), ch. 6: one d^dk/(2π)^d per loop.
- J. I. Kapusta, C. Gale, *Finite-Temperature Field Theory*, 2nd ed. (2006), ch. 2–3: a massless
  boson in 2+1 dimensions has pressure ζ(3)T³/(2π), and with fugacity it is Li₃(z)T³/(2π).
- L. Dolan, R. Jackiw, Phys. Rev. D 9 (1974) 3320: the Matsubara sum turns the Euclidean
  second-order propagator into on-shell energies with Bose factors.
- D. V. Vassilevich, Phys. Rep. 388 (2003) 279, arXiv:hep-th/0306138: the flat heat kernel is (4πs)^{−D/2}.
- M. Takesaki, *Theory of Operator Algebras II* (2003), ch. VIII: a modular flow is KMS at β = 1,
  so β = 1 is the modular normalisation and not a choice.
