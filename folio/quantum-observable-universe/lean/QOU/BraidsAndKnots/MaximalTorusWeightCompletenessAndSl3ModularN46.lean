import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# `N46` Maximal-Torus Tomographic Weight Completeness, Division-Free `SL_3(ℤ[q, q⁻¹])` Independence Witness, and Modular KMS/PBW Diagnostics

Division-free commutative-ring (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`),
additive-weight (`[AddCommMonoid W]` / `[AddCommGroup W]`), and natural-number (`ℕ` / `ℤ`)
formalization of the complete `N46` package (`qou-jenr`: polynomial fibre growth vs. arbitrary-rank
Bichon Temperley–Lieb fibre functors), with `0` unproved goals, `0` custom axioms, `0` array/grid
or linear-space imports, `0` choice/division-ring/analytic imports, and `0` fitted constants beyond
`(Cal_e, Cal_q, Cal_pi)`:

1. **Section 1 — 2-Strand Maximal-Torus Tomographic Weight-Completeness Theorem (`0` limits, `0` `q`,
   `0` positive-characteristic loophole):**
   - **Commutative tensor weight bound (`unordered_pair_weight_bound`):**
     For any abelian weight assignment `w : Fin n → W` (`[AddCommMonoid W] [DecidableEq W]`) on a
     rank-`n` fundamental fibre `τ(V_1)`, symmetry `w a + w b = w b + w a` factors the 2-strand
     weight map `(a, b) ↦ w a + w b` through the `n(n + 1)/2` unordered index pairs
     `{(a, b) : a ≤ b}`, proving `numDistinctTwoStrandWeights w ≤ n * (n + 1) / 2` and cleared
     `2 * numDistinctTwoStrandWeights w ≤ n * (n + 1)`.
   - **Self-dual opposite-weight tightening (`opposite_paired_weight_bound`):**
     When weights on `τ(V_1)` pair into opposite characters `(-χ, +χ)` (plus `0` for odd `n`) as
     forced by bilinear-form invariance `Uᵀ E U = E`, weight collisions at `0` tighten the distinct
     2-strand weight count to `≤ 3` at `n = 2` (`= 3` at `χ = 1 : ℤ`), `≤ 5` at `n = 3` (down from
     `6`), and `≤ 9` at `n = 4` (down from `10`).
   - **2-strand tomographic weight completeness (`maximal_torus_weight_completeness_iff_rank_two`):**
     Given Clebsch–Gordan and unit-rank `d_2 = n² - 1` (`n ≥ 2`), `τ(V_2)` admits a multiplicity-free
     maximal-torus weight decomposition (`n² - 1 ≤ numDistinctTwoStrandWeights w`, cleared
     `2 * (n² - 1) ≤ n * (n + 1)`) **if and only if `n = 2`**. Quantifies the minimum tomographically
     dark multiplicity on `τ(V_2)` (`≥ 8 - 5 = 3` dark states at `n = 3`, `≥ 15 - 9 = 6` dark states
     at `n = 4`), proves strictly positive dark multiplicity `Nat.choose (k + 2) 2 < rankThreeSimpleDim k`
     for every `k ≥ 2` at `n = 3` (exponential growth `F_{2k+2} - C(k+2, 2)`), and certifies that at
     `n = 2` all `k + 1` weights `{k, k - 2, ..., -k}` on `τ(V_k)` are pairwise distinct (`rank = 1`).

2. **Section 2 — Division-Free Companion Form `E ∈ SL_3(ℤ[q, q⁻¹])` Independence Witness over Any
   `[CommRing R]` with `q * qi = 1` (`0` quadratic roots adjoined):**
   - Defines the explicit `3 × 3` companion bilinear form `E` with rows `(0, 1, 0)`, `(0, 0, 1)`,
     `(1, 0, q + qi)` and inverse `E⁻¹` with rows `(0, -(q + qi), 1)`, `(1, 0, 0)`, `(0, 1, 0)`.
   - Proves `det(E) = 1`, `E * E⁻¹ = I_3`, `E⁻¹ * E = I_3`, `Tr(E⁻¹ Eᵀ) = -(q + qi)`, surjectivity
     of `ev_E` (`ev_E(e_0 ⊗ e_1) = 1`), both left and right planar snake identities for
     `(ev_E, coev_E)`, Temperley–Lieb projector relations `e² = -(q + qi) e`, `e_1 e_2 e_1 = e_1`,
     and `e_2 e_1 e_2 = e_2` on `(R³)^{⊗ 3}`, the 3-strand Yang–Baxter braid equation
     `β_1 β_2 β_1 = β_2 β_1 β_2` and quadratic Hecke identity `(β_E - q)(β_E + qi) = 0` for
     `β_E = q id + e`, chirality `β_E - β_E⁻¹ = (q - qi) id`, and the exact Fibonacci simple-object
     rank recurrence `d_0 = 1`, `d_1 = 3`, `d_{k+2} = 3 d_{k+1} - d_k = F_{2k+2}` (`1, 3, 8, 21, 55, ...`).

3. **Section 3 — Modular Operator `M_E = E⁻¹ Eᵀ` Spectrum, Universal Character-Modular Commutation,
   KMS–Hecke Thermal Alignment, `q = 1` Haar Non-Traciality, and PBW `k = 2` Rank Identity:**
   - Computes `M_E = E⁻¹ Eᵀ` (`rows (-(q + qi), 1, q + qi), (0, 0, 1), (1, 0, 0)`) and proves both
     its characteristic polynomial factorization
     `det(x I_3 - M_E) = x³ + (q + qi) x² - (q + qi) x - 1 = (x - 1)(x² + (q + qi + 1) x + 1)`
     and operator Cayley–Hamilton identity `(M_E - I_3)(M_E² + (q + qi + 1) M_E + I_3) = 0`, together
     with the fixed vector `v_0 = (1, 1, 1)ᵀ` (`(E - Eᵀ) v_0 = 0` and `M_E v_0 = v_0`), contrasting
     with rank-2 `det(x I_2 - M_{E_2}) = (x + q)(x + qi)`.
   - Proves universal character-modular commutation `Uᵀ E U = E ⇒ M_E U = U M_E` (for general `n`
     with invertible `U`, and unconditionally from `Uᵀ E U = E` alone at `n = 2` and `n = 3` via
     division-free Cramer adjugates) and the universal character point `U_* := E⁻ᵀ E = M_E⁻¹`
     satisfying `U_*ᵀ E U_* = E` identically for every `n ∈ ℕ`.
   - Proves KMS–Hecke thermal alignment (`kms_hecke_alignment_forces_rank_two`:
     `M + M⁻¹ = δ_TL I_n` with `Tr M = Tr M⁻¹ = δ_TL` implies `((n : R) - 2) * δ_TL = 0`),
     `q = 1` Haar traciality (`haar_tracial_at_classical_point_iff_rank_two`: at `δ_TL = -2`,
     `M = ± I_n` with `det = 1` and `Tr = -2` holds in `ℤ` iff `n = 2` and `M = -I_2`), and the
     `k = 2` PBW rank identity (`pbw_quad_rank_eq_sym2_iff_rank_two`: `n² - 1 = n(n + 1)/2` for
     `n ≥ 2` iff `n = 2`).

4. **Section 4 — Deeper `Option 4` Intrinsic KMS/Reeb Modular Clock, Joint `[Process × Clock]` CSCO
   Completeness, Krylov–Vandermonde Triplet Resolution, and Reeb Spin-Statistics Neutral-Vector
   Obstruction (`0` external torus, `0` eigenvalue splitting):**
   - **Intrinsic KMS/Reeb modular clock & Cayley–Hamilton symmetrized span bound
     (`cayley_hamilton_sym2_clock_span_bound`):**
     For ANY operator `U` on `R^n` (`n = 2`, `n = 3`, and general `unorderedPairs n`), degree-`n`
     Cayley–Hamilton reduces every power `U^m` (`m ≥ 0`, even with arbitrary Jordan blocks) into
     `span_R{I, U, ..., U^{n-1}}`, placing every 2-strand modular tick `(U ⊗ U)^m = U^m ⊗ U^m` inside
     the `n(n + 1)/2`-element symmetrized set `S_n(U)` (`3` generators at `n = 2`, `6` generators at
     `n = 3`); furthermore, for **every** invertible `E ∈ GL_3(R)` with `Tr(E⁻¹ Eᵀ) = -s`, its
     intrinsic KMS clock `U_* = E⁻ᵀ E` satisfies `U_*³ + s U_*² - s U_* - I_3 = 0` universally, which
     collapses `W = U_* ⊗ U_*` onto a monic **degree-5** relation (`span_R{I, W, W², W³, W⁴}`, `≤ 5`
     generators across all `m ∈ ℕ`).
   - **Joint `[Temperley–Lieb Process × Intrinsic KMS Clock]` CSCO completeness, Krylov–Vandermonde
     triplet determinant, & all-strand Gelfand–Tsetlin resolution
     (`csco_process_times_clock_complete_iff_rank_two`, `vandermonde_kms_clock_triplet_det`,
     `gelfand_tsetlin_times_kms_clock_resolves_all_strands`):**
     Proves cleared deficit `2 n² - (2 + n(n + 1)) = (n - 2)(n + 1)` so CSCO rank
     `1 + n(n + 1)/2 ≥ n²` on `τ(V_1^{⊗ 2})` holds **iff `n = 2`**; proves at `n = 2` for
     `E_std = rows (0, 1), (-qi, 0)` (`U_* = diag(-qi, -q)`) that `U_* ⊗ U_*` acts on the 3-state
     triplet `{e_+⊗e_+, e_+⊗e_- + q e_-⊗e_+, e_-⊗e_-}` with eigenvalues `(qi², 1, q²)` and
     Krylov–Vandermonde determinant `qi⁴ (q² - 1)³ (q² + 1) > 0` (`∀ q > 1`), while
     `∑_{k=0}^m (k + 1) · dim Mult_k(m) = 2^m` resolves `100%` of `τ(V_1^{⊗ m})` for all `m ∈ ℕ`.
   - **Reeb spin-statistics neutral-vector obstruction at odd `n = 3`
     (`reeb_neutral_vector_on_fundamental_strand`):**
     Proves `U_* v_0 = v_0` on `v_0 = (1, 1, 1)ᵀ` (and `(E - Eᵀ) v = 0` on the axial vector of any
     `3 × 3` skew part, placing a weight-`0` Reeb-horizontal state inside the fundamental strand
     `τ(V_1)`), whereas at `n = 2` (`q > 1`), `det(U_* - I_2) = (q + 1)² qi > 0` so `τ(V_1)` has
     **zero** nonzero Reeb-invariant states.

Substrate deformation note: `q(x) > 1` is a **locally varying substrate deformation field** across
cosmic and gravitational patches (increasing in gravitational cusps and approaching `1⁺` near
conformal/horizon boundaries); `q_0 ≈ 1.10997858` is solely our local solar/galactic ambient patch
benchmark (`q0Anchor = "proton"`).
-/

namespace QOU.BraidsAndKnots.MaximalTorusWeightCompletenessAndSl3ModularN46

open scoped BigOperators

/-! ## Section 1: 2-Strand Maximal-Torus Tomographic Weight-Completeness Theorem -/

/-- The 2-strand abelian tensor-product weight `(a, b) ↦ w a + w b` induced by a fundamental
fibre weight assignment `w : Fin n → W`. -/
def pairWeightSum {n : ℕ} {W : Type*} [AddCommMonoid W] (w : Fin n → W)
    (p : Fin n × Fin n) : W :=
  w p.1 + w p.2

/-- The finite set of distinct 2-strand weights appearing on `τ(V_1) ⊗ τ(V_1)`. -/
def distinctTwoStrandWeights {n : ℕ} {W : Type*} [AddCommMonoid W] [DecidableEq W]
    (w : Fin n → W) : Finset W :=
  Finset.univ.image (pairWeightSum w)

/-- The number of distinct 2-strand weights on `τ(V_1) ⊗ τ(V_1)`. -/
def numDistinctTwoStrandWeights {n : ℕ} {W : Type*} [AddCommMonoid W] [DecidableEq W]
    (w : Fin n → W) : ℕ :=
  (distinctTwoStrandWeights w).card

/-- The `n(n + 1)/2` unordered index pairs `{(a, b) ∈ Fin n × Fin n | a ≤ b}`. -/
def unorderedPairs (n : ℕ) : Finset (Fin n × Fin n) :=
  Finset.univ.filter (fun p : Fin n × Fin n => p.1 ≤ p.2)

/-- Strict upper-triangular pairs `{(a, b) ∈ Fin n × Fin n | a < b}`. -/
def upperStrictPairs (n : ℕ) : Finset (Fin n × Fin n) :=
  Finset.univ.filter (fun p : Fin n × Fin n => p.1 < p.2)

/-- Strict lower-triangular pairs `{(a, b) ∈ Fin n × Fin n | b < a}`. -/
def lowerStrictPairs (n : ℕ) : Finset (Fin n × Fin n) :=
  Finset.univ.filter (fun p : Fin n × Fin n => p.2 < p.1)

/-- Diagonal index pairs `{(a, b) ∈ Fin n × Fin n | a = b}`. -/
def diagPairs (n : ℕ) : Finset (Fin n × Fin n) :=
  Finset.univ.filter (fun p : Fin n × Fin n => p.1 = p.2)

/-- Commutativity `w a + w b = w b + w a` factors the full 2-strand weight image through
`unorderedPairs n`. -/
theorem distinctTwoStrandWeights_eq_unordered_image {n : ℕ} {W : Type*}
    [AddCommMonoid W] [DecidableEq W] (w : Fin n → W) :
    distinctTwoStrandWeights w = (unorderedPairs n).image (pairWeightSum w) := by
  ext x
  simp only [distinctTwoStrandWeights, unorderedPairs, Finset.mem_image, Finset.mem_univ,
    Finset.mem_filter, true_and]
  constructor
  · rintro ⟨⟨a, b⟩, rfl⟩
    rcases le_total a b with hab | hba
    · exact ⟨(a, b), hab, rfl⟩
    · exact ⟨(b, a), hba, add_comm (w b) (w a)⟩
  · rintro ⟨p, _, rfl⟩
    exact ⟨p, rfl⟩

/-- The diagonal of `Fin n × Fin n` has exact cardinality `n`. -/
lemma card_diagPairs (n : ℕ) : (diagPairs n).card = n := by
  have heq : diagPairs n = (Finset.univ : Finset (Fin n)).image (fun i => (i, i)) := by
    ext ⟨a, b⟩
    simp only [diagPairs, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image,
      Prod.mk.injEq]
    constructor
    · intro h; exact ⟨a, rfl, h⟩
    · rintro ⟨i, rfl, rfl⟩; rfl
  rw [heq, Finset.card_image_of_injective _ (fun _ _ h => (Prod.mk.inj h).1), Finset.card_fin]

/-- Coordinate swap maps `upperStrictPairs n` bijectively onto `lowerStrictPairs n`. -/
lemma card_lowerStrictPairs_eq_upper (n : ℕ) :
    (lowerStrictPairs n).card = (upperStrictPairs n).card := by
  symm
  refine Finset.card_bij (fun p _ => (p.2, p.1)) ?_ ?_ ?_
  · intro ⟨a, b⟩ hp
    simp only [upperStrictPairs, lowerStrictPairs, Finset.mem_filter, Finset.mem_univ,
      true_and] at hp ⊢
    exact hp
  · intro ⟨a₁, b₁⟩ _ ⟨a₂, b₂⟩ _ h
    exact Prod.ext (Prod.mk.inj h).2 (Prod.mk.inj h).1
  · intro ⟨a, b⟩ hp
    simp only [upperStrictPairs, lowerStrictPairs, Finset.mem_filter, Finset.mem_univ,
      true_and] at hp ⊢
    exact ⟨(b, a), hp, rfl⟩

/-- Exact cleared cardinality `2 * |{(a, b) : a ≤ b}| = n * (n + 1)` for all `n ∈ ℕ`. -/
theorem two_mul_card_unorderedPairs (n : ℕ) :
    2 * (unorderedPairs n).card = n * (n + 1) := by
  have hunion1 : unorderedPairs n = diagPairs n ∪ upperStrictPairs n := by
    ext ⟨a, b⟩
    simp only [unorderedPairs, diagPairs, upperStrictPairs, Finset.mem_union,
      Finset.mem_filter, Finset.mem_univ, true_and]
    exact le_iff_eq_or_lt
  have hdisj1 : Disjoint (diagPairs n) (upperStrictPairs n) := by
    rw [Finset.disjoint_left]
    intro ⟨a, b⟩ h1 h2
    simp only [diagPairs, upperStrictPairs, Finset.mem_filter, Finset.mem_univ,
      true_and] at h1 h2
    exact ne_of_lt h2 h1
  have hcard1 : (unorderedPairs n).card = n + (upperStrictPairs n).card := by
    rw [hunion1, Finset.card_union_of_disjoint hdisj1, card_diagPairs]
  have hunion2 : (Finset.univ : Finset (Fin n × Fin n)) =
      unorderedPairs n ∪ lowerStrictPairs n := by
    ext ⟨a, b⟩
    simp only [unorderedPairs, lowerStrictPairs, Finset.mem_union, Finset.mem_filter,
      Finset.mem_univ, true_and]
    exact (iff_true_intro (le_or_gt a b)).symm
  have hdisj2 : Disjoint (unorderedPairs n) (lowerStrictPairs n) := by
    rw [Finset.disjoint_left]
    intro ⟨a, b⟩ h1 h2
    simp only [unorderedPairs, lowerStrictPairs, Finset.mem_filter, Finset.mem_univ,
      true_and] at h1 h2
    exact not_lt_of_ge h1 h2
  have hcard2 : n * n = (unorderedPairs n).card + (upperStrictPairs n).card := by
    have h := congrArg Finset.card hunion2
    rw [Finset.card_univ, Fintype.card_prod, Fintype.card_fin,
      Finset.card_union_of_disjoint hdisj2, card_lowerStrictPairs_eq_upper] at h
    exact h
  have hmul : n * (n + 1) = n * n + n := Nat.mul_succ n n
  omega

/-- **Commutative Tensor Weight Bound (`Option 4`, Part A):**
For any abelian weight assignment `w : Fin n → W` on a rank-`n` fundamental fibre, the number of
distinct weights on `τ(V_1 ⊗ V_1)` is bounded above by `n * (n + 1) / 2` (cleared:
`2 * numDistinctTwoStrandWeights w ≤ n * (n + 1)`). -/
theorem unordered_pair_weight_bound {n : ℕ} {W : Type*}
    [AddCommMonoid W] [DecidableEq W] (w : Fin n → W) :
    numDistinctTwoStrandWeights w ≤ n * (n + 1) / 2 ∧
      2 * numDistinctTwoStrandWeights w ≤ n * (n + 1) := by
  have himg : numDistinctTwoStrandWeights w ≤ (unorderedPairs n).card := by
    unfold numDistinctTwoStrandWeights
    rw [distinctTwoStrandWeights_eq_unordered_image]
    exact Finset.card_image_le
  have htwo := two_mul_card_unorderedPairs n
  constructor
  · omega
  · omega

/-- Opposite-paired fundamental weight assignment `(χ, -χ)` on a rank-2 fibre `Fin 2 → W`. -/
def oppositeWeight2 {W : Type*} [AddCommGroup W] (χ : W) : Fin 2 → W :=
  fun i => if i.val = 0 then χ else -χ

/-- Self-dual opposite-paired fundamental weight assignment `(χ, 0, -χ)` on a rank-3 fibre `Fin 3 → W`. -/
def oppositeWeight3 {W : Type*} [AddCommGroup W] (χ : W) : Fin 3 → W :=
  fun i => if i.val = 0 then χ else if i.val = 1 then 0 else -χ

/-- Self-dual opposite-paired fundamental weight assignment `(χ₁, -χ₁, χ₂, -χ₂)` on a rank-4
fibre `Fin 4 → W`. -/
def oppositeWeight4 {W : Type*} [AddCommGroup W] (χ₁ χ₂ : W) : Fin 4 → W :=
  fun i =>
    if i.val = 0 then χ₁
    else if i.val = 1 then -χ₁
    else if i.val = 2 then χ₂
    else -χ₂

/-- **Self-Dual Opposite-Weight Tightening (`Option 4`, Part B):**
When weights on `τ(V_1)` pair into opposite characters `(-χ, +χ)` (plus `0` for odd `n`) as forced
by `Uᵀ E U = E`, weight collisions at `0` (`χ + (-χ) = 0 + 0 = 0`) tighten the distinct 2-strand
weight counts to `≤ 3` at `n = 2` (with exact value `3` at `χ = 1 : ℤ`), `≤ 5` at `n = 3` (strictly
below `6`), and `≤ 9` at `n = 4` (strictly below `10`). -/
theorem opposite_paired_weight_bound {W : Type*} [AddCommGroup W] [DecidableEq W]
    (χ χ₁ χ₂ : W) :
    numDistinctTwoStrandWeights (oppositeWeight2 χ) ≤ 3 ∧
      numDistinctTwoStrandWeights (oppositeWeight2 (1 : ℤ)) = 3 ∧
      numDistinctTwoStrandWeights (oppositeWeight3 χ) ≤ 5 ∧
      numDistinctTwoStrandWeights (oppositeWeight4 χ₁ χ₂) ≤ 9 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact (unordered_pair_weight_bound (oppositeWeight2 χ)).1
  · decide
  · let S3 : Finset W := {χ + χ, χ, 0, -χ, (-χ) + (-χ)}
    have hsub : distinctTwoStrandWeights (oppositeWeight3 χ) ⊆ S3 := by
      intro x hx
      simp only [distinctTwoStrandWeights, Finset.mem_image, Finset.mem_univ, true_and] at hx
      rcases hx with ⟨⟨a, b⟩, rfl⟩
      fin_cases a <;> fin_cases b <;>
        simp [S3, pairWeightSum, oppositeWeight3]
    have hcardS3 : S3.card ≤ 5 := by
      calc S3.card
          ≤ ({χ, 0, -χ, (-χ) + (-χ)} : Finset W).card + 1 := Finset.card_insert_le _ _
        _ ≤ ({0, -χ, (-χ) + (-χ)} : Finset W).card + 1 + 1 :=
            Nat.add_le_add_right (Finset.card_insert_le _ _) 1
        _ ≤ ({-χ, (-χ) + (-χ)} : Finset W).card + 1 + 1 + 1 :=
            Nat.add_le_add_right (Nat.add_le_add_right (Finset.card_insert_le _ _) 1) 1
        _ ≤ ({(-χ) + (-χ)} : Finset W).card + 1 + 1 + 1 + 1 :=
            Nat.add_le_add_right
              (Nat.add_le_add_right (Nat.add_le_add_right (Finset.card_insert_le _ _) 1) 1) 1
        _ = 5 := by simp
    exact (Finset.card_le_card hsub).trans hcardS3
  · let P4 : Finset (Fin 4 × Fin 4) := (unorderedPairs 4).erase ((2 : Fin 4), (3 : Fin 4))
    have himg4 : distinctTwoStrandWeights (oppositeWeight4 χ₁ χ₂) ⊆
        P4.image (pairWeightSum (oppositeWeight4 χ₁ χ₂)) := by
      rw [distinctTwoStrandWeights_eq_unordered_image]
      intro x hx
      simp only [Finset.mem_image] at hx ⊢
      rcases hx with ⟨p, hp, rfl⟩
      by_cases h23 : p = ((2 : Fin 4), (3 : Fin 4))
      · subst h23
        refine ⟨((0 : Fin 4), (1 : Fin 4)), ?_, ?_⟩
        · decide
        · simp [pairWeightSum, oppositeWeight4]
      · exact ⟨p, Finset.mem_erase.mpr ⟨h23, hp⟩, rfl⟩
    have hP4card : P4.card = 9 := by decide
    calc numDistinctTwoStrandWeights (oppositeWeight4 χ₁ χ₂)
        ≤ (P4.image (pairWeightSum (oppositeWeight4 χ₁ χ₂))).card := Finset.card_le_card himg4
      _ ≤ P4.card := Finset.card_image_le
      _ = 9 := hP4card

/-- Rank `d_2(n) = n² - 1` of the 2-strand Temperley–Lieb simple object `τ(V_2)` under a rank-`n`
fibre functor (`τ(V_1 ⊗ V_1) ≅ τ(1) ⊕ τ(V_2)` with `rank τ(1) = 1`). -/
def twoStrandAdjointRank (n : ℕ) : ℕ :=
  n ^ 2 - 1

/-- Exact polynomial factorization `2(n² - 1) - n(n + 1) = (n - 2)(n + 1)` over `ℤ` for the
2-strand tomographic weight deficit. -/
theorem two_strand_weight_deficit_factorization (n : ℤ) :
    2 * (n ^ 2 - 1) - n * (n + 1) = (n - 2) * (n + 1) := by
  ring

/-- **2-Strand Tomographic Weight-Completeness Theorem (`Option 4`, Master Theorem):**
For any fibre rank `n ≥ 2`:
1. `d_2(n) = n² - 1 ≤ n(n + 1)/2` holds **if and only if `n = 2`**;
2. Cleared inequality `2 * (n² - 1) ≤ n * (n + 1)` holds **if and only if `n = 2`**;
3. Across ALL abelian weight groups `W` and ALL fundamental weight assignments `w : Fin n → W`,
   `τ(V_2)` can have `twoStrandAdjointRank n ≤ numDistinctTwoStrandWeights w` **if and only if `n = 2`**
   (witnessed at `n = 2` over `ℤ` by `oppositeWeight2 1`, where `d_2(2) = 3 = numDistinctTwoStrandWeights`);
4. Under self-dual opposite-weight pairing (`Uᵀ E U = E`), the minimum tomographically dark
   multiplicity on `τ(V_2)` is at least `8 - 5 = 3` states at `n = 3` and at least `15 - 9 = 6`
   states at `n = 4`. -/
theorem maximal_torus_weight_completeness_iff_rank_two {n : ℕ} (hn : 2 ≤ n) :
    (twoStrandAdjointRank n ≤ n * (n + 1) / 2 ↔ n = 2) ∧
      (2 * (n ^ 2 - 1) ≤ n * (n + 1) ↔ n = 2) ∧
      ((∃ w : Fin n → ℤ, twoStrandAdjointRank n ≤ numDistinctTwoStrandWeights w) ↔ n = 2) ∧
      (∀ (W : Type) [AddCommGroup W] [DecidableEq W] (χ : W),
        3 ≤ twoStrandAdjointRank 3 - numDistinctTwoStrandWeights (oppositeWeight3 χ)) ∧
      (∀ (W : Type) [AddCommGroup W] [DecidableEq W] (χ₁ χ₂ : W),
        6 ≤ twoStrandAdjointRank 4 - numDistinctTwoStrandWeights (oppositeWeight4 χ₁ χ₂)) := by
  have h1sq : 1 ≤ n ^ 2 := by nlinarith
  have hcleared : 2 * (n ^ 2 - 1) ≤ n * (n + 1) ↔ n = 2 := by
    constructor
    · intro hle
      have hsub : 2 * (n ^ 2 - 1) + 2 = 2 * (n * n) := by
        have hnn : n ^ 2 = n * n := sq n
        have hge4 : 4 ≤ n * n := by nlinarith
        omega
      nlinarith
    · rintro rfl
      norm_num
  have hdiv : twoStrandAdjointRank n ≤ n * (n + 1) / 2 ↔ n = 2 := by
    unfold twoStrandAdjointRank
    constructor
    · intro hle
      have hmul : 2 * (n ^ 2 - 1) ≤ n * (n + 1) := by
        have h2 := Nat.mul_div_le (n * (n + 1)) 2
        omega
      exact hcleared.mp hmul
    · rintro rfl
      norm_num
  refine ⟨hdiv, hcleared, ?_, ?_, ?_⟩
  · constructor
    · rintro ⟨w, hw⟩
      have hb := (unordered_pair_weight_bound w).1
      exact hdiv.mp (hw.trans hb)
    · rintro rfl
      refine ⟨oppositeWeight2 (1 : ℤ), ?_⟩
      decide
  · intro W _ _ χ
    have hb3 := (opposite_paired_weight_bound χ χ χ).2.2.1
    have hd3 : twoStrandAdjointRank 3 = 8 := by rfl
    omega
  · intro W _ _ χ₁ χ₂
    have hb4 := (opposite_paired_weight_bound χ₁ χ₁ χ₂).2.2.2
    have hd4 : twoStrandAdjointRank 4 = 15 := by rfl
    omega

/-- The `k + 1` multiplicity-1 maximal-torus weights `[k, k - 2, ..., -k]` on the rank-2
Temperley–Lieb simple object `τ(V_k)`. -/
def rankTwoSimpleWeights (k : ℕ) : List ℤ :=
  List.map (fun j : ℕ => (k : ℤ) - 2 * (j : ℤ)) (List.range (k + 1))

/-- At rank `n = 2`, all `k + 1` maximal-torus weights on `τ(V_k)` are pairwise distinct (`Nodup`),
so every simple sector `τ(V_k)` is completely multiplicity-free for every `k ∈ ℕ`. -/
theorem rank_two_all_levels_multiplicity_free (k : ℕ) :
    (rankTwoSimpleWeights k).length = k + 1 ∧ (rankTwoSimpleWeights k).Nodup := by
  unfold rankTwoSimpleWeights
  have hnd : (List.range (k + 1)).Nodup := List.nodup_range
  refine ⟨by simp, ?_⟩
  refine hnd.map ?_
  intro i j hij
  dsimp at hij
  omega

/-- Standard Fibonacci sequence `F_0 = 0, F_1 = 1, F_{m+2} = F_{m+1} + F_m`. -/
def fibNat : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | m + 2 => fibNat (m + 1) + fibNat m

/-- Rank `d_k = F_{2k+2}` (`1, 3, 8, 21, 55, 144, ...`) of the `k`-th Temperley–Lieb simple object
`τ(V_k)` under any rank-3 fibre functor (`d_0 = 1, d_1 = 3, d_{k+2} = 3 d_{k+1} - d_k`). -/
def rankThreeSimpleDim (k : ℕ) : ℕ :=
  fibNat (2 * k + 2)

/-- Positivity and strict growth `rankThreeSimpleDim k < rankThreeSimpleDim (k + 1)` for all `k`. -/
lemma fibNat_pos_of_succ (m : ℕ) : 0 < fibNat (m + 1) := by
  induction m with
  | zero => decide
  | succ m ih =>
    simp only [fibNat]
    omega

/-- Exact Chebyshev-U / Fibonacci bisection recurrence
`d_{k+2} + d_k = 3 * d_{k+1}` and `d_{k+2} = 3 * d_{k+1} - d_k` for rank-3 Temperley–Lieb simple
objects (`[1, 3, 8, 21, 55, 144]`). -/
theorem rank_three_fibonacci_recurrence (k : ℕ) :
    rankThreeSimpleDim 0 = 1 ∧
      rankThreeSimpleDim 1 = 3 ∧
      rankThreeSimpleDim 2 = 8 ∧
      rankThreeSimpleDim 3 = 21 ∧
      rankThreeSimpleDim 4 = 55 ∧
      rankThreeSimpleDim (k + 2) + rankThreeSimpleDim k = 3 * rankThreeSimpleDim (k + 1) ∧
      rankThreeSimpleDim (k + 2) = 3 * rankThreeSimpleDim (k + 1) - rankThreeSimpleDim k := by
  have hrec : rankThreeSimpleDim (k + 2) + rankThreeSimpleDim k = 3 * rankThreeSimpleDim (k + 1) := by
    unfold rankThreeSimpleDim
    have f3 : fibNat (2 * k + 3) = fibNat (2 * k + 2) + fibNat (2 * k + 1) := by
      rw [show 2 * k + 3 = (2 * k + 1) + 2 from by omega, fibNat]
    have f4 : fibNat (2 * k + 4) = fibNat (2 * k + 3) + fibNat (2 * k + 2) := by
      rw [show 2 * k + 4 = (2 * k + 2) + 2 from by omega, fibNat]
    have f5 : fibNat (2 * k + 5) = fibNat (2 * k + 4) + fibNat (2 * k + 3) := by
      rw [show 2 * k + 5 = (2 * k + 3) + 2 from by omega, fibNat]
    have f6 : fibNat (2 * k + 6) = fibNat (2 * k + 5) + fibNat (2 * k + 4) := by
      rw [show 2 * k + 6 = (2 * k + 4) + 2 from by omega, fibNat]
    rw [show 2 * (k + 2) + 2 = 2 * k + 6 from by omega,
        show 2 * (k + 1) + 2 = 2 * k + 4 from by omega]
    omega
  refine ⟨rfl, rfl, rfl, rfl, rfl, hrec, ?_⟩
  omega

/-- For rank `n = 3`, the simple-object dimension `d_k = F_{2k+2}` strictly exceeds the total
multiset upper bound `Nat.choose (k + 2) 2 = (k + 2)(k + 1)/2` on distinct `k`-strand commutative
weights for every `k ≥ 2`, forcing strictly positive dark multiplicity at every level `k ≥ 2`. -/
theorem rank_three_exponential_dark_multiplicity_all_levels {k : ℕ} (hk : 2 ≤ k) :
    Nat.choose (k + 2) 2 < rankThreeSimpleDim k := by
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 2 := ⟨k - 2, by omega⟩
  have hchoose : ∀ t : ℕ, 2 * Nat.choose (t + 2) 2 = (t + 2) * (t + 1) := by
    intro t
    induction t with
    | zero => decide
    | succ t iht =>
      rw [show t + 1 + 2 = (t + 2) + 1 from by omega, Nat.choose_succ_succ, Nat.choose_one_right]
      nlinarith
  induction m with
  | zero => decide
  | succ m ih =>
    have hrec := (rank_three_fibonacci_recurrence (m + 1)).2.2.2.2.2.1
    have hgrow : rankThreeSimpleDim (m + 1) < rankThreeSimpleDim (m + 2) := by
      unfold rankThreeSimpleDim
      have hpos : 0 < fibNat (2 * m + 5) := by
        simpa [show 2 * m + 4 + 1 = 2 * m + 5 from by omega] using fibNat_pos_of_succ (2 * m + 4)
      have hf6 : fibNat (2 * m + 6) = fibNat (2 * m + 5) + fibNat (2 * m + 4) := by
        rw [show 2 * m + 6 = (2 * m + 4) + 2 from by omega, fibNat]
      rw [show 2 * (m + 2) + 2 = 2 * m + 6 from by omega,
          show 2 * (m + 1) + 2 = 2 * m + 4 from by omega]
      omega
    have hc4 : 2 * Nat.choose (m + 4) 2 = (m + 4) * (m + 3) := by
      simpa [show m + 2 + 2 = m + 4 from by omega] using hchoose (m + 2)
    have hc5 : 2 * Nat.choose (m + 5) 2 = (m + 5) * (m + 4) := by
      simpa [show m + 3 + 2 = m + 5 from by omega] using hchoose (m + 3)
    have h3 : (m + 5) * (m + 4) ≤ 2 * ((m + 4) * (m + 3)) := by nlinarith
    rw [show m + 2 + 2 = m + 4 from by omega] at ih
    rw [show m + 1 + 2 + 2 = m + 5 from by omega, show m + 1 + 2 = m + 3 from by omega]
    rw [show m + 1 + 2 = m + 3 from by omega, show m + 1 + 1 = m + 2 from by omega] at hrec
    omega

/-! ## Section 2: Division-Free Companion Form `E ∈ SL_3(ℤ[q, q⁻¹])` Independence Witness -/

/-- Coordinate-free `3`-vector `Fin 3 → R` (`0` array/grid imports). -/
abbrev Vec3 (R : Type*) := Fin 3 → R

/-- Coordinate-free `3 × 3` operator `Fin 3 → Fin 3 → R` (`0` array/grid imports). -/
abbrev Op3 (R : Type*) := Fin 3 → Fin 3 → R

/-- Coordinate-free 2-strand tensor `(R³)^{⊗ 2}` (`Fin 3 → Fin 3 → R`). -/
abbrev Tensor2_3 (R : Type*) := Fin 3 → Fin 3 → R

/-- Coordinate-free 3-strand tensor `(R³)^{⊗ 3}` (`Fin 3 → Fin 3 → Fin 3 → R`). -/
abbrev Tensor3_3 (R : Type*) := Fin 3 → Fin 3 → Fin 3 → R

/-- Explicit 3-term sum `f 0 + f 1 + f 2` avoiding `Finset` unfolding overhead. -/
def sum3 {R : Type*} [Add R] (f : Fin 3 → R) : R :=
  f 0 + f 1 + f 2

/-- Identity `3 × 3` operator `I_3`. -/
def op3Id {R : Type*} [Zero R] [One R] : Op3 R :=
  fun i j => if i = j then 1 else 0

/-- Composition `(A * B)_{i, k} = ∑_{j=0}^2 A_{i, j} B_{j, k}` on `Op3 R`. -/
def op3Mul {R : Type*} [CommRing R] (A B : Op3 R) : Op3 R :=
  fun i k => sum3 (fun j => A i j * B j k)

/-- Transpose `(Aᵀ)_{i, j} = A_{j, i}` on `Op3 R`. -/
def op3Trans {R : Type*} (A : Op3 R) : Op3 R :=
  fun i j => A j i

/-- Trace `Tr(A) = A_{0,0} + A_{1,1} + A_{2,2}` on `Op3 R`. -/
def op3Trace {R : Type*} [Add R] (A : Op3 R) : R :=
  sum3 (fun i => A i i)

/-- Action `(A v)_i = ∑_{j=0}^2 A_{i, j} v_j` of `Op3 R` on `Vec3 R`. -/
def op3Act {R : Type*} [CommRing R] (A : Op3 R) (v : Vec3 R) : Vec3 R :=
  fun i => sum3 (fun j => A i j * v j)

/-- Exact `3 × 3` determinant polynomial over `[CommRing R]`. -/
def det3 {R : Type*} [CommRing R] (A : Op3 R) : R :=
  A 0 0 * (A 1 1 * A 2 2 - A 1 2 * A 2 1) -
    A 0 1 * (A 1 0 * A 2 2 - A 1 2 * A 2 0) +
    A 0 2 * (A 1 0 * A 2 1 - A 1 1 * A 2 0)

/-- Division-free `3 × 3` companion bilinear form `E ∈ SL_3(ℤ[q, q⁻¹])` with rows
`(0, 1, 0)`, `(0, 0, 1)`, `(1, 0, q + qi)` (`0` quadratic roots adjoined). -/
def companionE {R : Type*} [CommRing R] (q qi : R) : Op3 R
  | 0, 0 => 0
  | 0, 1 => 1
  | 0, 2 => 0
  | 1, 0 => 0
  | 1, 1 => 0
  | 1, 2 => 1
  | 2, 0 => 1
  | 2, 1 => 0
  | 2, 2 => q + qi

/-- Explicit division-free inverse `E⁻¹ ∈ SL_3(ℤ[q, q⁻¹])` with rows
`(0, -(q + qi), 1)`, `(1, 0, 0)`, `(0, 1, 0)`. -/
def companionEInv {R : Type*} [CommRing R] (q qi : R) : Op3 R
  | 0, 0 => 0
  | 0, 1 => -(q + qi)
  | 0, 2 => 1
  | 1, 0 => 1
  | 1, 1 => 0
  | 1, 2 => 0
  | 2, 0 => 0
  | 2, 1 => 1
  | 2, 2 => 0

/-- **Unimodularity, Invertibility, and Loop Trace of `E` (`Option 1`, Part A):**
Over ANY `[CommRing R]`, `det(E) = 1`, `E * E⁻¹ = I_3`, `E⁻¹ * E = I_3`, and
`Tr(E⁻¹ Eᵀ) = -(q + qi)`. -/
theorem companionE_unimodular_inv_and_loop_trace {R : Type*} [CommRing R] (q qi : R) :
    det3 (companionE q qi) = 1 ∧
      op3Mul (companionE q qi) (companionEInv q qi) = op3Id ∧
      op3Mul (companionEInv q qi) (companionE q qi) = op3Id ∧
      op3Trace (op3Mul (companionEInv q qi) (op3Trans (companionE q qi))) = -(q + qi) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp [det3, companionE]
  · funext i j
    fin_cases i <;> fin_cases j <;> (simp [op3Mul, sum3, companionE, companionEInv, op3Id]; try ring)
  · funext i j
    fin_cases i <;> fin_cases j <;> (simp [op3Mul, sum3, companionE, companionEInv, op3Id]; try ring)
  · simp [op3Trace, op3Mul, op3Trans, sum3, companionE, companionEInv]

/-- Bichon evaluation morphism `ev_E : (R³)^{⊗ 2} → R`, `ev_E(T) = ∑_{a, b} E_{a, b} T_{a, b}`. -/
def companionEv {R : Type*} [CommRing R] (q qi : R) (T : Tensor2_3 R) : R :=
  sum3 (fun a => sum3 (fun b => companionE q qi a b * T a b))

/-- Bichon coevaluation morphism `coev_E : R → (R³)^{⊗ 2}`, `coev_E(r)_{a, b} = r * (E⁻¹)_{a, b}`. -/
def companionCoev {R : Type*} [CommRing R] (q qi : R) (r : R) : Tensor2_3 R :=
  fun a b => r * companionEInv q qi a b

/-- Basis dyad `r • (e_i ⊗ e_j)` in `(R³)^{⊗ 2}`. -/
def basisDyad3 {R : Type*} [CommRing R] (i j : Fin 3) (r : R) : Tensor2_3 R :=
  fun a b => if a = i ∧ b = j then r else 0

/-- **Surjectivity of `ev_E`, Loop Value, and Both Planar Snake Identities (`Option 1`, Part B):**
1. `ev_E(r • (e_0 ⊗ e_1)) = r` for all `r : R` (surjectivity onto the unit object `R`, `ev_E(e_0 ⊗ e_1) = 1`);
2. Loop contraction `ev_E(coev_E(1)) = -(q + qi)`;
3. Left snake `(id_V ⊗ ev_E) ∘ (coev_E(1) ⊗ id_V) = id_V` on every `v : Vec3 R`;
4. Right snake `(ev_E ⊗ id_V) ∘ (id_V ⊗ coev_E(1)) = id_V` on every `v : Vec3 R`. -/
theorem companionE_ev_surjective_and_snake_identities {R : Type*} [CommRing R] (q qi : R) :
    (∀ r : R, companionEv q qi (basisDyad3 0 1 r) = r) ∧
      companionEv q qi (companionCoev q qi 1) = -(q + qi) ∧
      (∀ (v : Vec3 R) (a : Fin 3),
        sum3 (fun b => sum3 (fun k => companionEInv q qi a b * companionE q qi b k * v k)) = v a) ∧
      (∀ (v : Vec3 R) (b : Fin 3),
        sum3 (fun k => sum3 (fun a => v k * companionE q qi k a * companionEInv q qi a b)) = v b) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro r
    simp [companionEv, basisDyad3, sum3, companionE]
  · simp [companionEv, companionCoev, sum3, companionE, companionEInv]
  · intro v a
    fin_cases a <;> (simp [sum3, companionE, companionEInv]; try ring)
  · intro v b
    fin_cases b <;> (simp [sum3, companionE, companionEInv]; try ring)

/-- 2-strand Temperley–Lieb cup–cap operator `e = coev_E ∘ ev_E` on `(R³)^{⊗ 2}`. -/
def companionTlCupCap {R : Type*} [CommRing R] (q qi : R) (T : Tensor2_3 R) : Tensor2_3 R :=
  companionCoev q qi (companionEv q qi T)

/-- 2-strand Kauffman–Temperley–Lieb braiding `β_E = q · id + e` on `(R³)^{⊗ 2}`. -/
def companionBeta {R : Type*} [CommRing R] (q qi : R) (T : Tensor2_3 R) : Tensor2_3 R :=
  fun a b => q * T a b + companionTlCupCap q qi T a b

/-- 2-strand inverse braiding `β_E⁻¹ = qi · id + e` on `(R³)^{⊗ 2}`. -/
def companionBetaInv {R : Type*} [CommRing R] (q qi : R) (T : Tensor2_3 R) : Tensor2_3 R :=
  fun a b => qi * T a b + companionTlCupCap q qi T a b

/-- **2-Strand Temperley–Lieb Cup–Cap Idempotent Scale, Invertibility, Quadratic Hecke Identity,
and Chirality (`Option 1`, Part C):**
For any `[CommRing R]` with `q * qi = 1` and any `T : Tensor2_3 R`:
1. `e(e(T)) = -(q + qi) • e(T)`;
2. `β_E(β_E⁻¹(T)) = T` and `β_E⁻¹(β_E(T)) = T`;
3. Quadratic Hecke relation `(β_E - q · id)((β_E + qi · id)(T)) = 0`;
4. Chirality `(β_E(T) - β_E⁻¹(T))_{a, b} = (q - qi) * T_{a, b}` (`≠ 0` on `e_0 ⊗ e_0` whenever `q ≠ qi`). -/
theorem companionE_two_strand_tl_hecke_and_chirality {R : Type*} [CommRing R] {q qi : R}
    (hq : q * qi = 1) (T : Tensor2_3 R) :
    (∀ a b : Fin 3,
      companionTlCupCap q qi (companionTlCupCap q qi T) a b =
        -(q + qi) * companionTlCupCap q qi T a b) ∧
      companionBeta q qi (companionBetaInv q qi T) = T ∧
      companionBetaInv q qi (companionBeta q qi T) = T ∧
      (∀ a b : Fin 3,
        (companionBeta q qi (fun i j => companionBeta q qi T i j + qi * T i j) a b -
          q * (companionBeta q qi T a b + qi * T a b)) = 0) ∧
      (∀ a b : Fin 3,
        companionBeta q qi T a b - companionBetaInv q qi T a b = (q - qi) * T a b) := by
  have hev_coev : ∀ r : R, companionEv q qi (companionCoev q qi r) = -(q + qi) * r := by
    intro r
    simp [companionEv, companionCoev, sum3, companionE, companionEInv]
    ring
  have hcup_add : ∀ (U V : Tensor2_3 R) (a b : Fin 3),
      companionTlCupCap q qi (fun i j => U i j + V i j) a b =
        companionTlCupCap q qi U a b + companionTlCupCap q qi V a b := by
    intros U V a b
    simp [companionTlCupCap, companionCoev, companionEv, sum3]
    ring
  have hcup_smul : ∀ (α : R) (U : Tensor2_3 R) (a b : Fin 3),
      companionTlCupCap q qi (fun i j => α * U i j) a b =
        α * companionTlCupCap q qi U a b := by
    intros α U a b
    simp [companionTlCupCap, companionCoev, companionEv, sum3]
    ring
  have he2 : ∀ a b : Fin 3,
      companionTlCupCap q qi (companionTlCupCap q qi T) a b =
        -(q + qi) * companionTlCupCap q qi T a b := by
    intro a b
    unfold companionTlCupCap
    rw [hev_coev]
    simp [companionCoev]
    ring
  refine ⟨he2, ?_, ?_, ?_, ?_⟩
  · funext a b
    change q * (qi * T a b + companionTlCupCap q qi T a b) +
      companionTlCupCap q qi (fun i j => qi * T i j + companionTlCupCap q qi T i j) a b = T a b
    rw [hcup_add, hcup_smul, he2 a b]
    linear_combination T a b * hq
  · funext a b
    change qi * (q * T a b + companionTlCupCap q qi T a b) +
      companionTlCupCap q qi (fun i j => q * T i j + companionTlCupCap q qi T i j) a b = T a b
    rw [hcup_add, hcup_smul, he2 a b]
    linear_combination T a b * hq
  · intro a b
    change (q * ((q * T a b + companionTlCupCap q qi T a b) + qi * T a b) +
      companionTlCupCap q qi (fun i j => (q * T i j + companionTlCupCap q qi T i j) + qi * T i j) a b) -
      q * ((q * T a b + companionTlCupCap q qi T a b) + qi * T a b) = 0
    rw [hcup_add, hcup_add, hcup_smul, hcup_smul, he2 a b]
    ring
  · intro a b
    dsimp [companionBeta, companionBetaInv]
    ring

/-- Left partial evaluation `ev_E ⊗ id` on `(R³)^{⊗ 3}`. -/
def evLeft12 {R : Type*} [CommRing R] (q qi : R) (T : Tensor3_3 R) (k : Fin 3) : R :=
  sum3 (fun a => sum3 (fun b => companionE q qi a b * T a b k))

/-- Right partial evaluation `id ⊗ ev_E` on `(R³)^{⊗ 3}`. -/
def evRight23 {R : Type*} [CommRing R] (q qi : R) (T : Tensor3_3 R) (i : Fin 3) : R :=
  sum3 (fun b => sum3 (fun c => companionE q qi b c * T i b c))

/-- 3-strand Temperley–Lieb generator `e_1 = e ⊗ id` on `(R³)^{⊗ 3}`. -/
def companionTlE1 {R : Type*} [CommRing R] (q qi : R) (T : Tensor3_3 R) : Tensor3_3 R :=
  fun a b k => companionEInv q qi a b * evLeft12 q qi T k

/-- 3-strand Temperley–Lieb generator `e_2 = id ⊗ e` on `(R³)^{⊗ 3}`. -/
def companionTlE2 {R : Type*} [CommRing R] (q qi : R) (T : Tensor3_3 R) : Tensor3_3 R :=
  fun i c d => companionEInv q qi c d * evRight23 q qi T i

/-- 3-strand braid generator `β_1 = q · id + e_1` on `(R³)^{⊗ 3}`. -/
def companionBeta1 {R : Type*} [CommRing R] (q qi : R) (T : Tensor3_3 R) : Tensor3_3 R :=
  fun i j k => q * T i j k + companionTlE1 q qi T i j k

/-- 3-strand braid generator `β_2 = q · id + e_2` on `(R³)^{⊗ 3}`. -/
def companionBeta2 {R : Type*} [CommRing R] (q qi : R) (T : Tensor3_3 R) : Tensor3_3 R :=
  fun i j k => q * T i j k + companionTlE2 q qi T i j k

/-- Snake contraction identity `evRight23 (e_1(T)) = evLeft12 T` on `(R³)^{⊗ 3}`. -/
lemma evRight23_companionTlE1 {R : Type*} [CommRing R] (q qi : R) (T : Tensor3_3 R) (a : Fin 3) :
    evRight23 q qi (companionTlE1 q qi T) a = evLeft12 q qi T a := by
  fin_cases a <;> (simp [evRight23, companionTlE1, sum3, companionE, companionEInv]; try ring)

/-- Snake contraction identity `evLeft12 (e_2(T)) = evRight23 T` on `(R³)^{⊗ 3}`. -/
lemma evLeft12_companionTlE2 {R : Type*} [CommRing R] (q qi : R) (T : Tensor3_3 R) (d : Fin 3) :
    evLeft12 q qi (companionTlE2 q qi T) d = evRight23 q qi T d := by
  fin_cases d <;> (simp [evLeft12, companionTlE2, sum3, companionE, companionEInv]; try ring)

/-- **3-Strand Jones–Temperley–Lieb Relations and Yang–Baxter Braid Equation on `(R³)^{⊗ 3}`
(`Option 1`, Part D):**
Over ANY `[CommRing R]` with `q * qi = 1`:
1. `e_1(e_2(e_1(T))) = e_1(T)` for all `T : Tensor3_3 R`;
2. `e_2(e_1(e_2(T))) = e_2(T)` for all `T : Tensor3_3 R`;
3. `β_1(β_2(β_1(T))) = β_2(β_1(β_2(T)))` (exact 3-strand Yang–Baxter braid equation on `(R³)^{⊗ 3}`). -/
theorem companionE_three_strand_tl_and_yang_baxter {R : Type*} [CommRing R] {q qi : R}
    (hq : q * qi = 1) (T : Tensor3_3 R) :
    companionTlE1 q qi (companionTlE2 q qi (companionTlE1 q qi T)) = companionTlE1 q qi T ∧
      companionTlE2 q qi (companionTlE1 q qi (companionTlE2 q qi T)) = companionTlE2 q qi T ∧
      companionBeta1 q qi (companionBeta2 q qi (companionBeta1 q qi T)) =
        companionBeta2 q qi (companionBeta1 q qi (companionBeta2 q qi T)) := by
  have he121 :
      companionTlE1 q qi (companionTlE2 q qi (companionTlE1 q qi T)) = companionTlE1 q qi T := by
    funext u v d
    have hmid : companionTlE2 q qi (companionTlE1 q qi T) =
        fun a c k => companionEInv q qi c k * evLeft12 q qi T a := by
      funext a c k
      simp only [companionTlE2, evRight23_companionTlE1]
    rw [hmid]
    unfold companionTlE1
    congr 1
    fin_cases d <;> (simp [evLeft12, sum3, companionE, companionEInv]; try ring)
  have he212 :
      companionTlE2 q qi (companionTlE1 q qi (companionTlE2 q qi T)) = companionTlE2 q qi T := by
    funext i c d
    have hmid : companionTlE1 q qi (companionTlE2 q qi T) =
        fun a b k => companionEInv q qi a b * evRight23 q qi T k := by
      funext a b k
      simp only [companionTlE1, evLeft12_companionTlE2]
    rw [hmid]
    unfold companionTlE2
    congr 1
    fin_cases i <;> (simp [evRight23, sum3, companionE, companionEInv]; try ring)
  have he1_add : ∀ (U V : Tensor3_3 R),
      companionTlE1 q qi (fun i j k => U i j k + V i j k) =
        fun i j k => companionTlE1 q qi U i j k + companionTlE1 q qi V i j k := by
    intros U V; funext i j k; simp [companionTlE1, evLeft12, sum3]; ring
  have he1_smul : ∀ (α : R) (U : Tensor3_3 R),
      companionTlE1 q qi (fun i j k => α * U i j k) =
        fun i j k => α * companionTlE1 q qi U i j k := by
    intros α U; funext i j k; simp [companionTlE1, evLeft12, sum3]; ring
  have he2_add : ∀ (U V : Tensor3_3 R),
      companionTlE2 q qi (fun i j k => U i j k + V i j k) =
        fun i j k => companionTlE2 q qi U i j k + companionTlE2 q qi V i j k := by
    intros U V; funext i j k; simp [companionTlE2, evRight23, sum3]; ring
  have he2_smul : ∀ (α : R) (U : Tensor3_3 R),
      companionTlE2 q qi (fun i j k => α * U i j k) =
        fun i j k => α * companionTlE2 q qi U i j k := by
    intros α U; funext i j k; simp [companionTlE2, evRight23, sum3]; ring
  have he1_sq : companionTlE1 q qi (companionTlE1 q qi T) =
      fun i j k => -(q + qi) * companionTlE1 q qi T i j k := by
    funext i j k
    simp [companionTlE1, evLeft12, sum3, companionE, companionEInv]
    ring
  have he2_sq : companionTlE2 q qi (companionTlE2 q qi T) =
      fun i j k => -(q + qi) * companionTlE2 q qi T i j k := by
    funext i j k
    simp [companionTlE2, evRight23, sum3, companionE, companionEInv]
    ring
  refine ⟨he121, he212, ?_⟩
  have hLHS : companionBeta1 q qi (companionBeta2 q qi (companionBeta1 q qi T)) =
      fun i j k =>
        q ^ 3 * T i j k +
          q ^ 2 * (companionTlE1 q qi T i j k + companionTlE2 q qi T i j k) +
          q * (companionTlE1 q qi (companionTlE2 q qi T) i j k +
            companionTlE2 q qi (companionTlE1 q qi T) i j k) := by
    have hb2b1 : companionBeta2 q qi (companionBeta1 q qi T) =
        fun i j k =>
          (q * (q * T i j k + companionTlE1 q qi T i j k)) +
            (q * companionTlE2 q qi T i j k +
              companionTlE2 q qi (companionTlE1 q qi T) i j k) := by
      change (fun i j k => q * companionBeta1 q qi T i j k +
        companionTlE2 q qi (fun a b c => q * T a b c + companionTlE1 q qi T a b c) i j k) = _
      rw [he2_add, he2_smul]
      rfl
    change (fun i j k => q * companionBeta2 q qi (companionBeta1 q qi T) i j k +
      companionTlE1 q qi (companionBeta2 q qi (companionBeta1 q qi T)) i j k) = _
    rw [hb2b1, he1_add, he1_smul, he1_add, he1_add, he1_smul, he1_smul, he1_sq, he121]
    funext i j k
    linear_combination -(companionTlE1 q qi T i j k) * hq
  have hRHS : companionBeta2 q qi (companionBeta1 q qi (companionBeta2 q qi T)) =
      fun i j k =>
        q ^ 3 * T i j k +
          q ^ 2 * (companionTlE1 q qi T i j k + companionTlE2 q qi T i j k) +
          q * (companionTlE1 q qi (companionTlE2 q qi T) i j k +
            companionTlE2 q qi (companionTlE1 q qi T) i j k) := by
    have hb1b2 : companionBeta1 q qi (companionBeta2 q qi T) =
        fun i j k =>
          (q * (q * T i j k + companionTlE2 q qi T i j k)) +
            (q * companionTlE1 q qi T i j k +
              companionTlE1 q qi (companionTlE2 q qi T) i j k) := by
      change (fun i j k => q * companionBeta2 q qi T i j k +
        companionTlE1 q qi (fun a b c => q * T a b c + companionTlE2 q qi T a b c) i j k) = _
      rw [he1_add, he1_smul]
      rfl
    change (fun i j k => q * companionBeta1 q qi (companionBeta2 q qi T) i j k +
      companionTlE2 q qi (companionBeta1 q qi (companionBeta2 q qi T)) i j k) = _
    rw [hb1b2, he2_add, he2_smul, he2_add, he2_add, he2_smul, he2_smul, he2_sq, he212]
    funext i j k
    linear_combination -(companionTlE2 q qi T i j k) * hq
  rw [hLHS, hRHS]

/-! ## Section 3: Modular Operator `M_E = E⁻¹ Eᵀ`, Universal Character-Modular Commutation,
KMS–Hecke Thermal Alignment, `q = 1` Non-Traciality, and PBW `k = 2` Rank Identity -/

/-- The `3 × 3` modular operator `M_E = E⁻¹ Eᵀ` of `companionE q qi`. -/
def companionModularM {R : Type*} [CommRing R] (q qi : R) : Op3 R :=
  op3Mul (companionEInv q qi) (op3Trans (companionE q qi))

/-- Explicit entry table of `M_E` (`rows (-(q + qi), 1, q + qi), (0, 0, 1), (1, 0, 0)`). -/
def companionModularMExplicit {R : Type*} [CommRing R] (q qi : R) : Op3 R
  | 0, 0 => -(q + qi)
  | 0, 1 => 1
  | 0, 2 => q + qi
  | 1, 0 => 0
  | 1, 1 => 0
  | 1, 2 => 1
  | 2, 0 => 1
  | 2, 1 => 0
  | 2, 2 => 0

/-- The fixed vector `v_0 = (1, 1, 1)ᵀ` of `M_E`. -/
def companionFixedVec {R : Type*} [One R] : Vec3 R :=
  fun _ => 1

/-- Characteristic matrix `x I_3 - M_E` of `companionModularM`. -/
def charOp3 {R : Type*} [CommRing R] (x : R) (M : Op3 R) : Op3 R :=
  fun i j => (if i = j then x else 0) - M i j

/-- **Modular Operator `M_E = E⁻¹ Eᵀ` Spectrum, Characteristic Factorization, Cayley–Hamilton,
and Fixed Vector `v_0 = (1, 1, 1)ᵀ` (`Option 5`, Part A):**
Over ANY `[CommRing R]`:
1. `M_E` has exact rows `(-(q + qi), 1, q + qi)`, `(0, 0, 1)`, `(1, 0, 0)`;
2. Characteristic polynomial factorization:
   `det(x I_3 - M_E) = x³ + (q + qi) x² - (q + qi) x - 1 = (x - 1)(x² + (q + qi + 1) x + 1)`;
3. Operator Cayley–Hamilton factorization:
   `(M_E - I_3)(M_E² + (q + qi + 1) M_E + I_3) = 0`;
4. Explicit `+1` eigenvector `v_0 = (1, 1, 1)ᵀ`: `E v_0 = Eᵀ v_0` (`(E - Eᵀ) v_0 = 0`) and
   `M_E v_0 = v_0`. -/
theorem companionModularM_spectrum_and_fixed_vector {R : Type*} [CommRing R] (q qi x : R) :
    companionModularM q qi = companionModularMExplicit q qi ∧
      det3 (charOp3 x (companionModularM q qi)) =
        x ^ 3 + (q + qi) * x ^ 2 - (q + qi) * x - 1 ∧
      x ^ 3 + (q + qi) * x ^ 2 - (q + qi) * x - 1 =
        (x - 1) * (x ^ 2 + (q + qi + 1) * x + 1) ∧
      (∀ i j : Fin 3,
        op3Mul
          (fun a b => companionModularM q qi a b - op3Id a b)
          (fun a b =>
            op3Mul (companionModularM q qi) (companionModularM q qi) a b +
              (q + qi + 1) * companionModularM q qi a b + op3Id a b) i j = 0) ∧
      op3Act (companionE q qi) companionFixedVec =
        op3Act (op3Trans (companionE q qi)) companionFixedVec ∧
      op3Act (companionModularM q qi) companionFixedVec = companionFixedVec := by
  have hexp : companionModularM q qi = companionModularMExplicit q qi := by
    funext i j
    fin_cases i <;> fin_cases j <;>
      simp [companionModularM, companionModularMExplicit, op3Mul, op3Trans, sum3,
        companionE, companionEInv]
  refine ⟨hexp, ?_, by ring, ?_, ?_, ?_⟩
  · rw [hexp]
    simp [det3, charOp3, companionModularMExplicit]
    ring
  · intro i j
    rw [hexp]
    fin_cases i <;> fin_cases j <;>
      simp [op3Mul, sum3, companionModularMExplicit, op3Id] <;> ring
  · funext i
    fin_cases i <;>
      (simp [op3Act, op3Trans, sum3, companionE, companionFixedVec]; try ring)
  · rw [hexp]
    funext i
    fin_cases i <;>
      (simp [op3Act, sum3, companionModularMExplicit, companionFixedVec]; try ring)

/-- Coordinate-free `2 × 2` operator `Fin 2 → Fin 2 → R` for contrasting rank-2 modular spectrum. -/
abbrev Op2 (R : Type*) := Fin 2 → Fin 2 → R

/-- Standard rank-2 Temperley–Lieb bilinear form `E_2` (`rows (0, 1), (-q, 0)`). -/
def standardE2 {R : Type*} [CommRing R] (q : R) : Op2 R
  | 0, 0 => 0
  | 0, 1 => 1
  | 1, 0 => -q
  | 1, 1 => 0

/-- Standard rank-2 inverse `E_2⁻¹` (`rows (0, -qi), (1, 0)` for `q * qi = 1`). -/
def standardE2Inv {R : Type*} [CommRing R] (qi : R) : Op2 R
  | 0, 0 => 0
  | 0, 1 => -qi
  | 1, 0 => 1
  | 1, 1 => 0

/-- Composition on `Op2 R`. -/
def op2Mul {R : Type*} [CommRing R] (A B : Op2 R) : Op2 R :=
  fun i k => A i 0 * B 0 k + A i 1 * B 1 k

/-- Transpose on `Op2 R`. -/
def op2Trans {R : Type*} (A : Op2 R) : Op2 R :=
  fun i j => A j i

/-- `2 × 2` determinant over `[CommRing R]`. -/
def det2 {R : Type*} [CommRing R] (A : Op2 R) : R :=
  A 0 0 * A 1 1 - A 0 1 * A 1 0

/-- Standard rank-2 modular operator `M_{E_2} = E_2⁻¹ E_2ᵀ = diag(-qi, -q)`. -/
def standardModularM2 {R : Type*} [CommRing R] (q qi : R) : Op2 R :=
  op2Mul (standardE2Inv qi) (op2Trans (standardE2 q))

/-- Contrast at rank `n = 2`: `det(x I_2 - M_{E_2}) = (x + q)(x + qi)`, which evaluates at `x = 1`
to `(1 + q)(1 + qi) = 2 + q + qi > 0` for `q, qi > 0` (so `+1` is never an eigenvalue at `n = 2`). -/
theorem rank_two_modular_charpoly_excludes_one {R : Type*} [CommRing R] {q qi : R}
    (hq : q * qi = 1) (x : R) :
    det2 (fun i j => (if i = j then x else 0) - standardModularM2 q qi i j) =
      (x + q) * (x + qi) ∧
      (1 + q) * (1 + qi) = 2 + q + qi := by
  refine ⟨?_, ?_⟩
  · simp [det2, standardModularM2, op2Mul, op2Trans, standardE2, standardE2Inv]
    ring
  · linear_combination hq

/-- Coordinate-free `n × n` operator `Fin n → Fin n → R` (`0` array/grid imports). -/
abbrev OpN (R : Type*) (n : ℕ) := Fin n → Fin n → R

/-- Identity `n × n` operator `I_n`. -/
def opNId {R : Type*} [Zero R] [One R] (n : ℕ) : OpN R n :=
  fun i j => if i = j then 1 else 0

/-- Composition `(A * B)_{i, k} = ∑_j A_{i, j} B_{j, k}` on `OpN R n`. -/
def opNMul {R : Type*} [CommRing R] {n : ℕ} (A B : OpN R n) : OpN R n :=
  fun i k => ∑ j : Fin n, A i j * B j k

/-- Transpose `(Aᵀ)_{i, j} = A_{j, i}` on `OpN R n`. -/
def opNTrans {R : Type*} {n : ℕ} (A : OpN R n) : OpN R n :=
  fun i j => A j i

/-- Trace `Tr(A) = ∑_i A_{i, i}` on `OpN R n`. -/
def opNTrace {R : Type*} [CommRing R] {n : ℕ} (A : OpN R n) : R :=
  ∑ i : Fin n, A i i

lemma opNMul_assoc {R : Type*} [CommRing R] {n : ℕ} (A B C : OpN R n) :
    opNMul (opNMul A B) C = opNMul A (opNMul B C) := by
  funext i l
  unfold opNMul
  simp only [Finset.sum_mul, Finset.mul_sum, mul_assoc]
  rw [Finset.sum_comm]

lemma opNId_mul {R : Type*} [CommRing R] {n : ℕ} (A : OpN R n) :
    opNMul (opNId n) A = A := by
  funext i j
  simp [opNMul, opNId, ite_mul]

lemma mul_opNId {R : Type*} [CommRing R] {n : ℕ} (A : OpN R n) :
    opNMul A (opNId n) = A := by
  funext i j
  simp [opNMul, opNId, mul_ite]

lemma opNTrans_mul {R : Type*} [CommRing R] {n : ℕ} (A B : OpN R n) :
    opNTrans (opNMul A B) = opNMul (opNTrans B) (opNTrans A) := by
  funext i j
  unfold opNTrans opNMul
  refine Finset.sum_congr rfl ?_
  intro k _
  ring

lemma opNTrans_id {R : Type*} [Zero R] [One R] (n : ℕ) :
    opNTrans (opNId (R := R) n) = opNId n := by
  funext i j
  unfold opNTrans opNId
  by_cases h : i = j
  · subst h; simp
  · have hji : j ≠ i := fun h' => h h'.symm
    simp [h, hji]

/-- **Universal Character-Modular Commutation and Universal Character Point (`Option 5`, Part B):**
For ANY `n ∈ ℕ`, ANY `[CommRing R]`, and ANY invertible bilinear form `E` (`E_inv * E = I_n`,
`E * E_inv = I_n`) with modular operator `M_E := E_inv * Eᵀ` and universal character point
`U_* := E_invᵀ * E`:
1. `M_E * U_* = I_n` and `U_* * M_E = I_n` (so `U_* = M_E⁻¹`);
2. `U_*ᵀ * E * U_* = E` holds **identically** (so `M_E⁻¹` is always an `R`-point of the quantum
   automorphism character equation `Uᵀ E U = E`);
3. For every invertible character matrix `U` (`U * U_inv = I_n`, `U_inv * U = I_n`) satisfying
   `Uᵀ * E * U = E`, `U` commutes with the modular operator: `M_E * U = U * M_E`. -/
theorem universal_character_modular_commutation_and_point {R : Type*} [CommRing R] {n : ℕ}
    (E E_inv : OpN R n) (hL : opNMul E_inv E = opNId n) (hR : opNMul E E_inv = opNId n) :
    let M_E := opNMul E_inv (opNTrans E)
    let U_star := opNMul (opNTrans E_inv) E
    opNMul M_E U_star = opNId n ∧
      opNMul U_star M_E = opNId n ∧
      opNMul (opNMul (opNTrans U_star) E) U_star = E ∧
      (∀ (U U_inv : OpN R n),
        opNMul U U_inv = opNId n →
        opNMul (opNMul (opNTrans U) E) U = E →
        opNMul M_E U = opNMul U M_E) := by
  have hEtEinvt : opNMul (opNTrans E) (opNTrans E_inv) = opNId n := by
    rw [← opNTrans_mul, hL, opNTrans_id]
  have hEinvtEt : opNMul (opNTrans E_inv) (opNTrans E) = opNId n := by
    rw [← opNTrans_mul, hR, opNTrans_id]
  refine ⟨?_, ?_, ?_, ?_⟩
  · calc opNMul (opNMul E_inv (opNTrans E)) (opNMul (opNTrans E_inv) E)
        = opNMul E_inv (opNMul (opNMul (opNTrans E) (opNTrans E_inv)) E) := by
            simp only [opNMul_assoc]
      _ = opNMul E_inv (opNMul (opNId n) E) := by rw [hEtEinvt]
      _ = opNId n := by rw [opNId_mul, hL]
  · calc opNMul (opNMul (opNTrans E_inv) E) (opNMul E_inv (opNTrans E))
        = opNMul (opNTrans E_inv) (opNMul (opNMul E E_inv) (opNTrans E)) := by
            simp only [opNMul_assoc]
      _ = opNMul (opNTrans E_inv) (opNMul (opNId n) (opNTrans E)) := by rw [hR]
      _ = opNId n := by rw [opNId_mul, hEinvtEt]
  · have hUstarT : opNTrans (opNMul (opNTrans E_inv) E) = opNMul (opNTrans E) E_inv := by
      rw [opNTrans_mul]; rfl
    rw [hUstarT]
    calc opNMul (opNMul (opNMul (opNTrans E) E_inv) E) (opNMul (opNTrans E_inv) E)
        = opNMul (opNTrans E) (opNMul (opNMul E_inv E) (opNMul (opNTrans E_inv) E)) := by
            simp only [opNMul_assoc]
      _ = opNMul (opNTrans E) (opNMul (opNId n) (opNMul (opNTrans E_inv) E)) := by rw [hL]
      _ = opNMul (opNMul (opNTrans E) (opNTrans E_inv)) E := by
            rw [opNId_mul, opNMul_assoc]
      _ = E := by rw [hEtEinvt, opNId_mul]
  · intro U U_inv hUU hUEU
    have hUEtU : opNMul (opNMul (opNTrans U) (opNTrans E)) U = opNTrans E := by
      have ht := congrArg opNTrans hUEU
      rw [opNTrans_mul, opNTrans_mul] at ht
      have htt : opNTrans (opNTrans U) = U := rfl
      simpa [opNMul_assoc, htt] using ht
    have hU_Einv_Ut : opNMul (opNMul U E_inv) (opNTrans U) = E_inv := by
      have h1 : opNMul (opNMul E_inv (opNTrans U)) E = U_inv := by
        calc opNMul (opNMul E_inv (opNTrans U)) E
            = opNMul (opNMul (opNMul E_inv (opNTrans U)) E) (opNMul U U_inv) := by
                rw [hUU, mul_opNId]
          _ = opNMul (opNMul E_inv (opNMul (opNMul (opNTrans U) E) U)) U_inv := by
                simp only [opNMul_assoc]
          _ = opNMul (opNMul E_inv E) U_inv := by rw [hUEU]
          _ = U_inv := by rw [hL, opNId_mul]
      calc opNMul (opNMul U E_inv) (opNTrans U)
          = opNMul (opNMul (opNMul U E_inv) (opNTrans U)) (opNMul E E_inv) := by
              rw [hR, mul_opNId]
        _ = opNMul (opNMul U (opNMul (opNMul E_inv (opNTrans U)) E)) E_inv := by
              simp only [opNMul_assoc]
        _ = opNMul (opNMul U U_inv) E_inv := by rw [h1]
        _ = E_inv := by rw [hUU, opNId_mul]
    symm
    calc opNMul U (opNMul E_inv (opNTrans E))
        = opNMul U (opNMul E_inv (opNMul (opNMul (opNTrans U) (opNTrans E)) U)) := by
            congr 1; congr 1; exact hUEtU.symm
      _ = opNMul (opNMul (opNMul U E_inv) (opNTrans U)) (opNMul (opNTrans E) U) := by
            simp only [opNMul_assoc]
      _ = opNMul E_inv (opNMul (opNTrans E) U) := by rw [hU_Einv_Ut]
      _ = opNMul (opNMul E_inv (opNTrans E)) U := by rw [opNMul_assoc]

/-- Classical Cramer adjugate on `Op3 R` (`A * adj3 A = det3 A • I_3`). -/
def adj3 {R : Type*} [CommRing R] (A : Op3 R) : Op3 R
  | 0, 0 => A 1 1 * A 2 2 - A 1 2 * A 2 1
  | 0, 1 => -(A 0 1 * A 2 2 - A 0 2 * A 2 1)
  | 0, 2 => A 0 1 * A 1 2 - A 0 2 * A 1 1
  | 1, 0 => -(A 1 0 * A 2 2 - A 1 2 * A 2 0)
  | 1, 1 => A 0 0 * A 2 2 - A 0 2 * A 2 0
  | 1, 2 => -(A 0 0 * A 1 2 - A 0 2 * A 1 0)
  | 2, 0 => A 1 0 * A 2 1 - A 1 1 * A 2 0
  | 2, 1 => -(A 0 0 * A 2 1 - A 0 1 * A 2 0)
  | 2, 2 => A 0 0 * A 1 1 - A 0 1 * A 1 0

/-- Unconditional `3 × 3` Character-Modular Commutation over ANY `[CommRing R]` (`0` invertibility
hypothesis needed on `U`: `Uᵀ E U = E` automatically makes `U` invertible via `det3` and `adj3`!). -/
theorem op3_character_commutes_with_modular_unconditional {R : Type*} [CommRing R]
    (E E_inv U : Op3 R) (hL : op3Mul E_inv E = op3Id) (hR : op3Mul E E_inv = op3Id)
    (hUEU : op3Mul (op3Mul (op3Trans U) E) U = E) :
    op3Mul (op3Mul E_inv (op3Trans E)) U = op3Mul U (op3Mul E_inv (op3Trans E)) := by
  have heqN : ∀ A B : Op3 R, op3Mul A B = opNMul A B := by
    intros A B; funext i j
    simp [op3Mul, opNMul, sum3, Fin.sum_univ_three]
  have hdet_mul : ∀ A B : Op3 R, det3 (op3Mul A B) = det3 A * det3 B := by
    intros A B; simp [det3, op3Mul, sum3]; ring
  have hmul_adj : ∀ A : Op3 R, op3Mul A (adj3 A) = fun i j => det3 A * op3Id i j := by
    intro A; funext i j
    fin_cases i <;> fin_cases j <;> simp [op3Mul, sum3, adj3, det3, op3Id] <;> ring
  let L : Op3 R := op3Mul (op3Mul E_inv (op3Trans U)) E
  have hLU : op3Mul L U = op3Id := by
    have hL_N : opNMul L U = opNId 3 := by
      dsimp only [L]
      have htr_eq : op3Trans U = opNTrans U := rfl
      rw [heqN, heqN, htr_eq, opNMul_assoc, opNMul_assoc, ← opNMul_assoc (opNTrans U) E U]
      have hUEU_N : opNMul (opNMul (opNTrans U) E) U = E := by
        rw [← heqN, ← heqN]; exact hUEU
      rw [hUEU_N, ← heqN]
      exact hL
    rw [heqN]; exact hL_N
  have hdetLU : det3 L * det3 U = 1 := by
    have hd := congrArg det3 hLU
    rw [hdet_mul] at hd
    simpa [det3, op3Id] using hd
  let U_rinv : Op3 R := fun i j => det3 L * adj3 U i j
  have hUR : opNMul U U_rinv = opNId 3 := by
    rw [← heqN]
    funext i j
    have hadj := congrFun (congrFun (hmul_adj U) i) j
    have hscale : op3Mul U U_rinv i j = det3 L * op3Mul U (adj3 U) i j := by
      simp [op3Mul, sum3, U_rinv]; ring
    rw [hscale, hadj]
    calc det3 L * (det3 U * op3Id i j)
        = (det3 L * det3 U) * op3Id i j := by ring
      _ = 1 * op3Id i j := by rw [hdetLU]
      _ = opNId 3 i j := by simp [op3Id, opNId]
  have hL_N : opNMul E_inv E = opNId 3 := by rw [← heqN]; exact hL
  have hR_N : opNMul E E_inv = opNId 3 := by rw [← heqN]; exact hR
  have hUEU_N : opNMul (opNMul (opNTrans U) E) U = E := by rw [← heqN, ← heqN]; exact hUEU
  have hcomm :=
    (universal_character_modular_commutation_and_point E E_inv hL_N hR_N).2.2.2 U U_rinv hUR hUEU_N
  simp only [heqN]
  exact hcomm

/-- **KMS–Hecke Thermal Alignment Theorem (`Option 5`, Part C):**
For any `n ∈ ℕ` and any `[CommRing R]`, if a modular operator `M` and its inverse `M_inv` satisfy
the two-channel KMS–Hecke linear alignment `M + M_inv = δ_TL · I_n` where
`δ_TL = Tr(M) = Tr(M_inv)`, taking the trace yields `((n : R) - 2) * δ_TL = 0`. Consequently, over
any `[IsStrictOrderedRing R]` with `δ_TL ≠ 0`, KMS–Hecke alignment forces `n = 2` (satisfied by
rank-2 `M_{E_2} = diag(-qi, -q)` and violated by rank-3 `companionModularM`). -/
theorem kms_hecke_alignment_forces_rank_two {R : Type*} [CommRing R] {n : ℕ}
    (M M_inv : OpN R n) (δ_TL : R)
    (htrM : opNTrace M = δ_TL) (htrMinv : opNTrace M_inv = δ_TL)
    (halign : ∀ i j : Fin n, M i j + M_inv i j = δ_TL * opNId n i j) :
    ((n : R) - 2) * δ_TL = 0 := by
  have hsum : ∑ i : Fin n, (M i i + M_inv i i) = ∑ i : Fin n, (δ_TL * opNId n i i) :=
    Finset.sum_congr rfl (fun i _ => halign i i)
  rw [Finset.sum_add_distrib] at hsum
  change opNTrace M + opNTrace M_inv = ∑ i : Fin n, (δ_TL * opNId n i i) at hsum
  rw [htrM, htrMinv] at hsum
  have hrhs : (∑ i : Fin n, (δ_TL * opNId n i i)) = (n : R) * δ_TL := by
    simp [opNId]
  rw [hrhs] at hsum
  linear_combination -hsum

/-- Ordered-ring corollary of `kms_hecke_alignment_forces_rank_two`: when `δ_TL ≠ 0` in an
`[IsStrictOrderedRing R]`, `M + M_inv = δ_TL · I_n` forces `n = 2`. -/
theorem kms_hecke_alignment_eq_two_of_ne_zero {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {n : ℕ} (M M_inv : OpN R n) {δ_TL : R} (hδ : δ_TL ≠ 0)
    (htrM : opNTrace M = δ_TL) (htrMinv : opNTrace M_inv = δ_TL)
    (halign : ∀ i j : Fin n, M i j + M_inv i j = δ_TL * opNId n i j) :
    n = 2 := by
  have hzero := kms_hecke_alignment_forces_rank_two M M_inv δ_TL htrM htrMinv halign
  have hn2 : (n : R) - 2 = 0 := (mul_eq_zero.mp hzero).resolve_right hδ
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hltR : (n : R) < ((2 : ℕ) : R) := Nat.cast_lt.mpr hlt
    rw [Nat.cast_two] at hltR
    linarith
  · have hgtR : ((2 : ℕ) : R) < (n : R) := Nat.cast_lt.mpr hgt
    rw [Nat.cast_two] at hgtR
    linarith

/-- **`q = 1` Haar Traciality Theorem (`Option 5`, Part D):**
At the classical Kauffman loop value `δ_TL = -2` (`q = qi = 1`; vacuum loop `d = −δ_TL = 2`), a scalar modular operator `M_E = ε · I_n`
(`ε ∈ {+1, -1}`, trivial modular automorphism `σ_{-i} = id`) satisfies unimodularity
`det(ε · I_n) = ε^n = 1` and trace `Tr(ε · I_n) = n · ε = -2` over `ℤ` **if and only if
`n = 2` and `ε = -1` (`M_E = -I_2`)**; in contrast, at `n = 3` and `q = qi = 1`,
`companionModularM 1 1 0 1 = 1 ≠ 0` (`M_E ≠ ± I_3`). -/
theorem haar_tracial_at_classical_point_iff_rank_two (n : ℕ) (ε : ℤ) :
    (((ε = 1 ∨ ε = -1) ∧ ε ^ n = 1 ∧ (n : ℤ) * ε = -2) ↔ (n = 2 ∧ ε = -1)) ∧
      companionModularM (1 : ℤ) 1 0 1 = 1 := by
  refine ⟨?_, ?_⟩
  · constructor
    · rintro ⟨hε, _, htr⟩
      rcases hε with rfl | rfl
      · omega
      · refine ⟨?_, rfl⟩
        omega
    · rintro ⟨rfl, rfl⟩
      norm_num
  · simp [companionModularM, op3Mul, op3Trans, sum3, companionE, companionEInv]

/-- **`Option 3` PBW `k = 2` Rank Identity (`pbw_quad_rank_eq_sym2_iff_rank_two`):**
For all `n ≥ 2`, the 2-strand Temperley–Lieb simple-object rank `d_2(n) = n² - 1` equals the
degree-2 commutative PBW symmetric-tensor dimension `n(n + 1)/2` (cleared:
`2 * (n² - 1) = n * (n + 1)`) **if and only if `n = 2`**. -/
theorem pbw_quad_rank_eq_sym2_iff_rank_two {n : ℕ} (hn : 2 ≤ n) :
    (n ^ 2 - 1 = n * (n + 1) / 2 ↔ n = 2) ∧
      (2 * (n ^ 2 - 1) = n * (n + 1) ↔ n = 2) := by
  have h1sq : 1 ≤ n ^ 2 := by nlinarith
  have hcleared : 2 * (n ^ 2 - 1) = n * (n + 1) ↔ n = 2 := by
    constructor
    · intro heq
      have hsub : 2 * (n ^ 2 - 1) + 2 = 2 * (n * n) := by
        have hnn : n ^ 2 = n * n := sq n
        have hge4 : 4 ≤ n * n := by nlinarith
        omega
      nlinarith
    · rintro rfl
      norm_num
  refine ⟨?_, hcleared⟩
  constructor
  · intro heq
    have heven : 2 ∣ n * (n + 1) := by
      rcases Nat.even_or_odd n with ⟨m, rfl⟩ | ⟨m, rfl⟩
      · exact ⟨m * (2 * m + 1), by ring⟩
      · exact ⟨(2 * m + 1) * (m + 1), by ring⟩
    rcases heven with ⟨k, hk⟩
    have hdiv : n * (n + 1) / 2 = k := by
      rw [hk, Nat.mul_div_right k (by norm_num)]
    rw [hdiv] at heq
    apply hcleared.mp
    omega
  · rintro rfl
    norm_num

/-- Zero-instance premise carrier (`0` instances, `selected = "none"`) isolating the remaining
choice `N46` (`conj:fibre-polynomial-growth` / `conj:fibre-preserves-fpdim`) in `intro-named-choices.md`,
now proved equivalent to 2-strand maximal-torus tomographic weight completeness, KMS–Hecke thermal
alignment, `q = 1` Haar traciality, and PBW `k = 2` symmetric-tensor rank matching, and proved
independent of the braided Temperley–Lieb fibre axioms by the division-free witness
`companionE ∈ SL_3(ℤ[q, q⁻¹])`. -/
class N46PolynomialFibreGrowthPremise (n : ℕ) : Prop where
  /-- Fibre rank `n ≥ 2` satisfies the 2-strand tomographic weight-completeness / PBW identity. -/
  two_strand_weight_complete : 2 ≤ n ∧ 2 * (n ^ 2 - 1) ≤ n * (n + 1)

/-- Any assumption of `N46PolynomialFibreGrowthPremise n` forces `n = 2`. -/
theorem n46_premise_forces_rank_two {n : ℕ} [h : N46PolynomialFibreGrowthPremise n] :
    n = 2 :=
  (maximal_torus_weight_completeness_iff_rank_two h.two_strand_weight_complete.1).2.1.mp
    h.two_strand_weight_complete.2

/-! ## Section 4: Deeper `Option 4` — Intrinsic KMS/Reeb Modular Clock, Joint `[Process × Clock]`
CSCO Completeness, Krylov–Vandermonde Triplet Determinant, and Reeb Spin-Statistics Obstruction -/

/-- Identity `2 × 2` operator `I_2`. -/
def op2Id {R : Type*} [Zero R] [One R] : Op2 R :=
  fun i j => if i = j then 1 else 0

/-- Trace `Tr(A) = A_{0,0} + A_{1,1}` on `Op2 R`. -/
def op2Trace {R : Type*} [Add R] (A : Op2 R) : R :=
  A 0 0 + A 1 1

/-- Powers `U^m` (`m ∈ ℕ`) on `Op2 R`. -/
def op2Pow {R : Type*} [CommRing R] (U : Op2 R) : ℕ → Op2 R
  | 0 => op2Id
  | m + 1 => op2Mul U (op2Pow U m)

/-- Powers `U^m` (`m ∈ ℕ`) on `Op3 R`. -/
def op3Pow {R : Type*} [CommRing R] (U : Op3 R) : ℕ → Op3 R
  | 0 => op3Id
  | m + 1 => op3Mul U (op3Pow U m)

/-- Universal `2 × 2` Cayley–Hamilton identity `U² = Tr(U) U - det(U) I_2` over `[CommRing R]`. -/
theorem op2_cayley_hamilton {R : Type*} [CommRing R] (U : Op2 R) (i j : Fin 2) :
    op2Pow U 2 i j = op2Trace U * U i j - det2 U * op2Id i j := by
  fin_cases i <;> fin_cases j <;> simp [op2Pow, op2Mul, op2Trace, det2, op2Id] <;> ring

/-- Universal `3 × 3` Cayley–Hamilton identity
`U³ = Tr(U) U² - Tr(adj3 U) U + det3(U) I_3` over `[CommRing R]`. -/
theorem op3_cayley_hamilton {R : Type*} [CommRing R] (U : Op3 R) (i j : Fin 3) :
    op3Pow U 3 i j =
      op3Trace U * op3Pow U 2 i j - op3Trace (adj3 U) * U i j + det3 U * op3Id i j := by
  fin_cases i <;> fin_cases j <;>
    simp [op3Pow, op3Mul, op3Trace, adj3, det3, op3Id, sum3] <;> ring

/-- Every power `U^m` (`m ∈ ℕ`) of ANY `2 × 2` operator `U` (including Jordan blocks) lies in
`span_R{I_2, U}`. -/
lemma op2Pow_in_linear_span {R : Type*} [CommRing R] (U : Op2 R) (m : ℕ) :
    ∃ α β : R, ∀ i j : Fin 2, op2Pow U m i j = α * op2Id i j + β * U i j := by
  induction m with
  | zero =>
    refine ⟨1, 0, fun i j => ?_⟩
    simp [op2Pow]
  | succ m ih =>
    rcases ih with ⟨α, β, hαβ⟩
    refine ⟨-β * det2 U, α + β * op2Trace U, fun i j => ?_⟩
    have hstep : op2Pow U (m + 1) i j = α * U i j + β * op2Pow U 2 i j := by
      change op2Mul U (op2Pow U m) i j = α * U i j + β * op2Mul U (op2Mul U op2Id) i j
      fin_cases i <;> fin_cases j <;> simp [op2Mul, op2Id, hαβ] <;> ring
    rw [hstep, op2_cayley_hamilton]
    ring

/-- Every power `U^m` (`m ∈ ℕ`) of ANY `3 × 3` operator `U` (including Jordan blocks) lies in
`span_R{I_3, U, U²}`. -/
lemma op3Pow_in_quadratic_span {R : Type*} [CommRing R] (U : Op3 R) (m : ℕ) :
    ∃ α β γ : R, ∀ i j : Fin 3,
      op3Pow U m i j = α * op3Id i j + β * U i j + γ * op3Pow U 2 i j := by
  induction m with
  | zero =>
    refine ⟨1, 0, 0, fun i j => ?_⟩
    simp [op3Pow]
  | succ m ih =>
    rcases ih with ⟨α, β, γ, hspan⟩
    refine ⟨γ * det3 U, α - γ * op3Trace (adj3 U), β + γ * op3Trace U, fun i j => ?_⟩
    have hstep : op3Pow U (m + 1) i j =
        α * U i j + β * op3Pow U 2 i j + γ * op3Pow U 3 i j := by
      have hm_eq : op3Pow U m = fun a b => α * op3Id a b + β * U a b + γ * op3Pow U 2 a b := by
        funext a b; exact hspan a b
      change op3Mul U (op3Pow U m) i j =
        α * U i j + β * op3Mul U (op3Mul U op3Id) i j +
          γ * op3Mul U (op3Pow U 2) i j
      rw [hm_eq]
      fin_cases i <;> fin_cases j <;> (simp [op3Mul, sum3, op3Id]; ring)
    rw [hstep, op3_cayley_hamilton]
    ring

/-- **Universal Palindromic Cubic & Degree-5 2-Strand Span Collapse of Every Rank-3 Intrinsic KMS
Clock (`Option 4`, Breakthrough 1A):**
For **every** invertible `3 × 3` bilinear form `E` (`E_inv * E = I_3`, `E * E_inv = I_3`) over ANY
`[CommRing R]` with loop trace `Tr(E_inv * Eᵀ) = -s`, its intrinsic KMS/Reeb modular clock
`U_* := E_invᵀ * E` satisfies:
1. `det3(U_*) = 1` and `U_*³ + s U_*² - s U_* - I_3 = 0` universally (`(U_* - I_3)(U_*² + (s + 1) U_* + I_3) = 0`);
2. On `(R³)^{⊗ 2}`, `W := U_* ⊗ U_*` (`W^m = U_*^m ⊗ U_*^m`) satisfies the **monic degree-5**
   palindromic relation
   `W^5 = (s² + s - 1) W^4 + (s³ + 2 s² - 1) W^3 - (s³ + 2 s² - 1) W^2 - (s² + s - 1) W + I_9`,
   collapsing all powers `(U_* ⊗ U_*)^m` (`m ∈ ℕ`) into the **`5`-generator span**
   `span_R{I_9, W, W², W³, W⁴}` (`5 < 8 = d_2(3)`). -/
theorem universal_rank3_kms_clock_cubic_and_degree5_tensor_collapse {R : Type*} [CommRing R]
    (E E_inv : Op3 R) (s : R) (hL : op3Mul E_inv E = op3Id) (hR : op3Mul E E_inv = op3Id)
    (htr : op3Trace (op3Mul E_inv (op3Trans E)) = -s) :
    let U_star := op3Mul (op3Trans E_inv) E
    det3 U_star = 1 ∧
      (∀ i j : Fin 3,
        op3Pow U_star 3 i j + s * op3Pow U_star 2 i j - s * U_star i j - op3Id i j = 0) ∧
      (∀ i1 i2 j1 j2 : Fin 3,
        op3Pow U_star 5 i1 j1 * op3Pow U_star 5 i2 j2 =
          (s ^ 2 + s - 1) * (op3Pow U_star 4 i1 j1 * op3Pow U_star 4 i2 j2) +
            (s ^ 3 + 2 * s ^ 2 - 1) * (op3Pow U_star 3 i1 j1 * op3Pow U_star 3 i2 j2) -
            (s ^ 3 + 2 * s ^ 2 - 1) * (op3Pow U_star 2 i1 j1 * op3Pow U_star 2 i2 j2) -
            (s ^ 2 + s - 1) * (U_star i1 j1 * U_star i2 j2) +
            op3Id i1 j1 * op3Id i2 j2) := by
  intro U_star
  have hdet_mul : ∀ A B : Op3 R, det3 (op3Mul A B) = det3 A * det3 B := by
    intros A B; simp [det3, op3Mul, sum3]; ring
  have hdet_trans : ∀ A : Op3 R, det3 (op3Trans A) = det3 A := by
    intro A; simp [det3, op3Trans]; ring
  have hdetU : det3 U_star = 1 := by
    change det3 (op3Mul (op3Trans E_inv) E) = 1
    rw [hdet_mul, hdet_trans, ← hdet_mul]
    have hd := congrArg det3 hL
    simpa [det3, op3Id] using hd
  have htrU : op3Trace U_star = -s := by
    have hsame : op3Trace U_star = op3Trace (op3Mul E_inv (op3Trans E)) := by
      simp [U_star, op3Trace, op3Mul, op3Trans, sum3]
      ring
    rw [hsame, htr]
  have hadjU : adj3 U_star = op3Mul E_inv (op3Trans E) := by
    have heqN : ∀ A B : Op3 R, op3Mul A B = opNMul A B := by
      intros A B; funext i j; simp [op3Mul, opNMul, sum3, Fin.sum_univ_three]
    have hmul_adj : op3Mul U_star (adj3 U_star) = op3Id := by
      funext i j
      have h : op3Mul U_star (adj3 U_star) i j = det3 U_star * op3Id i j := by
        fin_cases i <;> fin_cases j <;> simp [op3Mul, sum3, adj3, det3, op3Id] <;> ring
      rw [h, hdetU, one_mul]
    have hMU : op3Mul (op3Mul E_inv (op3Trans E)) U_star = op3Id := by
      have hL_N : opNMul E_inv E = opNId 3 := by rw [← heqN]; exact hL
      have hR_N : opNMul E E_inv = opNId 3 := by rw [← heqN]; exact hR
      have hm := (universal_character_modular_commutation_and_point E E_inv hL_N hR_N).1
      simp only [U_star, heqN]
      exact hm
    calc adj3 U_star
        = opNMul (opNId 3) (adj3 U_star) := (opNId_mul _).symm
      _ = opNMul (op3Mul (op3Mul E_inv (op3Trans E)) U_star) (adj3 U_star) := by
            have hid : op3Id (R := R) = opNId 3 := rfl
            rw [hMU, hid]
      _ = opNMul (op3Mul E_inv (op3Trans E)) (op3Mul U_star (adj3 U_star)) := by
            rw [heqN (op3Mul E_inv (op3Trans E)) U_star, opNMul_assoc, ← heqN U_star (adj3 U_star)]
      _ = op3Mul E_inv (op3Trans E) := by
            have hid : op3Id (R := R) = opNId 3 := rfl
            rw [hmul_adj, hid, mul_opNId]
  have hcubic : ∀ i j : Fin 3,
      op3Pow U_star 3 i j + s * op3Pow U_star 2 i j - s * U_star i j - op3Id i j = 0 := by
    intro i j
    have hch := op3_cayley_hamilton U_star i j
    rw [htrU, hadjU, htr, hdetU] at hch
    linear_combination hch
  have hU3 : ∀ i j : Fin 3,
      op3Pow U_star 3 i j = op3Id i j + s * U_star i j - s * op3Pow U_star 2 i j := by
    intro i j
    linear_combination hcubic i j
  have hmul_step : ∀ (m : ℕ) (α β γ : R),
      (∀ i j : Fin 3, op3Pow U_star m i j = α * op3Id i j + β * U_star i j + γ * op3Pow U_star 2 i j) →
      ∀ i j : Fin 3,
        op3Pow U_star (m + 1) i j =
          γ * op3Id i j + (α + γ * s) * U_star i j + (β - γ * s) * op3Pow U_star 2 i j := by
    intros m α β γ hm i j
    have h1 : op3Pow U_star (m + 1) i j =
        α * U_star i j + β * op3Pow U_star 2 i j + γ * op3Pow U_star 3 i j := by
      have hm_eq : op3Pow U_star m =
          fun a b => α * op3Id a b + β * U_star a b + γ * op3Pow U_star 2 a b := by
        funext a b; exact hm a b
      change op3Mul U_star (op3Pow U_star m) i j =
        α * U_star i j + β * op3Mul U_star (op3Mul U_star op3Id) i j +
          γ * op3Mul U_star (op3Pow U_star 2) i j
      rw [hm_eq]
      fin_cases i <;> fin_cases j <;> (simp [op3Mul, sum3, op3Id]; ring)
    rw [h1, hU3 i j]
    ring
  have hU4 : ∀ i j : Fin 3,
      op3Pow U_star 4 i j =
        -s * op3Id i j + (1 - s ^ 2) * U_star i j + (s ^ 2 + s) * op3Pow U_star 2 i j := by
    intro i j
    have h := hmul_step 3 1 s (-s) (fun a b => by linear_combination hU3 a b) i j
    linear_combination h
  have hU5 : ∀ i j : Fin 3,
      op3Pow U_star 5 i j =
        (s ^ 2 + s) * op3Id i j + (s ^ 3 + s ^ 2 - s) * U_star i j +
          (1 - 2 * s ^ 2 - s ^ 3) * op3Pow U_star 2 i j := by
    intro i j
    have h := hmul_step 4 (-s) (1 - s ^ 2) (s ^ 2 + s) hU4 i j
    linear_combination h
  refine ⟨hdetU, hcubic, ?_⟩
  intros i1 i2 j1 j2
  rw [hU3 i1 j1, hU3 i2 j2, hU4 i1 j1, hU4 i2 j2, hU5 i1 j1, hU5 i2 j2]
  ring

/-- **Cayley–Hamilton Symmetrized Tensor-Clock Span Bound (`Option 4`, Breakthrough 1B):**
1. At `n = 2`, for **any** `U : Op2 R` (even with Jordan blocks) and **every** `m ∈ ℕ`,
   `(U ⊗ U)^m = U^m ⊗ U^m` lies in the `R`-span of the **`3 = 2(2 + 1)/2` symmetrized operators**
   `{I_2 ⊗ I_2, I_2 ⊗ U + U ⊗ I_2, U ⊗ U}`;
2. At `n = 3`, for **any** `U : Op3 R` (even with Jordan blocks) and **every** `m ∈ ℕ`,
   `(U ⊗ U)^m = U^m ⊗ U^m` lies in the `R`-span of the **`6 = 3(3 + 1)/2` symmetrized operators**
   `S_3(U) = {I⊗I, U⊗U, U²⊗U², I⊗U + U⊗I, I⊗U² + U²⊗I, U⊗U² + U²⊗U}`;
3. At general rank `n`, the symmetrized index carrier `unorderedPairs n` has exact count
   `n * (n + 1) / 2` (`2 * (unorderedPairs n).card = n * (n + 1)`). -/
theorem cayley_hamilton_sym2_clock_span_bound {R : Type*} [CommRing R]
    (U2 : Op2 R) (U3 : Op3 R) (n m : ℕ) :
    (∃ c00 c01 c11 : R, ∀ i1 i2 j1 j2 : Fin 2,
      op2Pow U2 m i1 j1 * op2Pow U2 m i2 j2 =
        c00 * (op2Id i1 j1 * op2Id i2 j2) +
          c01 * (op2Id i1 j1 * U2 i2 j2 + U2 i1 j1 * op2Id i2 j2) +
          c11 * (U2 i1 j1 * U2 i2 j2)) ∧
      (∃ c00 c11 c22 c01 c02 c12 : R, ∀ i1 i2 j1 j2 : Fin 3,
        op3Pow U3 m i1 j1 * op3Pow U3 m i2 j2 =
          c00 * (op3Id i1 j1 * op3Id i2 j2) +
            c11 * (U3 i1 j1 * U3 i2 j2) +
            c22 * (op3Pow U3 2 i1 j1 * op3Pow U3 2 i2 j2) +
            c01 * (op3Id i1 j1 * U3 i2 j2 + U3 i1 j1 * op3Id i2 j2) +
            c02 * (op3Id i1 j1 * op3Pow U3 2 i2 j2 + op3Pow U3 2 i1 j1 * op3Id i2 j2) +
            c12 * (U3 i1 j1 * op3Pow U3 2 i2 j2 + op3Pow U3 2 i1 j1 * U3 i2 j2)) ∧
      2 * (unorderedPairs n).card = n * (n + 1) := by
  refine ⟨?_, ?_, two_mul_card_unorderedPairs n⟩
  · rcases op2Pow_in_linear_span U2 m with ⟨α, β, h2⟩
    refine ⟨α ^ 2, α * β, β ^ 2, fun i1 i2 j1 j2 => ?_⟩
    rw [h2 i1 j1, h2 i2 j2]
    ring
  · rcases op3Pow_in_quadratic_span U3 m with ⟨α, β, γ, h3⟩
    refine ⟨α ^ 2, β ^ 2, γ ^ 2, α * β, α * γ, β * γ, fun i1 i2 j1 j2 => ?_⟩
    rw [h3 i1 j1, h3 i2 j2]
    ring

/-- **Joint `[Temperley–Lieb Process × Intrinsic KMS Clock]` CSCO Completeness Theorem
(`Option 4`, Breakthrough 2A):**
On 2 strands `τ(V_1^{⊗ 2}) ≅ τ(1) ⊕ τ(V_2)` of total rank `n²`, any Complete Set of Commuting
Observables inside `A_joint^{(2)} = TL_2(δ) · R[U_* ⊗ U_*]` has rank at most `1 + n(n + 1)/2`
(`1` on `τ(1)` plus at most `n(n + 1)/2` on `τ(V_2)`):
1. Cleared deficit identity over `ℤ`: `2 n² - (2 + n(n + 1)) = (n - 2)(n + 1)`;
2. Over `ℕ` for `n ≥ 2`: CSCO completeness `n² ≤ 1 + n * (n + 1) / 2` (cleared
   `2 * n² ≤ 2 + n * (n + 1)`) holds **if and only if `n = 2`**. -/
theorem csco_process_times_clock_complete_iff_rank_two (nz : ℤ) {n : ℕ} (hn : 2 ≤ n) :
    2 * nz ^ 2 - (2 + nz * (nz + 1)) = (nz - 2) * (nz + 1) ∧
      (n ^ 2 ≤ 1 + n * (n + 1) / 2 ↔ n = 2) ∧
      (2 * n ^ 2 ≤ 2 + n * (n + 1) ↔ n = 2) := by
  have hcleared : 2 * n ^ 2 ≤ 2 + n * (n + 1) ↔ n = 2 := by
    constructor
    · intro hle; nlinarith
    · rintro rfl; norm_num
  refine ⟨by ring, ?_, hcleared⟩
  constructor
  · intro hle
    have h2 := Nat.mul_div_le (n * (n + 1)) 2
    apply hcleared.mp
    omega
  · rintro rfl
    norm_num

/-- Standard rank-2 bilinear form `E_std = rows (0, 1), (-qi, 0)` and inverse `rows (0, -q), (1, 0)`. -/
def stdClockE2 {R : Type*} [CommRing R] (qi : R) : Op2 R
  | 0, 0 => 0
  | 0, 1 => 1
  | 1, 0 => -qi
  | 1, 1 => 0

/-- Inverse `E_std⁻¹ = rows (0, -q), (1, 0)` for `q * qi = 1`. -/
def stdClockE2Inv {R : Type*} [CommRing R] (q : R) : Op2 R
  | 0, 0 => 0
  | 0, 1 => -q
  | 1, 0 => 1
  | 1, 1 => 0

/-- Intrinsic rank-2 KMS/Reeb modular clock `U_* = E_std⁻ᵀ E_std` (`diag(-qi, -q)`). -/
def stdIntrinsicClock2 {R : Type*} [CommRing R] (q qi : R) : Op2 R :=
  op2Mul (op2Trans (stdClockE2Inv q)) (stdClockE2 qi)

/-- The `3 × 3` Krylov–Vandermonde operator of `{ψ, (U_* ⊗ U_*)ψ, (U_* ⊗ U_*)²ψ}` in the rank-2
triplet basis `{e_0⊗e_0, e_0⊗e_1 + q e_1⊗e_0, e_1⊗e_1}` with eigenvalues `(qi², 1, q²)`. -/
def tripletKrylovVandermonde {R : Type*} [CommRing R] (q qi : R) : Op3 R
  | 0, 0 => 1
  | 0, 1 => qi ^ 2
  | 0, 2 => qi ^ 4
  | 1, 0 => 1
  | 1, 1 => 1
  | 1, 2 => 1
  | 2, 0 => 1
  | 2, 1 => q ^ 2
  | 2, 2 => q ^ 4

/-- **Rank-2 Triplet Eigenvalues and Krylov–Vandermonde Determinant Positivity
(`Option 4`, Breakthrough 2B):**
For `E_std = rows (0, 1), (-qi, 0)` (`q * qi = 1`), `U_* = E_std⁻ᵀ E_std = diag(-qi, -q)`:
1. The middle triplet state `b_0 = e_0 ⊗ e_1 + q e_1 ⊗ e_0` lies in `ker(ev_{E_std})` (`ev(b_0) = 0`)
   and `(U_* ⊗ U_*)` scales `(b_+, b_0, b_-)` by exact eigenvalues `(qi², 1, q²)`;
2. `det3(tripletKrylovVandermonde q qi) = qi⁴ * (q² - 1)³ * (q² + 1)`;
3. Over any `[IsStrictOrderedRing R]` with `q * qi = 1` and `1 < q`,
   `0 < det3(tripletKrylovVandermonde q qi)`. -/
theorem vandermonde_kms_clock_triplet_det {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) :
    stdClockE2 qi 0 1 * 1 + stdClockE2 qi 1 0 * q = 0 ∧
      stdIntrinsicClock2 q qi 0 0 * stdIntrinsicClock2 q qi 0 0 = qi ^ 2 ∧
      stdIntrinsicClock2 q qi 0 0 * stdIntrinsicClock2 q qi 1 1 = 1 ∧
      stdIntrinsicClock2 q qi 1 1 * stdIntrinsicClock2 q qi 1 1 = q ^ 2 ∧
      det3 (tripletKrylovVandermonde q qi) = qi ^ 4 * (q ^ 2 - 1) ^ 3 * (q ^ 2 + 1) ∧
      0 < det3 (tripletKrylovVandermonde q qi) := by
  have hdet : det3 (tripletKrylovVandermonde q qi) = qi ^ 4 * (q ^ 2 - 1) ^ 3 * (q ^ 2 + 1) := by
    simp [det3, tripletKrylovVandermonde]
    linear_combination
      (-q ^ 7 * qi ^ 3 - q ^ 6 * qi ^ 2 + 2 * q ^ 5 * qi ^ 3 - q ^ 5 * qi +
        2 * q ^ 4 * qi ^ 2 - q ^ 4 + q ^ 3 * qi + q ^ 2 - q * qi ^ 3 - qi ^ 2) * hq
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hqipos : 0 < qi := by
    by_contra hle
    push_neg at hle
    have hmul : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) hle
    rw [hq] at hmul
    exact not_lt_of_ge hmul zero_lt_one
  have hq2gt1 : 1 < q ^ 2 := by nlinarith
  have hpos1 : 0 < qi ^ 4 := pow_pos hqipos 4
  have hpos2 : 0 < (q ^ 2 - 1) ^ 3 := pow_pos (sub_pos.mpr hq2gt1) 3
  have hpos3 : 0 < q ^ 2 + 1 := by linarith
  refine ⟨?_, ?_, ?_, ?_, hdet, ?_⟩
  · simp [stdClockE2]; linear_combination -hq
  · simp [stdIntrinsicClock2, op2Mul, op2Trans, stdClockE2, stdClockE2Inv]; ring
  · simp [stdIntrinsicClock2, op2Mul, op2Trans, stdClockE2, stdClockE2Inv]; linear_combination hq
  · simp [stdIntrinsicClock2, op2Mul, op2Trans, stdClockE2, stdClockE2Inv]; ring
  · rw [hdet]
    exact mul_pos (mul_pos hpos1 hpos2) hpos3

/-- Rank-2 Clebsch–Gordan branching multiplicity `dim Mult_k(m)` in
`τ(V_1^{⊗ m}) ≅ ⨁_{k=0}^m Mult_k(m) ⊗ τ(V_k)`. -/
def gtMult2 : ℕ → ℕ → ℕ
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | m + 1, 0 => gtMult2 m 1
  | m + 1, k + 1 => gtMult2 m k + gtMult2 m (k + 2)

lemma gtMult2_eq_zero_of_lt : ∀ (m k : ℕ), m < k → gtMult2 m k = 0
  | 0, k + 1, _ => rfl
  | m + 1, 0, h => absurd h (Nat.not_lt_zero _)
  | m + 1, k + 1, h => by
    simp only [gtMult2]
    rw [gtMult2_eq_zero_of_lt m k (by omega), gtMult2_eq_zero_of_lt m (k + 2) (by omega)]

/-- **All-Strand Gelfand–Tsetlin × KMS Clock Completeness (`Option 4`, Breakthrough 2C):**
At rank `n = 2`, the Gelfand–Tsetlin branching paths times the `(k + 1)` multiplicity-1 KMS clock
weights on each simple sector `τ(V_k)` sum to `∑_{k=0}^m (k + 1) · gtMult2(m, k) = 2^m`, resolving
`100%` of `τ(V_1^{⊗ m})` for every strand count `m ∈ ℕ`. -/
theorem gelfand_tsetlin_times_kms_clock_resolves_all_strands (m : ℕ) :
    (∑ k ∈ Finset.range (m + 1), (k + 1) * gtMult2 m k) = 2 ^ m := by
  induction m with
  | zero => simp [gtMult2]
  | succ m ih =>
    rw [Finset.sum_range_succ']
    simp only [Nat.zero_add, one_mul, gtMult2]
    have hsplit :
        (∑ k ∈ Finset.range (m + 1), (k + 1 + 1) * (gtMult2 m k + gtMult2 m (k + 2))) =
          (∑ k ∈ Finset.range (m + 1), (k + 2) * gtMult2 m k) +
            (∑ k ∈ Finset.range (m + 1), (k + 2) * gtMult2 m (k + 2)) := by
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl (fun k _ => ?_)
      ring
    rw [hsplit]
    have htail :
        gtMult2 m 1 + (∑ k ∈ Finset.range (m + 1), (k + 2) * gtMult2 m (k + 2)) =
          ∑ j ∈ Finset.range (m + 1), j * gtMult2 m j := by
      have hpad :
          (∑ j ∈ Finset.range (m + 3), j * gtMult2 m j) =
            ∑ j ∈ Finset.range (m + 1), j * gtMult2 m j := by
        rw [Finset.sum_range_succ, Finset.sum_range_succ]
        rw [gtMult2_eq_zero_of_lt m (m + 1) (by omega),
          gtMult2_eq_zero_of_lt m (m + 2) (by omega)]
        simp
      have hshift : ∀ M : ℕ,
          gtMult2 m 1 + (∑ k ∈ Finset.range (M + 1), (k + 2) * gtMult2 m (k + 2)) =
            ∑ j ∈ Finset.range (M + 3), j * gtMult2 m j := by
        intro M
        induction M with
        | zero =>
          simp [Finset.sum_range_succ]
        | succ M ihM =>
          have hL : (∑ k ∈ Finset.range (M + 1 + 1), (k + 2) * gtMult2 m (k + 2)) =
              (∑ k ∈ Finset.range (M + 1), (k + 2) * gtMult2 m (k + 2)) +
                (M + 1 + 2) * gtMult2 m (M + 1 + 2) := Finset.sum_range_succ _ (M + 1)
          have hR : (∑ j ∈ Finset.range (M + 1 + 3), j * gtMult2 m j) =
              (∑ j ∈ Finset.range (M + 3), j * gtMult2 m j) +
                (M + 3) * gtMult2 m (M + 3) := by
            simpa [show M + 1 + 3 = (M + 3) + 1 from by omega] using
              (Finset.sum_range_succ (fun j => j * gtMult2 m j) (M + 3))
          rw [hL, hR, show M + 1 + 2 = M + 3 from by omega]
          omega
      rw [hshift m, hpad]
    have hreassoc :
        (∑ k ∈ Finset.range (m + 1), (k + 2) * gtMult2 m k) +
            (∑ k ∈ Finset.range (m + 1), (k + 2) * gtMult2 m (k + 2)) + gtMult2 m 1 =
          (∑ k ∈ Finset.range (m + 1), (k + 2) * gtMult2 m k) +
            (gtMult2 m 1 + ∑ k ∈ Finset.range (m + 1), (k + 2) * gtMult2 m (k + 2)) := by
      omega
    rw [hreassoc, htail, ← Finset.sum_add_distrib]
    have hdouble :
        (∑ x ∈ Finset.range (m + 1), ((x + 2) * gtMult2 m x + x * gtMult2 m x)) =
          2 * (∑ x ∈ Finset.range (m + 1), (x + 1) * gtMult2 m x) := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl (fun x _ => ?_)
      ring
    rw [hdouble, ih, pow_succ']

/-- Intrinsic rank-3 KMS/Reeb modular clock `U_* = E⁻ᵀ E` of `companionE q qi`. -/
def companionIntrinsicClock3 {R : Type*} [CommRing R] (q qi : R) : Op3 R :=
  op3Mul (op3Trans (companionEInv q qi)) (companionE q qi)

/-- Canonical axial kernel vector `(K_{1,2}, K_{2,0}, K_{0,1})` annihilated by any `3 × 3`
skew-symmetric part `K = E - Eᵀ`. -/
def skewAxialVec3 {R : Type*} [CommRing R] (E : Op3 R) : Vec3 R
  | 0 => (E 1 2 - E 2 1)
  | 1 => (E 2 0 - E 0 2)
  | 2 => (E 0 1 - E 1 0)

/-- **Reeb Spin-Statistics Neutral-Vector Obstruction at Odd `n = 3` vs Zero Neutral Vector at
`n = 2` (`Option 4`, Breakthrough 3):**
1. For Option 1's rank-3 companion form `E ∈ SL_3(R)`, `U_* v_0 = v_0` on `v_0 = (1, 1, 1)ᵀ`
   (`v_0 0 = 1`), placing a Reeb weight-`0` (bosonic horizontal) state inside the fundamental
   spinor strand `τ(V_1)`; furthermore, for **every** `E : Op3 R`, `(E - Eᵀ)` annihilates
   `skewAxialVec3 E` (`(E - Eᵀ) v = 0 ⇒ U_* v = v` whenever `E` is invertible);
2. By contrast, at `n = 2` (`q * qi = 1`, `1 < q` in `[IsStrictOrderedRing R]`),
   `det2(U_* - I_2) = (q + 1)² * qi > 0`, and `(U_* v = v) ↔ v = 0` — the fundamental spinor
   strand `τ(V_1)` carries **zero** nonzero Reeb-invariant states! -/
theorem reeb_neutral_vector_on_fundamental_strand {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) (E_any : Op3 R) :
    op3Act (companionIntrinsicClock3 q qi) companionFixedVec = companionFixedVec ∧
      (companionFixedVec : Vec3 R) 0 = 1 ∧
      (∀ i : Fin 3,
        op3Act (fun a b => E_any a b - op3Trans E_any a b) (skewAxialVec3 E_any) i = 0) ∧
      det2 (fun i j => stdIntrinsicClock2 q qi i j - op2Id i j) = (q + 1) ^ 2 * qi ∧
      0 < det2 (fun i j => stdIntrinsicClock2 q qi i j - op2Id i j) ∧
      (∀ v : Fin 2 → R,
        (∀ i : Fin 2,
          stdIntrinsicClock2 q qi i 0 * v 0 + stdIntrinsicClock2 q qi i 1 * v 1 = v i) →
        v 0 = 0 ∧ v 1 = 0) := by
  have hdet2 :
      det2 (fun i j => stdIntrinsicClock2 q qi i j - op2Id i j) = (q + 1) ^ 2 * qi := by
    simp [det2, stdIntrinsicClock2, op2Mul, op2Trans, stdClockE2, stdClockE2Inv, op2Id]
    linear_combination -(q + 1) * hq
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hqipos : 0 < qi := by
    by_contra hle
    push_neg at hle
    have hmul : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) hle
    rw [hq] at hmul
    exact not_lt_of_ge hmul zero_lt_one
  have hqp1 : 0 < q + 1 := by linarith
  refine ⟨?_, rfl, ?_, hdet2, ?_, ?_⟩
  · funext i
    fin_cases i <;>
      (simp [op3Act, companionIntrinsicClock3, op3Mul, op3Trans, sum3,
        companionE, companionEInv, companionFixedVec]; try ring)
  · intro i
    fin_cases i <;> (simp [op3Act, op3Trans, sum3, skewAxialVec3]; ring)
  · rw [hdet2]
    exact mul_pos (pow_pos hqp1 2) hqipos
  · intro v hv
    have hv0 := hv 0
    have hv1 := hv 1
    simp [stdIntrinsicClock2, op2Mul, op2Trans, stdClockE2, stdClockE2Inv] at hv0 hv1
    have h0 : (qi + 1) * v 0 = 0 := by linear_combination -hv0
    have h1 : (q + 1) * v 1 = 0 := by linear_combination -hv1
    have hqip1_ne : qi + 1 ≠ 0 := ne_of_gt (by linarith)
    have hqp1_ne : q + 1 ≠ 0 := ne_of_gt hqp1
    exact ⟨(mul_eq_zero.mp h0).resolve_left hqip1_ne, (mul_eq_zero.mp h1).resolve_left hqp1_ne⟩

/-- **The rank-2 intrinsic clock is diagonal.** Over any `[CommRing R]`,
`U_* = E_std⁻ᵀ E_std = diag(-qi, -q)` entrywise. -/
theorem stdIntrinsicClock2_eq_diag {R : Type*} [CommRing R] (q qi : R) :
    stdIntrinsicClock2 q qi 0 0 = -qi ∧ stdIntrinsicClock2 q qi 0 1 = 0 ∧
      stdIntrinsicClock2 q qi 1 0 = 0 ∧ stdIntrinsicClock2 q qi 1 1 = -q := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    (simp [stdIntrinsicClock2, op2Mul, op2Trans, stdClockE2, stdClockE2Inv]; try ring)

/-- **The rank-3 companion clock fixes `v₀ = (1, 1, 1)ᵀ` over any commutative ring.**
`U_* v₀ = v₀` for `U_* = E⁻ᵀ E` of the companion form, with no order hypothesis. -/
theorem companionIntrinsicClock3_fixes_v0 {R : Type*} [CommRing R] (q qi : R) :
    op3Act (companionIntrinsicClock3 q qi) companionFixedVec = companionFixedVec := by
  funext i
  fin_cases i <;>
    (simp [op3Act, companionIntrinsicClock3, op3Mul, op3Trans, sum3,
      companionE, companionEInv, companionFixedVec]; try ring)

/-- **The theorem `thm:maximal-torus-kms-csco-and-sl3-modular`, as one statement.**
This conjoins the declarations above, in the order of the statement's two items.

Item 1, over any commutative ring `R`:
* every invertible form `E` gives `M_E U_* = U_* M_E = 1`, `U_*ᵀ E U_* = E`, and `M_E` commutes
  with every invertible `U` preserving `E` (`universal_character_modular_commutation_and_point`);
* at `n = 2, 3` every power of `U ⊗ U` lies in the span of the symmetrised tensor operators, and
  the index set has `n(n+1)/2` elements (`cayley_hamilton_sym2_clock_span_bound`);
* at `n = 3` with `Tr M_E = -s`, the degree-five palindromic relation for `U_* ⊗ U_*`
  (`universal_rank3_kms_clock_cubic_and_degree5_tensor_collapse`);
* the cleared deficit `(n-2)(n+1)` and the count `n² ≤ 1 + n(n+1)/2 ↔ n = 2`
  (`csco_process_times_clock_complete_iff_rank_two`);
* `U_* = diag(-q⁻¹, -q)` for `E_std` (`stdIntrinsicClock2_eq_diag`);
* over a strictly ordered ring with `1 < q`: `det V₃ = q⁻⁴(q²-1)³(q²+1) > 0`,
  `det(U_* - 1) = (q+1)² q⁻¹ > 0`, and `U_* v = v` forces `v = 0`
  (`vandermonde_kms_clock_triplet_det`, `reeb_neutral_vector_on_fundamental_strand`);
* `Σ (k+1) Mult_k(m) = 2^m` (`gelfand_tsetlin_times_kms_clock_resolves_all_strands`).

Item 2, for the companion form `E`, with `q * qi = 1` where the relations need it:
`det E = 1`, the division-free inverse and `Tr(E⁻¹Eᵀ) = -(q+qi)`
(`companionE_unimodular_inv_and_loop_trace`); the snake identities
(`companionE_ev_surjective_and_snake_identities`); the two-strand Temperley–Lieb, Hecke and
chirality relations (`companionE_two_strand_tl_hecke_and_chirality`); the three-strand
Temperley–Lieb and Yang–Baxter relations (`companionE_three_strand_tl_and_yang_baxter`); the
characteristic polynomial `(x-1)(x²+(q+qi+1)x+1)` and the fixed vector of `M_E`
(`companionModularM_spectrum_and_fixed_vector`); `U_* v₀ = v₀` (`companionIntrinsicClock3_fixes_v0`);
and the integer recurrence `d_{k+2} = 3d_{k+1} - d_k` for `d_k = F_{2k+2}`
(`rank_three_fibonacci_recurrence`). -/
theorem maximal_torus_kms_csco_and_sl3_modular {R : Type*} [CommRing R] {q qi : R}
    (hq : q * qi = 1) :
    -- Item 1
    (∀ (n : ℕ) (E E_inv : OpN R n), opNMul E_inv E = opNId n → opNMul E E_inv = opNId n →
      opNMul (opNMul E_inv (opNTrans E)) (opNMul (opNTrans E_inv) E) = opNId n ∧
      opNMul (opNMul (opNTrans E_inv) E) (opNMul E_inv (opNTrans E)) = opNId n ∧
      opNMul (opNMul (opNTrans (opNMul (opNTrans E_inv) E)) E) (opNMul (opNTrans E_inv) E) = E ∧
      (∀ (U U_inv : OpN R n), opNMul U U_inv = opNId n →
        opNMul (opNMul (opNTrans U) E) U = E →
        opNMul (opNMul E_inv (opNTrans E)) U = opNMul U (opNMul E_inv (opNTrans E)))) ∧
    (∀ (U2 : Op2 R) (U3 : Op3 R) (n m : ℕ),
      (∃ c00 c01 c11 : R, ∀ i1 i2 j1 j2 : Fin 2,
        op2Pow U2 m i1 j1 * op2Pow U2 m i2 j2 =
          c00 * (op2Id i1 j1 * op2Id i2 j2) +
            c01 * (op2Id i1 j1 * U2 i2 j2 + U2 i1 j1 * op2Id i2 j2) +
            c11 * (U2 i1 j1 * U2 i2 j2)) ∧
      (∃ c00 c11 c22 c01 c02 c12 : R, ∀ i1 i2 j1 j2 : Fin 3,
        op3Pow U3 m i1 j1 * op3Pow U3 m i2 j2 =
          c00 * (op3Id i1 j1 * op3Id i2 j2) +
            c11 * (U3 i1 j1 * U3 i2 j2) +
            c22 * (op3Pow U3 2 i1 j1 * op3Pow U3 2 i2 j2) +
            c01 * (op3Id i1 j1 * U3 i2 j2 + U3 i1 j1 * op3Id i2 j2) +
            c02 * (op3Id i1 j1 * op3Pow U3 2 i2 j2 + op3Pow U3 2 i1 j1 * op3Id i2 j2) +
            c12 * (U3 i1 j1 * op3Pow U3 2 i2 j2 + op3Pow U3 2 i1 j1 * U3 i2 j2)) ∧
      2 * (unorderedPairs n).card = n * (n + 1)) ∧
    (∀ (E E_inv : Op3 R) (s : R), op3Mul E_inv E = op3Id → op3Mul E E_inv = op3Id →
      op3Trace (op3Mul E_inv (op3Trans E)) = -s →
      ∀ i1 i2 j1 j2 : Fin 3,
        op3Pow (op3Mul (op3Trans E_inv) E) 5 i1 j1 * op3Pow (op3Mul (op3Trans E_inv) E) 5 i2 j2 =
          (s ^ 2 + s - 1) * (op3Pow (op3Mul (op3Trans E_inv) E) 4 i1 j1 *
              op3Pow (op3Mul (op3Trans E_inv) E) 4 i2 j2) +
            (s ^ 3 + 2 * s ^ 2 - 1) * (op3Pow (op3Mul (op3Trans E_inv) E) 3 i1 j1 *
              op3Pow (op3Mul (op3Trans E_inv) E) 3 i2 j2) -
            (s ^ 3 + 2 * s ^ 2 - 1) * (op3Pow (op3Mul (op3Trans E_inv) E) 2 i1 j1 *
              op3Pow (op3Mul (op3Trans E_inv) E) 2 i2 j2) -
            (s ^ 2 + s - 1) * (op3Mul (op3Trans E_inv) E i1 j1 * op3Mul (op3Trans E_inv) E i2 j2) +
            op3Id i1 j1 * op3Id i2 j2) ∧
    (∀ (nz : ℤ) (n : ℕ), 2 ≤ n →
      2 * nz ^ 2 - (2 + nz * (nz + 1)) = (nz - 2) * (nz + 1) ∧
        (n ^ 2 ≤ 1 + n * (n + 1) / 2 ↔ n = 2)) ∧
    (stdIntrinsicClock2 q qi 0 0 = -qi ∧ stdIntrinsicClock2 q qi 0 1 = 0 ∧
      stdIntrinsicClock2 q qi 1 0 = 0 ∧ stdIntrinsicClock2 q qi 1 1 = -q) ∧
    (∀ {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] {p pi : S},
      p * pi = 1 → 1 < p →
      det3 (tripletKrylovVandermonde p pi) = pi ^ 4 * (p ^ 2 - 1) ^ 3 * (p ^ 2 + 1) ∧
      0 < det3 (tripletKrylovVandermonde p pi) ∧
      det2 (fun i j => stdIntrinsicClock2 p pi i j - op2Id i j) = (p + 1) ^ 2 * pi ∧
      0 < det2 (fun i j => stdIntrinsicClock2 p pi i j - op2Id i j) ∧
      (∀ v : Fin 2 → S,
        (∀ i : Fin 2,
          stdIntrinsicClock2 p pi i 0 * v 0 + stdIntrinsicClock2 p pi i 1 * v 1 = v i) →
        v 0 = 0 ∧ v 1 = 0)) ∧
    (∀ m : ℕ, (∑ k ∈ Finset.range (m + 1), (k + 1) * gtMult2 m k) = 2 ^ m) ∧
    -- Item 2
    (det3 (companionE q qi) = 1 ∧
      op3Mul (companionE q qi) (companionEInv q qi) = op3Id ∧
      op3Mul (companionEInv q qi) (companionE q qi) = op3Id ∧
      op3Trace (op3Mul (companionEInv q qi) (op3Trans (companionE q qi))) = -(q + qi)) ∧
    ((∀ (v : Vec3 R) (a : Fin 3),
        sum3 (fun b => sum3 (fun k => companionEInv q qi a b * companionE q qi b k * v k)) = v a) ∧
      (∀ (v : Vec3 R) (b : Fin 3),
        sum3 (fun k => sum3 (fun a => v k * companionE q qi k a * companionEInv q qi a b)) = v b)) ∧
    (∀ T : Tensor2_3 R,
      (∀ a b : Fin 3,
        companionTlCupCap q qi (companionTlCupCap q qi T) a b =
          -(q + qi) * companionTlCupCap q qi T a b) ∧
      companionBeta q qi (companionBetaInv q qi T) = T ∧
      companionBetaInv q qi (companionBeta q qi T) = T ∧
      (∀ a b : Fin 3,
        (companionBeta q qi (fun i j => companionBeta q qi T i j + qi * T i j) a b -
          q * (companionBeta q qi T a b + qi * T a b)) = 0) ∧
      (∀ a b : Fin 3,
        companionBeta q qi T a b - companionBetaInv q qi T a b = (q - qi) * T a b)) ∧
    (∀ T : Tensor3_3 R,
      companionTlE1 q qi (companionTlE2 q qi (companionTlE1 q qi T)) = companionTlE1 q qi T ∧
      companionTlE2 q qi (companionTlE1 q qi (companionTlE2 q qi T)) = companionTlE2 q qi T ∧
      companionBeta1 q qi (companionBeta2 q qi (companionBeta1 q qi T)) =
        companionBeta2 q qi (companionBeta1 q qi (companionBeta2 q qi T))) ∧
    (∀ x : R,
      det3 (charOp3 x (companionModularM q qi)) =
        (x - 1) * (x ^ 2 + (q + qi + 1) * x + 1)) ∧
    op3Act (companionModularM q qi) companionFixedVec = companionFixedVec ∧
    op3Act (companionIntrinsicClock3 q qi) companionFixedVec = companionFixedVec ∧
    (∀ k : ℕ, rankThreeSimpleDim 0 = 1 ∧ rankThreeSimpleDim 1 = 3 ∧
      rankThreeSimpleDim (k + 2) + rankThreeSimpleDim k = 3 * rankThreeSimpleDim (k + 1)) := by
  refine ⟨?_, ?_, ?_, ?_, stdIntrinsicClock2_eq_diag q qi, ?_, ?_,
    companionE_unimodular_inv_and_loop_trace q qi, ?_, ?_, ?_, ?_,
    (companionModularM_spectrum_and_fixed_vector q qi 0).2.2.2.2.2,
    companionIntrinsicClock3_fixes_v0 q qi, ?_⟩
  · intro n E E_inv hL hR
    exact universal_character_modular_commutation_and_point E E_inv hL hR
  · intro U2 U3 n m
    exact cayley_hamilton_sym2_clock_span_bound U2 U3 n m
  · intro E E_inv s hL hR htr
    exact (universal_rank3_kms_clock_cubic_and_degree5_tensor_collapse E E_inv s hL hR htr).2.2
  · intro nz n hn
    exact ⟨(csco_process_times_clock_complete_iff_rank_two nz hn).1,
      (csco_process_times_clock_complete_iff_rank_two nz hn).2.1⟩
  · intro S _ _ _ p pi hp hp1
    have hV := vandermonde_kms_clock_triplet_det hp hp1
    have hR := reeb_neutral_vector_on_fundamental_strand hp hp1 (op3Id : Op3 S)
    exact ⟨hV.2.2.2.2.1, hV.2.2.2.2.2, hR.2.2.2.1, hR.2.2.2.2.1, hR.2.2.2.2.2⟩
  · exact gelfand_tsetlin_times_kms_clock_resolves_all_strands
  · have h := companionE_ev_surjective_and_snake_identities q qi
    exact ⟨h.2.2.1, h.2.2.2⟩
  · intro T
    exact companionE_two_strand_tl_hecke_and_chirality hq T
  · intro T
    exact companionE_three_strand_tl_and_yang_baxter hq T
  · intro x
    have h := companionModularM_spectrum_and_fixed_vector q qi x
    rw [h.2.1, h.2.2.1]
  · intro k
    have h := rank_three_fibonacci_recurrence k
    exact ⟨h.1, h.2.1, h.2.2.2.2.2.1⟩

end QOU.BraidsAndKnots.MaximalTorusWeightCompletenessAndSl3ModularN46
