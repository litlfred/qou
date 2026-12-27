/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.FieldTheory.RatFunc.AsPolynomial
import MathlibExt.PPartitionLinearExtension

/-!
# The `q`-Ehrhart polynomial of an order polytope

Let `r` be the order of a poset on `{0, …, m - 1}`. Its *order polytope* is the set of
`x ∈ [0, 1]ᵐ` with `x i ≤ x j` whenever `r i j`. Chapoton's `q`-Ehrhart polynomial `E` is the
polynomial with `E([n]) = Σ q^(x₁ + ⋯ + x_m)` for every `n ≥ 0`, over the lattice points `x` of the
`n`-fold polytope.

Kim and Song (arXiv 1704.05621, Proposition 2.2) give a formula when the opposite order respects
the labels, that is, `r i j` implies `j ≤ i`:
`[m]! E(x) = Σ_π q^(maj π) ∏ᵢ ([i - des π] + q^(i - des π) x)`,
the sum over the linear extensions `π` of the opposite order.

* `mem_smul_orderPolytope_iff`: the lattice points of the `n`-fold polytope.
* `eval_numerator`: the right side takes the value `[m]! Σ q^|x|` at `[n]`, for a unit `q` of any
  commutative ring.
* `kimSong`: over a domain in which the `[n]` are distinct, every `q`-Ehrhart polynomial satisfies
  the formula.
* `existsUnique_ratFunc`: over `ℚ(q)` the `q`-Ehrhart polynomial exists and is unique.

The relation `r` need not be transitive or reflexive.
-/

set_option autoImplicit false

namespace MathlibExt.OrderPolytopeQEhrhart

open Finset Polynomial Pointwise MathlibExt.PPartitionLinearExtension

variable {R : Type*} [CommRing R] {m : ℕ}

/-- The order polytope of `r`, over the rationals. -/
def orderPolytope (r : Fin m → Fin m → Prop) : Set (Fin m → ℚ) :=
  {x | (∀ i, 0 ≤ x i ∧ x i ≤ 1) ∧ ∀ i j, r i j → x i ≤ x j}

/-- The lattice points of the `n`-fold order polytope. -/
def latticePoints (r : Fin m → Fin m → Prop) (n : ℕ) : Set (Fin m → ℤ) :=
  {z | (fun i => (z i : ℚ)) ∈ (n : ℚ) • orderPolytope r}

