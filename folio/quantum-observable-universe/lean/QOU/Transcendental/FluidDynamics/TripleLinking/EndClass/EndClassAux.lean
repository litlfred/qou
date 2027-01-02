import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.ConjConjStar
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.EndClassUi
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.ExistsFrameLoop
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.HasDegsUmap
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.IsDegreeConj
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.IsDegreeStar
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Structure
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.UQConjEq

/-!
# The end of a lift determines the degrees of the loop: `end_class_aux`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `end_class_aux`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The end class in one direction, with the sign of the standard path. -/
lemma end_class_aux {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {i j : Fin 3} (hi : i ≠ 2) (hj : j ≠ 2) (hij : i ≠ j) {σ : ℤ}
    (hs : SphMap (stdMap j) (Pi.single i σ)) {f : E3 → ℍ[ℝ]} (cf : Continuous f) (pf : IsPer f) (uf : ∀ x, IsUI (f x)) (hb : ∀ x, f (zeroAt 2 x) = f x)
    {W : pathGroup f} {p a : Fin 3 → ℤ} (ha : a 2 = 0) (h0 : ∀ x, W.1 (0, x) = 1) (h1 : ∀ x, (W.1 (1, x) : ℍ[ℝ]) = expMap a f x)
    (hW : HasDegs (conjLoop W.1 f) p) : p i = -σ * a j := by
  have k3 : ∀ k : Fin 3, k = i ∨ k = j ∨ k = 2 := by clear hs; revert i j; decide
  let g : ℝ → ℍ[ℝ] := fun t => f (Pi.single j t)
  have ej : ∀ t : ℝ, (Pi.single j (t + 1) : E3) = Pi.single j t + Pi.single j 1 := fun t => Pi.single_add _ _ _
  obtain ⟨v, cv, pv, hv⟩ := exists_frame_loop (g := g) (cf.comp (continuous_pi fun k => by
    rcases eq_or_ne k j with rfl | h
    · simpa using continuous_id'
    · simpa [h] using continuous_const : Continuous fun t : ℝ => (Pi.single j t : E3))) (fun t => uf _) fun t => by
    show f _ = f _; rw [ej, pf]
  have fg : ∀ x : E3, f (zeroAt i x) = g (x j) := fun x => by
    rw [← hb]; show f _ = f _
    congr 1; ext k
    rcases k3 k with rfl | rfl | rfl
    · simp [zeroAt, hi, hij]
    · simp [zeroAt, hj, hij.symm]
    · simp [zeroAt, hj.symm]
  have cz : Continuous (zeroAt i) := (contDiff_zeroAt (n := 0) i).continuous
  let V : E3 → UQ := fun x => v (x j)
  have cV : Continuous V := cv.comp (continuous_apply j)
  have pV : ∀ (x : E3) (k : Fin 3), V (x + Pi.single k 1) = V x := fun x k => by
    show v _ = v _
    rw [Pi.add_apply, Pi.single_apply]; split_ifs
    · exact pv _
    · rw [add_zero]
  have pW : ∀ (t : ℝ) (x : E3) (k : Fin 3), W.1 (t, zeroAt i (x + Pi.single k 1)) = W.1 (t, zeroAt i x) := fun t =>
    isPer_zeroAt (G := fun x => W.1 (t, x)) (W.2.1 t) i
  have hV : ∀ x, (V x : ℍ[ℝ]) * ui = f (zeroAt i x) * V x := fun x => by rw [fg]; exact hv _
  let Y : C(ℝ × E3, UQ) := ⟨fun q => (V q.2)⁻¹ * W.1 (q.1, zeroAt i q.2) * V q.2,
    ((cV.comp continuous_snd).inv.mul (W.1.continuous.comp (continuous_fst.prodMk (cz.comp continuous_snd)))).mul (cV.comp continuous_snd)⟩
  have Y0 : ∀ x, Y (0, x) = 1 := fun x => by show (V x)⁻¹ * W.1 (0, _) * V x = 1; rw [h0, mul_one, inv_mul_cancel]
  have sV : ∀ x, star (V x : ℍ[ℝ]) * f (zeroAt i x) * V x = ui := fun x => by
    rw [mul_assoc, ← hV, ← mul_assoc, star_mul_self_of_norm (UQ.norm _), one_mul]
  have Y1 : ∀ x, (Y (1, x) : ℍ[ℝ]) = rotIQ (2 * π * (a j * x j)) := fun x => by
    show star (V x : ℍ[ℝ]) * (W.1 (1, zeroAt i x) : ℍ[ℝ]) * V x = _
    have := conj_circ (w := star (V x : ℍ[ℝ])) (by rw [star_star]; exact star_mul_self_of_norm (UQ.norm _)) (cos (linAng a (zeroAt i x)))
      (sin (linAng a (zeroAt i x))) (f (zeroAt i x))
    rw [star_star, sV] at this
    rw [h1, expMap, this, rotIQ]
    have l : linAng a (zeroAt i x) = 2 * π * (a j * x j) := by
      have : ∑ k, (a k : ℝ) * zeroAt i x k = a j * x j := by
        rw [Finset.sum_eq_single j (fun k _ hk => ?_) (fun h => absurd (Finset.mem_univ _) h)]
        · simp [zeroAt, hij.symm]
        · rcases k3 k with rfl | rfl | rfl
          · simp [zeroAt]
          · exact absurd rfl hk
          · simp [ha]
      rw [linAng, this]
    rw [l]
  let y : pathGroup fun _ => ui := ⟨Y, fun t x k => by show (V _)⁻¹ * W.1 (t, zeroAt i _) * V _ = _; rw [pV, pW]; rfl,
    fun x => by rw [Y0]; simp, fun x => by rw [Y1]; exact circ_comm _ _ _⟩
  have ug := (hW.slice i).umap
  have uT := uMap_expMap (Pi.single i 1) ug.1 ug.2.1 ug.2.2
  have uV : UMap fun x => (V x : ℍ[ℝ]) := ⟨continuous_subtype_val.comp cV, fun x k => by simp only [pV], fun x => UQ.norm _⟩
  have d1 : D (expMap (Pi.single i 1) fun x => conjLoop W.1 f (zeroAt i x)) = 2 * p i := by
    rw [(hW.slice i).degree hD]; simp [Pi.single_apply]
  have cj : ∀ x, conjLoop y.1 (fun _ => ui) x = star (V x : ℍ[ℝ]) * conjLoop W.1 f (zeroAt i x) * V x := fun x => by
    have z2 : zeroAt i x 2 = x 2 := by simp [zeroAt, hi.symm]
    have := conj_conj_star (w := (W.1 (Int.fract (x 2), zeroAt i x) : ℍ[ℝ])) (UQ.conj_eq (hV x))
    rw [conjLoop, conjLoop, closeUp, closeUp, z2]
    exact this.symm
  have eT : expMap (Pi.single i 1) (conjLoop y.1 fun _ => ui) =
      fun x => star (V x : ℍ[ℝ]) * expMap (Pi.single i 1) (fun x => conjLoop W.1 f (zeroAt i x)) x * star (star (V x : ℍ[ℝ])) := funext fun x => by
    rw [expMap, expMap, conj_circ (by rw [star_star]; exact star_mul_self_of_norm (UQ.norm (V x))), cj, star_star]
  have uY : UMap (expMap (Pi.single i 1) (conjLoop y.1 fun _ => ui)) := by rw [eT]; exact (uV.star.mul uT).mul uV.star.star
  have := end_class_ui hD hs (y := y) Y0 Y1 (Pi.single i 1) uY
  rw [eT, hD.conj uV.star uT, d1] at this
  simp [Pi.single_apply] at this
  linarith

end QOU.TripleLinking
