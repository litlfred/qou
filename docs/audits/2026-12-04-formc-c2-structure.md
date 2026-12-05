# Form C: the structure of the two-loop slot c₂ = [2]_q · μ₁² · Δ_B3 (2026-12-04)

Bean `qou-l4t2`. Follows [`2026-12-04-gauss-mass-u1-orbit-conjecture.md`](2026-12-04-gauss-mass-u1-orbit-conjecture.md)
(last section, "Form C: δ = Δ_B₃ in the corpus's thermal language") and
[`2026-12-04-em-mass-conjecture-tests.md`](2026-12-04-em-mass-conjecture-tests.md) §2.

Form C (owner-adopted conjecture, unchanged here):
1/α = q[9][10] + 2/(3π) + αH(1 − h²α) + c₂α², with H = [2]_q μ₁, c₂ = [2]_q μ₁² Δ_B3,
Δ_B3 = ζ(3) − Li₃(q⁻²), μ₁ = 1/(8π) = 1/(π b₁).

Question: does the **shape** of c₂ follow from the thermal reading? Three parts:
(i) two factors of μ₁, (ii) one factor of [2]_q, (iii) the kernel Δ_B3 (polylog order 3).

Lean: [`QOU/Transcendental/MassTheory/FormCTwoLoopStructure.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/FormCTwoLoopStructure.lean)
(no sorry; every theorem depends only on propext, Classical.choice, Quot.sound; no instance,
no axiom, nothing wired into compute; no measured value). Form C, core definitions and q₀ are
unchanged.

## Summary

| Part | Status | Lean | Open step |
|---|---|---|---|
| (i) μ₁² | **Derived up to the one-loop normalisation**: a Gaussian two-loop momentum integral gives one per-loop factor per independent loop, times the inverse Symanzik polynomial. Equivalent to the corpus product rule μ₂ = μ₁². | `twoLoopGaussian`, `oneLoop_plane_factor`, `twoLoop_plane_factor`, `theta_symanzik`, `slot_iff_factorizes` | **H-fact** |
| (ii) [2]_q once | **Partly derived**: closed q-walk paths have weight 1, so the walk enters any closed-loop (diagonal) quantity only through its rate [2]_q, and enters log of the diagonal linearly. Why the slot's prefactor *is* that rate is not derived. | `pathWeight_eq_zpow`, `closedPath_weight_one`, `closedPaths_sum_card`, `oneStep_rate`, `formCc2_eq_H_mul` | **H-rate** |
| (iii) Δ_B3 | **Kernel identified, order not derived**: Δ_B3 is exactly the proper-time transform with weight s ds (Mellin order 2) of the shift of the one-oscillator KMS free energy between the classical and thermal points. Order 2 ⇔ Li₃. Why order 2 is open. | `properTime_moment`, `properTime_term`, `deltaB3_eq_properTime`, `kmsLogPartition_hasSum` | **H-mellin** |

Bookkeeping: `formCc2_eq_carrier` (c₂ is the Lean carrier's `habiroNorm q · (δ/(π b₁))` at
δ = Δ_B3) and `formCc2_eq_H_mul` (c₂ = H · μ₁ · Δ_B3).

## Literature

- **Heat kernel / proper time.** D. V. Vassilevich, "Heat kernel expansion: user's manual",
  Phys. Rep. 388 (2003) 279–360, [arXiv:hep-th/0306138](https://arxiv.org/abs/hep-th/0306138).
  The one-loop effective action is W = −½ ∫ ds/s Tr e^{−sL}; the flat leading coefficient in
  d dimensions is (4πs)^{−d/2}, so a₀ = 1/(4π) per plane (d = 2). Multi-loop: the heat kernel
  expansion is a one-loop tool; at two loops the standard route is Schwinger parameters.
- **Schwinger proper time.** J. Schwinger, "On gauge invariance and vacuum polarization",
  Phys. Rev. 82 (1951) 664. Each propagator is ∫₀^∞ dt e^{−t(k² + m²)}.
- **Multi-loop Gaussian / Symanzik.** C. Bogner, S. Weinzierl, "Feynman graph polynomials",
  Int. J. Mod. Phys. A 25 (2010) 2585, [arXiv:1002.3458](https://arxiv.org/abs/1002.3458);
  S. Weinzierl, *Feynman Integrals* (2022), [arXiv:2201.03593](https://arxiv.org/abs/2201.03593).
  After Schwinger parametrisation the L loop momenta are Gaussian: ∫ ∏ d^dk_i/(2π)^d e^{−kᵀAk}
  = (4π)^{−dL/2} (det A)^{−d/2}, with det A = U the first Symanzik polynomial (sum over spanning
  trees). So **the number of (4π)^{−d/2} factors is the loop number L**; everything
  graph-specific is in U and F. For the θ (sunset) graph U = t₁t₂ + t₁t₃ + t₂t₃.
- **Thermal polylog sums.** J. I. Kapusta, C. Gale, *Finite-Temperature Field Theory:
  Principles and Applications*, 2nd ed., CUP (2006), ch. 2–3: the free energy of a boson mode
  is T log(1 − e^{−βω}) = −T Σ_n e^{−nβω}/n (the Bose sum), and momentum integrals over it give
  polylogarithms: a massless boson in D spacetime dimensions with fugacity z has pressure
  ∝ T^D Li_D(z) (D = 3: (T³/2π) Li₃(z)). In proper time on S¹_β × ℝ^{D−1} the winding-n term
  of the heat kernel is (4πs)^{−D/2} e^{−n²β²/(4s)}, and ∫ ds/s of it gives ∝ (nβ)^{−D}:
  polylog order = D. See also the thermal heat-kernel literature, e.g. E. Megías, E. Ruiz
  Arriola, L. L. Salcedo, [arXiv:hep-ph/0312133](https://arxiv.org/abs/hep-ph/0312133), and
  effective potentials on S¹ × R^d, [arXiv:0809.3195](https://arxiv.org/abs/0809.3195).
- **ζ(3) at two loops in QED** (Petermann 1957, Sommerfield 1957; cited in the tests audit):
  weight 3 at two loops is natural; nothing there fixes this coefficient.
- **Polylog calculus.** L. Lewin, *Polylogarithms and Associated Functions* (1981): d/dx
  Li_s(e^{−x}) = −Li_{s−1}(e^{−x}); Li_s(e^{−x}) = (1/Γ(s−1)) ∫₀^∞ u^{s−2} Li₁(e^{−(x+u)}) du.

What the literature does **not** give: a derivation of c₂ for this model. Standard QED fixes
two-loop coefficients by computing specific graphs; here no graph rules are defined that
produce the thermal insertion.

## Corpus grep (reuse)

- `QOU/MassTheory/EmTwoLoopMeasureConnected.lean`: loop measure (μ₁, μ₂), connected cumulant
  κ₂ = μ₂ − μ₁², corpus product rule μ₂ = μ₁² (θ-graph grammar, audit 2026-07-14),
  `excess_lies_in_connected`. Reused in `slot_iff_factorizes`.
- `QOU/Transcendental/MassTheory/AlphaEmTwoLoopBlochSchwinger.lean`:
  `twoLoop_blochB3_tiling_measure` ((8π)² = (π b₁)²). Reused in `formCc2_eq_carrier`.
- `AlphaEmFormCConditionalContent` (`deltaB3`, `FormCPinned`), `FormCThermalCharge`
  (thermal defect, KMS mean charge = Bose factor = Δ'''), `DeltaB3DilogIntegral`
  (Δ = ∫ Li₂ dt/t), `Core/BlochDefectJet` + `BlochDefectJetAssembly` (exact jet).
- `QOU/MassTheory/PerLoopMeasureBettiRoute.lean` (μ₁ = 1/(π b₁), `routes_agree`),
  `QOU/Core/QWalkHeatFactor.lean` (rate = [2]_q), `QOU/Core/QWalkDoobTransform.lean`.
- `QOU/MassTheory/AlphaEmTwoLoopC2InvariantSet.lean` (bar-parity invariants of candidate
  slots). Paper: `predicted-spectra/alpha-em-specht-exclusion-and-two-loop-monotone*.md`.
- No existing lemma derives μ₁², the [2]_q prefactor or the order of Δ_B3. None found for
  "two-loop proper time" or "Mellin" in `lean/QOU`.

## (i) Why μ₁²

**Proved.** `twoLoopGaussian`: for a > 0, ac − b² > 0,
∫dy ∫dx exp(−(ax² + 2bxy + cy²)) = π/√(ac − b²) (complete the square, translation invariance,
Mathlib's Gaussian integral). With dk/(2π) per coordinate and the per-loop plane d = 2
(coordinates separate; the d = 2 integral is the square of the d = 1 one):

- `oneLoop_plane_factor`: one loop gives a₀ · (1/a), a₀ = 1/(4π);
- `twoLoop_plane_factor`: two loops give a₀² · (ac − b²)⁻¹;
- `theta_symanzik`: for the θ graph, ac − b² = t₁t₂ + t₁t₃ + t₂t₃ = U.

So two factors of the per-loop coefficient a₀ are forced by the two independent loop momenta,
not chosen; the rest is the graph value. With the same per-loop step that turns a₀ into μ₁ at
one loop (½ · Φ on the heat route, or directly 1/(π b₁) on the adopted Betti route,
`routes_agree`), two loops carry μ₁².

`slot_iff_factorizes`: with graph value θ = [2]_q Δ_B3 (≠ 0), a measure with one-loop weight
μ₁ realises c₂ iff μ₂ = μ₁², i.e. κ₂ = 0. So (i) is exactly the corpus product rule.

**Open: H-fact.** *The per-loop normalisation step a₀ ↦ μ₁ applies to each independent loop
of the two-loop slot separately (on the Betti route: each independent cycle of the two-loop
graph is paired with one harmonic-1-form normalisation 1/(π b₁)), and Δ_B3 belongs to the
graph value, not to a connected part of the measure.* By `excess_lies_in_connected`, under the
product rule the graph value must then itself carry Δ_B3 (it is not in ℤ[q, q⁻¹]); that is
the thermal insertion of (iii). H-fact adds nothing beyond the one-loop step except "once per
loop", which the Gaussian theorem supports.

## (ii) Why one factor [2]_q

**Proved.** `pathWeight_eq_zpow`: a path of the q-walk (weight q up, q⁻¹ down) has weight
q^{displacement}. `closedPath_weight_one`, `closedPaths_sum_card`: closed paths have weight 1,
and a sum over closed paths is a q-free count. Hence the diagonal of the walk's heat kernel is

exp(t(qS + q⁻¹S⁻¹ − [2]_q))₀₀ = e^{−[2]_q t} · Σ_m N_m t^m/m!, N_m = #closed m-step paths
(= I₀(2t), q-free).

So the walk enters any vacuum (closed-loop) quantity **only** through its total rate
[2]_q (`oneStep_rate`), and log of the diagonal is −[2]_q t + (q-free): the rate appears
linearly, never squared. `formCc2_eq_H_mul` writes c₂ = H · (μ₁ Δ_B3), one power of H.

What this does and does not give. It rules out a [2]_q² from one Reeb walk (connected
quantities are linear in the rate), which matches the single [2]_q of Form C. It does not
show that the rate multiplies the two-loop slot at all: the walk's own t² log-coefficient is
q-free (log I₀(2t) = t² − t⁴/4 + …), so the walk alone puts no [2]_q at order two.

**Open: H-rate.** *The two-loop slot is the one-loop slot H = [2]_q μ₁ (one Reeb walk, rate
[2]_q) times a rate-free second-loop insertion μ₁ · K, where K is a normalised (KMS) thermal
average and so carries no rate of its own.* With H-rate and H-fact, c₂ = [2]_q μ₁² K.

## (iii) Why Δ_B3 (order 3)

**Proved.** `properTime_moment`: ∫₀^∞ s e^{−rs} ds = 1/r² (Γ(2) = 1).
`deltaB3_eq_properTime` (q > 0, x = 2 log q):

Δ_B3(q) = Σ_{n≥1} (1/n) ∫₀^∞ s (e^{−ns} − e^{−n(s+x)}) ds.

`kmsLogPartition_hasSum`: Σ_{n≥1} e^{−ny}/n = −log(1 − e^{−y}) = log Z_KMS(y), the log
partition function of one Reeb oscillator in the KMS state of σ_q (the state of
`FormCThermalCharge`, whose mean charge is d/dy of this). So, summand by summand,

Δ_B3 = ∫₀^∞ s [log Z(s) − log Z(s + x)] ds,

the proper-time transform with weight s ds (Mellin order 2) of the shift of the KMS free
energy from the classical point (x = 0) to the thermal point. (The interchange of Σ and ∫ is
valid by monotone convergence, all terms ≥ 0; the Lean statement keeps the termwise form.)
This is the same fact as "third antiderivative of the mean charge": mean charge → free energy
is one antiderivative (thermodynamics), and Mellin order 2 is the other two (Cauchy's
repeated-integral formula). Mellin order k gives Li_{k+1}; order 2 is the only one giving the
n⁻³ weight of Δ_B3.

**Open: H-mellin.** *The second-loop insertion K weights the KMS free-energy shift with
proper-time measure s ds/Γ(2), i.e. Mellin order 2.* Candidate reasons in the literature,
recorded and **not chosen** (no numerical comparison was made or used):
(a) D = 3 thermal heat kernel: the winding sum on S¹_Reeb × ℝ² gives Σ u^n/n³ (Kapusta–Gale;
polylog order = spacetime dimension), with S¹ the corpus thermal (Reeb) circle and ℝ² the
per-loop plane; 3 = dim UT(Σ₄), the weight-3 = B₃ remark of the earlier audit.
(b) equivalently, the per-loop plane (d = 2) with linear dispersion in the Reeb charge
(∫ d²k e^{−n|k|} ∝ n⁻²);
(c) Mellin order = loop number L = 2. This would predict Li₂ at one loop, which the corpus
one-loop term does not show, so (c) has no corpus support.
None of (a)–(c) is derived from corpus definitions; (a)/(b) need the identification of the
second loop with the thermal circle × plane, which is a physical identification.

## Net

Derived from definitions and standard mathematics: the loop count of μ₁ (Gaussian/Symanzik),
the linearity of the Reeb walk in its rate, and the exact proper-time/KMS form of Δ_B3.
Three named open steps remain: H-fact (per-loop normalisation once per loop; mild), H-rate
(slot = H × rate-free thermal insertion), H-mellin (Mellin order 2). Together they give
c₂ = [2]_q μ₁² Δ_B3; none is proved, so `FormCPinned` stays open. Nothing is wired; Form C
and Form B are unchanged (`formB_formC_exclusive` still applies).
