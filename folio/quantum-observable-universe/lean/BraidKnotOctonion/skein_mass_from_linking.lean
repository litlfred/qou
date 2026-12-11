import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Real.Basic
import MathlibExt.QStep
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Ring.Subring.Basic

/-!
# QOU.BraidsKnots.skein_mass_from_linking

Canonical declaration for content block
[`lem:skein-mass-from-linking`](../../../mass-theory/skein-mass-from-linking.md):
*Mass functional on a Skein resolution: linking-energy plus constituent
volume*.  The `lean.ref` URI
`qou:QOU.BraidsKnots.skein_mass_from_linking` resolves here.

**Lemma statement** (from manuscript): evaluating the mass functional
$\mathfrak{m}$ on the terminal Skein resolution of a hadron $H$ gives

$$
  \mathfrak{m}(H)
  =
  Q(q) \cdot \mathfrak{m}(\mathcal{L}_{\mathrm{Hopf}})
  +
  \sum_{i=1}^{n}
  \frac{\mathrm{Vol}(K_i)}{\hbar_q^{2}},
$$

where the first term is the binding energy from linking and the second
is the constituent mass (zero for torus-knot constituents),
$Q(q) \in \mathbb{Z}[q^{\pm 1}]$ is the Skein polynomial of the linking
configuration, and $\hbar_q = 1 - q^{-1}$.

## 2026-09-03 — the previous docstring described a repair that was never made

This module's header used to say:

> *"It does **not** carry the Skein mass identity as a projected field
> (the previous version carried `claim_skein_mass_from_linking` and a
> `def` handing it back — the self-assuming projection forbidden by
> AGENTS.md §3b-cond item 5)."*
>
> *"`skein_mass_from_linking` states the **real** manuscript identity as a
> theorem over the class's data fields; it is unproved (`sorry` +
> manuscript citation per AGENTS.md §1a disposition 2)."*

