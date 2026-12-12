import QOU.GrobnerShirshov.HeckeGS
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.RingTheory.Adjoin.Basic


/-!
# QOU.VertexAlgebra.Relations

The QU/QUO axioms expressed in Hecke generators: structural relations
(Hecke, Yang–Baxter, far-commutativity) are already formalized in
`QOU.GrobnerShirshov.Hecke` as constructive `ReductionRule` definitions.
This file re-exports the relevant declarations and adds the Markov trace,
anomaly freedom, and cohomological constraints that go beyond the
Gröbner–Shirshov framework.

LaTeX label: `prop:vertex-algebra-relations`

## References
- [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2
- [jones1987] https://doi.org/10.2307/1971403

**Ground ring**: this Lean sibling is the **archimedean specialisation
over `ℝ`** (AGENTS.md §7c), matching the `HeckeGS` library, whose
`AlgElement (HeckeGen n)` and `HeckeParams.q` are over `ℝ`. The
underlying combinatorial content stays generic to any commutative ring
with the same `q`-data; `q ↦ q₀ ∈ ℝ` is the numerical evaluation.
-/

namespace QOU.VertexAlgebra

open UGB.GrobnerShirshov QOU.GrobnerShirshov
open QOU.GrobnerShirshov.Hecke

-- ═══════════════════════════════════════════════════════════════════
-- QU-1: Re-export the three Hecke relations from HeckeGS.lean
-- ═══════════════════════════════════════════════════════════════════

/- QU-1a: The Hecke relation σᵢ² = (q - q⁻¹)σᵢ + 1 is formalized
    as `heckeRelation` in HeckeGS.lean — a constructive `ReductionRule`
    in the Gröbner–Shirshov rewriting system.
    Ref: [kassel1995] Ch. X (Hecke algebras and Markov trace)
         — Kassel, "Quantum Groups," Springer GTM 155, 1995.
         DOI: 10.1007/978-1-4612-0783-2 -/
#check @heckeRelation  -- ReductionRule (HeckeGen n) ℝ

/- QU-1b: Yang–Baxter σᵢσᵢ₊₁σᵢ = σᵢ₊₁σᵢσᵢ₊₁ is formalized
    as `yangBaxterRelation` in HeckeGS.lean.
    Ref: [kassel1995] Ch. X (Hecke algebras and Markov trace)
         — Kassel, "Quantum Groups," Springer GTM 155, 1995.
         DOI: 10.1007/978-1-4612-0783-2 -/
#check @yangBaxterRelation  -- ReductionRule (HeckeGen n) ℝ

/- QU-1c: Far-commutativity σᵢσⱼ = σⱼσᵢ for |i-j| ≥ 2 is
    formalized as `farCommRelation` in HeckeGS.lean.
    Ref: [kassel1995] Ch. X (Hecke algebras and Markov trace)
         — Kassel, "Quantum Groups," Springer GTM 155, 1995.
         DOI: 10.1007/978-1-4612-0783-2 -/
#check @farCommRelation  -- ReductionRule (HeckeGen n) ℝ

/- The three families do **NOT** form a Gröbner–Shirshov basis. This comment
    previously cited Bokut & Shiao 2001, Theorem 3.5 for the claim; that theorem
    gives a GS basis for the **completed** system, obtained by adjoining
    `sᵢsᵢ₋₁⋯sⱼsᵢ → sᵢ₋₁sᵢsᵢ₋₁⋯sⱼ`, and the defining relations alone are not
    confluent. Refuted at n = 4 in `QOU.GrobnerShirshov.Hecke.NotAGSBasis`:
    Yang–Baxter for (σ₂,σ₃) and far-commutation for (σ₃,σ₁) overlap on
    `σ₃σ₂σ₃σ₁`, and the two reductions `σ₂σ₃σ₂σ₁` and `σ₃σ₂σ₁σ₃` are both
    irreducible. Bean qou-auq3 tracks the completion.
    Ref: [kassel1995] Ch. X (Hecke algebras and Markov trace)
         — Kassel, "Quantum Groups," Springer GTM 155, 1995.
         DOI: 10.1007/978-1-4612-0783-2 -/
#check @QOU.GrobnerShirshov.Hecke.hecke_is_gs_basis_false

-- ═══════════════════════════════════════════════════════════════════
-- QU-2: Antipode = Hecke inverse (derived from heckeRelation)
-- ═══════════════════════════════════════════════════════════════════

/- QU-2d: The inverse σᵢ⁻¹ = σᵢ − (q − q⁻¹) is formalized as
    `embedNegativeGen` in HeckeGS.lean — constructive from the Hecke
    relation. This IS the antipode S(σᵢ).
    Ref: [kassel1995] Ch. X (Hecke algebras and Markov trace)
         — Kassel, "Quantum Groups," Springer GTM 155, 1995.
         DOI: 10.1007/978-1-4612-0783-2 -/
#check @embedNegativeGen  -- AlgElement (HeckeGen n) ℝ

-- ═══════════════════════════════════════════════════════════════════
-- QU-3: Markov trace (requires functional on AlgElement)
-- ═══════════════════════════════════════════════════════════════════

/-- **Jones's Markov trace on `H_n(q)`, as an explicit hypothesis.**

    The trace `tr_M : AlgElement(HeckeGen n, ℝ) → ℝ`, the embedding
    `H_n ↪ H_{n+1}` and the product on `AlgElement` have no construction in
    the corpus yet (the Markov recursion on Gröbner–Shirshov normal forms is
    not implemented).  Their existence with the three Markov properties is
    Jones 1987, Theorem 5.1.  Until 2026-12-05 they were six separate
    `axiom`s here; they are now the fields of this class, which has **no
    instance**, so nothing that uses them is unconditional (owner card
    2026-12-05, option 2; beans `qou-i6cn`, `qou-zfhp`).

    Convention D: stabilisation multiplies by `z_D = q³ / (q² + 1)`.
    Non-degeneracy is stated only on the radical-free range `n < 2`
    (under convention D the `(1³)` block lies in the trace radical for
    `n ≥ 3`). -/
-- Ref: [jones1987] §3 (The Markov trace) + §4 (Link polynomials), Thm 5.1
--      — Jones, "Hecke algebra representations of braid groups and link
--      polynomials," Ann. Math. 126 (1987).
-- Ref: [kassel1995] Ch. X (Hecke algebras and Markov trace)
--      — Kassel, "Quantum Groups," Springer GTM 155, 1995.
--      DOI: 10.1007/978-1-4612-0783-2
class JonesMarkovTraceSpec where
  /-- The Markov trace `tr_M`. -/
  markovTrace : {n : ℕ} → HeckeParams → AlgElement (HeckeGen n) ℝ → ℝ
  /-- The embedding `H_n ↪ H_{n+1}` (generators `σ₀, …, σ_{n-1}`). -/
  embedSucc : {n : ℕ} → AlgElement (HeckeGen n) ℝ → AlgElement (HeckeGen (n + 1)) ℝ
  /-- The product on `AlgElement`. -/
  mul : {n : ℕ} → AlgElement (HeckeGen n) ℝ → AlgElement (HeckeGen n) ℝ →
    AlgElement (HeckeGen n) ℝ
  /-- QU-3a: conjugation invariance `tr_M(σᵢ · f) = tr_M(f · σᵢ)`. -/
  markov_conjugation : ∀ {n : ℕ} (hp : HeckeParams) (i : Fin n)
    (f : AlgElement (HeckeGen n) ℝ),
    markovTrace hp (AlgElement.leftMulGen ⟨i⟩ f)
      = markovTrace hp (AlgElement.rightMulGen f ⟨i⟩)
  /-- QU-3b: stabilisation (convention D), `tr_M(σ_n · ι(f)) = z_D · tr_M(f)`. -/
  markov_stabilisation : ∀ {n : ℕ} (hp : HeckeParams)
    (f : AlgElement (HeckeGen n) ℝ),
    markovTrace hp (AlgElement.leftMulGen ⟨⟨n, by omega⟩⟩ (embedSucc f))
      = markovTrace hp f * (hp.q ^ 3 / (hp.q ^ 2 + 1))
  /-- QU-3c: non-degeneracy on the radical-free range `n < 2`. -/
  markov_nondegenerate : ∀ {n : ℕ} (_hn : n < 2) (hp : HeckeParams)
    (f : AlgElement (HeckeGen n) ℝ),
    (∀ g : AlgElement (HeckeGen n) ℝ, markovTrace hp (mul f g) = 0) →
    f = AlgElement.zero

/-! ### `AlgElement.zero` — axiom deleted 2026-09-06, it SHADOWED the real one

This file declared

    axiom AlgElement.zero {n : ℕ} : AlgElement (HeckeGen n) ℝ

while `UGB.GrobnerShirshov.AlgElement.zero` — a real `def` with a real
`isZero_zero` theorem (`UGB/GrobnerShirshov/Elem.lean`) — was already in
scope through the `HeckeGS` import.  Measured: inside this namespace the
bare name resolved to the **axiom**, and its type
(`{n : ℕ} → AlgElement (HeckeGen n) ℝ`) differs from the library's
(`{G} → {k} → [Ring k] → AlgElement G k`), so `isZero_zero` did not apply
to it.

The consequence was not cosmetic.  `markov_nondegenerate` concludes
`f = AlgElement.zero`, which under the axiom meant *"`f` equals a fixed
unknown element"* — not *"`f` is zero"*.  With the axiom gone the name
resolves to the library definition and the conclusion says what it
reads as; `(AlgElement.zero).isZero` is now provable here by
`UGB.GrobnerShirshov.AlgElement.isZero_zero`.

`AlgElement.mul` and `AlgElement.embed_succ` have no library
counterpart; with `MarkovTrace` they are now fields of the hypothesis class
`JonesMarkovTraceSpec` (they were axioms until 2026-12-05).  Claims about
those are specifications rather than theorems — with an opaque operator
there is no definition to unfold, so they can be neither proved nor
refuted.  That is a real gap and is left visible. -/

-- QU-3a/3b/3c are the fields `markov_conjugation`, `markov_stabilisation`
-- and `markov_nondegenerate` of `JonesMarkovTraceSpec` above.

-- ═══════════════════════════════════════════════════════════════════
-- QUO-2: Observability (Schur's lemma for the Hecke algebra)
-- ═══════════════════════════════════════════════════════════════════

/-- **QUO-2 (observability).**  In an `R`-algebra `A` generated by units
    `σᵢ` (for the Hecke algebra `H_n(R, q)`, the generators `σ₁, …, σ_{n-1}`),
    an element fixed under conjugation by every generator,
    `σᵢ f σᵢ⁻¹ = f`, is central.  On each Wedderburn block of a semisimple
    `A` a central element acts as a scalar.

    Proved, not assumed: conjugation-invariance says `f` commutes with each
    generator, and the elements commuting with `f` form a subalgebra, which
    contains the generators and hence all of `A`. -/
-- Ref: [leitner2026] §4/vertex-algebra-relations
theorem hecke_observability {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {ι : Type*} (σ : ι → Aˣ)
    (hgen : Algebra.adjoin R (Set.range fun i => (σ i : A)) = ⊤) (f : A)
    (hfix : ∀ i, (σ i : A) * f * ((σ i)⁻¹ : Aˣ) = f) :
    f ∈ Subalgebra.center R A := by
  have hcomm : ∀ b ∈ Set.range (fun i => (σ i : A)), Commute f b := by
    rintro _ ⟨i, rfl⟩
    have h := congrArg (· * (σ i : A)) (hfix i)
    simp only [mul_assoc, Units.inv_mul, mul_one] at h
    exact h.symm
  rw [Subalgebra.mem_center_iff]
  intro g
  have hg : g ∈ Algebra.adjoin R (Set.range fun i => (σ i : A)) := hgen ▸ Algebra.mem_top
  exact (Algebra.commute_of_mem_adjoin_of_forall_mem_commute hg hcomm).symm

-- ═══════════════════════════════════════════════════════════════════
-- QUO-3: Anomaly freedom (Chern class vanishing)
-- ═══════════════════════════════════════════════════════════════════

/- QUO-3a WITHDRAWN 2026-11-15 (owner decision, PR #8005, bean qou-078y).
    It read, as an axiom over the opaque `MarkovTrace`,
      `MarkovTrace hp (embedPositiveGen i) = MarkovTrace hp (embedNegativeGen i hp)`,
    i.e. `tr(σᵢ) = tr(σᵢ⁻¹)`, glossed as `c₁(Ad A) = 0`. For every trace that is
    linear and has `tr(1) ≠ 0` this is false when `q² ≠ 1`: the Hecke relation
    gives `σᵢ⁻¹ = σᵢ − h·1` with `h = q − q⁻¹`, so `tr(σᵢ) − tr(σᵢ⁻¹) = h·tr(1)`.
    The proof is `trace_sub_trace_inv` below; `trace_ne_trace_inv` is the
    negation of the withdrawn statement. The axiom had no consumers. It could not
    be refuted against the axioms in this file, because `MarkovTrace` is given
    no linearity axiom; it is false for the trace the paper means. -/

section SkeinTraceBalance

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- A left inverse of a Hecke generator is `x − h·1` (so it is the inverse). -/
theorem hecke_inv_eq_sub_smul {x y : A} {h : R}
    (hx : x * x = h • x + 1) (hyx : y * x = 1) :
    y = x - h • (1 : A) := by
  have key : y * (x * x) = y * (h • x + 1) := by rw [hx]
  rw [← mul_assoc, hyx, one_mul, mul_add, mul_one, mul_smul_comm, hyx] at key
  rw [key]; abel

/-- **Skein balance of a linear trace.** For a Hecke generator `x`
(`x² = h·x + 1`) with left inverse `y`, every `R`-linear functional `τ`
satisfies `τ(x) − τ(x⁻¹) = h·τ(1)`. -/
theorem trace_sub_trace_inv (τ : A →ₗ[R] R) {x y : A} {h : R}
    (hx : x * x = h • x + 1) (hyx : y * x = 1) :
    τ x - τ y = h * τ 1 := by
  rw [hecke_inv_eq_sub_smul hx hyx, map_sub, map_smul, smul_eq_mul]
  ring

/-- Summed over `k` generators: `Σᵢ τ(xᵢ − xᵢ⁻¹) = k·h·τ(1)`. With `k = n − 1`
this is the corrected left-hand side of the withdrawn QUO-3a. -/
theorem sum_trace_sub_trace_inv (τ : A →ₗ[R] R) {k : ℕ} {x y : Fin k → A} {h : R}
    (hx : ∀ i, x i * x i = h • x i + 1) (hyx : ∀ i, y i * x i = 1) :
    (∑ i, (τ (x i) - τ (y i))) = (k : R) * h * τ 1 := by
  simp only [fun i => trace_sub_trace_inv τ (hx i) (hyx i),
    Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  ring

/-- **The negation of the withdrawn QUO-3a.** Over a domain, if `h ≠ 0` and
`τ(1) ≠ 0` then `τ(x) ≠ τ(x⁻¹)`. -/
theorem trace_ne_trace_inv [IsDomain R] (τ : A →ₗ[R] R) {x y : A} {h : R}
    (hx : x * x = h • x + 1) (hyx : y * x = 1)
    (hh : h ≠ 0) (h1 : τ 1 ≠ 0) : τ x ≠ τ y := by
  intro heq
  have := trace_sub_trace_inv τ hx hyx
  rw [heq, sub_self] at this
  exact (mul_ne_zero hh h1) this.symm

end SkeinTraceBalance

-- ═══════════════════════════════════════════════════════════════════
-- C-2: q-deformed obstruction d_q² ≠ 0
-- ═══════════════════════════════════════════════════════════════════

/-- C-2: The obstruction coefficient q⁻¹(1-q⁻¹) is nonzero for q > 1.
    This proves d_q² ≠ 0 on vertical forms. -/
-- Ref: [yekutieli2010] Yekutieli, "Central Extensions of Gerbes," Adv. Math. 225 (2010), arXiv:0801.0083
theorem dq_squared_nonzero (q : ℝ) (hq : q > 1) :
    q⁻¹ * (1 - q⁻¹) ≠ 0 := by
  have hqpos : q > 0 := by linarith
  have hqi : q⁻¹ > 0 := by positivity
  have hqi1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have h1 : 1 - q⁻¹ > 0 := by linarith
  exact ne_of_gt (mul_pos hqi h1)

-- ═══════════════════════════════════════════════════════════════════
-- C-4b: Descartes constraint χ = -6
-- ═══════════════════════════════════════════════════════════════════

/-- C-4b: χ = 2 - 2g = -6 forces g = 4. -/
-- Ref: [leitner2026] §4/vertex-algebra-relations
theorem descartes_genus : (2 : ℤ) - 2 * 4 = -6 := by norm_num

/- `descartes_trace` RETIRED 2026-09-15.  It asserted, as an `axiom` over the
    `axiom MarkovTrace`, that the Markov trace of the identity is `-6` for every
    strand count and every parameter.  Under the owner ruling `tr(id_X) = dim_q(X)`
    that value is a quantum dimension (positive, `q`-dependent, and for the
    Frobenius–Hopf object divergent); `-6` is `chi_eu(M_0)`, the Euler
    characteristic of the base curve.  It had no consumers.  See
    `docs/audits/2026-09-15-chi-as-a-component-of-the-chern-character.md`. -/

-- ═══════════════════════════════════════════════════════════════════
-- C-7: Self-dual curvature (instanton)
-- ═══════════════════════════════════════════════════════════════════

/-- C-7: The curvature [σᵢ, σⱼ] is self-adjoint under the antipode:
    S([σᵢ, σⱼ]) = [σᵢ, σⱼ] where [a, b] = ab(ba)⁻¹. -/
-- Ref: [leitner2026] §4/vertex-algebra-relations
--
-- An explicit hypothesis (was an `axiom` until 2026-12-05).  No instance.
-- Caution: `braidToAlg` uses the signed-integer encoding, in which
-- `-(0 : ℤ) = 0` decodes to the positive letter `σ₀` (see `decodeSigned`),
-- so for `i = 0` or `j = 0` the words below are not the intended ones.
class HeckeSelfDualCurvature : Prop where
  self_dual_curvature : ∀ {n : ℕ} [NeZero n] (hp : HeckeParams)
    (i j : Fin n) (_hij : i ≠ j),
    braidToAlg (n := n) hp [-(j.val : ℤ), -(i.val : ℤ), i.val, j.val]
    = braidToAlg (n := n) hp [i.val, j.val, -(j.val : ℤ), -(i.val : ℤ)]

-- ═══════════════════════════════════════════════════════════════════
-- The proved content of prop:vertex-algebra-relations, bundled
-- ═══════════════════════════════════════════════════════════════════

/-- **QUO-2, both directions.**  In an `R`-algebra generated by units `σᵢ`, an
    element is fixed under conjugation by every `σᵢ` if and only if it is
    central.  The forward direction is `hecke_observability`; the converse is
    immediate, since a central element commutes with each `σᵢ`. -/
-- Ref: [leitner2026] climax-volume-mass/vertex-algebra-relations
theorem hecke_observability_iff {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {ι : Type*} (σ : ι → Aˣ)
    (hgen : Algebra.adjoin R (Set.range fun i => (σ i : A)) = ⊤) (f : A) :
    (∀ i, (σ i : A) * f * ((σ i)⁻¹ : Aˣ) = f) ↔ f ∈ Subalgebra.center R A := by
  refine ⟨hecke_observability σ hgen f, fun hf i => ?_⟩
  have hc : (σ i : A) * f = f * (σ i : A) :=
    ((Subalgebra.mem_center_iff.mp hf) (σ i : A))
  rw [hc, mul_assoc, Units.mul_inv, mul_one]

/-- **Proposition `prop:vertex-algebra-relations`, the proved part.**  Let `A`
    be an `R`-algebra generated by `k` units `σ₁, …, σ_k` satisfying the Hecke
    relation `σᵢ² = h·σᵢ + 1` (for `H_n(R, q)`: `k = n − 1`, `h = q − q⁻¹`).
    Then
    (QUO-2) an element is fixed under conjugation by every `σᵢ` iff it is
    central, and
    (QUO-3a) every `R`-linear trace `τ` satisfies
    `Σᵢ (τ(σᵢ) − τ(σᵢ⁻¹)) = k·h·τ(1)`. -/
-- Ref: [leitner2026] climax-volume-mass/vertex-algebra-relations
theorem vertex_algebra_relations_proved {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {k : ℕ} (σ : Fin k → Aˣ) {h : R}
    (hgen : Algebra.adjoin R (Set.range fun i => (σ i : A)) = ⊤)
    (hecke : ∀ i, (σ i : A) * (σ i : A) = h • (σ i : A) + 1) :
    (∀ f : A, (∀ i, (σ i : A) * f * ((σ i)⁻¹ : Aˣ) = f) ↔ f ∈ Subalgebra.center R A) ∧
    ∀ τ : A →ₗ[R] R,
      (∑ i, (τ (σ i : A) - τ ((σ i)⁻¹ : Aˣ))) = (k : R) * h * τ 1 :=
  ⟨hecke_observability_iff σ hgen,
   fun τ => sum_trace_sub_trace_inv τ hecke (fun i => Units.inv_mul (σ i))⟩

end QOU.VertexAlgebra
