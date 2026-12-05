# Form C: what fixes the Mellin order k of the two-loop kernel? (H-mellin, 2026-12-04)

Bean `qou-l4t2`. Follows [`2026-12-04-formc-c2-structure.md`](2026-12-04-formc-c2-structure.md),
part (iii) and the open hypothesis **H-mellin**.

Lean: [`QOU/Transcendental/MassTheory/FormCMellinOrder.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/FormCMellinOrder.lean)
(no sorry; all 14 theorems depend only on propext, Classical.choice, Quot.sound; no instance,
no axiom, nothing wired into compute; no measured value). Form C, the core definitions, the
axioms and q₀ are unchanged.

**Known.** Δ_B3 = ζ(3) − Li₃(q⁻²) = Σ_{n≥1} (1/n) ∫₀^∞ s (e^{−ns} − e^{−n(s+x)}) ds, x = 2 log q
(`deltaB3_eq_properTime`). This is the transform with proper-time weight s^{k−1} ds/Γ(k), k = 2, of the
shift of the one-oscillator KMS log-partition log Z(y) = Σ e^{−ny}/n (`kmsLogPartition_hasSum`).
**Question.** Do the corpus's own definitions fix k = 2 before Li₃ is compared?

## Summary

| Candidate | Forces k = 2? | Lean | Extra assumption needed |
|---|---|---|---|
| Corpus default: the thermal weight sees **one** per-loop plane (d = 2), with the Clause-A heat-kernel energy (quadratic in momentum) | **No. It gives k = 1** (ζ(2) − Li₂) | `plane_quadratic`, `bosePlane_quadratic_term`, `plane_quadratic_sum` | — |
| (a) thermal heat kernel on S¹ × plane, D = 3 | **Yes, if D = 3**: polylog order = D, so k = D − 1 = 2 | `thermalWinding`, `thermalWinding_power` | (a1) the thermal circle is a direction **transverse** to the integrated plane. Both corpus per-loop-plane hypotheses put the Reeb circle **inside** the plane, which gives D = 2 and k = 1. (a2) q⁻² is a holonomy (fugacity) weight on the winding, with the temperature separate |
| (b) one per-loop plane, energy **linear** in the momentum | **Yes**: k = d = 2 | `plane_linear`, `bosePlane_linear_term`, `deltaB3_eq_plane_linear` | (b1) the plane enters the KMS weight through a **first-order** generator (√Δ or \|D\|), not the Clause-A Laplacian; (b2) the Reeb gap is added linearly, E = \|p\| + x |
| (c) the thermal weight multiplies the **whole** L-loop Schwinger form | **Yes at L = 2**: k = dL/2 = L | `oneLoop_scaling`, `twoLoop_scaling` | (c1) one Bose index scales both loop planes at once, so the insertion is not a one-loop factor, which conflicts with the H-rate reading; (c2) no thermal insertion at L = 1, because the same rule gives ζ(2) − Li₂ there and Form C's one-loop slot H has none |

**H-mellin is not closed.** The corpus definitions by themselves give k = 1, not 2. Each of (a), (b), (c)
gives k = 2 only with one named extra assumption, listed above. None of these assumptions is a
corpus definition. The candidates were not compared numerically. k was fixed by the dimension count
in each case before Li₃ was compared.

## Literature

- D. V. Vassilevich, "Heat kernel expansion: user's manual", Phys. Rep. 388 (2003) 279,
  [arXiv:hep-th/0306138](https://arxiv.org/abs/hep-th/0306138). The flat heat kernel is
  (4πs)^{−d/2}, and the ζ-function is ζ(s) = Γ(s)⁻¹ ∫ t^{s−1} Tr e^{−tL} dt, a Mellin transform.
  The Gaussian momentum integral is the source of the factor s^{−d/2}. Its power is a dimension count
  with exponent d/2 because L is **second order**.
- J. Schwinger, "On gauge invariance and vacuum polarization", Phys. Rev. 82 (1951) 664: proper time,
  1/A = ∫₀^∞ e^{−sA} ds, and more generally A^{−k} = Γ(k)⁻¹ ∫ s^{k−1} e^{−sA} ds. This is `mellin_moment` here.
- L. Dolan, R. Jackiw, "Symmetry behavior at finite temperature", Phys. Rev. D 9 (1974) 3320,
  [doi:10.1103/PhysRevD.9.3320](https://doi.org/10.1103/PhysRevD.9.3320). The finite-temperature
  one-loop effective potential is the sum over Matsubara modes. The thermal part is
  ∫ d^dk log(1 − e^{−βω_k}), the Bose sum Σ e^{−nβω}/n integrated over the spatial momenta.
- J. I. Kapusta, C. Gale, *Finite-Temperature Field Theory*, 2nd ed., CUP (2006), ch. 2–3. A massless
  boson in D = d + 1 dimensions has pressure ∝ T^D Li_D(z). In proper time on S¹_β × ℝ^d, the
  winding-n term is (4πs)^{−D/2} e^{−n²β²/(4s)}, and ∫ ds/s of it is ∝ (nβ)^{−D}. This is `thermalWinding_power`.
- E. Elizalde, *Ten Physical Applications of Spectral Zeta Functions*, 2nd ed., Lecture Notes in
  Physics 855, Springer (2012), [doi:10.1007/978-3-642-29405-1](https://doi.org/10.1007/978-3-642-29405-1).
  It covers ζ-regularisation of partition functions on S¹ × ℝ^d and on tori, and Mellin/Epstein-ζ bookkeeping.
- Ideal quantum gases in arbitrary dimension with dispersion ε ∝ p^σ:
  [arXiv:1502.01360](https://arxiv.org/abs/1502.01360). The grand potential is ∝ Li_{d/σ+1}(z), so the
  polylog order shift is d/σ: **dimension divided by the order of the dispersion**. A
  non-relativistic gas (σ = 2) in d = 2 gives Li₂. A massless gas (σ = 1) in d = 2 gives Li₃.
- Thermal heat kernel: E. Megías, E. Ruiz Arriola, L. L. Salcedo,
  [arXiv:hep-ph/0312133](https://arxiv.org/abs/hep-ph/0312133).
- Multi-loop Gaussian: Bogner–Weinzierl, [arXiv:1002.3458](https://arxiv.org/abs/1002.3458). Integrating L loops in
  d dimensions gives (4π)^{−dL/2} U^{−d/2}, so an overall Schwinger scale s enters as s^{−dL/2}.

**Corpus grep.** I searched `lean/QOU`, `folio/` and `docs/` for proper time, Mellin, winding and the
thermal circle. The existing material is the Gaussian prefactor (`HeatKernelLeadingCoeffGaussian.gaussMass_eq`,
`GaussMassPolarSplit`), the anisotropic plane (`PerLoopPlaneReeb`), the Schwinger measure shape
(`SchwingerMeasureShape`, `BorelProperTimeMoment`), the KMS charge (`FormCThermalCharge`) and the
two-loop Gaussian (`FormCTwoLoopStructure.twoLoopGaussian`). The corpus has **no** existing lemma
that counts dimensions to get a proper-time order. The new file reuses `properTime_moment`,
`exp_two_log` and `twoLoopGaussian`, and follows the polar-coordinates proof of `gaussMass_polar`.

## 1. The rule: the order is a dimension count

`mellin_term`: weight s^{k−1}/Γ(k) on the n-th Bose term gives (1 − e^{−nx})/n^{k+1}. So k is
read off from the power of the Bose index n. `mellinOrder_unique`: n^{−3} forces k = 2.

Integrating a Bose term e^{−nE(p)} over a d-dimensional momentum p, with E ∝ |p|^σ,
multiplies it by n^{−d/σ}. Equivalently, the density of states adds the weight E^{d/σ−1} dE. So

  **k = d_th / σ**, where d_th is the number of momentum dimensions the thermal weight sees
  and σ is the order of the energy in the momentum.

In d = 2 this is proved directly. `plane_radial` gives ∫_{ℝ²} g(|p|) = 2π ∫ r g(r) dr. Then
`plane_quadratic` gives ∫ e^{−n|p|²} = π/n (σ = 2, k = 1), and `plane_linear` gives
∫ e^{−n|p|} = 2π/n² (σ = 1, k = 2). The standard Gaussian fact s^{−d/2} is the case σ = 2.

## 2. What the corpus supplies

- d = 2 per loop. This is the per-loop plane of Clause A.
- σ = 2. The corpus heat kernel on the plane is the Gaussian of the Laplacian, with prefactor
  (4πs)^{−d/2} (`gaussMass_eq`, `leadingCoeff_eq`). That is the only plane operator the corpus uses
  for μ₁.
- d_th = 2: one plane. H-rate reads the slot as H times a **second-loop** insertion μ₁ K, which is one
  plane. Both recorded plane hypotheses (`PerLoopPlaneReeb`, `PerLoopPlaneFibreLine`) put the Reeb
  (thermal) circle **inside** that plane as its angle. So the thermal circle adds no dimension.

So the corpus count is k = 2/2 = **1**. `plane_quadratic_sum` makes this exact. The Bose terms
of the KMS shift, each integrated over one plane with the quadratic energy, sum to
π · Δ_B2, where Δ_B2 = Σ (1 − q^{−2n})/n² = ζ(2) − Li₂(q⁻²). **This is a negative result**: the corpus
definitions alone do not give k = 2.

**Remark on the index n.** `FormCThermalCharge.deltaB3_eq_thermal` reads the n of Δ_B3 as the Reeb
charge, with eigenvalue q^{−2n}. In the proper-time form the n is the **Bose (winding) index** of
log Z_KMS, and the Reeb charge is the occupation number. The two readings coincide only because
both use u^n with the same n. The dimension count uses the Bose index.

## 3. The candidates

**(a) The 3-dimensional thermal heat kernel.** `thermalWinding` states that
∫₀^∞ (4πs)^{−D/2} e^{−a/(4s)} ds/s = Γ(D/2)/(πa)^{D/2}. `thermalWinding_power` states that at
a = (nβ)² this is ∝ n^{−D}. So the polylog order is D and k = D − 1. The count is forced:
D = 3 gives k = 2. D enters only as a dimension. Anisotropic weights on the plane, such as the
horizontal q⁻² weights of `aniso_horizontal`, change the prefactor but not the power of n.

Where (a) needs more than the corpus:

- (a1) D = 3 needs the thermal circle to be **transverse** to the integrated plane. With the per-loop plane
  of `PerLoopPlaneReeb` or `PerLoopPlaneFibreLine`, the angle **is** the Reeb circle. Then
  "Reeb circle × per-loop plane" counts one direction twice: D = 2 and k = 1. `ReebStepReadings` also notes that the
  corpus has one Reeb grading, and that a second independent circle would need a second grading.
  The corpus 3-manifold UT(Σ₄), the Reeb fibre over the surface, does give D = 3 if the
  plane is **horizontal**. But that plane's corpus Laplacian weight is q⁻² (`aniso_horizontal`, a₀ = q²/(4π)),
  so it is not the Clause-A plane behind μ₁. Using it is an identification, not a definition.
- (a2) In the S¹ formula, q⁻² must be a holonomy (fugacity) weight on winding n, with the temperature
  separate. A massive mode with Boltzmann factor e^{−βω} in a Lorentz-invariant theory has energy
  √(p² + ω²). That gives Bessel functions, not Li₃(e^{−βω}). So (a) also needs the gap to be added linearly,
  which is assumption (b2).

**(b) Linear energy in the plane.** `deltaB3_eq_plane_linear`: with E = |p| + x, the Bose terms
integrated over ℝ² sum to exactly 2π · Δ_B3. So k = d/σ = 2/1. The count is forced once σ = 1. Extra
assumptions:

- (b1) the plane modes enter the KMS weight through a **first-order** generator, √Δ or the Dirac |D|.
  The corpus has first-order generators: the KMS step itself uses the derivation ξ, and
  `DiracHorizontalVerticalWeights` has a Dirac operator. But the plane operator it actually uses, in Clause A and μ₁, is the
  second-order Laplacian. Nothing in the corpus says the thermal insertion uses √Δ on the plane.
- (b2) the Reeb gap x is added linearly, E = |p| + x. Then the shift factorises as (1 − e^{−nx}).

**(c) Order = loop number.** `oneLoop_scaling` gives (∫ e^{−nax²})² = π/(na). `twoLoop_scaling` gives
(∫∫ e^{−n(ax² + 2bxy + cy²)})² = π²/(n²(ac − b²)). If the Bose index n scales the whole
Schwinger form, L loops in d = 2 with the Clause-A quadratic energy give n^{−dL/2} = n^{−L}, so
k = L. This uses only corpus ingredients (d = 2, σ = 2), and at L = 2 it gives k = 2. The same Gaussian also
gives one (4π)^{−1} per loop, which is H-fact. Extra assumptions:

- (c1) one thermal weight covers **both** loop planes. Then the insertion is not a factor H × (one-loop
  μ₁K), so this conflicts with the H-rate reading of the slot (one Reeb walk times a second-loop insertion).
  In standard two-loop thermal field theory, the Bose factor sits on one line, not on the whole graph.
- (c2) at L = 1 the same rule gives a thermal term ∝ ζ(2) − Li₂(q⁻²). Form C's one-loop slot
  H = [2]_q μ₁ has none. So (c) needs a further rule: no thermal insertion at one loop. The earlier
  audit's objection ("predicts Li₂ at one loop") therefore stands, but as a precise extra assumption,
  not as a refutation.

## Net

- Proved: the order is k = d_th/σ (in d = 2: `plane_linear`, `plane_quadratic`), and the S¹ × ℝ^{D−1}
  order is D (`thermalWinding_power`). Each candidate's arithmetic is exact.
- Corpus definitions alone (one plane, Clause-A Laplacian) give **k = 1** (`plane_quadratic_sum`).
- k = 2 needs exactly one of these:
  - (a1) a thermal circle transverse to the plane (with (a2)/(b2));
  - (b1) a first-order plane energy (with (b2));
  - (c1) plus (c2): one Bose index on both loops and none at one loop.
- **H-mellin stays open.** It is now sharpened to a choice among these named assumptions. None of
  them is chosen here. Nothing is wired, `FormCPinned` stays open, and Form C and Form B are unchanged.