Neither sentence described the code beneath it.
`SkeinMassFromLinkingContext` **did** carry the identity, as a field
`mass_identity`, and `skein_mass_from_linking` ended not in `sorry` but in
`ctx.mass_identity` — the projection, under prose naming the rule it
violates.  Only the rename `claim_skein_mass_from_linking → mass_identity`
had happened; the *class* docstring recorded that honestly ("carried as an
upstream class field"), and the module docstring above it went on asserting
the opposite.  This is the second file in this drain with that exact shape
(cf. `QOU.Archimedean.knot_operator_selection`), and in both the prose was
the only place the repair existed.

## Why `sorry` (disposition 2) would not have been sound either

With `mass`, `Q`, `mass_Hopf`, `n` and `Vol_K` chosen by the instance, the
identity is **refutable** — `not_skeinMassDecomposition_of_free_data` below
takes `mass = 1` against `Q = mass_Hopf = 0`, `n = 0`, and gets `1 = 0`.  A
`sorry` there would read as "true, not yet proved" over a statement that is
false at freely-chosen data, which is worse than the projection it would
replace.

The lemma is about *the* mass functional evaluated on *the* terminal Skein
resolution of a hadron, not about arbitrary reals, and this development
constructs none of those objects.

## Disposition (2026-09-03): name it, assert nothing on free data (AGENTS.md §1a, disposition 3)

`skein_mass_from_linking` is now a **`Prop`-valued definition over
caller-supplied data**.  A caller who has an actual Skein resolution
supplies its data and takes this as an ordinary hypothesis, and it
constrains them because the data are theirs.

Two things make this a better fit for disposition 3 than
`QOU.BraidKnot.six_term_mass_formula_complete`, where naming the claim
recovered nothing:

* `hbar_q` is no longer free.  `hbarQ q = 1 - q⁻¹` is a definition here, so
  the manuscript's `ℏ_q = 1 − q⁻¹` is encoded **structurally** rather than
  carried as an assumption an instance could satisfy vacuously.
* The torus-knot specialisation is a genuine consequence and is **derived**
  from the named `Prop` as a hypothesis (`skein_mass_torus_constituents`),
  so the file contains a real implication rather than only a schema.

## What is still unencoded, stated rather than implied

The mass functional `𝔪`, the Skein resolution and its terminality, and
`Q` being the **Skein polynomial** of the linking configuration are not
constructed anywhere in this file — `Q` is a real number, not a Laurent
polynomial evaluated at `q`.  They enter only through the hypotheses (T)
and (V) of `skein_mass_from_linking_of_resolution` (see the 2026-12-11
section below).

## 2026-12-11 — the decomposition is now proved from stated hypotheses

The lemma now states its hypotheses: (T) the terminal Skein resolution
of `H` is `Q · L_Hopf + Σ_{i<n} K_i` in a real vector space `M`, (L) the
mass functional is linear on `M`, and (V) it takes the value
`Vol(K_i) / ℏ_q²` on `K_i`.  Under these, `skein_mass_from_linking_of_resolution`
(the `lean.ref`) **proves** the decomposition by linearity; it is no
longer only named.  The `Prop` `skein_mass_from_linking` above remains the
name of the conclusion.  What stays unencoded is the content of (T) and
(V) for an actual hadron: that its Skein resolution has this shape, that
`Q` is the Skein polynomial of the linking configuration, and the volume
value.  These are hypotheses of the lemma, discussed in
`rem:skein-mass-linking-coefficient`, not consequences of it.

Bean `qou-z9ws`.
-/

namespace QOU.BraidsKnots

/-- Aether q-Planck constant `ℏ_q = 1 − q⁻¹`.

A definition rather than a data field with a `hbar_q_def` hypothesis: as a
field an instance chooses `hbar_q` and the constraint merely records the
choice, whereas here the manuscript's relation holds by construction. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/skein-mass-from-linking.md
noncomputable def hbarQ (q : ℝ) : ℝ := QStep.stepBwd q⁻¹

/-- **The claim of `lem:skein-mass-from-linking`**, as a proposition over
caller-supplied data:

`𝔪(H) = Q(q) · 𝔪(L_Hopf) + Σ_{i < n} Vol(Kᵢ) / ℏ_q²`

with `ℏ_q = hbarQ q`.  On free data it is not asserted (see the module
docstring); it is proved from the hypotheses (T), (L), (V) by
`skein_mass_from_linking_of_resolution` below. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/skein-mass-from-linking.md
def skein_mass_from_linking
    (q mass Q mass_Hopf : ℝ) (n : ℕ) (Vol_K : ℕ → ℝ) : Prop :=
  mass = Q * mass_Hopf +
    (Finset.range n).sum (fun i => Vol_K i / hbarQ q ^ 2)

/-- **Torus-knot specialisation** — *derived* from the decomposition rather
than projected.

When every constituent is a torus knot (`Vol(Kᵢ) = 0` for all `i`, the
hyperbolic volume of a torus knot vanishing), the constituent sum drops and
the hadron mass is pure linking energy, `𝔪(H) = Q(q) · 𝔪(L_Hopf)`.

This is the one step the manuscript's proof actually derives, and it is the
reason the decomposition is worth naming: it is a hypothesis something is
proved *from*. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/skein-mass-from-linking-proof.md
theorem skein_mass_torus_constituents
    {q mass Q mass_Hopf : ℝ} {n : ℕ} {Vol_K : ℕ → ℝ}
    (hmain : skein_mass_from_linking q mass Q mass_Hopf n Vol_K)
    (h : ∀ i, Vol_K i = 0) :
    mass = Q * mass_Hopf := by
  simpa [skein_mass_from_linking, h] using hmain

/-- **The decomposition is refutable at freely-chosen data**, which is why
it is named rather than carried as a `sorry`.

At `mass = 1` with `Q = mass_Hopf = 0` and no constituents, it reads
`1 = 0`.  Recorded as a theorem so the module docstring's argument is
checked rather than asserted, and so a later attempt to "finish" this file
by adding a `sorry` over free data fails against a standing
counterexample. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/skein-mass-from-linking.md
theorem not_skeinMassDecomposition_of_free_data :
    ¬ skein_mass_from_linking 2 1 0 0 0 (fun _ => 0) := by
  simp [skein_mass_from_linking]

/-- **`lem:skein-mass-from-linking` from its hypotheses (T), (L), (V).**

    Links are elements of a real skein module `M`.
    * (T) `hT`: the terminal Skein resolution of `H` is
      `Q · L_Hopf + Σ_{i<n} K_i`, Hopf-linked pairs collected with the Skein
      polynomial `Q = Q(q)` and the constituents left unresolved;
    * (L) the mass functional is linear on `M` (`mass : M →ₗ[ℝ] ℝ`);
    * (V) `hV`: `𝔪(K_i) = Vol(K_i) / ℏ_q²`.

    Then the decomposition `skein_mass_from_linking` holds for `𝔪(H)`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/skein-mass-from-linking.md
theorem skein_mass_from_linking_of_resolution
    {M : Type*} [AddCommGroup M] [Module ℝ M] (mass : M →ₗ[ℝ] ℝ)
    (q Q : ℝ) (H L_Hopf : M) (n : ℕ) (K : ℕ → M) (Vol_K : ℕ → ℝ)
    (hT : H = Q • L_Hopf + (Finset.range n).sum K)
    (hV : ∀ i, mass (K i) = Vol_K i / hbarQ q ^ 2) :
    skein_mass_from_linking q (mass H) Q (mass L_Hopf) n Vol_K := by
  unfold skein_mass_from_linking
  rw [hT, map_add, map_smul, map_sum, smul_eq_mul]
  simp only [hV]

/-! ## The terminal-resolution form: `Q(q) ∈ ℤ[q^{±1}]` and linearity only along the resolution

The theorem above takes (L) as a global linear map on the module.  The lemma asks less: the
mass functional need only be additive and homogeneous on the one combination that the
terminal resolution produces, and the proof of the lemma rules out a global skein-linear
mass.  It also asserts that the Hopf coefficient `Q(q)` is a Laurent polynomial with integer
coefficients.  The declarations below encode both: `Q` is the sum over branches of the
products of skein coefficients `±1`, `±(q − q⁻¹)`, shown to be the value at `q` of an element
of `ℤ[T, T⁻¹]`, and (L) is a single equation on the terminal combination. -/

/-- Evaluation `ℤ[T, T⁻¹] → ℝ` at a unit `q` (`T ↦ q`, `T⁻¹ ↦ q⁻¹`). -/
noncomputable def laurentEvalAt (q : ℝˣ) : LaurentPolynomial ℤ →+* ℝ :=
  LaurentPolynomial.eval₂ (Int.castRingHom ℝ) q

/-- A skein coefficient: `±1` (the crossing-change term) or `±(q − q⁻¹)` (the smoothing term)
of `L₊ − L₋ = (q − q⁻¹) L₀`. -/
def IsSkeinFactor (q : ℝˣ) (x : ℝ) : Prop :=
  x = 1 ∨ x = -1 ∨ x = (q : ℝ) - ((q⁻¹ : ℝˣ) : ℝ) ∨ x = -((q : ℝ) - ((q⁻¹ : ℝˣ) : ℝ))

/-- Each skein coefficient is the value at `q` of a Laurent polynomial with integer
coefficients (`1`, `−1`, `T − T⁻¹`, `T⁻¹ − T`). -/
theorem skeinFactor_mem_range (q : ℝˣ) {x : ℝ} (hx : IsSkeinFactor q x) :
    x ∈ (laurentEvalAt q).range := by
  have hh : (q : ℝ) - ((q⁻¹ : ℝˣ) : ℝ) ∈ (laurentEvalAt q).range :=
    ⟨LaurentPolynomial.T 1 - LaurentPolynomial.T (-1), by
      simp [laurentEvalAt, map_sub, LaurentPolynomial.eval₂_T]⟩
  rcases hx with rfl | rfl | rfl | rfl
  · exact Subring.one_mem _
  · exact Subring.neg_mem _ (Subring.one_mem _)
  · exact hh
  · exact Subring.neg_mem _ hh

/-- **The Hopf coefficient is a Laurent polynomial.**  If `Q` is the sum, over the branches of
the resolution that end in a Hopf-linked pair, of the product of the skein coefficients met
along the branch, then `Q = P(q)` for some `P ∈ ℤ[T, T⁻¹]`. -/
theorem skeinCoeff_mem_range (q : ℝˣ) (branches : List (List ℝ))
    (hfac : ∀ b ∈ branches, ∀ x ∈ b, IsSkeinFactor q x) :
    ∃ P : LaurentPolynomial ℤ, laurentEvalAt q P = (branches.map List.prod).sum := by
  have hmem : (branches.map List.prod).sum ∈ (laurentEvalAt q).range := by
    apply Subring.list_sum_mem
    intro y hy
    obtain ⟨b, hb, rfl⟩ := List.mem_map.mp hy
    exact Subring.list_prod_mem _ (fun x hx => skeinFactor_mem_range q (hfac b hb x hx))
  obtain ⟨P, hP⟩ := hmem
  exact ⟨P, hP⟩

/-- **`lem:skein-mass-from-linking` in the form the lemma states.**
* (T) `hT`: the terminal resolution of `H` is `Q · L_Hopf + Σ_{i<n} K_i`, where `Q` is the
  branch sum of products of skein coefficients;
* (L) `hL`: the mass functional `mass : M → ℝ` (any function, not assumed linear) is
  additive and homogeneous on that one combination, with the `K_i` unresolved;
* (V) `hV`: `𝔪(K_i) = Vol(K_i) / ℏ_q²`.

Then `Q = P(q)` for some `P ∈ ℤ[T, T⁻¹]`, and the decomposition `skein_mass_from_linking`
holds for `𝔪(H)`. -/
theorem skein_mass_from_linking_terminal
    {M : Type*} [AddCommGroup M] [Module ℝ M] (mass : M → ℝ)
    (q : ℝˣ) (branches : List (List ℝ))
    (hfac : ∀ b ∈ branches, ∀ x ∈ b, IsSkeinFactor q x)
    (H L_Hopf : M) (n : ℕ) (K : ℕ → M) (Vol_K : ℕ → ℝ)
    (hT : H = (branches.map List.prod).sum • L_Hopf + (Finset.range n).sum K)
    (hL : mass ((branches.map List.prod).sum • L_Hopf + (Finset.range n).sum K)
      = (branches.map List.prod).sum * mass L_Hopf + (Finset.range n).sum (fun i => mass (K i)))
    (hV : ∀ i, mass (K i) = Vol_K i / hbarQ (q : ℝ) ^ 2) :
    (∃ P : LaurentPolynomial ℤ, laurentEvalAt q P = (branches.map List.prod).sum) ∧
    skein_mass_from_linking (q : ℝ) (mass H) ((branches.map List.prod).sum) (mass L_Hopf)
      n Vol_K := by
  refine ⟨skeinCoeff_mem_range q branches hfac, ?_⟩
  unfold skein_mass_from_linking
  rw [hT, hL]
  simp only [hV]

end QOU.BraidsKnots
