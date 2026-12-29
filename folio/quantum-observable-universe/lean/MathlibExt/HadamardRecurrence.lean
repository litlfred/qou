import Mathlib.LinearAlgebra.InvariantBasisNumber
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Tactic

/-!
# The product of two sequences with linear recurrences has one of order at most `m * n`

Bean qou-blla. The Hadamard-product closure of holonomic sequences, without fractions.

Let `A` be a commutative domain with an injective endomorphism `σ`, and `S` a commutative
`A`-algebra with an endomorphism `τ`, the shift, such that `τ (a x) = σ a · τ x`. If
`∑_{i ≤ m} aᵢ τⁱ f = 0` with `aₘ ≠ 0` and `∑_{j ≤ n} bⱼ τʲ g = 0` with `bₙ ≠ 0`, then
`∑_{k ≤ m n} cₖ τᵏ (f g) = 0` for some `cₖ`, not all zero (`exists_recurrence_mul`).

**Why.** Up to a nonzero scalar every shift of `f` is a combination of the first `m` shifts
(`iterate_inSat`), and likewise for `g` and `n`. So up to scalars every shift of `f g` is a
combination of the `m n` products `τⁱ f · τʲ g`, and `m n + 1` such combinations are linearly
dependent over a domain.

The order is multiplied, not added, and the bound says nothing about what `f` and `g` are. For
coloured Jones sequences and connected sums see `QOU.BraidsAndKnots.ConnectedSumRecurrence`.
-/

open Submodule
namespace HadamardRecurrence

variable {A S : Type*} [CommRing A] [IsDomain A] [CommRing S] [Algebra A S]

/-- `x` lies in the span of `v` after multiplication by a nonzero scalar. -/
def InSat {ι : Type*} (v : ι → S) (x : S) : Prop :=
  ∃ d : A, d ≠ 0 ∧ d • x ∈ span A (Set.range v)

omit [IsDomain A] in
/-- The shift is semilinear over `σ`. -/
theorem shift_smul {σ : A →+* A} {τ : S →+* S} (h : ∀ a, τ (algebraMap A S a) = algebraMap A S (σ a))
    (a : A) (x : S) : τ (a • x) = σ a • τ x := by
  rw [Algebra.smul_def, map_mul, h, ← Algebra.smul_def]

/-- `InSat` passes to spans: scalars multiply. -/
theorem inSat_of_mem_span {ι κ : Type*} {v : ι → S} {w : κ → S}
    (hw : ∀ k, InSat (A := A) v (w k)) {x : S} (hx : x ∈ span A (Set.range w)) :
    InSat (A := A) v x := by
  induction hx using span_induction with
  | mem x hx => obtain ⟨k, rfl⟩ := hx; exact hw k
  | zero => exact ⟨1, one_ne_zero, by simp⟩
  | add x y _ _ hx hy =>
    obtain ⟨d, hd, h1⟩ := hx; obtain ⟨e, he, h2⟩ := hy
    refine ⟨d * e, mul_ne_zero hd he, ?_⟩
    rw [smul_add]
    refine add_mem ?_ ?_
    · rw [mul_comm, mul_smul]; exact smul_mem _ _ h1
    · rw [mul_smul]; exact smul_mem _ _ h2
  | smul a x _ hx =>
    obtain ⟨d, hd, h1⟩ := hx
    exact ⟨d, hd, by rw [smul_comm]; exact smul_mem _ _ h1⟩

/-- A nonzero scalar can be removed. -/
theorem InSat.of_smul {ι : Type*} {v : ι → S} {x : S} {a : A} (ha : a ≠ 0)
    (h : InSat (A := A) v (a • x)) : InSat (A := A) v x := by
  obtain ⟨d, hd, h1⟩ := h
  exact ⟨d * a, mul_ne_zero hd ha, by rwa [mul_smul]⟩

