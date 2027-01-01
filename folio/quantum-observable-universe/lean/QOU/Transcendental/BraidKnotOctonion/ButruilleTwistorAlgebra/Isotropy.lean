import BraidKnotOctonion.TwistorLie
import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorAlgebra.Rep

/-!
# The tangent space and the isotropy algebra of the twistor space

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorAlgebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.finrank_isotropy`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open MathlibExt.TwistorFrame Module

/-- The element of the Lie algebra with given coordinates. -/
noncomputable def lieElt (r s : ℝ) (p z w q : ℂ) : lieSp2 :=
  ⟨LinearMap.toContinuousLinearMap (infSym r s p z w q), isInfSym_infSym r s p z w q⟩

/-- **The isotropy algebra of the twistor space has dimension four.** It is the space of the
elements that send `e0` to a multiple of `e0`. -/
theorem finrank_isotropy (S : Submodule ℝ lieSp2)
    (hS : ∀ a, a ∈ S ↔ (a : End4) e0 1 = 0 ∧ (a : End4) e0 2 = 0 ∧ (a : End4) e0 3 = 0) :
    finrank ℝ S = 4 := by
  let f : S →ₗ[ℝ] ℝ × ℝ × ℂ :=
    { toFun := fun a => (((a : lieSp2) : End4) e0 0 |>.im, ((a : lieSp2) : End4) e2 2 |>.im,
        ((a : lieSp2) : End4) e2 3)
      map_add' := fun a b => rfl
      map_smul' := fun c a => by
        refine Prod.ext ?_ (Prod.ext ?_ ?_)
        · change ((c : ℂ) * _).im = c * _
          exact Complex.im_ofReal_mul _ _
        · change ((c : ℂ) * _).im = c * _
          exact Complex.im_ofReal_mul _ _
        · rfl }
  have hf : Function.Bijective f := by
    refine ⟨(injective_iff_map_eq_zero f).mpr fun a ha => ?_, fun x => ?_⟩
    · obtain ⟨h1, h2, h3⟩ := (hS a).mp a.2
      have k1 : (((a : lieSp2) : End4) e0 0).im = 0 := congrArg Prod.fst ha
      have k2 : (((a : lieSp2) : End4) e2 2).im = 0 := congrArg (fun x => x.2.1) ha
      have k3 : ((a : lieSp2) : End4) e2 3 = 0 := congrArg (fun x => x.2.2) ha
      refine Subtype.ext (Subtype.ext (ContinuousLinearMap.ext fun x => ?_))
      have h4 := DFunLike.congr_fun (IsInfSym.eq_infSym a.1.2) x
      refine h4.trans ?_
      change infSym (((a : lieSp2) : End4) e0 0).im (((a : lieSp2) : End4) e2 2).im
        (((a : lieSp2) : End4) e0 1) (((a : lieSp2) : End4) e0 2) (((a : lieSp2) : End4) e0 3)
        (((a : lieSp2) : End4) e2 3) x = 0
      rw [k1, k2, k3, h1, h2, h3]
      refine funext4 ?_ ?_ ?_ ?_ <;> simp [infSym]
    · refine ⟨⟨lieElt x.1 x.2.1 0 0 0 x.2.2, (hS _).mpr ?_⟩, ?_⟩
      · change infSym _ _ _ _ _ _ e0 1 = 0 ∧ infSym _ _ _ _ _ _ e0 2 = 0 ∧
          infSym _ _ _ _ _ _ e0 3 = 0
        rw [infSym_e0]
        exact ⟨rfl, rfl, rfl⟩
      · change ((infSym _ _ _ _ _ _ e0 0).im, (infSym _ _ _ _ _ _ e2 2).im,
          infSym _ _ _ _ _ _ e2 3) = x
        rw [infSym_e0, infSym_e2]
        refine Prod.ext ?_ (Prod.ext ?_ rfl) <;> simp
  rw [(LinearEquiv.ofBijective f hf).finrank_eq, finrank_prod, finrank_prod, finrank_self,
    Complex.finrank_real_complex]

end QOU.Eightfold.ButruilleNK.Twistor
