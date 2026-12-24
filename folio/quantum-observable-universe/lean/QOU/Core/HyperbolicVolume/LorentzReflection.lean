import QOU.Core.HyperbolicVolume.Coordinates
import QOU.Core.HyperbolicVolume.HoroForm
import QOU.Core.HyperbolicVolume.TruncatedRegions

/-!
# Reflections of the Lorentz model

The reflection in the plane orthogonal to a vector `N` with `Bf N N = -1` preserves the form and is an
involution. The pairing with a member of a basis of such vectors, in the coordinates of the basis.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedRegions

variable {K : Fin 4 → ℝ × ℂ × ℝ} {w c : Fin 4 → Fin 4 → ℝ}

/-- The reflection in the plane orthogonal to `N`, for `Bf N N = -1`. -/
noncomputable def refl (N : ℝ × ℂ × ℝ) : ℝ × ℂ × ℝ →ₗ[ℝ] ℝ × ℂ × ℝ where
  toFun Y := Y + (2 * Bf N Y) • N
  map_add' X Y := by
    have : Bf N (X + Y) = Bf N X + Bf N Y := by
      simp only [Bf, Prod.fst_add, Prod.snd_add, Complex.add_re, Complex.add_im]; ring
    rw [this]; module
  map_smul' r X := by
    have : Bf N (r • X) = r * Bf N X := by
      simp only [Bf, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.smul_re, Complex.smul_im]
      ring
    rw [this, RingHom.id_apply]; module

theorem refl_apply (N Y : ℝ × ℂ × ℝ) : refl N Y = Y + (2 * Bf N Y) • N := rfl

theorem Bf_add_smul (A B N : ℝ × ℂ × ℝ) (a b : ℝ) :
    Bf (A + a • N) (B + b • N) = Bf A B + b * Bf N A + a * Bf N B + a * b * Bf N N := by
  simp only [Bf, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul,
    Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im]
  ring

theorem Bf_refl {N : ℝ × ℂ × ℝ} (hN : Bf N N = -1) (X Y : ℝ × ℂ × ℝ) :
    Bf (refl N X) (refl N Y) = Bf X Y := by
  rw [refl_apply, refl_apply, Bf_add_smul, hN]; ring

theorem refl_refl {N : ℝ × ℂ × ℝ} (hN : Bf N N = -1) (X : ℝ × ℂ × ℝ) :
    refl N (refl N X) = X := by
  have h : Bf N (refl N X) = -Bf N X := by
    have := Bf_add_smul 0 X N 1 (2 * Bf N X)
    rw [refl_apply]
    simp only [zero_add, one_smul, hN] at this
    rw [this]
    simp only [Bf, Prod.fst_zero, Prod.snd_zero, Complex.zero_re, Complex.zero_im]; ring
  rw [refl_apply (Y := refl N X), h, refl_apply]; module

theorem Bf_vertex (hw₁ : ∀ Y, Y = ∑ i, lin (w i) Y • K i) (h₁ : ∀ i, Bf (K i) (K i) = -1)
    (h₂ : ∀ i j, i ≠ j → Bf (K i) (K j) = c i j) (i : Fin 4) (Y : ℝ × ℂ × ℝ) :
    Bf (K i) Y = off c (fun j => lin (w j) Y) i - lin (w i) Y := by
  have e : ∀ (N : ℝ × ℂ × ℝ) (x : Fin 4 → ℝ), Bf N (∑ j, x j • K j) = ∑ j, x j * Bf N (K j) := by
    intro N x
    rw [Fin.sum_univ_four, Fin.sum_univ_four]
    simp only [Bf, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul,
      Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im]
    ring
  conv_lhs => rw [hw₁ Y, e]
  have h : ∀ j, lin (w j) Y * Bf (K i) (K j) =
      (if j = i then 0 else c i j * lin (w j) Y) - if j = i then lin (w i) Y else 0 := by
    intro j
    split_ifs with hj
    · rw [hj, h₁]; ring
    · rw [h₂ i j (Ne.symm hj)]; ring
  rw [Finset.sum_congr rfl fun j _ => h j, Finset.sum_sub_distrib]
  simp [off]

end QOU.HyperbolicVolume.TruncatedTetrahedron
