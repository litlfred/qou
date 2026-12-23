import QOU.Transcendental.MathlibExt.PlusFundamentalGroup.ProjBasePt

/-!
# PlusFundamentalGroup: `edgeOf`

* `edgeOf`: the simplex of the nerve given by an element.
* `nerveArrow_edgeOf`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace TopCat.coneCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

/-! ### The loop of an element of `P` -/

/-- The simplex of the nerve given by an element. -/
noncomputable def edgeOf {G : Type u} [Group G] (g : G) : (nerve (SingleObj G)) _⦋1⦌ :=
  (groupHomology.barEquiv G 1).symm fun _ => g

theorem nerveArrow_edgeOf (g : P) : nerveArrow (edgeOf g) (Fin.zero_le (1 : Fin 2)) = g⁻¹ := by
  have h := congrFun ((groupHomology.barEquiv P 1).apply_symm_apply fun _ => g) 0
  exact (inv_inv _).symm.trans (congrArg (·⁻¹) h)

end TopCat.coneCover
