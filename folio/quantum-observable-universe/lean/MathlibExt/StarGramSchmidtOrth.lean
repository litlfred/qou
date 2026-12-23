import MathlibExt.StarGramSchmidt
import MathlibExt.LatticeSiegelReduction

/-!
# Gram–Schmidt over a field with trivial involution

Over a field `F` with trivial involution, the Gram–Schmidt process of `StarDot` (frames indexed
by `ℕ`, inverse `Ring.inverse`) agrees with `LatticeReduction.orth` for the standard symmetric
form `dotForm F n` on `Fin n → F` (frames indexed by `Fin n`, division). In a field
`Ring.inverse` is the inverse and `x / 0 = 0`, so no hypothesis on the lengths is needed.
-/

namespace StarDot

open Finset LatticeReduction
open LinearMap (BilinForm)

variable (F : Type*) [Field F] [StarRing F] [TrivialStar F]

/-- The standard symmetric form `∑ x_i y_i` on `Fin n → F`. -/
noncomputable def dotForm (n : ℕ) : BilinForm F (Fin n → F) :=
  LinearMap.mk₂ F (fun x y => dot x y) (fun x y z => dot_add_left x y z)
    (fun a x y => by simp only; rw [dot_smul_left, star_trivial, smul_eq_mul])
    (fun x y z => dot_add_right x y z)
    (fun a x y => by simp only; rw [dot_smul_right, smul_eq_mul])

variable {F}


theorem dotForm_apply {n : ℕ} (x y : Fin n → F) : dotForm F n x y = dot x y := rfl

/-- A `Fin n`-indexed frame as an `ℕ`-indexed one. -/
def extFrame {n : ℕ} (b : Fin n → Fin n → F) : ℕ → Fin n → F :=
  fun j => if h : j < n then b ⟨j, h⟩ else 0

theorem orth_eq_gs {n : ℕ} (b : Fin n → Fin n → F) (i : Fin n) :
    orth (dotForm F n) b i = gs (extFrame b) i := by
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    rw [orth, gs_eq_proj, proj, extFrame, dif_pos i.2,
      ← Fin.sum_univ_eq_sum_range (fun k => coef (gs (extFrame b) k) (b i) • gs (extFrame b) k)]
    congr 1
    refine Finset.sum_congr rfl fun k _ => ?_
    have hk : (⟨k, k.2.trans i.2⟩ : Fin n) < i := k.2
    rw [ih _ hk, coef, dotForm_apply, dotForm_apply, Ring.inverse_eq_inv', div_eq_inv_mul]

theorem sqLen_eq_dot {n : ℕ} (b : Fin n → Fin n → F) (i : Fin n) :
    sqLen (dotForm F n) b i = dot (gs (extFrame b) i) (gs (extFrame b) i) := by
  rw [sqLen, orth_eq_gs, dotForm_apply]

theorem coeff_eq_coef {n : ℕ} (b : Fin n → Fin n → F) (i j : Fin n) :
    coeff (dotForm F n) b i j = coef (gs (extFrame b) j) (extFrame b i) := by
  rw [coeff, sqLen_eq_dot, orth_eq_gs, dotForm_apply, coef, Ring.inverse_eq_inv',
    div_eq_inv_mul, extFrame, dif_pos i.2]

end StarDot
