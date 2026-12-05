# Is the 4π of a₀ the photon's U(1) orbit volume? (conjecture, not adopted)

**Date:** 2026-12-04 · **Bean:** `qou-l4t2` · **Status:** exploration of a conjecture Carl
stated and has **not adopted**. Nothing here is wired into compute or the paper, and nothing
links it to μ₁: that needs Φ (the owner-gated 08a2 Gauss–Manin step).

**Conjecture (C-orbit).** In a₀ = 1/(4π) = t/M(t), the 4π is the photon's U(1) orbit volume
2π times a heat factor 2t.

## Literature first

- Polar coordinates and the Gaussian: Mathlib `integral_comp_polarCoord_symm`
  (`Mathlib/Analysis/SpecialFunctions/PolarCoord.lean`), the same route Mathlib uses for
  `integral_gaussian`.
- Sphere volumes vol(S^{d−1}) = 2π^{d/2}/Γ(d/2) and the Gaussian factorisation
  (4πt)^{d/2} = vol(S^{d−1}) · ∫₀^∞ r^{d−1} e^{−r²/4t} dr: G. B. Folland, "How to integrate a
  polynomial over a sphere", Amer. Math. Monthly 108 (2001) 446–448.
- Heat-kernel leading term (4πt)^{−d/2}: Minakshisundaram–Pleijel (1949);
  Berline–Getzler–Vergne (1992) Ch. 2. The 1/(16π²) of four-dimensional one-loop integrals is
  this coefficient at d = 4 (Peskin–Schroeder §A.4, the Wick-rotated d⁴ℓ measure).
- S¹ ≅ U(1), S³ ≅ SU(2) as Lie groups, and these (with S⁰) are the only spheres that are Lie
  groups: Samelson (1940), via the Hopf/Adams classification of H-space spheres.
- Corpus: `HeatKernelLeadingCoeffGaussian` (Clause A), `GaussMassLatticeTheta` (4πt as the
  q → 1 theta limit), `EmTwoLoopMeasureConnected` (the rival ladder reading μ₁ = 1/(π b₁)),
  `EmCouplingBringZeroMode` (b₁ = 8 from the Bring tiling).

## Result 1 (Lean, sorry-free): M(t) = 2π · 2t, angle first

`QOU/Transcendental/MassTheory/GaussMassPolarSplit.lean`:

- `gaussMass_polar`: M(t) = ∫ over (0,∞) × (−π,π) of r e^{−r²/4t}.
- `gaussMass_angle_radius`: M(t) = (radial integral) × (angle length), by Fubini.
- `angleLength_eq`: the angle factor is 2π, the length of the circle ℝ/2πℤ.
- `radialMass_eq`: the radial factor ∫₀^∞ r e^{−r²/4t} dr is 2t, **derived** from
  M(t) = 4πt by dividing out 2π (not computed separately).
- `gaussMass_split`: the three together. Axioms: `propext, Classical.choice, Quot.sound`.

So the decomposition the conjecture names is a theorem: 4πt is exactly (length of the angle
circle) × (radial heat factor). What stays a conjecture is the physical identification of
that angle circle with the photon's U(1) gauge orbit.

## Result 2 (math): which factor is canonical

- **The 2π is convention-free.** It is the Haar length of S¹ = U(1) with the angle normalised
  so that the period is 2π, and it is the same in every time convention.
- **The 2 is a time convention.** a₀ = t/M(t) = t/(2π · 2t) = 1/(2π · 2): the t cancels, and the
  2 comes from the "4" in e^{−r²/4t}, i.e. from the analyst's heat equation ∂_t = Δ. With the
  probabilist's ∂_t = ½Δ the kernel is e^{−r²/2t}, M = 2πt, and a₀ = 1/(2π). (In Lean this is
  `gaussMass_eq` at t/2.) So under C-orbit, the 2 in "2t" is not a particle datum; it is the
  normalisation of the Laplacian, which the corpus fixes as ∂_t = Δ.

## Result 3 (math): what C-orbit predicts for the other gauge groups

The factorisation holds in every dimension d: (4πt)^{d/2} = vol(S^{d−1}) · R_d(t).

