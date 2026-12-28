import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.LabelData
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SumTiles
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileValue
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.ImRog
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.ExistsCover
import QOU.Transcendental.QCalculus.ExtendedBloch.IsLiftDev

/-!
# The imaginary part of the sum of Rogers dilogarithms

Archimedean step: T3 LabelData.im_value
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.GluingFlags Equiv ExtendedBloch
open QOU.Core.MobiusDivisionRing QOU.Archimedean.FiveTermProof QOU.Archimedean.HyperbolicManifoldVolume

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The imaginary part of the sum over the flags** is minus the sum of the Bloch–Wigner functions of the shape parameters, if the Dehn invariant of the
logarithms of the cross ratios vanishes. -/
theorem LabelData.im_value (E : LabelData h Γ z) (hz : ∀ i, z i ≠ 0) (h0 : ∑ i, reIm (E.L.edgeLog (i, 0)) (E.L.edgeLog (i, 1)) = 0) {X : ℂ}
    (hX : cls X = ∑ i, ∑ σ : Perm (Fin 4),
      (Perm.sign σ : ℤ) • rogQuad (labelP (E.L.x i)) (E.L.c i) (.v (σ 0)) (.e s(σ 0, σ 1)) (.f (σ 3)) .o) : X.im = -∑ i, blochD (z i) := by
  obtain ⟨C, hC⟩ := exists_sum_rogQuad h
  rw [hC] at hX
  have imCls_cls : ∀ w : ℂ, imCls (cls w) = w.im := fun _ => rfl
  have reIm_apply : ∀ u v : ℂ, reIm u v = u.re * v.im - u.im * v.re := fun _ _ => rfl
  have hre : ∀ x : ℝ, imCls (cls x) = 0 := fun x => by rw [imCls_cls, ofReal_im]
  have hR : ∀ i, imCls (E.L.R i (.v 0) (.v 1) (.v 2) (.v 3)) = -blochD (z i) - 1 / 2 * reIm (E.L.edgeLog (i, 0)) (E.L.edgeLog (i, 1)) := fun i => by
    have ne : ∀ {a b : Fin 4}, a ≠ b → IsLogPair (labelP (E.L.x i)) (E.L.c i) (.v a) (.v b) := fun h => E.L.log i _ _ h
    obtain ⟨s, hs⟩ := exists_cover_quadLift (ne (show (0 : Fin 4) ≠ 1 by decide)) (ne (show (0 : Fin 4) ≠ 2 by decide)) (ne (show (0 : Fin 4) ≠ 3 by decide))
      (ne (show (1 : Fin 4) ≠ 2 by decide)) (ne (show (1 : Fin 4) ≠ 3 by decide)) (ne (show (2 : Fin 4) ≠ 3 by decide)) (labelP_plucker _ _ _ _ _)
    have hl := Cover.isLift_dev s
    have hshape : z i * (labelP (E.L.x i) (.v 1) (.v 2) * labelP (E.L.x i) (.v 0) (.v 3)) =
        labelP (E.L.x i) (.v 1) (.v 3) * labelP (E.L.x i) (.v 0) (.v 2) := by
      have := E.shape i 1 Perm.sign_one
      have e : exp (logParam z (edgeKey (edgeFlag (i, 1)))) = z i := exp_log (hz i)
      rwa [e] at this
    have h13 := mul_ne_zero (ne (show (1 : Fin 4) ≠ 3 by decide)).1 (ne (show (0 : Fin 4) ≠ 2 by decide)).1
    have hq : quadLift (labelP (E.L.x i)) (E.L.c i) (.v 0) (.v 1) (.v 2) (.v 3) =
        ((z i)⁻¹, -(E.L.edgeLog (i, 0)), E.L.edgeLog (i, 1) + E.L.edgeLog (i, 0)) := by
      refine Prod.ext ?_ (Prod.ext ?_ ?_)
      · show labelP (E.L.x i) (.v 0) (.v 3) * labelP (E.L.x i) (.v 1) (.v 2) / (labelP (E.L.x i) (.v 0) (.v 2) * labelP (E.L.x i) (.v 1) (.v 3)) = (z i)⁻¹
        rw [div_eq_iff (by rw [mul_comm]; exact h13), eq_inv_mul_iff_mul_eq₀ (hz i)]
        linear_combination hshape
      · show E.L.c i (.v 0) (.v 3) + E.L.c i (.v 1) (.v 2) - E.L.c i (.v 0) (.v 2) - E.L.c i (.v 1) (.v 3) =
          -(E.L.c i (.v 1) (.v 3) + E.L.c i (.v 0) (.v 2) - E.L.c i (.v 1) (.v 2) - E.L.c i (.v 0) (.v 3))
        ring
      · show -(E.L.c i (.v 0) (.v 1) + E.L.c i (.v 2) (.v 3) - E.L.c i (.v 0) (.v 2) - E.L.c i (.v 1) (.v 3)) =
          (E.L.c i (.v 1) (.v 2) + E.L.c i (.v 0) (.v 3) - E.L.c i (.v 2) (.v 3) - E.L.c i (.v 0) (.v 1)) +
            (E.L.c i (.v 1) (.v 3) + E.L.c i (.v 0) (.v 2) - E.L.c i (.v 1) (.v 2) - E.L.c i (.v 0) (.v 3))
        ring
    rw [hs, hq] at hl
    have hsign : ∀ k : ℤ, imCls (cls (k * Real.pi ^ 2 / 2)) = 0 := fun k => by
      have := hre (k * Real.pi ^ 2 / 2)
      push_cast at this
      exact this
    show imCls (rogQuad _ _ _ _ _ _ + _) = _
    unfold rogQuad
    rw [map_add, hsign, hq, im_rog hl, blochD_inv]
    simp only [reIm_apply, add_re, add_im, neg_re, neg_im]
    ring
  have hd : ∀ p, imCls (E.L.defect p) = 0 := fun p => by
    have := hre ((∑ a ∈ Finset.univ.erase p.2, E.L.χ p.1 p.2 a : ℤ) * Real.pi ^ 2 / 2)
    push_cast at this
    show imCls (cls _) = 0
    push_cast
    exact this
  have h3 : imCls (cls ((Real.pi : ℂ) ^ 2 / 3)) = 0 := by
    have := hre (Real.pi ^ 2 / 3)
    push_cast at this
    exact this
  have key := congrArg imCls hX
  rw [imCls_cls, map_add, map_sub, map_sum, map_sum, map_zsmul, h3, sum_eq_zero fun p _ => hd p] at key
  simp only [hR] at key
  rw [key, sum_sub_distrib, ← mul_sum, h0, sum_neg_distrib]
  simp

end QOU.HyperbolicVolume.Neumann
