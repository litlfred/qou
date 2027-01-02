import QOU.Transcendental.MassTheory.RootHalfTurn.BraidHom
import QOU.Transcendental.MassTheory.RootHalfTurn.ValLoop
import QOU.Transcendental.MassTheory.RootHalfTurn.Monodromy

/-!
# The braid of a loop around a branch point

Let the loop `ℓ` exchange two of the roots by a half turn, and let `δ` be a path from `z` to the start
of `ℓ`. `braid_loop`: the braid of `δ ℓ δ⁻¹` is a conjugate of the generator `σ₀` in `B₃`.

Archimedean step: T1 braid_loop
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.BraidPullback QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm)
open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse _root_.KZHolonomy _root_.MathlibExt

/-- The transport does not see a change of the names of the end points. -/
lemma transp_cast {A : Type} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
    (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ) {x y x' y' : confSet 3} (γ : Path x y) (h : x' = x)
    (h' : y' = y) : transp ρ κ c (γ.cast h h') = transp ρ κ c γ := by
  subst h; subst h'; rfl

/-- **A loop around a branch point gives a half twist.** -/
theorem braid_loop {z e : Base} {x : confSet 3} {α : Path (bp 1) x}
    {β : FundamentalGroup Base z →* BraidGroup 2} (hβ : IsBraidOfRoots α β) {p : Near}
    (r : Path p (shift p)) (ℓ : Path e e) (hr : ∀ t, IsRoots (cfgC (r t)) (ℓ t)) (δ : Path z e)
    (τ : Equiv.Perm (Fin 3)) (Γ : Path x (permC τ (cfgC p))) (hΓ : ∀ t, IsRoots (Γ t) (δ t)) :
    (∃ b : BraidGroup 2,
      β (FundamentalGroup.fromPath ⟦(δ.trans ℓ).trans δ.symm⟧) = b * σ 0 * b⁻¹) ∧
      braidPerm 2 (β (FundamentalGroup.fromPath ⟦(δ.trans ℓ).trans δ.symm⟧)) =
        Equiv.swap (τ⁻¹ 0) (τ⁻¹ 1) := by
  obtain ⟨A, _, _, _, ρ, κ, hinj⟩ := exists_faithful
  obtain ⟨L, hL, hu⟩ := val_loop ρ κ 0 r ℓ hr δ τ Γ hΓ
  have h1 := (hβ _ _ L hL).2 A ρ κ 0
  have e0 : cfgC base = bp 1 := Subtype.ext (by
    have := turn_base 0
    rw [(turn base).source] at this
    rw [this, bp_val]; simp [genPath_zero])
  let S₀ : Path (bp 1) (cfgC p) := ((seg p).map continuous_cfgC).cast e0.symm rfl
  have hm := monodromy_conj ρ κ 0 r
  rw [← transp_cast ρ κ 0 ((seg p).map continuous_cfgC) e0.symm rfl] at hm
  change _ = transp ρ κ 0 S₀ * _ * (transp ρ κ 0 S₀)⁻¹ at hm
  have e1 : permC τ (bp 1) = bp τ := Subtype.ext (by rw [bp_val]; simp [bp, permC, basePt₁, basePt_comp])
  let S : Path (bp τ) (permC τ (cfgC p)) := (S₀.map (permC τ).continuous).cast e1.symm rfl
  have hS : transp ρ κ 0 S = (permU ρ τ)⁻¹ * transp ρ κ 0 S₀ * permU ρ τ := by
    rw [← transp_perm]; exact transp_cast ρ κ 0 _ _ _
  have hS' : transp ρ κ 0 S.symm = (transp ρ κ 0 S)⁻¹ := by
    unfold transp; rw [LocalCocycle.transport_symm, MulOpposite.unop_inv]
  obtain ⟨π₀, π', b, h2, h3, -, h⟩ := mem_braidArrows τ ⟦(α.trans Γ).trans S.symm⟧
  obtain rfl : 1 = π₀ := bp_injective h2
  obtain rfl : τ = π' := bp_injective h3
  have hb := h A ρ κ 0
  have h6 : permU ρ (1 : Equiv.Perm (Fin 3)) = 1 := map_one _
  rw [transpQ_mk, transp_trans, transp_trans, hS', hS, h6] at hb
  refine ⟨⟨b⁻¹, hinj ?_⟩, by
    rw [(hβ _ _ L hL).1, Equiv.mul_swap_eq_swap_mul, mul_assoc, inv_mul_cancel, mul_one]⟩
  rw [map_mul, map_mul, inv_inv, map_inv, ← hb]
  rw [hu, permU_mul, permU_mul, permU_inv] at h1
  have h7 : transp ρ κ 0 (r.map continuous_cfgC) =
      (permU ρ (Equiv.swap 0 1))⁻¹ * (transp ρ κ 0 S₀ * kzBraidRep ρ κ 0 (σ (0 : Fin 2)) *
        (transp ρ κ 0 S₀)⁻¹) := by rw [← hm]; group
  rw [h7] at h1
  have h8 := eq_mul_inv_iff_mul_eq.mp h1
  rw [eq_inv_mul_iff_mul_eq.mpr h8.symm]
  group

end QOU.Mass.RootHalfTurn
