import QOU.Transcendental.QCalculus.ExtendedBloch.RingForm.RingRogers
import QOU.Transcendental.QCalculus.ExtendedBloch.ExtendedDehn

/-!
# Neumann's classes come from the ring construction

Each element of Neumann's extended Bloch group is the image of an element of the extended Bloch group of
`(ℂ, ℂ, exp)`, with the same value of the Rogers dilogarithm.

Archimedean step: T3 exists_ringRogers_eq

-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §2.
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex QOU.Core.ExtendedBlochRing QOU.Core.AlternatingSquare

/-- The flattening of a point of Neumann's cover. -/
noncomputable def Cover.toFlat (c : Cover) : Flat complexLog where
  z := c.dev.1
  e := c.dev.2.1
  f := -c.dev.2.2
  he := isLog_complexLog_iff.2 ⟨c.isLift_dev.1, c.isLift_dev.exp_a⟩
  hf := isLog_complexLog_iff.2 ⟨sub_ne_zero.2 c.isLift_dev.2.1.symm, by
    rw [mul_neg, exp_neg, c.isLift_dev.exp_b, inv_inv]⟩

/-- The homomorphism from Mathlib's second exterior power over the integers to the alternating square. -/
noncomputable def toAltSq (E : Type*) [AddCommGroup E] : ⋀[ℤ]^2 E →+ AltSq E :=
  (exteriorPower.alternatingMapLinearEquiv
    { toFun := fun m : Fin 2 → E => wedge (m 0) (m 1)
      map_update_add' := fun m i x y => by fin_cases i <;> simp
      map_update_smul' := fun m i c x => by fin_cases i <;> simp
      map_eq_zero_of_eq' := fun m i j h hij => by
        have h01 : m 0 = m 1 := by
          fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | exact h | exact h.symm
        rw [h01]
        exact wedge_self _ }).toAddMonoidHom

theorem toAltSq_wedge {E : Type*} [AddCommGroup E] (a b : E) :
    toAltSq E (exteriorPower.wedge a b) = wedge a b :=
  exteriorPower.alternatingMapLinearEquiv_apply_ιMulti _ ![a, b]

/-- **Every value of the Rogers dilogarithm on Neumann's extended Bloch group is a value on the extended
Bloch group of `(ℂ, ℂ, exp)`.** -/
theorem exists_ringRogers_eq {β : PreBloch} (hβ : β ∈ extendedBloch) :
    ∃ p ∈ ExtBloch complexLog, ringRogers p = PreBloch.rogers β := by
  let w := antisymm_of_alternating (wedge_self (E := ℂ))
  let φ : FreeAbelianGroup Cover →+ ExtPre complexLog := FreeAbelianGroup.lift fun c => ExtPre.of c.toFlat
  have hφ : ∀ c, φ (FreeAbelianGroup.of c) = ExtPre.of c.toFlat := fun c =>
    FreeAbelianGroup.lift_apply_of _ _
  have h1 : ringRogers.comp φ = PreBloch.rogers.comp (QuotientAddGroup.mk' _) := by
    refine FreeAbelianGroup.lift_ext _ _ fun c => ?_
    refine ((congrArg ringRogers (hφ c)).trans (ExtPre.lift_of _ _ _)).trans ?_
    refine Eq.trans ?_ (FreeAbelianGroup.lift_apply_of Cover.rogers c).symm
    rw [Cover.rogers_eq, flatRogers]
    simp only [Cover.toFlat, neg_neg]
  have h2 : (dehn (D := complexLog) wedge w).comp φ = -((toAltSq ℂ).comp
      (PreBloch.dehn exteriorPower.wedge exteriorPower.wedge_self)).comp (QuotientAddGroup.mk' _) := by
    refine FreeAbelianGroup.lift_ext _ _ fun c => ?_
    refine ((congrArg (dehn wedge w) (hφ c)).trans (dehn_of _ _ _)).trans ?_
    refine Eq.trans ?_ (congrArg (fun t => -toAltSq ℂ t) (FreeAbelianGroup.lift_apply_of _ c)).symm
    simp only [Cover.toFlat, map_neg, toAltSq_wedge]
  obtain ⟨g, rfl⟩ := QuotientAddGroup.mk_surjective β
  refine ⟨φ g, ?_, DFunLike.congr_fun h1 g⟩
  have h := DFunLike.congr_fun h2 g
  rw [extendedBloch, AddMonoidHom.mem_ker] at hβ
  rw [ExtBloch, AddMonoidHom.mem_ker]
  refine h.trans ?_
  rw [AddMonoidHom.neg_apply, neg_eq_zero]
  exact (congrArg (toAltSq ℂ) hβ).trans (map_zero _)

end ExtendedBloch
