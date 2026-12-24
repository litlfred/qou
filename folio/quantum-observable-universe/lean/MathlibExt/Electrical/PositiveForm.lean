import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Data.Rat.Floor
import Mathlib.Tactic.Linarith

/-!
# Integral forms that are positive on natural vectors

Let `a` be a symmetric integer matrix with nonpositive entries off the diagonal, whose quadratic form
is positive on nonzero vectors with coordinates in `ℕ`. Then the form is positive definite over `ℚ`
(`IsPositive.ratForm_pos`), and it is bounded by a given number on finitely many vectors with
coordinates in `ℕ` (`IsPositive.finite_le`).
-/

namespace MathlibExt.Electrical.PositiveForm

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {a : ι → ι → ℤ}

/-- The conditions on the matrix. -/
structure IsPositive (a : ι → ι → ℤ) : Prop where
  symm : ∀ i j, a i j = a j i
  off : ∀ i j, i ≠ j → a i j ≤ 0
  pos : ∀ β : ι → ℕ, β ≠ 0 → 0 < ∑ i, ∑ j, (β i : ℤ) * β j * a i j

/-- The bilinear form over the rational numbers. -/
def ratForm (a : ι → ι → ℤ) : LinearMap.BilinForm ℚ (ι → ℚ) :=
  LinearMap.mk₂ ℚ (fun x y => ∑ i, ∑ j, x i * y j * a i j)
    (fun x x' y => by simp only [Pi.add_apply, add_mul, Finset.sum_add_distrib])
    (fun c x y => by simp only [Pi.smul_apply, smul_eq_mul, Finset.mul_sum, mul_assoc])
    (fun x y y' => by simp only [Pi.add_apply, mul_add, add_mul, Finset.sum_add_distrib])
    (fun c x y => by
      simp only [Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
      exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring)

omit [DecidableEq ι] in
theorem ratForm_apply (x y : ι → ℚ) : ratForm a x y = ∑ i, ∑ j, x i * y j * a i j := rfl

omit [DecidableEq ι] in
theorem IsPositive.ratForm_symm (ha : IsPositive a) (x y : ι → ℚ) :
    ratForm a x y = ratForm a y x := by
  rw [ratForm_apply, ratForm_apply, Finset.sum_comm]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by rw [ha.symm]; ring

omit [DecidableEq ι] in
/-- The form is positive on nonnegative rational vectors. -/
theorem IsPositive.ratForm_pos_of_nonneg (ha : IsPositive a) {x : ι → ℚ} (h0 : ∀ i, 0 ≤ x i)
    (hx : x ≠ 0) : 0 < ratForm a x x := by
  let N : ℕ := ∏ i, (x i).den
  have hN : 0 < N := Nat.pos_of_ne_zero (Finset.prod_ne_zero_iff.mpr fun i _ => (x i).den_nz)
  have hint : ∀ i, ∃ b : ℕ, (b : ℚ) = N * x i := fun i => by
    obtain ⟨c, hc⟩ := Finset.dvd_prod_of_mem (fun i => (x i).den) (Finset.mem_univ i)
    refine ⟨c * (x i).num.toNat, ?_⟩
    have h1 : (((x i).num.toNat : ℕ) : ℚ) = (x i).num := by
      exact_mod_cast Int.toNat_of_nonneg (Rat.num_nonneg.mpr (h0 i))
    have h2 : (N : ℚ) = (x i).den * c := by exact_mod_cast hc
    rw [Nat.cast_mul, h1, h2, mul_right_comm, mul_comm ((x i).den : ℚ) (x i), Rat.mul_den_eq_num,
      mul_comm]
  choose b hb using hint
  have hb0 : b ≠ 0 := fun h => hx (funext fun i => by
    have := hb i
    rw [h, Pi.zero_apply, Nat.cast_zero] at this
    exact (mul_eq_zero.mp this.symm).resolve_left (by exact_mod_cast hN.ne'))
  have h1 : (0 : ℚ) < ∑ i, ∑ j, (b i : ℚ) * b j * a i j := by exact_mod_cast ha.pos b hb0
  have h2 : ∑ i, ∑ j, (b i : ℚ) * b j * a i j = (N : ℚ) ^ 2 * ratForm a x x := by
    rw [ratForm_apply]
    simp only [Finset.mul_sum, hb]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
  rw [h2] at h1
  exact pos_of_mul_pos_right h1 (sq_nonneg _)

/-- The form is positive definite. -/
theorem IsPositive.ratForm_pos (ha : IsPositive a) {x : ι → ℚ} (hx : x ≠ 0) :
    0 < ratForm a x x := by
  -- the absolute values of the coordinates do not increase the form
  have h1 := ha.ratForm_pos_of_nonneg (x := fun i => |x i|) (fun i => abs_nonneg _) fun h =>
    hx (funext fun i => abs_eq_zero.mp (congrFun h i))
  refine h1.trans_le ?_
  rw [ratForm_apply, ratForm_apply]
  refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
  by_cases hij : i = j
  · rw [hij, abs_mul_abs_self]
  · have h2 : (a i j : ℚ) ≤ 0 := by exact_mod_cast ha.off i j hij
    exact mul_le_mul_of_nonpos_right (by rw [← abs_mul]; exact le_abs_self _) h2

omit [DecidableEq ι] in
theorem ratForm_nat (β : ι → ℕ) :
    ratForm a (fun i => (β i : ℚ)) (fun i => (β i : ℚ)) = (∑ i, ∑ j, (β i : ℤ) * β j * a i j : ℤ) := by
  rw [ratForm_apply]; push_cast; rfl

/-- The form takes values at most `C` on finitely many vectors with coordinates in `ℕ`. -/
theorem IsPositive.finite_le (ha : IsPositive a) (C : ℕ) :
    {β : ι → ℕ | ∑ i, ∑ j, (β i : ℤ) * β j * a i j ≤ C}.Finite := by
  -- the coordinates are pairings with fixed vectors
  have hinj : Function.Injective (ratForm a) := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro x hx
    by_contra hne
    have := ha.ratForm_pos hne
    rw [hx, LinearMap.zero_apply] at this
    exact this.ne rfl
  have hsurj : Function.Surjective (ratForm a) :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
      (Subspace.dual_finrank_eq (K := ℚ) (V := ι → ℚ)).symm).mp hinj
  choose y hy using fun i => hsurj (LinearMap.proj i : (ι → ℚ) →ₗ[ℚ] ℚ)
  have hbound : ∀ β : ι → ℕ, ∑ i, ∑ j, (β i : ℤ) * β j * a i j ≤ C →
      ∀ i, (β i : ℚ) ^ 2 ≤ C * ratForm a (y i) (y i) := by
    intro β hβ i
    set x : ι → ℚ := fun i => (β i : ℚ) with hx
    have hxx : ratForm a x x ≤ C := by rw [hx, ratForm_nat]; exact_mod_cast hβ
    have hyx : ratForm a (y i) x = β i := by rw [hy i]; rfl
    have hnn : ∀ z, 0 ≤ ratForm a z z := fun z => by
      by_cases h : z = 0
      · rw [h, map_zero]
      · exact (ha.ratForm_pos h).le
    refine le_trans ?_ (mul_le_mul_of_nonneg_right hxx (hnn (y i)))
    by_cases h0 : x = 0
    · have h1 : (β i : ℚ) = 0 := congrFun h0 i
      rw [h1, h0, map_zero, zero_mul]; norm_num
    · have hz := hnn (ratForm a x x • y i - (β i : ℚ) • x)
      simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul,
        ha.ratForm_symm x (y i), hyx] at hz
      have h1 : 0 ≤ ratForm a x x * (ratForm a x x * ratForm a (y i) (y i) - (β i : ℚ) ^ 2) := by
        linarith
      exact sub_nonneg.mp (nonneg_of_mul_nonneg_right h1 (ha.ratForm_pos h0))
  let B : ι → ℕ := fun i => ⌈(C : ℚ) * ratForm a (y i) (y i)⌉₊
  refine Set.Finite.subset (Set.Finite.pi' fun i => Set.finite_Iic (B i)) fun β hβ i => ?_
  have h1 := (hbound β hβ i).trans (Nat.le_ceil _)
  have h2 : β i ^ 2 ≤ B i := by exact_mod_cast h1
  exact (Nat.le_self_pow two_ne_zero _).trans h2

end MathlibExt.Electrical.PositiveForm
