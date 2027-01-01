/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.QuadraticDualCup
import MathlibExt.FormChannels

/-!
# The braided exterior algebra of a self-dual object

Let `V` be free on a finite type `ι` over a commutative ring `R`, with a form `ε` and a coform
`w = Σ C_kl e_k ⊗ e_l` that satisfy one snake identity, `Σ_l C_ml ε_li = δ_mi`. Write
`V ⊗ V` in coordinates as `ι × ι → R`, so that `ε` is `QuadraticDualCup.pairing E` with
`E_ij = ε(e_i ⊗ e_j)`. Let the crossing be `T x = a x + a⁻¹ ε(x) w` (the Kauffman form), with
`a s = 1`.

The braided exterior algebra `Λ_T V = T(V) / ⟨ker (T − a)⟩` divides the tensor algebra by the
eigenspace of the crossing for `a`. By `FormChannels.ker_sub_eq_ker` that eigenspace is the kernel
of the form, which is the relation space `perp E` of the quadratic dual of the vacuum algebra
`T(V)/(R·w)`. So `Λ_T V` is `QuadraticDualCup.Dual E`, and for `|ι| ≥ 2` its graded ranks are
`1, |ι|, 1, 0, 0, …` (`ranks`): through its own braiding, exclusion leaves at most two occupied
degrees, at every rank and over every commutative ring. No condition on the loop value is used.

Mathlib-generic: no `QOU` import. No measured value enters.
-/

set_option autoImplicit false

namespace MathlibExt.BraidedExterior

open QuadraticDualCup

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The coform as a coordinate vector of `V ⊗ V`. -/
def coform (C : ι → ι → R) : ι × ι → R := fun p => C p.1 p.2

