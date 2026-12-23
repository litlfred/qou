import QOU.Core.IdealGluingFree
import QOU.Core.TetFaceCorners
import QOU.Transcendental.MassTheory.IdealGluingQuotient.FaceValue

/-!
# The space of an ideal gluing: `faces_through_point`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.

Archimedean step: T3 `faces_through_point`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.EdgeCycleDevelop QOU.Core.PlaneTriangle
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient QOU.Core.CuspLinkCuspGroup QOU.Core.CuspWalk
open QOU.Core.CuspLinkShadow QOU.Core.CuspLinkTriangle QOU.Core.DevelopedTets
open QOU.Core.CuspChimney QOU.Core.CuspFrame QOU.Core.IdealTetSideForms
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing
open QOU.Archimedean.IdealPoincareFaceStep
open QOU.Core.TetFaceCorners

/-- **The faces of the developed tetrahedra through a point of `ℍ³`**: a tetrahedron has a face away from the point besides
any given one, and crossing a face through the point carries the faces through the point to faces through the point. -/
theorem faces_through_point {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions) {y : Fin 3 → ℝ}
    (hy : y ∈ upperHalf) :
    (∀ (t : Fin n × SL2C) (m : Fin 4), ∃ k, k ≠ m ∧ 0 < faceVal D y t k) ∧
      ∀ (t : Fin n × SL2C) (k l : Fin 4), k ≠ l → faceVal D y t k = 0 → faceVal D y t l = 0 →
        faceVal D y ((D.partner t.1 k).1, t.2 * (D.pair t.1 k)⁻¹) (D.perm t.1 k l) = 0 := by
  have hwf := hC.wellFormed
  obtain ⟨⟨ψ, hψ0, hpvψ⟩, hform, hdet⟩ := D.placed_link_data hC
  have hβ : ∀ i k, Horiz (D.stdForms i k).β := fun i k => horiz_tetForms_β _ _ _ k
  have hlin0 : ∀ (H : SL2C) i m, linSL H (D.vtx (i, m)) ≠ 0 := by
    intro H i m h0
    obtain ⟨m', hm'⟩ : ∃ m', m' ≠ m := ⟨m + 1, by simp⟩
    apply hdet i m m' hm'.symm
    rw [← vdet_linSL H, h0]; simp [vdet]
  have hor : ∀ (i : Fin n) (A : SL2C) (m : Fin 4) (μ : ℂ), μ ≠ 0 → linSL A (D.vtx (i, m)) = (μ, 0) →
      0 < cross (shadow (linSL A (D.vtx (i, (linkCorners m).2.1))) - shadow (linSL A (D.vtx (i, (linkCorners m).1))))
        (shadow (linSL A (D.vtx (i, (linkCorners m).2.2))) - shadow (linSL A (D.vtx (i, (linkCorners m).1)))) := by
    intro i A m μ hμ hm
    obtain ⟨κ, hκ, hvk⟩ := hform i
    simp only [hvk] at hm ⊢
    exact placed_link_tile_oriented (D.g _) A (D.t _) (D.α _) (D.β _) (D.γ _)
      (hC.α_pos _) (hC.β_pos _) (hC.γ_pos _) (hC.angle_sum _) κ hκ m μ hμ hm
  -- the value on a face through the vertex at `∞`
  have hval : ∀ (i : Fin n) (A : SL2C) (m : Fin 4) (μ : ℂ), μ ≠ 0 → linSL A (D.vtx (i, m)) = (μ, 0) → ∀ k, m ≠ k →
      ∃ c : ℝ, 0 < c ∧ ∀ p : Fin 3 → ℝ, c * (pullSL (D.stdForms i k) (A * D.g i)⁻¹).eval (emb p) =
        cross (shadow (linSL A (D.vtx (i, (linkEdge m k).2))) - shadow (linSL A (D.vtx (i, (linkEdge m k).1))))
          (⟨p 0, p 1⟩ - shadow (linSL A (D.vtx (i, (linkEdge m k).1)))) := by
    intro i A m μ hμ hm k hmk
    obtain ⟨c, N, hc, hN, hev⟩ := placed_vertical_face D hC i A hmk hμ hm
    have hek := edge_cross_pos (fun x => shadow (linSL A (D.vtx (i, x)))) m (hor i A m μ hμ hm) k hmk.symm
    refine ⟨(N * _)⁻¹ * c, mul_pos (inv_pos.2 (mul_pos hN hek)) hc, fun p => ?_⟩
    have := hev p
    rw [← mul_assoc] at this
    rw [mul_assoc]
    change _ * (c * (pullSL (tetForms _ _ _ k) (A * D.g i)⁻¹).eval (emb p)) = _
    rw [this, inv_mul_cancel_left₀ (mul_pos hN hek).ne']
  -- a change of frame
  have hmove : ∀ (A : SL2C) (t : Fin n × SL2C) k,
      (0 < faceVal D y t k ↔ 0 < (pullSL (D.stdForms t.1 k) (A * t.2 * D.g t.1)⁻¹).eval (emb (poincareExt (A : SL2C) y))) ∧
      (faceVal D y t k = 0 ↔ (pullSL (D.stdForms t.1 k) (A * t.2 * D.g t.1)⁻¹).eval (emb (poincareExt (A : SL2C) y)) = 0) := by
    intro A t k
    have h := sign_pullSL_mul _ (hβ t.1 k) A (t.2 * D.g t.1) (poincareExt_mapsTo A.2 hy)
    rw [poincareExt_inv_apply A hy, ← mul_assoc] at h
    exact ⟨h.1.symm, (eq_zero_iff_of_sign h.1 h.2).symm⟩
  refine ⟨fun t m => ?_, fun t k l hkl hk hl => ?_⟩
  · obtain ⟨A, μ, hμ, hA⟩ := exists_linSL_inf (hlin0 t.2 t.1 m)
    rw [← linSL_mul] at hA
    obtain ⟨k, hk, hkpos⟩ := exists_edge_pos (fun x => shadow (linSL (A * t.2) (D.vtx (t.1, x)))) m
      (hor t.1 _ m μ hμ hA) ⟨poincareExt (A : SL2C) y 0, poincareExt (A : SL2C) y 1⟩
    obtain ⟨c, hc, hev⟩ := hval t.1 _ m μ hμ hA k hk.symm
    refine ⟨k, hk, ((hmove A t k).1).2 (pos_of_mul_pos_right ?_ hc.le)⟩
    rw [hev]; exact hkpos
  · obtain ⟨m, d, hmk, hml, hdk, hdl, hdm⟩ := exists_other k l hkl
    obtain ⟨A, μ, hμ, hA⟩ := exists_linSL_inf (hlin0 t.2 t.1 m)
    rw [← linSL_mul] at hA
    set q := poincareExt (A : SL2C) y
    set s : Fin 4 → ℂ := fun x => shadow (linSL (A * t.2) (D.vtx (t.1, x))) with hs
    -- the point lies over the corner `d`
    have hz : (⟨q 0, q 1⟩ : ℂ) = s d := by
      obtain ⟨c, hc, hev⟩ := hval t.1 _ m μ hμ hA k hmk
      obtain ⟨c', hc', hev'⟩ := hval t.1 _ m μ hμ hA l hml
      have e1 := hev q
      have e2 := hev' q
      rw [((hmove A t k).2).1 hk, mul_zero] at e1
      rw [((hmove A t l).2).1 hl, mul_zero] at e2
      have e3 := edge_cross_pos s m (hor t.1 _ m μ hμ hA) k hmk.symm
      change 0 = cross (s _ - s _) (_ - s _) at e1 e2
      have e4 : cross (s l - s d) (s k - s d) ≠ 0 ∧ cross (s l - s d) (⟨q 0, q 1⟩ - s d) = 0 := by
        rcases linkEdge_cases m k l d hmk hml.symm hkl.symm hdm hdk hdl.symm with e | e <;> rw [e] at e1 e3 <;>
          simp only [cross, Complex.sub_re, Complex.sub_im] at e1 e3 ⊢ <;>
          exact ⟨fun h0 => by linarith, by linarith⟩
      have e5 : cross (s k - s d) (⟨q 0, q 1⟩ - s d) = 0 := by
        rcases linkEdge_cases m l k d hml hmk.symm hkl hdm hdl hdk.symm with e | e <;> rw [e] at e2 <;>
          simp only [cross, Complex.sub_re, Complex.sub_im] at e2 ⊢ <;> linarith
      exact sub_eq_zero.1 (eq_of_cross_eq_zero e4.1 e4.2 e5)
    -- the same picture for the tile across `k`
    set t' : Fin n × SL2C := ((D.partner t.1 k).1, t.2 * (D.pair t.1 k)⁻¹) with ht'
    have hcar : ∀ x, x ≠ k → ∃ e : ℂ, e ≠ 0 ∧
        linSL (A * t'.2) (D.vtx (t'.1, D.perm t.1 k x)) = e • linSL (A * t.2) (D.vtx (t.1, x)) := by
      intro x hx
      obtain ⟨e, he, h1, -⟩ := hpvψ t.1 k x hx
      refine ⟨e⁻¹, inv_ne_zero he, ?_⟩
      have h2 : D.vtx (t'.1, D.perm t.1 k x) = e⁻¹ • linSL (D.pair t.1 k) (D.vtx (t.1, x)) := by
        rw [h1, smul_smul, inv_mul_cancel₀ he, one_smul]
      rw [h2, linSL_smul, ← linSL_mul, ht']
      congr 2
      simp [mul_assoc]
    obtain ⟨e, he, hm'⟩ := hcar m hmk
    rw [hA] at hm'
    have hm'' : linSL (A * t'.2) (D.vtx (t'.1, D.perm t.1 k m)) = (e * μ, 0) := by rw [hm']; simp
    obtain ⟨e', he', hd'⟩ := hcar d hdk
    have hsd : shadow (linSL (A * t'.2) (D.vtx (t'.1, D.perm t.1 k d))) = s d := by rw [hd', shadow_smul he']
    have hinj := QOU.Core.IdealGluingFree.perm_injective hwf t.1 k
    obtain ⟨c, hc, hev⟩ := hval t'.1 _ _ _ (mul_ne_zero he hμ) hm'' (D.perm t.1 k l) (fun h => hml (hinj h))
    have e1 := hev q
    refine ((hmove A t' _).2).2 ((mul_eq_zero.1 (e1.trans ?_)).resolve_left hc.ne')
    rw [hz, ← hsd]
    rcases linkEdge_cases _ (D.perm t.1 k l) (D.perm t.1 k k) (D.perm t.1 k d) (fun h => hml (hinj h)) (fun h => hmk (hinj h).symm)
      (fun h => hkl (hinj h)) (fun h => hdm (hinj h)) (fun h => hdl (hinj h)) (fun h => hdk (hinj h).symm) with e | e <;>
      rw [e] <;> simp [cross] <;> ring

end QOU.Archimedean.IdealPoincareGlobalStep