theorem mem_latticePoints_iff {r : Fin m → Fin m → Prop} {n : ℕ} {z : Fin m → ℤ} :
    z ∈ latticePoints r n ↔ (∀ i, 0 ≤ z i ∧ z i ≤ n) ∧ ∀ i j, r i j → z i ≤ z j := by
  constructor
  · rintro ⟨x, ⟨h1, h2⟩, hx⟩
    have hx : ∀ i, (z i : ℚ) = n * x i := fun i => (congrFun hx i).symm
    have hn : (0 : ℚ) ≤ n := n.cast_nonneg
    refine ⟨fun i => ⟨?_, ?_⟩, fun i j hij => ?_⟩
    · have : (0 : ℚ) ≤ z i := hx i ▸ mul_nonneg hn (h1 i).1
      exact_mod_cast this
    · have : (z i : ℚ) ≤ n := hx i ▸ mul_le_of_le_one_right hn (h1 i).2
      exact_mod_cast this
    · have : (z i : ℚ) ≤ z j := by
        rw [hx i, hx j]; exact mul_le_mul_of_nonneg_left (h2 i j hij) hn
      exact_mod_cast this
  · rintro ⟨h1, h2⟩
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · refine ⟨0, ⟨fun i => by simp, fun i j _ => le_rfl⟩, ?_⟩
      ext i
      have := le_antisymm (h1 i).2 (by simpa using (h1 i).1)
      simp [this]
    · have hn : (0 : ℚ) < n := by exact_mod_cast hn
      refine ⟨fun i => z i / n, ⟨fun i => ⟨div_nonneg (by exact_mod_cast (h1 i).1) hn.le, ?_⟩,
        fun i j hij => ?_⟩, ?_⟩
      · rw [div_le_one hn]; exact_mod_cast (h1 i).2
      · exact div_le_div_of_nonneg_right (by exact_mod_cast h2 i j hij) hn.le
      · ext i
        show (n : ℚ) * (z i / n) = z i
        rw [mul_div_cancel₀ _ hn.ne']

/-- The weighted count `W(n O(P), q) = Σ q^(x₁ + ⋯ + x_m)` of the lattice points. -/
noncomputable def weight (r : Fin m → Fin m → Prop) (q : Rˣ) (n : ℕ) : R :=
  ∑ᶠ z ∈ latticePoints r n, ((q ^ ∑ i, z i : Rˣ) : R)

/-- The lattice points are the partitions of the opposite order. -/
theorem weight_eq (r : Fin m → Fin m → Prop) [DecidableRel r] (q : Rˣ) (n : ℕ) :
    weight r q n = ∑ σ ∈ partitions (fun i j => r j i) n, (q : R) ^ ∑ x, σ x := by
  have himg : latticePoints r n =
      ↑((partitions (fun i j => r j i) n).image fun σ i => ((σ i : ℕ) : ℤ)) := by
    ext z
    rw [mem_latticePoints_iff]
    simp only [coe_image, Set.mem_image, mem_coe, mem_partitions]
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨fun i => (z i).toNat, ⟨fun i => by have := h1 i; simp only; omega,
        fun i j hij => ?_⟩, ?_⟩
      · have := h2 j i hij; simp only; omega
      · ext i; have := h1 i; simp only; omega
    · rintro ⟨σ, ⟨h1, h2⟩, rfl⟩
      exact ⟨fun i => ⟨Int.natCast_nonneg _, Int.ofNat_le.2 (h1 i)⟩,
        fun i j hij => Int.ofNat_le.2 (h2 j i hij)⟩
  rw [weight, himg, finsum_mem_coe_finset, sum_image]
  · refine sum_congr rfl fun σ _ => ?_
    rw [← Nat.cast_sum, zpow_natCast, Units.val_pow_eq_pow_val]
  · intro σ _ τ _ h
    ext i; exact Int.ofNat_inj.1 (congrFun h i)

/-- The right side of the formula: `Σ_π q^(maj π) ∏ᵢ ([i - des π] + q^(i - des π) x)`, over the
linear extensions `π` of the opposite order, with `i` from `1` to `m`. -/
noncomputable def numerator (r : Fin m → Fin m → Prop) [DecidableRel r] (q : Rˣ) : R[X] :=
  ∑ π ∈ linearExtensions (fun i j => r j i), C ((q : R) ^ maj (descent π) m) *
    ∏ i ∈ range m, (C (qz q ((i + 1 : ℤ) - des (descent π) m)) +
      C ((q ^ ((i + 1 : ℤ) - des (descent π) m) : Rˣ) : R) * X)

/-- The value of the numerator at `[n]`, over any commutative ring. -/
theorem eval_numerator (r : Fin m → Fin m → Prop) [DecidableRel r] (hr : ∀ i j, r i j → j ≤ i)
    (q : Rˣ) (n : ℕ) : (numerator r q).eval (qz q n) = qfact q m * weight r q n := by
  rw [weight_eq, factorial_mul_sum_partitions _ (fun x y h => hr y x h), numerator, eval_finset_sum]
  refine sum_congr rfl fun π _ => ?_
  rw [eval_mul, eval_C, eval_prod]
  refine congrArg _ (prod_congr rfl fun i _ => ?_)
  rw [qz_add]; simp

/-- **Kim and Song, Proposition 2.2.** If `E([n])` is the weighted count of the lattice points of
the `n`-fold order polytope for every `n`, then
`[m]! E = Σ_π q^(maj π) ∏ᵢ ([i - des π] + q^(i - des π) x)`.
Cited result: arxiv-1704.05621v2#proposition:2.2 -/
theorem kimSong [IsDomain R] (r : Fin m → Fin m → Prop) [DecidableRel r]
    (hr : ∀ i j, r i j → j ≤ i) (q : Rˣ) (hq : Function.Injective fun n : ℕ => qz q n) (E : R[X])
    (hE : ∀ n : ℕ, E.eval (qz q n) = weight r q n) : C (qfact q m) * E = numerator r q := by
  refine eq_of_infinite_eval_eq _ _ ((Set.infinite_range_of_injective hq).mono ?_)
  rintro _ ⟨n, rfl⟩
  show eval _ _ = eval _ _
  rw [eval_mul, eval_C, hE, eval_numerator r hr]

/-! ### Over `ℚ(q)` -/

/-- The variable of `ℚ(q)`, as a unit. -/
noncomputable def ratQ : (RatFunc ℚ)ˣ := Units.mk0 RatFunc.X RatFunc.X_ne_zero

theorem qz_ratQ_injective : Function.Injective fun n : ℕ => qz ratQ n := by
  have hgeom : ∀ n : ℕ, qz ratQ n * ((ratQ : RatFunc ℚ) - 1) = (ratQ : RatFunc ℚ) ^ n - 1 :=
    fun n => by rw [qz_natCast]; exact geom_sum_mul _ _
  intro a b hab
  have h : (RatFunc.X : RatFunc ℚ) ^ a = RatFunc.X ^ b := by
    have := hgeom a
    rw [show qz ratQ a = qz ratQ b from hab, hgeom b] at this
    exact (sub_left_inj.1 this).symm
  rw [← RatFunc.algebraMap_X, ← map_pow, ← map_pow] at h
  have := congrArg natDegree (RatFunc.algebraMap_injective ℚ h)
  simpa using this

/-- The `q`-factorial is not zero in `ℚ(q)`. -/
theorem qfact_ratQ_ne_zero (m : ℕ) : qfact ratQ m ≠ 0 :=
  prod_ne_zero_iff.2 fun i _ h => by
    have h0 : qz ratQ ((i + 1 : ℕ) : ℤ) = qz ratQ ((0 : ℕ) : ℤ) := by simpa using h
    exact absurd (qz_ratQ_injective h0) (Nat.succ_ne_zero i)

/-- Over `ℚ(q)` the `q`-Ehrhart polynomial of an order polytope exists and is unique, and it is
`(1/[m]!) Σ_π q^(maj π) ∏ᵢ ([i - des π] + q^(i - des π) x)`. -/
theorem existsUnique_ratFunc (r : Fin m → Fin m → Prop) [DecidableRel r]
    (hr : ∀ i j, r i j → j ≤ i) :
    (∀ n : ℕ, (C (qfact ratQ m)⁻¹ * numerator r ratQ).eval (qz ratQ n) = weight r ratQ n) ∧
      ∀ E : (RatFunc ℚ)[X], (∀ n : ℕ, E.eval (qz ratQ n) = weight r ratQ n) →
        E = C (qfact ratQ m)⁻¹ * numerator r ratQ := by
  have h0 := qfact_ratQ_ne_zero m
  refine ⟨fun n => ?_, fun E hE => ?_⟩
  · rw [eval_mul, eval_C, eval_numerator r hr, inv_mul_cancel_left₀ h0]
  · rw [← kimSong r hr ratQ qz_ratQ_injective E hE, ← mul_assoc, ← C_mul, inv_mul_cancel₀ h0, C_1,
      one_mul]

end MathlibExt.OrderPolytopeQEhrhart
