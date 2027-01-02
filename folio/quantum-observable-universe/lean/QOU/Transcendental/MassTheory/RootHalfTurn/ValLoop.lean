import QOU.Transcendental.MassTheory.RootHalfTurn.PermCComp

/-!
# `val_loop`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.HeckeMonodromy`,
where the overview is.

Archimedean step: T1 val_loop
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.BraidPullback QOU.SchurWeyl QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm)
open Complex _root_.KZHolonomy.LocalMonodromy
open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse _root_.KZHolonomy _root_.MathlibExt

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- **The motion of the roots along a loop around a branch point.** Let `Γ` move the roots along `δ` from `x` to
`y = (cfg p) ∘ τ`, and let the loop `ℓ` move `cfg p` along `cfg ∘ r`. -/
lemma val_loop {z e : Base} {x : confSet 3} {p : Near} (r : Path p (shift p)) (ℓ : Path e e)
    (hr : ∀ t, IsRoots (cfgC (r t)) (ℓ t)) (δ : Path z e) (τ : Equiv.Perm (Fin 3))
    (Γ : Path x (permC τ (cfgC p))) (hΓ : ∀ t, IsRoots (Γ t) (δ t)) :
    ∃ L : Path x (permC (τ⁻¹ * Equiv.swap 0 1 * τ) x),
      (∀ t, IsRoots (L t) (((δ.trans ℓ).trans δ.symm) t)) ∧
      transp ρ κ c L = (permU ρ (τ⁻¹ * Equiv.swap 0 1 * τ))⁻¹ *
        (transp ρ κ c Γ)⁻¹ * permU ρ (τ⁻¹ * Equiv.swap 0 1 * τ) * ((permU ρ τ)⁻¹ *
          transp ρ κ c (r.map continuous_cfgC) * permU ρ τ) * transp ρ κ c Γ := by
  set π := τ⁻¹ * Equiv.swap 0 1 * τ with hπ
  have he : permC τ (cfgC (shift p)) = permC π (permC τ (cfgC p)) := by
    rw [cfgC_shift, permC_comp, permC_comp, hπ]; congr 2; group
  let L : Path (permC τ (cfgC p)) (permC π (permC τ (cfgC p))) :=
    ((r.map continuous_cfgC).map (permC τ).continuous).cast rfl he.symm
  let Γ' : Path (permC π x) (permC π (permC τ (cfgC p))) := Γ.map (permC π).continuous
  refine ⟨(Γ.trans L).trans Γ'.symm, fun t => ?_, ?_⟩
  · rw [Path.trans_apply, Path.trans_apply]
    split_ifs
    · rw [Path.trans_apply, Path.trans_apply]
      split_ifs
      · exact hΓ _
      · exact isRoots_perm (hr _) τ
    · exact isRoots_perm (hΓ _) π
  · have e1 : transp ρ κ c L = _ := transp_perm ρ κ c τ (r.map continuous_cfgC)
    have e2 : transp ρ κ c Γ' = _ := transp_perm ρ κ c π Γ
    have e3 : transp ρ κ c Γ'.symm = (transp ρ κ c Γ')⁻¹ := by
      unfold transp; rw [LocalCocycle.transport_symm, MulOpposite.unop_inv]
    rw [transp_trans, transp_trans, e3, e1, e2]
    group

end QOU.Mass.RootHalfTurn
