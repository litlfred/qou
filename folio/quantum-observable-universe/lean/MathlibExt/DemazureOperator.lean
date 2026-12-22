import Mathlib.Algebra.MvPolynomial.Rename
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.Tactic.LinearCombination

/-!
# Demazure operators

On `ℤ[x₀, …, xₙ]` the symmetric group permutes the variables. The Demazure operator (isobaric
divided difference) of two variables `x_a, x_b` is

    `π_{ab} f = (x_a f − x_b · s_{ab} f) / (x_a − x_b)`,

where `s_{ab}` exchanges the two variables. The quotient is a polynomial (`dvd_sub_swap`).

* `dem_dem`: `π_{ab}` is idempotent, and `swap_dem`: its values are symmetric in `x_a, x_b`.
* `dem_comm`, `dem_braid`: the braid relations.
* `antisymm_dem`: the alternating sum `J f = Σ_σ sgn σ · σ(x^δ f)` does not see `π_i`.
* `antisymm_of_symm`: on a symmetric `f`, `J f` is the Vandermonde alternant times `f`.

So an operator that is a product of `π_i` and has symmetric values is `f ↦ J f / J 1`, which is
Weyl's character formula.
-/

set_option autoImplicit false

namespace Demazure

open MvPolynomial Equiv

section Action

variable {ι : Type*}

/-- Permuting the variables. -/
noncomputable def act (σ : Perm ι) : MvPolynomial ι ℤ →ₐ[ℤ] MvPolynomial ι ℤ := rename σ

@[simp] theorem act_X (σ : Perm ι) (i : ι) : act σ (X i) = X (σ i) := rename_X _ _

theorem act_mul (σ τ : Perm ι) (f : MvPolynomial ι ℤ) : act (σ * τ) f = act σ (act τ f) :=
  (rename_rename τ σ f).symm

@[simp] theorem act_one (f : MvPolynomial ι ℤ) : act 1 f = f := by
  rw [act]; exact rename_id_apply f

theorem X_sub_X_ne_zero {a b : ι} (h : a ≠ b) : (X a - X b : MvPolynomial ι ℤ) ≠ 0 :=
  sub_ne_zero.2 fun e => h (X_injective e)

end Action

variable {ι : Type*} [DecidableEq ι]

theorem act_swap_swap (a b : ι) (f : MvPolynomial ι ℤ) :
    act (swap a b) (act (swap a b) f) = f := by
  rw [← act_mul, swap_mul_self, act_one]

/-- `x_a − x_b` divides `f − s_{ab} f`. -/
theorem dvd_sub_swap (a b : ι) (f : MvPolynomial ι ℤ) :
    (X a - X b : MvPolynomial ι ℤ) ∣ f - act (swap a b) f := by
  induction f using MvPolynomial.induction_on with
  | C z => simp [act]
  | add f g hf hg =>
    rw [map_add, add_sub_add_comm]; exact dvd_add hf hg
  | mul_X f i hf =>
    have hi : (X a - X b : MvPolynomial ι ℤ) ∣ X i - X (swap a b i) := by
      by_cases ha : i = a
      · subst ha; rw [swap_apply_left]
      · by_cases hb : i = b
        · subst hb; rw [swap_apply_right]; exact ⟨-1, by ring⟩
        · rw [swap_apply_of_ne_of_ne ha hb, sub_self]; exact dvd_zero _
    obtain ⟨u, hu⟩ := hf
    obtain ⟨v, hv⟩ := hi
    refine ⟨u * X i + act (swap a b) f * v, ?_⟩
    rw [map_mul, act_X]
    linear_combination X i * hu + act (swap a b) f * hv

theorem dvd_num (a b : ι) (f : MvPolynomial ι ℤ) :
    (X a - X b : MvPolynomial ι ℤ) ∣ X a * f - X b * act (swap a b) f := by
  have h := dvd_sub_swap a b (X a * f)
  rwa [map_mul, act_X, swap_apply_left] at h

/-- **The Demazure operator** of the variables `x_a, x_b`. -/
noncomputable def dem (a b : ι) (f : MvPolynomial ι ℤ) : MvPolynomial ι ℤ :=
  (dvd_num a b f).choose

theorem dem_spec (a b : ι) (f : MvPolynomial ι ℤ) :
    (X a - X b) * dem a b f = X a * f - X b * act (swap a b) f :=
  (dvd_num a b f).choose_spec.symm

theorem dem_unique {a b : ι} (h : a ≠ b) {f g : MvPolynomial ι ℤ}
    (hg : (X a - X b) * g = X a * f - X b * act (swap a b) f) : dem a b f = g :=
  mul_left_cancel₀ (X_sub_X_ne_zero h) ((dem_spec a b f).trans hg.symm)

/-- The values of `π_{ab}` are symmetric in `x_a, x_b`. -/
theorem swap_dem {a b : ι} (h : a ≠ b) (f : MvPolynomial ι ℤ) :
    act (swap a b) (dem a b f) = dem a b f := by
  refine (dem_unique h ?_).symm
  have h1 := congrArg (act (swap a b)) (dem_spec a b f)
  simp only [map_mul, map_sub, act_X, swap_apply_left, swap_apply_right, act_swap_swap] at h1
  linear_combination -h1

