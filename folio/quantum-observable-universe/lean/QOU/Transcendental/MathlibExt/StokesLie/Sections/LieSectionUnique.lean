import QOU.Transcendental.MathlibExt.StokesLie.Sections.ExistsLieSection

/-!
# Sections of the Lie algebra sheaf and of the bundle: `lieSection_unique`

A step of `Sections`.

Archimedean step: T2 lieSection_unique
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {ι : Type*} [LinearOrder ι] {V : ι → Type*} [∀ i, NormedAddCommGroup (V i)]
  [∀ i, NormedSpace ℂ (V i)]

namespace Graded

variable (M : Graded ℂ ι V)

/-- The section of the Lie algebra sheaf attached to a section of the bundle is unique. -/
theorem lieSection_unique {q : ℂˣ} (hq : 1 < ‖(q : ℂ)‖) {S : ι → ι → Prop}
    {D : Set (ℂˣ ⧸ Subgroup.zpowers q)} {f g : ℂˣ → ∀ i j : ι, V j →L[ℂ] V i}
    (hf : M.LieSection q S (QuotientGroup.mk ⁻¹' D) f)
    (hg : M.LieSection q S (QuotientGroup.mk ⁻¹' D) g)
    (h : ∀ z : ℂˣ, (z : ℂˣ ⧸ Subgroup.zpowers q) ∈ D →
      M.cls q S z (M.res S (f z)) = M.cls q S z (M.res S (g z))) :
    Set.EqOn f g (QuotientGroup.mk ⁻¹' D) := by
  intro z hz
  funext i j
  by_cases hij : S i j
  · exact congrFun (M.cls_injective (zpow_eq_one hq) S z (h z hz)) ⟨(i, j), hij⟩
  · rw [hf.support z hz i j hij, hg.support z hz i j hij]

end Graded

end MathlibExt.StokesLie