| d | angle sphere | as a Lie group | (4π)^{d/2} = vol × radial (t = 1) |
|---|---|---|---|
| 2 | S¹ | U(1) | 4π = 2π · 2 |
| 4 | S³ | SU(2) | 16π² = 2π² · 8 |

- d = 4 gives the familiar 1/(16π²) loop factor, and its angle sphere S³ is the group manifold
  of SU(2). So the orbit reading extends to the weak group with no new input: "16π² =
  vol(SU(2)) × 8".
- SU(3) has dimension 8 and is not a sphere (only S⁰, S¹, S³ are Lie groups). A flat Gaussian
  therefore never produces an SU(3) orbit volume as its angular factor. Under C-orbit the
  gluon's per-loop measure cannot come from the same mechanism; it would need a different
  source (for example a Weyl-integration or Haar factor). This is a prediction of the
  conjecture, not a result about the model.

## Result 4: comparison with the rival reading μ₁ = 1/(π b₁)

Both readings give μ₁ = 1/(8π). Written with the U(1) circle pulled out:

- **Ladder reading:** 8π = π b₁ = 2π · g, with g = 4 the genus of Bring's surface (b₁ = 2g).
- **Orbit reading:** 8π = 2 · 4π = 2π · (2 channels × 2), with the 2 of the heat convention.

So both put the same 2π in front. They differ only in what the cofactor 4 is: the genus g = 4,
or channels × time convention = 2 × 2. These agree numerically only because g = 4 = 2 · 2;
neither is derived from the other, and nothing here chooses between them. A test that could
separate them: change the genus (the ladder 4 moves) or change the Laplacian normalisation
(the orbit 4 moves while the U(1) 2π stays). No measured value is used to compare them.

## What this does not do

- It does not adopt C-orbit, and it does not change μ₁, q₀ or any compute.
- It does not touch Φ / 08a2 (`GermPeriodShare`), which still carries μ₁.

## QA

- Lean (lean-direct, LEAN_NUM_THREADS=1): `QOU.Transcendental.MassTheory.GaussMassPolarSplit`
  OK, sorry-free, standard axioms. Added to `QOU.lean`.
- Transcendental: the file lives in `QOU/Transcendental/`.

## Addendum: the 2 as [2]_q, and preference as a sign (Carl, 2026-12-04 2:17–2:18 PM)

Carl: "2 is a normalisation → [2]_q as part of a probability-like reading?" and "of two choices
gives a preference; preference is what corresponds to the … sign".

`QOU/Core/QWalkHeatFactor.lean` (Core, no ℝ, sorry-free): the lattice Laplacian is the
nearest-neighbour walk with step weights 1, 1. With weights q (step +1) and q⁻¹ (step −1):

- total rate and variance rate are both q + q⁻¹ = [2]_q (`rate_eq`, `secondMoment_eq`);
- the drift is q − q⁻¹ (`firstMoment_eq`), the **preference** between the two choices;
- at q = 1: variance rate 2, drift 0, i.e. the heat factor of ∂_t = Δ (`secondMoment_at_one`);
- under the inversion q ↦ q⁻¹ the rate is unchanged (`secondMoment_inv`) and the drift changes
  sign (`firstMoment_inv`).

As probabilities the two steps have p± = q^{±1}/[2]_q, and the drift per step is
(q − q⁻¹)/(q + q⁻¹) = tanh ħ. So its sign is sign(ħ), the one bit the bar involution flips. It
is the same even/odd split as the inversion parity of the Bloch-defect jet.

**Caution (not adopted):** replacing 2t by [2]_q t would give a₀ = 1/(2π[2]_q). Form C already
has H = [2]_q/(8π), so the two [2]_q would cancel. That changes a core formula and needs
Carl's own tap. The diffusive limit of the q-walk is not formalised.

### Two braid steps that close to a loop (Carl, 2:18 PM) and the χ card

Carl: "two braid steps to define something that closes to loop (like neutrino)". Card answer
(~19:18Z): the preference corresponds to the **chirality bit χ**, as a conjecture.

The corpus neutrino is the unknot: the empty word on one strand, with ν_L and ν_R^σ told apart
by framing, not by knot type. The two steps of the walk are the two Markov stabilisations of
that unknot: σ₁ (weight q) or σ₁⁻¹ (weight q⁻¹) on two strands. Each one closes to the unknot,
with framing +1 or −1. Summed with their weights they give q + q⁻¹ = [2]_q. This is also the
quantum trace of K = diag(q, q⁻¹) on the two-dimensional representation, i.e. the loop value
(quantum dimension) of the unknot. So:

