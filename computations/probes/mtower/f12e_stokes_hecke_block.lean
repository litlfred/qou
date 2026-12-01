/-
F12e H1: the Hecke generator's 2×2 block and its Stokes (Gauss) factorisations.

On the weight-zero block of V ⊗ V, basis (v₁⊗v₂, v₂⊗v₁) with the weights in their standard
order, the braid generator acts as Ř = [[0, 1], [1, h]] with h = q − q⁻¹. It satisfies the
Hecke relation Ř² = hŘ + 1, with eigenvalues q and −q⁻¹.

A Stokes datum for a fixed ordering of the weights is a factorisation
"unipotent · diagonal · unipotent". Upper-first (U·D·L) and lower-first (L·D·U) are the two
sectors. Proved here (sorry-free, any field, h ≠ 0 where needed):

* `hecke_rel`        Ř² = h·Ř + 1.
* `rhat_udl`         Ř = U(1/h) · diag(−1/h, h) · L(1/h). Stokes multipliers 1/h.
* `rhat_no_ldu`      Ř has NO factorisation L(a)·diag(d₁,d₂)·U(b), for any a, d₁, d₂, b.
* `rhat_inv`         Ř · Ř⁻¹ = 1, with Ř⁻¹ = [[−h, 1], [1, 0]].
* `rinv_ldu`         Ř⁻¹ = L(−1/h) · diag(−h, 1/h) · U(−1/h).
* `rinv_no_udl`      Ř⁻¹ has NO factorisation U(a)·diag·L(b).
* `swap_conj`, `swapped_ldu` Reversing the weight order (conjugating by the leg swap J) turns
                     Ř into [[h, 1], [1, 0]], which has the lower-first form.
* `sector_flip_ne_inverse` That is NOT Ř⁻¹: JŘJ has (0,0) entry h and Ř⁻¹ has −h. So the
                     Gauss ordering cannot tell a sector flip from an inversion, and the
                     pre-registered H1 reading "sector = R vs R⁻¹" is REFUTED. This agrees
                     with Toledano Laredo–Xu (arXiv 2202.10298, (3.5) and Thm 4.2): the two
                     sectors give R₊ and R₋ ≅ R₊²¹, quantisations of r and r²¹, with the
                     same braiding spectrum.
* `bar_eq_conj_inv`  Ř(−h) = J·Ř⁻¹·J: inversion = bar involution (q ↦ q⁻¹) ∘ sector flip.
-/
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Fin.VecNotation

namespace F12eStokes

open Matrix

variable {R : Type*} [Field R]

def rhat (h : R) : Matrix (Fin 2) (Fin 2) R := !![0, 1; 1, h]
def rinv (h : R) : Matrix (Fin 2) (Fin 2) R := !![-h, 1; 1, 0]
def U (a : R) : Matrix (Fin 2) (Fin 2) R := !![1, a; 0, 1]
def L (b : R) : Matrix (Fin 2) (Fin 2) R := !![1, 0; b, 1]
def D (d₁ d₂ : R) : Matrix (Fin 2) (Fin 2) R := !![d₁, 0; 0, d₂]
def J : Matrix (Fin 2) (Fin 2) R := !![0, 1; 1, 0]

theorem hecke_rel (h : R) : rhat h * rhat h = h • rhat h + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [rhat, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

theorem rhat_udl (h : R) (hh : h ≠ 0) : rhat h = U (1 / h) * D (-1 / h) h * L (1 / h) := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [rhat, U, D, L, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem rhat_no_ldu (h a d₁ d₂ b : R) : rhat h ≠ L a * D d₁ d₂ * U b := by
  intro hE
  have e00 := congrFun (congrFun hE 0) 0
  have e01 := congrFun (congrFun hE 0) 1
  simp [rhat, U, D, L, Matrix.mul_apply, Fin.sum_univ_two] at e00 e01
  rw [← e00] at e01
  simp at e01

theorem rhat_inv (h : R) : rhat h * rinv h = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [rhat, rinv, Matrix.mul_apply, Fin.sum_univ_two]

theorem rinv_ldu (h : R) (hh : h ≠ 0) : rinv h = L (-1 / h) * D (-h) (1 / h) * U (-1 / h) := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [rinv, U, D, L, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem rinv_no_udl (h a d₁ d₂ b : R) : rinv h ≠ U a * D d₁ d₂ * L b := by
  intro hE
  have e11 := congrFun (congrFun hE 1) 1
  have e10 := congrFun (congrFun hE 1) 0
  simp [rinv, U, D, L, Matrix.mul_apply, Fin.sum_univ_two] at e11 e10
  rw [← e11] at e10
  simp at e10

theorem swap_conj (h : R) : J * rhat h * J = !![h, 1; 1, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [J, rhat, Matrix.mul_apply, Fin.sum_univ_two]

/-- The sector flip is NOT inversion. Changing the sector conjugates by the leg swap J
(Toledano Laredo–Xu (3.5): R₋ ≅ R₊²¹), which keeps the spectrum {q, −q⁻¹}; inversion flips
it to {q⁻¹, −q}. The (0,0) entries are h for JŘJ and −h for Ř⁻¹, so the two differ whenever
2h ≠ 0. The Gauss ordering alone (`rhat_udl` / `rinv_ldu`) cannot tell them apart; this
entry can. -/
theorem sector_flip_ne_inverse (h : R) (h2 : (2 : R) * h ≠ 0) : J * rhat h * J ≠ rinv h := by
  intro hE
  have e := congrFun (congrFun hE 0) 0
  simp [J, rhat, rinv, Matrix.mul_apply, Fin.sum_univ_two] at e
  exact h2 (by linear_combination e)

/-- Bar involution: Ř at h ↦ −h (q ↦ q⁻¹) is J·Ř⁻¹·J. So inversion = bar ∘ (sector flip). -/
theorem bar_eq_conj_inv (h : R) : rhat (-h) = J * rinv h * J := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [J, rhat, rinv, Matrix.mul_apply, Fin.sum_univ_two]

/-- The sector-flipped generator `J Ř J` has the lower-first form (cf. `rhat_udl`). -/
theorem swapped_ldu (h : R) (hh : h ≠ 0) :
    J * rhat h * J = L (1 / h) * D h (-1 / h) * U (1 / h) := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [J, rhat, U, D, L, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

/-- Ř⁻¹ satisfies the Hecke relation with the opposite parameter: X² = −hX + 1. So R vs R⁻¹ is
the sign of h, the same h that is the tower prefactor (f = h·ln E). -/
theorem rinv_hecke (h : R) : rinv h * rinv h = (-h) • rinv h + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [rinv, Matrix.mul_apply, Fin.sum_univ_two]

end F12eStokes
