/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.BringSetupContinuousCurvePoint

/-!
# A form has a primitive modulo a group that contains its periods

Archimedean step: T2 `exists_isTorusMap`
-/

set_option autoImplicit false

open Equiv Finset

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable MathlibExt.FormPrimitive
    QOU.Brings.TriangleSides

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} {B : BringSetup X}

namespace ChamberIntegrals

variable (I : ChamberIntegrals B)

theorem exists_isTorusMap {a : Fin 5 → ℂ} {Λ : AddSubgroup ℂ}
    (hA : ∀ k : Fin 4, I.β * (a k.castSucc - a 4) ∈ Λ)
    (hB : ∀ k : Fin 4, I.α * (5 * a k.castSucc - ∑ c, a c) ∈ Λ) :
    ∃ u : X.X → ℂ, IsTorusMap Λ (form B.F B.r a) u := by
  -- the changes across the sides are exact modulo `Λ`
  have hs : ∀ (N : ℕ) (g : ℕ → ℂ), ∑ j ∈ range N, ((g j : ℂ) : ℂ ⧸ Λ) =
      ((∑ j ∈ range N, g j : ℂ) : ℂ ⧸ Λ) := fun N g => (map_sum (QuotientAddGroup.mk' Λ) g _).symm
  have hT : ∀ i f e, f ≠ e → I.val a (nb f i) (cor e) = I.val a i (cor e) + I.jmp a i f :=
    fun i _ _ hf => I.val_nb a i (corner_ne hf)
  obtain ⟨k, hk⟩ := exists_potential_of_loops (fun i f => ((I.jmp a i f : ℂ) : ℂ ⧸ Λ))
    (fun i f => by
      dsimp only
      rw [change_nb (J := I.jmp a) (T := fun i e => I.val a i (cor e)) hT]
      rfl)
    (fun i f e he => by
      dsimp only
      rw [hs, orb_sum (J := I.jmp a) (T := fun i e => I.val a i (cor e)) hT i f e he]
      rfl)
    (fun t c => by
      dsimp only
      have h1 : ∑ j ∈ range (len t), I.jmp a (leave false t c j).1 (leave false t c j).2 = _ :=
        sum_across (mul_div_cancel₀ I.α three_ne_zero) (mul_div_cancel₀ I.β (by norm_num)) a
          false t c
      rw [hs, h1, QuotientAddGroup.eq_zero_iff, neg_mem_iff]
      cases t
      · exact hA c
      · simpa using hB c)
  choose m hm using fun i => QuotientAddGroup.mk_surjective (k i)
  have hm' : ∀ i f, I.jmp a i f - (m (nb f i) - m i) ∈ Λ := fun i f => by
    have h1 := hk i f
    rw [← hm, ← hm, ← QuotientAddGroup.mk_sub, eq_comm, QuotientAddGroup.eq, neg_add_eq_sub] at h1
    exact h1
  haveI : CompactSpace Tri := isCompact_iff_compactSpace.1 (isCompact_stdSimplex (Fin 3))
  obtain ⟨u, hu, -⟩ := exists_isTorusMap_of_pieces (Λ := Λ) (ω := form B.F B.r a)
    (exists_isPrim (B.hol a)) (q := fun (i : Fin 240) (t : Tri) => B.S.curvePoint B.s i t)
    B.continuous_curvePoint
    (fun x => by
      obtain ⟨i, t, ht, e⟩ := B.model.exists_curvePoint B.S B.tri x
      exact ⟨i, ⟨t, ht⟩, e⟩)
    (v := fun i t => I.val a i t + -m i) (fun i => (I.isPrimAlong_val a i).add_const _)
    fun i j z w h => by
      obtain ⟨h1, h2⟩ := (B.model.curvePoint_eq_iff B.S B.tri B.std z.2 w.2).1 h
      obtain rfl : z = w := Subtype.ext h1
      have h3 := eq_of_wt (fun i => ((I.val a i z + -m i : ℂ) : ℂ ⧸ Λ)) z.2 (fun e he i => by
        rw [QuotientAddGroup.eq, neg_add_eq_sub, I.val_nb a i he]
        have h4 : I.val a i z + -m i - (I.val a i z + I.jmp a i e + -m (nb e i)) =
            -(I.jmp a i e - (m (nb e i) - m i)) := by ring
        rw [h4]
        exact Λ.neg_mem (hm' i e)) h2
      rw [eq_comm, QuotientAddGroup.eq, neg_add_eq_sub] at h3
      exact h3
  exact ⟨u, hu⟩

end ChamberIntegrals

end RiemannSurfaceField
