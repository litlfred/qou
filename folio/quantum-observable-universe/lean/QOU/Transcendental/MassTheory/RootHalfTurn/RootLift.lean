import QOU.Transcendental.MassTheory.RootHalfTurn.ExistsPerm

/-!
# The motion of the three roots of the colour cubic

Off the zero set of the discriminant the colour cubic has three different roots
(`exists_isRoots`), two orders of them differ by a permutation (`exists_perm`), and along every
path of the parameter they move continuously and stay different (`exists_lift`).

Archimedean step: T3 exists_lift
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse Topology Set
open _root_.KZHolonomy (confSet)

/-- The point of the covering given by a root. -/
def pt {x : confSet 3} {z : Base} (h : IsRoots x z) (i : Fin 3) :
    rootProj ⁻¹' {z : ℂ | Δ z ≠ 0} :=
  ⟨⟨(x.1 i, z.1), h.root i⟩, z.2⟩

/-- **The roots move continuously along every path.** -/
theorem exists_lift {z z' : Base} (γ : Path z z') {x : confSet 3} (hx : IsRoots x z) :
    ∃ (y : confSet 3) (Γ : Path x y), ∀ t, IsRoots (Γ t) (γ t) := by
  have cov := isCoveringMapOn_root.isCoveringMap_restrictPreimage
  choose G hG hG0 using fun i : Fin 3 =>
    cov.exists_path_lifts γ.toContinuousMap (pt hx i) (by rw [Path.coe_toContinuousMap, γ.source]; rfl)
  have hz : ∀ i t, (G i t).1.1.2 = (γ t).1 := fun i t => congrArg Subtype.val (congrFun (hG i) t)
  have hinj : ∀ t, Function.Injective fun i => (G i t).1.1.1 := fun t i j e => by
    have h1 : G i t = G j t :=
      Subtype.ext (Subtype.ext (Prod.ext e ((hz i t).trans (hz j t).symm)))
    have h2 := cov.eq_of_comp_eq (G i).continuous (G j).continuous ((hG i).trans (hG j).symm) t h1
    have h3 := congrFun h2 0
    rw [hG0, hG0] at h3
    exact x.2 (congrArg (fun e => e.1.1.1) h3)
  let Γ : Path x ⟨_, hinj 1⟩ :=
    { toFun := fun t => ⟨fun i => (G i t).1.1.1, hinj t⟩
      continuous_toFun := by
        refine Continuous.subtype_mk (continuous_pi fun i => ?_) _
        exact continuous_fst.comp (continuous_subtype_val.comp
          (continuous_subtype_val.comp (G i).continuous))
      source' := Subtype.ext (funext fun i => by
        change (G i 0).1.1.1 = _
        rw [hG0]; rfl)
      target' := rfl }
  refine ⟨_, Γ, fun t => eq_prod_of_roots (Γ t).2 fun i => ?_⟩
  have := (G i t).1.2
  rw [hz i t] at this
  exact this

end QOU.Mass.RootHalfTurn
