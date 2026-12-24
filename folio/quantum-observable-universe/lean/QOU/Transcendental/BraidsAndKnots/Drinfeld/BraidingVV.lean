import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV.SVAddTVNeZero

/-!
# The braiding of `D_ℏ` on `V ⊗ V`

Split out of `RibbonDH` so that `Duals` can use it. With `s = e^{iπℏ/2}`, `t = e^{−3iπℏ/2}` and
`q = e^{iπℏ}`, the braiding matrix is `β_{V,V} = s·P₊ − t·P₋` (`βmat_VV`), with `P₊`, `P₋` the
projections onto `Sym²V` and `Λ²V`. Also here: the scaled Hecke relation `hecke_mat`, the
inequalities `q² ≠ 1` (`qV_sub_inv_ne_zero`) and `s ≠ −t` (`sV_add_tV_ne_zero`) for
transcendental `ℏ`, and the failure of the unscaled Hecke relation (`not_hecke_unscaled`).
Nothing here depends on the associator. Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv (stages S5, S6)

The earlier steps of this file are a chain of modules under `BraidingVV/`, one
archimedean step each (issue #12834).

Archimedean step: T1 not_hecke_unscaled
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-! ### The unscaled Hecke relation fails in the `sl₂` normalisation

`ribbon_hecke_qDim_eq_qint_two` assumes `β − β⁻¹ = (q − q⁻¹)·𝟙`. In `D_ℏ` the braiding is built
from the `sl₂` Casimir `t = P − ½` (forced by naturality, see `Braiding`), so its eigenvalues are
`s = e^{iπℏ/2}` on `Sym²V` and `−s⁻³` on `Λ²V`; `β − β⁻¹` is then **not** a scalar for any
transcendental `ℏ`. Only the rescaled braiding `s·β` satisfies the Hecke relation (`hecke_DH`),
which is why `ribbon_hecke_dimension_scaled` is used. -/

section Unscaled

theorem not_hecke_unscaled (c : ℂ) (hc : Transcendental ℚ c) :
    ¬ ∃ r : ℂ, βmat c V V - βinv c V V = r • 1 := by
  rintro ⟨r, hr⟩
  have hs := sV_ne_zero c
  rw [βmat_VV, βinv_VV, ← Pp_add_Pm] at hr
  have hp := congrArg (Pp * ·) hr
  have hm := congrArg (Pm * ·) hr
  simp only [Matrix.mul_sub, Matrix.mul_add, Matrix.mul_smul] at hp hm
  rw [Pp_mul_Pp, Pp_mul_Pm] at hp
  rw [Pm_mul_Pp, Pm_mul_Pm] at hm
  have e1 : (sV c - (sV c)⁻¹) • Pp = r • Pp := by
    rw [show r • Pp = r • (Pp + 0) by rw [add_zero], ← hp]; module
  have e2 : ((tV c)⁻¹ - tV c) • Pm = r • Pm := by
    rw [show r • Pm = r • (0 + Pm) by rw [zero_add], ← hm]; module
  have f1 := smul_left_injective ℂ Pp_ne_zero e1
  have f2 := smul_left_injective ℂ Pm_ne_zero e2
  have e : sV c - (sV c)⁻¹ = (tV c)⁻¹ - tV c := f1.trans f2.symm
  rw [tV_eq, inv_inv] at e
  have h8 : sV c ^ 8 = 1 := by
    field_simp at e
    linear_combination (exp := 1) (-(sV c ^ 2 + 1)) * e
  have he : Complex.exp ((2 * c) * (2 * Real.pi * Complex.I)) = 1 := by
    rw [← h8]; unfold sV; rw [← Complex.exp_nat_mul]; ring_nf
  obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.1 he
  have h2pi : (2 * Real.pi * Complex.I : ℂ) ≠ 0 := by
    simp [Real.pi_ne_zero, Complex.I_ne_zero]
  have hcn : c = ((n / 2 : ℚ) : ℂ) := by
    have := mul_right_cancel₀ h2pi hn
    push_cast
    linear_combination this / 2
  exact hc (hcn ▸ isAlgebraic_algebraMap (R := ℚ) (A := ℂ) ((n : ℚ) / 2))

end Unscaled

end QOU.KZ.Drinfeld
