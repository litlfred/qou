import MathlibExt.CoefficientChange
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.HalfTileUnit

/-!
# The orientation of a tetrahedron is a sign

Let a space glued from ideal tetrahedra be the quotient of a geometry, for instance of `H³`. At the centre of a tetrahedron
the class of the tetrahedron of half size is `1` or `-1` times the class of a small positive straight simplex, over the
reals.

**Why.** Both simplices generate the local homology over `ℤ`, whose units are `1` and `-1`. The change of coefficients to
the reals keeps the relation.

Archimedean step: T3 exists_sign_halfTile
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp Set QOU.Core.IdealGluingCombinatorics MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.SingularAffine MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality
  MathlibExt.CycleClass MathlibExt.StraightDegree MathlibExt.LocalHomology MathlibExt.FundamentalClass
  MathlibExt.ManifoldLocalHomology MathlibExt.CoefficientChange MathlibExt.LimitSection

variable {n : ℕ} {G : Gluing n} [T2Space (GluedSimplices G)] (i : Fin n) {V : Type*}
  [NormedAddCommGroup V] [NormedSpace ℝ V] {Y : Type} [TopologicalSpace Y] [T2Space Y] {g : Geom 3 V Y}
  {p : C(Y, GluedSimplices G)} {τ : C(Δ 3, Y)} {x : Y}

/-- **The class of the tetrahedron at its centre is `1` or `-1` times the positive class.** -/
theorem exists_sign_halfTile (hg : g.Full) (hp : IsLocalHomeomorph p) (hs : Function.Surjective p)
    (H : g.Marks p (Quot.mk _ (i, centre)) τ x) :
    ∃ δ : ℝ, (δ = 1 ∨ δ = -1) ∧ ∀ h, relCls (onSetCpx ℝ (inS ({Quot.mk _ (i, centre)}ᶜ : Set (GluedSimplices G)))) 2
      ⟨single (halfTile G i) (1 : ℝ), h⟩ = δ • H.cls := by
  obtain ⟨δ, b, hb⟩ := exists_unit_halfTile i ℤ hg hp hs H
  refine ⟨((δ : ℤ) : ℝ), ?_, fun h => ?_⟩
  · rcases Int.units_eq_one_or δ with h | h
    · exact .inl (by rw [h]; norm_num)
    · exact .inr (by rw [h]; norm_num)
  have h4 := cb_mem (Int.castRingHom ℝ) hb
  rw [Geom.Marks.cls, ← map_smul]
  refine relCls_eq (b := cb (Int.castRingHom ℝ) 4 b) ?_
  rw [sbd_cb]
  change _ ∈ onSet _ 3
  convert h4 using 1
  rw [map_sub, map_sub, cb_single]
  refine congrArg (· - _) (congrArg₂ (· - ·) (by simp) ?_)
  exact (smul_single_one (α := (singular (GluedSimplices G)).S 3) (p.comp τ) ((δ : ℤ) : ℝ)).trans
    (cb_single (Y := singular (GluedSimplices G)) (n := 3) (Int.castRingHom ℝ) (p.comp τ) (δ : ℤ)).symm

end QOU.HyperbolicVolume.TopologicalGluing

end