- **"two choices → a loop":** the loop value [2]_q is the sum over the two stabilisations
  (`QWalkHeatFactor.rate_eq`). At q = 1 it is the heat factor 2.
- **"preference → a sign":** the weighted difference q − q⁻¹ is bar-odd (`firstMoment_inv`).
  It reverses exactly when the framing ±1, and so ν_L ↔ ν_R^σ, is swapped. Reading it as χ is
  the conjecture (owner card). χ's **value** stays open: q > 1 fixes sign(ħ), but whether
  that sign is "left" is a convention the corpus has not fixed.

**Bridge to the corpus Markov trace (Lean, `QOU/StandardModel/QWalkNeutrinoStabilisation.lean`).**
With z_D = q³/(q²+1) (`NeutrinoUnknotSweedlerLift.stab_markov_diff_and_ratio`):

- `firstMoment_eq_stab_diff`: τ_M(σ₁) − τ_M(σ₁⁻¹) = q − q⁻¹. The walk's preference **is** the
  framed-stabilisation difference of the neutrino unknot.
- `stab_sum_eq`: the sum τ_M(σ₁) + τ_M(σ₁⁻¹) = (q⁴+1)/(q(q²+1)), **not** [2]_q. Correction to
  the paragraph above: [2]_q is the sum under the *unnormalised* weights q, q⁻¹ (the quantum
  trace of K). The corpus Markov trace is normalised so that the writhe-corrected value is
  1/[2]_q (`jones_writhe_normalised_eq`). So the sign/preference matches the corpus exactly,
  and the magnitude [2]_q matches only before Markov normalisation.

Not adopted into compute or core.

### Compute impact of 2 ↦ [2]_q (probe, Carl 2:28 PM)

`computations/probes/heat_factor_q2/heat_factor_q2_impact.py` (output `.txt`), Form C at the
proton pin q₀. With the variant μ₁ = 1/(4π[2]_q), H = 1/(4π) exactly and c₂ = Δ/(16π²[2]_q).

| reading | H | 1/α shift vs main | [comparison only] vs CODATA |
|---|---|---|---|
| main, μ₁ = 1/(8π) | [2]_q/(8π) | 0 | −0.024 ppb |
| variant, μ₁ = 1/(4π[2]_q) | 1/(4π) | −23.1 ppb | −23.1 ppb |

The variant changes one-loop H by the factor 2/[2]_q (−0.54 %), which moves 1/α by
−3.2·10⁻⁶. That is the compute impact. It is **not** used to decide status: by the owner's
standing rule, alternatives are never chosen by their miss. The status rests on derivation
alone. The variant is unwired because one step is unproved: that the corpus heat kernel is
the diffusive limit of the q-walk. The walk's variance rate [2]_q is proved
(`QWalkHeatFactor.secondMoment_eq`).

### Toward deriving the step "the corpus heat kernel is the q-walk"

Literature/corpus first. The corpus already defines a q-heat equation:
`information-theory/q-gaussian-solves-q-heat.lean` (`prop:q-gaussian-solves-q-heat`). On
Reeb-invariant data, −Δ_q reduces to q⁻²∇², so ∂_t G_q = q⁻² ∇² G_q, and

  G_q(t, x) = (4π q⁻² t)^{−n/2} exp(−q²|x|²/(4t)),  variance n·t/q².

So the corpus's own deformation of the heat factor is a **time rescaling by q⁻²**, not 2 ↦ [2]_q.
At n = 2 its leading coefficient is t·G_q(t, 0) = q²/(4π). Consequences:

- The step "corpus heat kernel = q-walk with rate [2]_q" is **not** what the corpus has. As
  written, the corpus q-heat equation contradicts it: q² ≠ [2]_q/2 = cosh ħ. Also, q² is not
  bar-invariant, while [2]_q is.
- Clause A (`HeatKernelLeadingCoeffGaussian`) uses the q = 1 kernel. If the per-loop measure
  were read from the corpus q-heat kernel instead, a₀ = q²/(4π) and μ₁ = q²/(8π). That is a
  third reading. Its compute impact (probe, information only): 1/α moves by +989 ppb.