/-- `π_{ab}` fixes what is symmetric in `x_a, x_b`. -/
theorem dem_of_swap {a b : ι} (h : a ≠ b) {f : MvPolynomial ι ℤ} (hf : act (swap a b) f = f) :
    dem a b f = f :=
  dem_unique h (by rw [hf]; ring)

theorem dem_dem {a b : ι} (h : a ≠ b) (f : MvPolynomial ι ℤ) :
    dem a b (dem a b f) = dem a b f :=
  dem_of_swap h (swap_dem h f)

/-- `σ` carries `π_{ab}` to `π_{σa,σb}`. -/
theorem act_dem {a b : ι} (h : a ≠ b) (σ : Perm ι) (f : MvPolynomial ι ℤ) :
    act σ (dem a b f) = dem (σ a) (σ b) (act σ f) := by
  refine (dem_unique (σ.injective.ne h) ?_).symm
  have h1 := congrArg (act σ) (dem_spec a b f)
  simp only [map_mul, map_sub, act_X] at h1
  rw [h1, ← act_mul, ← act_mul, swap_apply_apply]
  simp

/-- **Distant operators commute.** -/
theorem dem_comm {a b c d : ι} (hab : a ≠ b) (hcd : c ≠ d) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (f : MvPolynomial ι ℤ) :
    dem a b (dem c d f) = dem c d (dem a b f) := by
  have key : ∀ {a b c d : ι}, a ≠ b → c ≠ d → a ≠ c → a ≠ d → b ≠ c → b ≠ d →
      (X a - X b) * ((X c - X d) * dem a b (dem c d f)) =
        X a * (X c * f - X d * act (swap c d) f) -
          X b * (X c * act (swap a b) f - X d * act (swap a b) (act (swap c d) f)) := by
    intro a b c d hab hcd hac had hbc hbd
    have h1 := dem_spec a b (dem c d f)
    have h2 := dem_spec c d f
    have h3 := congrArg (act (swap a b)) h2
    simp only [map_mul, map_sub, act_X, swap_apply_of_ne_of_ne hac.symm hbc.symm,
      swap_apply_of_ne_of_ne had.symm hbd.symm] at h3
    linear_combination (X c - X d) * h1 + X a * h2 - X b * h3
  refine mul_left_cancel₀ (X_sub_X_ne_zero hab) (mul_left_cancel₀ (X_sub_X_ne_zero hcd) ?_)
  have h1 := key hab hcd hac had hbc hbd
  have h2 := key hcd hab hac.symm hbc.symm had.symm hbd.symm
  have hs : act (swap a b) (act (swap c d) f) = act (swap c d) (act (swap a b) f) := by
    have h3 := swap_apply_apply (swap a b) c d
    rw [swap_apply_of_ne_of_ne hac.symm hbc.symm, swap_apply_of_ne_of_ne had.symm hbd.symm,
      eq_mul_inv_iff_mul_eq] at h3
    rw [← act_mul, ← act_mul, h3]
  rw [hs] at h1
  linear_combination h1 - h2

/-- The triple product, cleared of denominators. -/
theorem dem_triple {a b c : ι} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) (f : MvPolynomial ι ℤ) :
    (X a - X b) * ((X b - X c) * ((X a - X c) * dem a b (dem b c (dem a b f)))) =
      X a ^ 2 * X b * f - X a * X b ^ 2 * act (swap a b) f - X a ^ 2 * X c * act (swap b c) f +
        X a * X c ^ 2 * act (swap b c) (act (swap a b) f) +
        X b ^ 2 * X c * act (swap a b) (act (swap b c) f) -
        X b * X c ^ 2 * act (swap a b) (act (swap b c) (act (swap a b) f)) := by
  have hu := dem_spec a b f
  have hsu := swap_dem hab f
  set u := dem a b f with hu0
  have hv := dem_spec b c u
  set v := dem b c u with hv0
  have hh := dem_spec a b v
  have hv1 := congrArg (act (swap a b)) hv
  have hu2 := congrArg (act (swap b c)) hu
  have hu12 := congrArg (act (swap a b)) hu2
  simp only [map_mul, map_sub, act_X, swap_apply_left, swap_apply_right,
    swap_apply_of_ne_of_ne hac.symm hbc.symm, swap_apply_of_ne_of_ne hab hac, hsu] at hv1 hu2 hu12
  linear_combination (X b - X c) * (X a - X c) * hh + X a * (X a - X c) * hv -
    X b * (X b - X c) * hv1 + X a * X b * hu - X a * X c * hu2 + X b * X c * hu12

