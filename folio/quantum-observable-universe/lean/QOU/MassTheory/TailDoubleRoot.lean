import QOU.MassTheory.InvolutionStatisticGeneral
import Mathlib.Algebra.Polynomial.Laurent

/-!
# The Habiro tail has a double root at `q = 1`, for every `n`

`D(n+2) = S(n+2) − S(n+1) − [n+1]_bal S(n)` (`tailD`), with `S(n) = Σ_{λ ⊢ n} dim_bal(λ)`
(`Sbal`), is divisible by `(q − 1)²` for every `n`, over every commutative ring and every unit
`q` (`tailD_sq_dvd`). It is also invariant under `q ↦ q⁻¹` (`tailD_inv`).

The proof has three steps.

* **Base change.** `qIntL`, `dimBal`, `Sbal` and `tailD` commute with ring maps, so everything is
  the image of the universal case: the Laurent polynomials `ℤ[T, T⁻¹]` with `q = T`.
* **Bar symmetry.** `[k]_bal` is invariant under `q ↦ q⁻¹`. In a domain where the balanced hook
  integers are nonzero, the hook-length formula `dim_bal(λ) · ∏ [h(c)]_bal = [n]_bal!`
  (`dimBal_mul_hook`) then forces `dim_bal(λ)` to be invariant as well; in `ℤ[T, T⁻¹]` the hook
  integers are nonzero because they evaluate to the hook lengths at `T = 1`.
* **Double root.** In `ℤ[T, T⁻¹]`, a bar-invariant `f` with `f(1) = 0` is divisible by
  `(T − 1)²`. Write `f = (T − 1) g`. Bar invariance gives `g = −T⁻¹ ḡ`, so `g(1) = −g(1)`,
  hence `g(1) = 0` in `ℤ`, and `T − 1` divides `g`. The tail vanishes at `q = 1` (`tailD_one`:
  the telephone recurrence `I(n+2) = I(n+1) + (n+1) I(n)`).

## Base ring (§7c)

Every commutative ring `R` and every unit `q ∈ Rˣ`; no hypothesis on `q`. The universal case lives
in `ℤ[T, T⁻¹]`.
-/

set_option autoImplicit false

namespace QOU.Mass
namespace InvolutionStatisticGeneral

open Finset LaurentPolynomial

/-! ## Base change -/

section Map

variable {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S)

theorem coe_map_inv (q : Rˣ) : (((Units.map (φ : R →* S) q)⁻¹ : Sˣ) : S) = φ ((q⁻¹ : Rˣ) : R) := by
  rw [← map_inv, Units.coe_map]; rfl

theorem qIntL_map (q : Rˣ) (k : ℕ) : qIntL (Units.map (φ : R →* S) q) k = φ (qIntL q k) := by
  simp only [qIntL, map_sum, map_mul, map_pow, coe_map_inv, Units.coe_map]
  rfl

theorem fmajAt_map (q : Rˣ) (μ : YoungDiagram) :
    fmajAt (Units.map (φ : R →* S) q) μ = φ (fmajAt q μ) := by
  rw [fmajAt, fmajAt, Polynomial.hom_eval₂, map_pow, Units.coe_map]
  congr 1
  exact RingHom.ext_int _ _

theorem dimBal_map (q : Rˣ) (μ : YoungDiagram) :
    dimBal (Units.map (φ : R →* S) q) μ = φ (dimBal q μ) := by
  rw [dimBal, dimBal, fmajAt_map, coe_map_inv, Units.coe_map]
  simp only [map_mul, map_pow]
  rfl

theorem Sbal_map (q : Rˣ) (n : ℕ) : Sbal (Units.map (φ : R →* S) q) n = φ (Sbal q n) := by
  simp only [Sbal, map_sum, dimBal_map]

theorem tailD_map (q : Rˣ) (n : ℕ) : tailD (Units.map (φ : R →* S) q) n = φ (tailD q n) := by
  simp only [tailD, map_sub, map_mul, Sbal_map, qIntL_map]

end Map

/-! ## Bar symmetry -/

section Bar

variable {R : Type*} [CommRing R]

