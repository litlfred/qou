import BraidKnotOctonion.FlagLie
import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra.Rep

/-!
# The tangent space and the isotropy algebra of the flag manifold

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.finrank_isotropy`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open MathlibExt.FlagFrame Module

/-- The element of the Lie algebra with given coordinates. -/
noncomputable def lieElt (x y : ℝ) (p q r : ℂ) : lieSU3 :=
  ⟨LinearMap.toContinuousLinearMap (infSym x y p q r), isInfSym_infSym x y p q r⟩

/-- **The isotropy algebra of the flag manifold has dimension two.** It is the space of the diagonal
elements. -/
theorem finrank_isotropy (S : Submodule ℝ lieSU3)
    (hS : ∀ a, a ∈ S ↔ (a : End3) b0 1 = 0 ∧ (a : End3) b0 2 = 0 ∧ (a : End3) b1 2 = 0) :
    finrank ℝ S = 2 := by
  let f : S →ₗ[ℝ] ℝ × ℝ :=
    { toFun := fun a => (((a : lieSU3) : End3) b0 0 |>.im, ((a : lieSU3) : End3) b1 1 |>.im)
      map_add' := fun a b => rfl
      map_smul' := fun c a => by
        refine Prod.ext ?_ ?_
        · change ((c : ℂ) * _).im = c * _
          exact Complex.im_ofReal_mul _ _
        · change ((c : ℂ) * _).im = c * _
          exact Complex.im_ofReal_mul _ _ }
  have hf : Function.Bijective f := by
    refine ⟨(injective_iff_map_eq_zero f).mpr fun a ha => ?_, fun x => ?_⟩
    · obtain ⟨h1, h2, h3⟩ := (hS a).mp a.2
      have k1 : (((a : lieSU3) : End3) b0 0).im = 0 := congrArg Prod.fst ha
      have k2 : (((a : lieSU3) : End3) b1 1).im = 0 := congrArg Prod.snd ha
      refine Subtype.ext (Subtype.ext (ContinuousLinearMap.ext fun x => ?_))
      refine (DFunLike.congr_fun (IsInfSym.eq_infSym a.1.2) x).trans ?_
      change infSym (((a : lieSU3) : End3) b0 0).im (((a : lieSU3) : End3) b1 1).im
        (((a : lieSU3) : End3) b0 1) (((a : lieSU3) : End3) b0 2) (((a : lieSU3) : End3) b1 2)
        x = 0
      rw [k1, k2, h1, h2, h3]
      refine funext3 ?_ ?_ ?_ <;> simp [infSym]
    · refine ⟨⟨lieElt x.1 x.2 0 0 0, (hS _).mpr ?_⟩, ?_⟩
      · change infSym _ _ _ _ _ b0 1 = 0 ∧ infSym _ _ _ _ _ b0 2 = 0 ∧ infSym _ _ _ _ _ b1 2 = 0
        rw [infSym_b0, infSym_b1]
        exact ⟨rfl, rfl, rfl⟩
      · change ((infSym _ _ _ _ _ b0 0).im, (infSym _ _ _ _ _ b1 1).im) = x
        rw [infSym_b0, infSym_b1]
        refine Prod.ext ?_ ?_ <;> simp
  rw [(LinearEquiv.ofBijective f hf).finrank_eq, finrank_prod, finrank_self]

end QOU.Eightfold.ButruilleNK.Flag