- What is derivable: a symmetric q-walk whose rate is [2]_q **and** whose drift is removed
  would need weights normalised by the bar involution. The corpus Reeb reduction instead
  picks the one-sided factor q⁻². Which one the per-loop measure uses is a modelling choice
  (core definition, owner's tap). It is not settled by compute.

### Explore both kernels (owner card ~19:30Z) and the exact q-walk (Carl 2:30 PM)

`QOU/Transcendental/MassTheory/HeatKernelQDeformations.lean`: corpus q-heat a₀ = q²/(4π)
(not bar-invariant, `qHeat_inv`); q-walk CLT reading a₀ = 1/(2π[2]_q) (bar-invariant,
`qWalk_inv`). Both equal 1/(4π) at q = 1.

`QOU/Core/QWalkDoobTransform.lean` (Core, no ℝ): **the exact q-walk heat kernel.**
`doob_transform`: L_q(q^{−n}g) = q^{−n}(Δ_flat g − ([2]_q − 2)g). The q-walk is the flat walk,
conjugated by the ground state q^{−n}, plus a constant mass [2]_q − 2 = (q−1)²/q
(`massTerm_eq`). The mass is bar-invariant and vanishes at q = 1. On the diagonal the
conjugation cancels, so:

- **a₀ stays flat** (1/(4π) on ℝ²). The derivation does not support the 2 ↦ [2]_q reading of
  a₀. That reading was the CLT width, which folds the drift into the variance.
- **[2]_q − 2 is a mass / potential**, entering at a₁.

**Electrical network (Carl 2:31 PM).** `detailed_balance`: the walk is reversible for
π(n) = q^{2n}. `conductance_eq`: as a network it has conductances c(n, n+1) = q^{2n+1}.
Symmetrising by √π = q^n (`groundState_sq`) gives unit resistors plus a **leak to ground** of
conductance [2]_q − 2 at each node, i.e. the screened Laplacian Δ − ([2]_q − 2). Its Green
function decays like q^{−|n|} = e^{−ħ|n|}, so the screening length is 1/ħ (the roots of
λ + λ⁻¹ = [2]_q are λ = q^{±1}). The corpus already uses the unit-resistor side (the
Kirchhoff index of the Bring sunset, `bring-heat-trace-remark`). The q-deformation adds the
ground leak.

### Corpus q-heat vs q-walk: same three-term shape (Carl 2:32 PM)

The corpus q-Laplacian (`q-laplacian-expansion`) is
Δ_q = q⁻²Δ + q⁻¹(1 − q⁻¹)·[spatial × Reeb cross terms] + (1 − q⁻¹)²Δ_ξ.
The exact q-walk generator, after `doob_transform`, is
(flat diffusion) + (drift q − q⁻¹, removed by the ground state q^{−n}) − (mass q(1 − q⁻¹)²).

So the two have the same shape: diffusion + a first-order cross/drift term + a
(1 − q⁻¹)²-type mass. "∂ₜ = q⁻²Δ" (`prop:q-gaussian-solves-q-heat`) is the corpus Δ_q
restricted to **Reeb-invariant** data, where the cross and spin terms vanish. Only the overall
q⁻² on the diffusion survives, and that is why its a₀ is q²/(4π). The q-walk keeps the
diffusion at weight 1 and puts q into drift and mass. The a₀ difference is exactly this
overall factor q⁻² on the diffusion term. Matching the two needs the walk's clock
rescaled by q⁻², or the Reeb sector kept. That is a modelling choice, not yet derived.

Downstream of the corpus q-heat equation (grep of `uses`): `q-heat-equation-unique`, the
Peter–Weyl q-heat kernel, `brane-tower-q-laplacian-decay`, `bring-heat-trace-remark`,
`sdp-regime-switch-interpretation`. None of them feeds the α_EM compute, and the
Reeb-invariant q-Gaussian is used only in information-theory.

Pressure reading of the drift: π(n) = q^{2n} = e^{2ħn} is the Boltzmann weight of a linear
potential. The drift is a uniform force (a constant pressure gradient, 2ħ per site in units of
temperature). The Doob transform removes it, leaving the ground leak. Exact kernel (Feller,
*An Introduction to Probability Theory*, Vol. II, §II.7): P_t(n) = e^{−[2]_q t} q^n I_n(2t).

**Coefficient check (Lean, `drift_on_corpus_clock`, `mass_on_corpus_clock`).** Run the q-walk on
the corpus clock q⁻²t, so that its diffusion term is q⁻²Δ. Then its drift is
q⁻¹(1 − q⁻¹)·(1 + q⁻¹) and its mass is q⁻¹(1 − q⁻¹)². Against the corpus Δ_q:

- The prefactor of the corpus cross term, q⁻¹(1 − q⁻¹), appears exactly, times (1 + q⁻¹).
- The spin factor (1 − q⁻¹)² appears exactly, times q⁻¹.

So the walk matches the corpus Δ_q **iff** the cross operator acts as (1 + q⁻¹) and Δ_ξ acts
as q⁻¹ on the sector the walk sees. Checking that needs the corpus eigenvalues of
L_ξ / Δ_ξ on the lowest Reeb charge, which is the next step. Not derived yet, nothing wired.

**Result of the check (corpus eigenvalues).** `q-heat-kernel-peter-weyl-proof`: Δ_ξ^{(q)} acts on
a Jucys–Murphy cell of content c by (q − q⁻¹)²[c][c+1]. That is 0 at c = 0 and (q − q⁻¹)²[2]_q
at c = 1, and it never equals the q⁻¹ that the walk would need: the needed value is ≈ 1 near
q = 1, while every corpus value is O(ħ²). So on the corpus's own spectrum the q-walk mass is
**not** the spin term. Caveat: that block's Δ_ξ^{(q)} carries its own (q − q⁻¹)², and the
expansion block puts a (1 − q⁻¹)² in front of Δ_ξ, so the two corpus normalisations may
differ. This is recorded as a mismatch under the stated normalisations, not a refutation.

### Resolved: the corpus Reeb Laplacian **is** the q-walk (Carl 2:37 PM, "keep exploring")

`q-heat-kernel-peter-weyl` defines the Reeb-holonomy Laplacian as
Δ_ξ^{(q)} = (q − q⁻¹)⁻² Σ_k (q H_k + q⁻¹ H_k⁻¹ − (q + q⁻¹)), with H_k the Jucys–Murphy elements.
Each summand is the q-walk generator q·S + q⁻¹·S⁻¹ − [2]_q with the step operator S replaced
by H_k. Lean (`QWalkDoobTransform`):

- `qWalkGen_character`: on the character n ↦ zⁿ the walk generator acts by its symbol
  q z + q⁻¹ z⁻¹ − [2]_q.
- `walkSymbol_jm`: at the JM eigenvalue z = q^{2c} the symbol is (q^c − q^{−c})(q^{c+1} − q^{−c−1}),
  which is exactly the corpus content factor (q − q⁻¹)²[c][c+1].

So, up to the corpus clock (q − q⁻¹)⁻², the corpus Reeb dynamics is the q-walk, with H_k as its
step. This corrects the "mismatch" above. That check compared the walk's mass with the
(1 − q⁻¹)² prefactor of the three-term expansion block, which normalises Δ_ξ differently
(classical L_ξ). The Peter–Weyl block states directly that "the Reeb part of Δ_q enters with
weight 1" and that the spatial part contributes q⁻²|k|².

How the two readings fit together in the corpus:

- **Horizontal (spatial) direction:** ∂ₜ = q⁻²Δ, i.e. `prop:q-gaussian-solves-q-heat`.
- **Reeb (fibre) direction:** the q-walk, with weight 1 and clock (q − q⁻¹)⁻². Its Doob mass
  appears as the content eigenvalues, not as a change of a₀.

Observation, not adopted: the Reeb fibre is a circle (`reeb-charge-circle`,
`reeb-u1-five-roles`). So the q-walk runs on the same U(1) whose length 2π is the angle factor
in M(t) = 2π · 2t. Under C-orbit, the photon's U(1) orbit and the q-walk would be the same
circle.

Open for a₀ (owner's call, card of ~19:30Z: explore both): the per-loop surface ℝ² of
Clause A is spatial, so the corpus would give it q⁻² (a₀ = q²/(4π)). Clause A at present
takes q = 1. Nothing wired.

### Reeb-plane class (owner card ~19:38Z) and what the literature adds (Carl 2:39 PM)

`QOU/Transcendental/MassTheory/PerLoopPlaneReeb.lean` (sorry-free):

- `anisoMass_eq`: with axis weights w₁, w₂, M = 4πt√(w₁w₂).
- `anisoLeadingCoeff_eq`: a₀ = 1/(4π√(w₁w₂)).
- Weights (q⁻², q⁻²), the horizontal plane: a₀ = q²/(4π) (`aniso_horizontal`).
- Weights (1, q⁻²), one Reeb axis and one horizontal axis: a₀ = **q/(4π)** (`aniso_mixed`).
- Class `PerLoopPlaneReeb wAngle wRadial` (no instance): both weights are 1, which gives
  Clause A's 1/(4π) (`leadingCoeff_of_reeb`, `eq_flat_of_reeb`).

**Literature.** Sub-Riemannian manifolds with transverse symmetries, where the Reeb field
commutes with the horizontal Laplacian, are the setting of Baudoin–Bonnefont, "The
subelliptic heat kernel on SU(2)" (Math. Z. 2009, arXiv:0802.3320), Baudoin–Wang, "The
subelliptic heat kernel on the CR sphere" (arXiv:1112.3084), and Baudoin–Garofalo (transverse
symmetries). There the full Laplacian is L_H + ρT² (T the Reeb field), the two pieces commute,
and the heat kernel factorises as e^{tρT²}·e^{tL_H}. That is the corpus structure: horizontal
q⁻²Δ and the Reeb q-walk. With ρ → 0 (pure sub-Laplacian; Gaveau 1977, Heisenberg group) the
small-time diagonal changes **power** (t^{−Q/2}, Q the homogeneous dimension), so "a₀ = t·K"
needs a nonzero Reeb weight. The corpus gives that weight as 1.

**What follows (derivation, not a choice).** Assume the factorisation, that the per-loop
plane's angle is the Reeb circle, and that its radius is horizontal. Then the corpus weights
give a₀ = q/(4π), **not** the flat 1/(4π). The owner's class asserts instead that the radial
weight is 1. So `radial_unrescaled` is exactly the open point: it holds iff the radial axis is
**not** horizontal. Compute impact of q/(4π) (probe, information only): see the table.
Nothing wired. The cross terms q⁻¹(1 − q⁻¹) of Δ_q, which would break the factorisation, are
not analysed here.

### Dirac / Lagrangian fix horizontal vs vertical (Carl 2:55 PM)

`QOU/Core/DiracHorizontalVerticalWeights.lean` (Core, sorry-free). The corpus Dirac operator
D_∇ = q⁻¹∇ + ħ_q ι_ξ∇. With ∇ = ∇_H + ∇_V:

- `dirac_split`: D_∇ = q⁻¹∇_H + ∇_V. The Reeb direction has weight exactly 1 (`convex_pair`,
  q⁻¹ + ħ_q = 1), and every other direction has weight q⁻¹.
- `squared_weights`: in D² (Lagrangian / Laplacian) the weights are q⁻² and 1. This matches
  the Peter–Weyl block and the three-term expansion. In the leading symbol on orthogonal axes
  the H–V cross term vanishes. The expansion's cross terms come from splitting ∇ against
  ι_ξ∇ instead, and they recombine into (q⁻¹ + ħ_q)² = 1 on the Reeb part.
- `dirac_breaks_J`: the corpus cone (`bring-cone-reeb-quaternionic-twist`) is complex, and
  J pairs the radial direction r∂_r with ξ. D_∇ gives ξ weight 1 and r∂_r weight q⁻¹, so it
  breaks J on the fibre line by exactly ħ_q.

**Consequence.** Take the per-loop plane to be the fibre line of O(−1) over Bring's curve,
with the angle being the Reeb circle (C-orbit) and the radius being r. Then the Dirac weights
give (1, q⁻²), and so a₀ = q/(4π) (`PerLoopPlane.aniso_mixed`). The owner's class
`PerLoopPlaneReeb` (radial weight 1) would need D to be J-invariant on that line, and the corpus
D is not. So, read literally, the corpus Dirac operator **contradicts** `radial_unrescaled`
on the fibre line, by ħ_q. Two ways out remain open (owner's call, nothing changed):

1. The per-loop plane is not the fibre line. For example, both axes are Reeb-like, or the
   radius is the heat-time scale (on a cone, r ~ √t), not a spatial axis.
2. The flat Clause A is kept as is, and the ħ_q gap is a correction at the next order.

**Owner card ~19:57Z: "Record both, wire none".** `PerLoopPlaneFibreLine` (angle weight 1, radial
weight q⁻²) gives a₀ = q/(4π) (`leadingCoeff_of_fibreLine`). It sits beside `PerLoopPlaneReeb`
(a₀ = 1/(4π)), and `reeb_fibreLine_agree_iff` shows the two agree iff q = 1. Neither has an
instance, and Clause A is unchanged.

### What is downstream of "radial weight 1", and how to resolve the clash (Carl 2:57 PM)

**Downstream chain.** Radial weight 1 gives the flat a₀ = 1/(4π). That is Clause A
(`HeatKernelLeadingCoeff`). With the per-channel ½ (`schwinger-measure-unit`) and Φ
(`GermPeriodShare`) it gives μ₁ = 1/(8π) (`perLoop_eq_inv_eight_pi`). That feeds H = [2]_q/(8π),
the one-loop term of α_EM in Forms B and C, and c₂ = [2]_q μ₁² Δ_B3. In Lean the consumers are
`AlphaEmConditionalReduction`, `AlphaEmDysonChain` and `AlphaEmBlochCatalanConditionalDischarge`.
In the paper, 16 blocks carry 8π, among them `em-coupling-fixed-point`, `schwinger-measure-unit`,
`em-coupling-bring-zero-mode`, `fine-structure-observation`, `sm-params-gauge-couplings` and
`sm-params-higgs`. The compute scripts hard-code `[2]_q/(8π)`.

**A second, independent route to 8π already exists.** `em-coupling-fixed-point-derivation-status`
uses 8π = π b₁ = π dim H¹(Bring), and `EmTwoLoopMeasureConnected` uses μ₁ = 1/(π b₁). That
route counts harmonic 1-forms. It uses no heat kernel and no plane, so the radial-weight
question never arises on it.

**Ways to resolve it.**

1. *Separate the routes.* Take μ₁ from π b₁, which is topological and has no plane. Clause A
   and the plane classes then become an explanation of the 4π, not an input to compute.
   Nothing downstream changes. Open point: the two routes agree only because g = 4 = 2·2.
2. *Let Φ decide.* The plane is exactly what Φ (the 08a2 Gauss–Manin step, owner-gated) must
   map the germ period onto. Resolving Φ fixes the plane.
3. *Re-examine the Dirac operator.* The ħ_q J-breaking comes from D = q⁻¹∇ + ħ_q ι_ξ∇, which
   singles out ξ but not Jξ = r∂_r. A J-symmetric D (weight 1 on the whole complex fibre line)
   would make radial weight 1 a theorem. That is a core-definition change.
4. *Accept the fibre line.* Then a₀ = q/(4π) and μ₁ = q/(8π), which changes downstream
   compute. That is a core change.

### All four routes explored (Carl 2:59 PM "explore alll"; card ~19:59Z: separate routes)

1. **Separate routes (adopted by owner card).** `QOU/MassTheory/PerLoopMeasureBettiRoute.lean`:
   b₁ = 2 − χ = 8 comes from the tiling, so μ₁ = 1/(p·b₁) = 1/(8p) (`bettiMeasure_eq`). The flat
   heat route gives the same value (`routes_agree`), and the two coincide iff g = 4
   (`agree_iff_genus_four`). The fibre-line heat value q/(8p) agrees with the Betti value iff
   q = 1 (`fibreLine_agree_iff`). μ₁ no longer depends on the plane, and compute is unchanged.
2. **J-symmetric Dirac: not a core change.** `DiracHorizontalVerticalWeights`: the corpus
   D_∇ is defined on A with one Reeb derivation and has **no radial direction**. Its two cone
   extensions, `coneDiracH` (radial weight q⁻¹) and `coneDiracJ` (radial weight 1, J-symmetric),
   both restrict to D_∇ (`cone_extensions_restrict`) and differ by ħ_q∇_R
   (`cone_extensions_diff`). So the earlier "contradiction" came from an unstated choice of
   extension. The corpus does not fix the radial weight, and choosing `coneDiracJ` would be a
   new cone definition, not a change to `def:categorical-dirac-operator`.
3. **Let Φ decide.** `QOU/Transcendental/MassTheory/PerLoopPlaneFromPhi.lean` (no instance of
   `GermPeriodShare` added). If Φ holds, μ₁ is the Betti value, and the plane's angle is the
   Reeb circle, then the radial weight is 1 (`radial_weight_of_phi`). The fibre line then
   forces q = 1 (`fibreLine_refuted_by_phi`). So for q ≠ 1, at most two of {Φ, the Betti route,
   the fibre line} hold. **Φ plus the adopted Betti route selects the Reeb plane and
   `coneDiracJ`.**
4. **Accept the fibre line.** a₀ = q/(4π) and μ₁ = q/(8π). That is incompatible with the
   adopted Betti route (item 1) and, for q ≠ 1, with Φ plus the Betti route (item 3).
   Downstream it would rewire H, c₂, three Lean consumers and 16 paper blocks. The compute
   impact (probe, information only) is +469 ppb.

**Consistent picture:** Betti route (adopted) + Reeb plane + J-symmetric cone extension. Φ
remains the only open input linking it to the heat kernel. Nothing is wired.

### Form C: δ = Δ_B₃ in the corpus's thermal language (owner card ~20:26Z)

`QOU/Transcendental/MassTheory/FormCThermalCharge.lean` (sorry-free):

- `deltaB3_eq_thermal`: Δ_B₃(q) = Σ_{n≥1} (1 − σ_q|_{A_n})/n³, where σ_q = φ_{q⁻²} is the
  corpus thermal step (`def:reeb-thermal-circle`: the Haar-state modular automorphism, KMS at
  unit inverse temperature), A_n is Reeb weight n, and n⁻³ = |ξ|⁻³.
- `kmsMeanCharge_eq`: in the KMS state of σ_q with one mode per weight n ≥ 0, the mean Reeb
  charge is ⟨ξ⟩ = 1/(q² − 1).
- `kmsMeanCharge_eq_bose`: that is 1/(eˣ − 1) at x = 2ħ, which is exactly Δ_B₃''' (the exact
  jet, PRs 11449/11455/11459).

**Reading.** Δ_B₃ is the triple x-antiderivative of the KMS mean Reeb charge, fixed by the
classical-point data Δ(0) = 0, Δ'(0) = ζ(2) and Δ'' ~ log x. Form C's open identification
(`FormCPinned`) becomes the statement that the two-loop slot is the triple proper-time
antiderivative of the mean thermal charge. This narrows the claim but does not prove it.
Why three antiderivatives (weight 3 = B₃ = dim of the Bring link UT(Σ₄)) is the open
question. It is not derived.

## Update: exact q-walk kernel and the Φ period step (2026-12-04, late)

- `QOU/Transcendental/MassTheory/QWalkHeatKernel.lean` (proved, standard axioms only):
  P_t(n) = e^{−[2]_q t} qⁿ I_{|n|}(2t); Σₙ P_t(n) zⁿ = exp(t(qz + q⁻¹z⁻¹ − [2]_q));
  total mass 1; Doob factorisation P_t = qⁿ e^{−([2]_q−2)t} P_t^{flat};
  diagonal P_t(0) = e^{−[2]_q t} I₀(2t); [2]_q − 2 = (q−1)²/q.
  Sources: Feller Vol. II §II.7; Watson §2.1, §3.7; Doob 1984.
- `QOU/Transcendental/MassTheory/PhiVanishingCyclePeriod.lean` (proved, standard axioms only):
  the π in μ₁ = 1/(π b₁) and the π in a₀ = 1/(4π) both come from the 2πi period of dq/q;
  the Φ equation holds iff there are g = 4 vanishing cycles (2 channels × 2).
  Still open: the Mumford degeneration link and the Kohno dx/y normalisation.
  No `GermPeriodShare` instance is added. Details: `docs/audits/2026-12-04-phi-germ-route-step.md`.
- Nothing is wired into compute.