/-- The other triple product, cleared of denominators. -/
theorem dem_triple' {a b c : ι} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (f : MvPolynomial ι ℤ) :
    (X a - X b) * ((X b - X c) * ((X a - X c) * dem b c (dem a b (dem b c f)))) =
      X a ^ 2 * X b * f - X a * X b ^ 2 * act (swap a b) f - X a ^ 2 * X c * act (swap b c) f +
        X a * X c ^ 2 * act (swap b c) (act (swap a b) f) +
        X b ^ 2 * X c * act (swap a b) (act (swap b c) f) -
        X b * X c ^ 2 * act (swap b c) (act (swap a b) (act (swap b c) f)) := by
  have hu := dem_spec b c f
  have hsu := swap_dem hbc f
  set u := dem b c f with hu0
  have hv := dem_spec a b u
  set v := dem a b u with hv0
  have hh := dem_spec b c v
  have hv2 := congrArg (act (swap b c)) hv
  have hu1 := congrArg (act (swap a b)) hu
  have hu21 := congrArg (act (swap b c)) hu1
  simp only [map_mul, map_sub, act_X, swap_apply_left, swap_apply_right,
    swap_apply_of_ne_of_ne hac.symm hbc.symm, swap_apply_of_ne_of_ne hab hac, hsu] at hv2 hu1 hu21
  linear_combination (X a - X b) * (X a - X c) * hh + X b * (X a - X c) * hv -
    X c * (X a - X b) * hv2 + X a ^ 2 * hu - X b ^ 2 * hu1 + X c ^ 2 * hu21

/-- **The braid relation.** -/
theorem dem_braid {a b c : ι} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) (f : MvPolynomial ι ℤ) :
    dem a b (dem b c (dem a b f)) = dem b c (dem a b (dem b c f)) := by
  refine mul_left_cancel₀ (X_sub_X_ne_zero hac) (mul_left_cancel₀ (X_sub_X_ne_zero hbc)
    (mul_left_cancel₀ (X_sub_X_ne_zero hab) ((dem_triple hab hac hbc f).trans
      (Eq.trans ?_ (dem_triple' hab hac hbc f).symm))))
  have hs : act (swap a b) (act (swap b c) (act (swap a b) f)) =
      act (swap b c) (act (swap a b) (act (swap b c) f)) := by
    have h1 : swap a b * swap b c * swap a b = swap a c := by
      have h := swap_mul_swap_mul_swap hbc.symm hac.symm
      rwa [swap_comm b a, swap_comm c b] at h
    have h2 : swap b c * swap a b * swap b c = swap a c :=
      (swap_mul_swap_mul_swap hab hac).trans (swap_comm c a)
    simp only [← act_mul, ← mul_assoc, h1, h2]
  rw [hs]

/-! ## The alternating sum -/

variable [Fintype ι]

/-- The alternating sum `Σ_σ sgn σ · σ g`. -/
noncomputable def antisymm (g : MvPolynomial ι ℤ) : MvPolynomial ι ℤ :=
  ∑ σ : Perm ι, (Perm.sign σ : ℤ) • act σ g

theorem antisymm_add (f g : MvPolynomial ι ℤ) : antisymm (f + g) = antisymm f + antisymm g := by
  simp only [antisymm, map_add, smul_add, Finset.sum_add_distrib]

theorem antisymm_act (τ : Perm ι) (g : MvPolynomial ι ℤ) :
    antisymm (act τ g) = (Perm.sign τ : ℤ) • antisymm g := by
  rw [antisymm, antisymm, Finset.smul_sum, ← Equiv.sum_comp (Equiv.mulRight τ⁻¹)]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [Equiv.coe_mulRight, ← act_mul, inv_mul_cancel_right, smul_smul, Perm.sign_mul,
    Perm.sign_inv, mul_comm, Units.val_mul]

theorem antisymm_mul_of_symm (g : MvPolynomial ι ℤ) {f : MvPolynomial ι ℤ}
    (hf : ∀ σ : Perm ι, act σ f = f) : antisymm (g * f) = antisymm g * f := by
  simp only [antisymm, map_mul, hf, Finset.sum_mul, smul_mul_assoc]

/-- **The alternating sum does not see a Demazure operator.** Here `m` is what is left of the
staircase monomial `x^δ` after taking out one factor `x_a`; it is symmetric in `x_a, x_b`. -/
theorem antisymm_mul_dem {a b : ι} (h : a ≠ b) {m : MvPolynomial ι ℤ}
    (hm : act (swap a b) m = m) (f : MvPolynomial ι ℤ) :
    antisymm (X a * m * dem a b f) = antisymm (X a * m * f) := by
  have hs : ∀ g, antisymm (act (swap a b) g) = -antisymm g := fun g => by
    rw [antisymm_act, Perm.sign_swap h]; simp
  have h1 := hs (X a * m * dem a b f)
  have h2 := hs (X a * m * f)
  simp only [map_mul, act_X, swap_apply_left, hm, swap_dem h] at h1 h2
  have h3 : antisymm (X a * m * dem a b f + X b * m * act (swap a b) f) =
      antisymm (X b * m * dem a b f + X a * m * f) :=
    congrArg antisymm (by linear_combination m * dem_spec a b f)
  rw [antisymm_add, antisymm_add, h1, h2] at h3
  have h4 : (2 : MvPolynomial ι ℤ) * antisymm (X a * m * dem a b f) =
      2 * antisymm (X a * m * f) := by linear_combination h3
  exact mul_left_cancel₀ two_ne_zero h4

end Demazure