/-- A one-sided inverse of a square array over a commutative ring is two-sided. -/
theorem right_inv_of_left_inv (E C : ι → ι → R)
    (h : ∀ m i, ∑ l, C m l * E l i = if m = i then 1 else 0) :
    ∀ i k, ∑ j, E i j * C j k = if i = k then 1 else 0 := by
  let mapOf : (ι → ι → R) → (ι → R) →ₗ[R] (ι → R) := fun F =>
    { toFun := fun v i => ∑ j, F i j * v j
      map_add' := fun v v' => by funext i; simp [mul_add, Finset.sum_add_distrib]
      map_smul' := fun r v => by funext i; simp [Finset.mul_sum, mul_left_comm] }
  have hCE : ∀ v, mapOf C (mapOf E v) = v := fun v => by
    funext m
    simp only [mapOf, LinearMap.coe_mk, AddHom.coe_mk, Finset.mul_sum]
    rw [Finset.sum_comm]
    simp only [← mul_assoc, ← Finset.sum_mul, h, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq,
      Finset.mem_univ, ite_true]
  have hs : Function.Surjective (mapOf C) := fun v => ⟨mapOf E v, hCE v⟩
  have hi : Function.Injective (mapOf C) :=
    OrzechProperty.injective_of_surjective_endomorphism _ hs
  intro i k
  have h1 : mapOf E (mapOf C (Pi.single k 1)) = Pi.single k 1 := hi (hCE _)
  have h2 := congrFun h1 i
  simpa [mapOf, Pi.single_apply, eq_comm] using h2

/-- The coform is not killed by a nonzero scalar. -/
theorem coform_smul_eq_zero (E C : ι → ι → R)
    (h : ∀ m i, ∑ l, C m l * E l i = if m = i then 1 else 0) (a : ι) :
    ∀ r : R, r • coform C = 0 → r = 0 := by
  intro r hr
  have h1 : ∀ l, r * C a l = 0 := fun l => by simpa [coform] using congrFun hr (a, l)
  have h2 := h a a
  simp only [ite_true] at h2
  calc r = r * ∑ l, C a l * E l a := by rw [h2, mul_one]
    _ = ∑ l, (r * C a l) * E l a := by rw [Finset.mul_sum]; simp [mul_assoc]
    _ = 0 := by simp [h1]

/-- **The symmetric channel of the crossing is the relation space of the quadratic dual.** -/
theorem ker_eq_perp (E C : ι → ι → R) (h : ∀ m i, ∑ l, C m l * E l i = if m = i then 1 else 0)
    (a₀ : ι) {a s : R} (has : a * s = 1) (T : (ι × ι → R) →ₗ[R] (ι × ι → R))
    (hT : ∀ x, T x = a • x + (s * pairing E x) • coform C) :
    LinearMap.ker (T - a • LinearMap.id) = perp E :=
  FormChannels.ker_sub_eq_ker (pairing E) (coform C) has
    (coform_smul_eq_zero E C h a₀) T hT

/-- **The braided exterior algebra of a self-dual object has ranks `1, n, 1, 0, 0, …`.**
Its relation space, the eigenspace of the crossing for `a`, is `perp E`, so it is
`QuadraticDualCup.Dual E`; that algebra has these ranks once `|ι| ≥ 2`. -/
theorem ranks [Nontrivial R] (E C : ι → ι → R)
    (h : ∀ m i, ∑ l, C m l * E l i = if m = i then 1 else 0)
    {a₀ b₀ : ι} (hab : a₀ ≠ b₀) {a s : R} (has : a * s = 1) (T : (ι × ι → R) →ₗ[R] (ι × ι → R))
    (hT : ∀ x, T x = a • x + (s * pairing E x) • coform C) :
    LinearMap.ker (T - a • LinearMap.id) = perp E ∧
      ∀ k, dualRank E k =
        if k = 0 then 1 else if k = 1 then Fintype.card ι else if k = 2 then 1 else 0 :=
  ⟨ker_eq_perp E C h a₀ has T hT,
    dualRank_eq (DualData.ofInverse E C h (right_inv_of_left_inv E C h) a₀ b₀ hab)⟩

/-! ## The Koszul identity -/

open PowerSeries

theorem coeff_succ_intCast (n : ℤ) (k : ℕ) : coeff (k + 1) (n : PowerSeries ℤ) = 0 := by
  rw [← map_intCast (C (R := ℤ)) n, coeff_C]; simp

theorem coeff_succ_natCast (n : ℕ) (k : ℕ) : coeff (k + 1) (n : PowerSeries ℤ) = 0 := by
  rw [← map_natCast (C (R := ℤ)) n, coeff_C]; simp

/-- A sequence with `a₀ = 1`, `a₁ = n` and `a_{k+2} = n a_{k+1} − a_k` has generating series
`1/(1 − n t + t²)`. -/
theorem series_mul (n : ℤ) (a : ℕ → ℤ) (h0 : a 0 = 1) (h1 : a 1 = n)
    (hs : ∀ k, a (k + 2) = n * a (k + 1) - a k) :
    PowerSeries.mk a * (1 - n • X + X ^ 2) = 1 := by
  ext k
  rw [mul_add, mul_sub, mul_one, mul_smul_comm, map_add, map_sub, map_zsmul]
  rcases k with _ | _ | k
  · simp [h0]
  · rw [coeff_succ_mul_X, coeff_mul_X_pow']; simp [h0, h1, coeff_one]
  · rw [show X ^ 2 = (X : PowerSeries ℤ) * X by ring, ← mul_assoc, coeff_succ_mul_X, coeff_succ_mul_X,
      coeff_succ_mul_X]
    simp [hs, coeff_one]

/-- **The Koszul identity at every rank.** If the graded ranks `a` of the vacuum algebra satisfy
the fibre-rank recurrence with `n = |ι|` (Zhang's series `1/(1 − n t + t²)`), then
`h_A(t) · h_{A^!}(−t) = 1`, where `A^!` is the quadratic dual, which is the braided exterior
algebra by `ranks`. -/
theorem koszul_identity [Nontrivial R] {E : ι → ι → R} (D : DualData E) (a : ℕ → ℤ)
    (h0 : a 0 = 1) (h1 : a 1 = Fintype.card ι)
    (hs : ∀ k, a (k + 2) = (Fintype.card ι : ℤ) * a (k + 1) - a k) :
    PowerSeries.mk a * PowerSeries.mk (fun k => (-1 : ℤ) ^ k * (dualRank E k : ℤ)) = 1 := by
  have hD : PowerSeries.mk (fun k => (-1 : ℤ) ^ k * (dualRank E k : ℤ)) =
      1 - (Fintype.card ι : ℤ) • X + X ^ 2 := by
    ext k
    rcases k with _ | _ | _ | k <;>
      simp [dualRank_eq D, coeff_X_pow, coeff_one, coeff_succ_natCast]
  rw [hD]
  exact series_mul _ a h0 h1 hs

end MathlibExt.BraidedExterior