/-- Every shift of `f` is, up to a nonzero scalar, a combination of the first `n` shifts. -/
theorem iterate_inSat {σ : A →+* A} (hσ : Function.Injective σ) {τ : S →+* S}
    (h : ∀ a, τ (algebraMap A S a) = algebraMap A S (σ a)) {f : S} {n : ℕ} {a : ℕ → A}
    (ha : a n ≠ 0) (hf : ∑ i ∈ Finset.range (n + 1), a i • τ^[i] f = 0) (k : ℕ) :
    InSat (A := A) (fun i : Fin n => τ^[i] f) (τ^[k] f) := by
  have hgen : ∀ i ≤ n, InSat (A := A) (fun i : Fin n => τ^[i] f) (τ^[i] f) := by
    intro i hi
    rcases hi.lt_or_eq with hi | rfl
    · exact ⟨1, one_ne_zero, by rw [one_smul]; exact subset_span ⟨⟨i, hi⟩, rfl⟩⟩
    · refine ⟨a i, ha, ?_⟩
      rw [Finset.sum_range_succ] at hf
      rw [eq_neg_of_add_eq_zero_right hf]
      refine neg_mem (sum_mem fun j hj => smul_mem _ _ (subset_span ⟨⟨j, Finset.mem_range.1 hj⟩, rfl⟩))
  induction k with
  | zero => exact hgen 0 (Nat.zero_le _)
  | succ k ih =>
    obtain ⟨d, hd, hm⟩ := ih
    refine InSat.of_smul (a := σ d) ((map_ne_zero_iff σ hσ).2 hd) ?_
    rw [Function.iterate_succ_apply', ← shift_smul h]
    refine inSat_of_mem_span (w := fun i : Fin n => τ^[(i : ℕ) + 1] f) (fun i => hgen _ i.2) ?_
    generalize d • τ^[k] f = y at hm
    induction hm using span_induction with
    | mem x hx =>
      obtain ⟨i, rfl⟩ := hx
      exact subset_span ⟨i, Function.iterate_succ_apply' _ _ _⟩
    | zero => simp
    | add x y _ _ hx hy => rw [map_add]; exact add_mem hx hy
    | smul a x _ hx => rw [shift_smul h]; exact smul_mem _ _ hx

/-- **Closure under products.** Recurrences of orders `m` and `n` for `f` and `g` give a nontrivial
recurrence of order at most `m * n` for `f * g`. -/
theorem exists_recurrence_mul {σ : A →+* A} (hσ : Function.Injective σ) {τ : S →+* S}
    (h : ∀ a, τ (algebraMap A S a) = algebraMap A S (σ a)) {f g : S} {m n : ℕ} {a b : ℕ → A}
    (ha : a m ≠ 0) (hf : ∑ i ∈ Finset.range (m + 1), a i • τ^[i] f = 0)
    (hb : b n ≠ 0) (hg : ∑ i ∈ Finset.range (n + 1), b i • τ^[i] g = 0) :
    ∃ c : ℕ → A, (∃ k ≤ m * n, c k ≠ 0) ∧
      ∑ k ∈ Finset.range (m * n + 1), c k • τ^[k] (f * g) = 0 := by
  set w : Fin m × Fin n → S := fun p => τ^[p.1] f * τ^[p.2] g with hw
  have key : ∀ k : ℕ, ∃ d : A, d ≠ 0 ∧ ∃ r : Fin m × Fin n → A,
      d • τ^[k] (f * g) = ∑ p, r p • w p := by
    intro k
    obtain ⟨d, hd, h1⟩ := iterate_inSat hσ h ha hf k
    obtain ⟨e, he, h2⟩ := iterate_inSat hσ h hb hg k
    obtain ⟨r, hr⟩ := (mem_span_range_iff_exists_fun A).1 h1
    obtain ⟨s, hs⟩ := (mem_span_range_iff_exists_fun A).1 h2
    refine ⟨d * e, mul_ne_zero hd he, fun p => r p.1 * s p.2, ?_⟩
    rw [iterate_map_mul, ← smul_mul_smul_comm, ← hr, ← hs, Finset.sum_mul_sum, Fintype.sum_prod_type]
    simp only [hw, smul_mul_smul_comm]
  choose d hd r hr using key
  let T : (Fin (m * n + 1) → A) →ₗ[A] (Fin m × Fin n → A) :=
    Fintype.linearCombination A (fun k : Fin (m * n + 1) => r k)
  have hT : ¬ Function.Injective T := by
    intro hinj
    have := card_le_of_injective A T hinj
    simp at this
  rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff] at hT
  push_neg at hT
  obtain ⟨c, hc, hc0⟩ := hT
  rw [LinearMap.mem_ker, Fintype.linearCombination_apply] at hc
  obtain ⟨k, hk⟩ := Function.ne_iff.1 hc0
  refine ⟨fun k => if hk : k < m * n + 1 then c ⟨k, hk⟩ * d k else 0,
    ⟨k, Nat.lt_succ_iff.1 k.2, ?_⟩, ?_⟩
  · simpa using ⟨Nat.lt_succ_iff.1 k.2, by simpa using hk, hd k⟩
  · rw [Finset.sum_range]
    simp only [Fin.is_lt, dite_true, Fin.eta, mul_smul, hr, Finset.smul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_eq_zero fun p _ => ?_
    have := congrFun hc p
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at this
    simp only [← mul_smul, ← Finset.sum_smul, this, zero_smul]

end HadamardRecurrence