/-- `[k]_bal` is invariant under `q ↦ q⁻¹`. -/
theorem qIntL_inv (q : Rˣ) (k : ℕ) : qIntL q⁻¹ k = qIntL q k := by
  rw [qIntL, qIntL, inv_inv, ← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hi := Finset.mem_range.1 hi
  rw [mul_comm]
  congr 2
  omega

theorem one_le_hook (μ : YoungDiagram) {c : ℕ × ℕ} (hc : c ∈ μ.cells) :
    1 ≤ QOU.QBeta.WenzlWeight.hook μ c := by
  rw [hook_eq_hookLength μ hc]
  simp only [QOU.MassTheory.InvolutionStatisticHookMinimum.hookLength]
  omega

variable {D : Type*} [CommRing D] [IsDomain D]

/-- In a domain where the balanced integers `[k]_bal`, `k ≥ 1`, are nonzero, `dim_bal(λ)` is
invariant under `q ↦ q⁻¹`. -/
theorem dimBal_inv (q : Dˣ) (hq : ∀ k, 1 ≤ k → qIntL q k ≠ 0) (μ : YoungDiagram) :
    dimBal q⁻¹ μ = dimBal q μ := by
  have h1 := dimBal_mul_hook q μ
  have h2 := dimBal_mul_hook q⁻¹ μ
  simp only [qIntL_inv] at h2
  have hP : ∏ c ∈ μ.cells, qIntL q (QOU.QBeta.WenzlWeight.hook μ c) ≠ 0 :=
    Finset.prod_ne_zero_iff.2 fun c hc => hq _ (one_le_hook μ hc)
  exact mul_right_cancel₀ hP (h2.trans h1.symm)

theorem tailD_inv_of_domain (q : Dˣ) (hq : ∀ k, 1 ≤ k → qIntL q k ≠ 0) (n : ℕ) :
    tailD q⁻¹ n = tailD q n := by
  simp only [tailD, Sbal, dimBal_inv q hq, qIntL_inv]

end Bar

/-! ## The universal case `ℤ[T, T⁻¹]` -/

section Universal

/-- The universal unit `T`. -/
noncomputable def uT : (LaurentPolynomial ℤ)ˣ := (isUnit_T (R := ℤ) 1).unit

theorem coe_uT : ((uT : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = T 1 := rfl

/-- Evaluation at a unit, as a ring map out of `ℤ[T, T⁻¹]`. -/
noncomputable def evAt {R : Type*} [CommRing R] (q : Rˣ) : LaurentPolynomial ℤ →+* R :=
  eval₂ (Int.castRingHom R) q

theorem map_uT {R : Type*} [CommRing R] (q : Rˣ) : Units.map ((evAt q : _ →+* R) : _ →* R) uT = q := by
  ext
  rw [Units.coe_map, coe_uT]
  simp [evAt, eval₂_T]

theorem invert_uT : Units.map ((invert : LaurentPolynomial ℤ ≃ₐ[ℤ] LaurentPolynomial ℤ) :
    LaurentPolynomial ℤ →* LaurentPolynomial ℤ) uT = uT⁻¹ := by
  refine eq_inv_of_mul_eq_one_left (Units.ext ?_)
  rw [Units.val_mul, Units.coe_map, coe_uT]
  simp only [MonoidHom.coe_coe, invert_T, Units.val_one]
  rw [← T_add]
  simp

theorem evAt_one_invert (f : LaurentPolynomial ℤ) : evAt (1 : ℤˣ) (invert f) = evAt 1 f := by
  induction f using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, hp, hq, map_add]
  | C_mul_T n a => simp [evAt, invert_T, eval₂_T]

theorem qIntL_uT_ne_zero (k : ℕ) (hk : 1 ≤ k) : qIntL uT k ≠ 0 := by
  intro h
  have h1 := qIntL_map (evAt (1 : ℤˣ)) uT k
  rw [map_uT, h, map_zero, qIntL_one] at h1
  omega

theorem T_one_sub_one_ne_zero : (T 1 - 1 : LaurentPolynomial ℤ) ≠ 0 := by
  intro h
  have h1 := congrArg (evAt (-1 : ℤˣ)) h
  simp [evAt, eval₂_T] at h1

/-- The factor theorem in `ℤ[T, T⁻¹]` at `T = 1`. -/
theorem dvd_of_evAt_one (f : LaurentPolynomial ℤ) (hf : evAt (1 : ℤˣ) f = 0) :
    (T 1 - 1 : LaurentPolynomial ℤ) ∣ f := by
  obtain ⟨n, p, hp⟩ := exists_T_pow f
  have hroot : p.IsRoot 1 := by
    have h := congrArg (evAt (1 : ℤˣ)) hp
    rw [map_mul, hf, zero_mul, evAt, eval₂_toLaurent] at h
    show p.eval 1 = 0
    rw [Polynomial.eval, ← h, Units.val_one, show Int.castRingHom ℤ = RingHom.id ℤ from
      RingHom.ext_int _ _]
  obtain ⟨g, hg⟩ := Polynomial.dvd_iff_isRoot.2 hroot
  refine ⟨Polynomial.toLaurent g * T (-(n : ℤ)), ?_⟩
  have hT : (T (n : ℤ) : LaurentPolynomial ℤ) * T (-(n : ℤ)) = 1 := by rw [← T_add]; simp
  calc f = f * T n * T (-(n : ℤ)) := by rw [mul_assoc, hT, mul_one]
    _ = _ := by
      rw [← hp, hg, map_mul, map_sub, Polynomial.toLaurent_X, Polynomial.toLaurent_C, map_one]
      ring

/-- In `ℤ[T, T⁻¹]`, a bar-invariant `f` with `f(1) = 0` is divisible by `(T − 1)²`. -/
theorem sq_dvd_of_invert (f : LaurentPolynomial ℤ) (hf : evAt (1 : ℤˣ) f = 0)
    (hs : invert f = f) : (T 1 - 1 : LaurentPolynomial ℤ) ^ 2 ∣ f := by
  obtain ⟨g, rfl⟩ := dvd_of_evAt_one f hf
  have hT : (T (-1) : LaurentPolynomial ℤ) * T 1 = 1 := by rw [← T_add]; simp
  have hbar : invert (T 1 - 1 : LaurentPolynomial ℤ) = -(T (-1)) * (T 1 - 1) := by
    rw [map_sub, invert_T, map_one]
    linear_combination hT
  have hg : g = -(T (-1)) * invert g := by
    rw [map_mul, hbar] at hs
    refine mul_left_cancel₀ T_one_sub_one_ne_zero ?_
    linear_combination -hs
  have h0 : evAt (1 : ℤˣ) g = 0 := by
    have h := congrArg (evAt (1 : ℤˣ)) hg
    rw [map_mul, evAt_one_invert, map_neg] at h
    have hT1 : evAt (1 : ℤˣ) (T (-1)) = 1 := by simp [evAt, eval₂_T]
    rw [hT1] at h
    omega
  obtain ⟨h, rfl⟩ := dvd_of_evAt_one g h0
  exact ⟨h, by ring⟩

theorem tailD_uT_invert (n : ℕ) : invert (tailD uT n) = tailD uT n := by
  have h := tailD_map ((invert : LaurentPolynomial ℤ ≃ₐ[ℤ] LaurentPolynomial ℤ) :
    LaurentPolynomial ℤ →+* LaurentPolynomial ℤ) uT n
  rw [show Units.map (((invert : LaurentPolynomial ℤ ≃ₐ[ℤ] LaurentPolynomial ℤ) :
      LaurentPolynomial ℤ →+* LaurentPolynomial ℤ) : LaurentPolynomial ℤ →* LaurentPolynomial ℤ) uT
      = uT⁻¹ from invert_uT, tailD_inv_of_domain uT qIntL_uT_ne_zero] at h
  exact h.symm

theorem tailD_uT_evAt_one (n : ℕ) : evAt (1 : ℤˣ) (tailD uT n) = 0 := by
  rw [← tailD_map, map_uT, tailD_one]

end Universal

/-! ## The general statements -/

variable {R : Type*} [CommRing R]

/-- **The tail is bar-invariant**: `D(n+2)` is unchanged under `q ↦ q⁻¹`, over every commutative
ring. -/
theorem tailD_inv (q : Rˣ) (n : ℕ) : tailD q⁻¹ n = tailD q n := by
  have h1 := tailD_map (evAt q) uT⁻¹ n
  have h2 := tailD_map (evAt q) uT n
  rw [map_inv, map_uT] at h1
  rw [map_uT] at h2
  rw [h1, h2, tailD_inv_of_domain uT qIntL_uT_ne_zero]

/-- **The tail has a double root at `q = 1`**: `(q − 1)²` divides `D(n+2)` for every `n`, over
every commutative ring and every unit `q`. -/
theorem tailD_sq_dvd (q : Rˣ) (n : ℕ) : ((q : R) - 1) ^ 2 ∣ tailD q n := by
  have h := map_dvd (evAt q) (sq_dvd_of_invert _ (tailD_uT_evAt_one n) (tailD_uT_invert n))
  rw [← tailD_map, map_uT, map_pow, map_sub, map_one] at h
  simpa [evAt, eval₂_T] using h

end InvolutionStatisticGeneral
end QOU.Mass
