import QOU.Transcendental.MassTheory.RootHalfTurn.Equivariance
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge
import QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration.ArtinGeneration
import QOU.MassTheory.BraidPullbackHecke
import Mathlib.GroupTheory.Perm.Sign

/-!
# The monodromy of every motion of three points is that of a braid

Let `γ` be a path of configurations of three points from `x` to `x ∘ π`, so that it returns to the
same set of points. `exists_braid` gives a braid `b ∈ B₃` with permutation `π` such that for every
representation `ρ` of `S₃` and every coupling `κ` the monodromy `ρ(π) T(γ)` of the
Knizhnik-Zamolodchikov connection is `g θ(b) g⁻¹`, where `θ = kzBraidRep ρ κ c` and `g` is the
transport from the base configuration to `x`. The braid depends on the motion `γ` only, and not on
`ρ`, `κ`, `c`.

The proof uses that the half turns generate all motions (`artin_generation`).

Archimedean step: T1 exists_braid
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set CategoryTheory _root_.KZHolonomy _root_.MathlibExt QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm braidPerm_σ)

/-- The base configuration in the order `π`. -/
def bp (π : Equiv.Perm (Fin 3)) : confSet 3 := permC π (basePt₁ 2)

lemma bp_val (π : Equiv.Perm (Fin 3)) : (bp π : Fin 3 → ℂ) = basePt π := by
  funext i; simp [bp, permC, basePt₁, basePt]

lemma bp_injective : Function.Injective bp := fun π τ h =>
  basePt_injective (by rw [← bp_val, ← bp_val, h])

/-- The arrows between base configurations that act as braids. -/
def braidArrows : Subgroupoid (FundamentalGroupoid (confSet 3)) where
  arrows x y := {p | ∃ (π π' : Equiv.Perm (Fin 3)) (b : BraidGroup 2), x.as = bp π ∧ y.as = bp π' ∧
    braidPerm 2 b = π' * π⁻¹ ∧
    ∀ (A : Type) [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
      (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ),
      permU ρ π' * transpQ ρ κ c p * (permU ρ π)⁻¹ = kzBraidRep ρ κ c b}
  inv := by
    rintro x y p ⟨π, π', b, hx, hy, hb, h⟩
    refine ⟨π', π, b⁻¹, hy, hx, by rw [map_inv, hb]; group, fun A _ _ _ ρ κ c => ?_⟩
    rw [transpQ_inv, map_inv, ← h A ρ κ c]
    group
  mul := by
    rintro x y z p ⟨π, π', b, hx, hy, hb, h⟩ q ⟨τ, τ', b', hx', hy', hb', h'⟩
    obtain rfl : π' = τ := bp_injective (hy.symm.trans hx')
    refine ⟨π, τ', b' * b, hx, hy', by rw [map_mul, hb, hb']; group, fun A _ _ _ ρ κ c => ?_⟩
    rw [transpQ_comp, map_mul, ← h A ρ κ c, ← h' A ρ κ c]
    group

/-- The half turns are braid generators. -/
lemma halfTurn_mem (x y : FundamentalGroupoid (confSet 3)) :
    halfTurnArrows 2 x y ⊆ braidArrows.arrows x y := by
  rintro _ ⟨j, π, γ, hγ, rfl⟩
  have hx : x.as = bp π := Subtype.ext (by
    rw [bp_val, ← γ.source, hγ 0]; simp [genPath_zero, basePt_comp])
  have hy : y.as = bp (Equiv.swap j.castSucc j.succ * π) := Subtype.ext (by
    rw [bp_val, ← γ.target, hγ 1]; simp [genPath_one, basePt_comp])
  refine ⟨π, _, σ j, hx, hy, by rw [braidPerm_σ, mul_inv_cancel_right],
    fun A _ _ _ ρ κ c => Units.ext ?_⟩
  have e := transport_flatCocycle_eq (isOpen_confSet 3) (kzForm_isFlatOn ρ κ c)
    (fun t _ => (hasDerivAt_genPath_comp j π t).hasDerivWithinAt)
    (continuous_genPath'_comp j π).continuousOn ((genFund_spec ρ κ c j).comp_perm π) γ hγ
  have e' : (transpQ ρ κ c ⟦γ⟧ : A) = ρ π⁻¹ * genFund ρ κ c j 1 * ρ π := e
  have h1 : ρ π * ρ π⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
  rw [Units.val_mul, Units.val_mul, e', ← permU_inv, permU_val, permU_val, map_mul, kzBraidRep_σ]
  simp only [mul_assoc]
  rw [h1, mul_one, ← mul_assoc (ρ π), h1, one_mul]
  rfl

/-- Every order of the base configuration is reached from any other by half turns. -/
lemma exists_arrow (τ π : Equiv.Perm (Fin 3)) :
    ∃ p : FundamentalGroupoid.mk (bp π) ⟶ FundamentalGroupoid.mk (bp (τ * π)),
      p ∈ (Subgroupoid.generated (halfTurnArrows 2)).arrows _ _ := by
  have hτ : τ ∈ Submonoid.closure (Set.range fun i : Fin 2 => Equiv.swap i.castSucc i.succ) := by
    rw [Equiv.Perm.mclosure_swap_castSucc_succ]; trivial
  induction hτ using Submonoid.closure_induction generalizing π with
  | mem τ h =>
    obtain ⟨j, rfl⟩ := h
    let γ : Path (bp π) (bp (Equiv.swap j.castSucc j.succ * π)) :=
      { toFun := fun t => permC π ⟨genPath j t, kzRegion_subset_injective _ (genPath_mem j t.2)⟩
        continuous_toFun := by
          refine (permC π).continuous.comp (Continuous.subtype_mk ?_ _)
          exact (continuous_iff_continuousAt.mpr fun t => (hasDerivAt_genPath j t).continuousAt).comp
            continuous_subtype_val
        source' := Subtype.ext (by rw [bp_val]; simp [permC, genPath_zero, basePt_comp])
        target' := Subtype.ext (by rw [bp_val]; simp [permC, genPath_one, basePt_comp]) }
    exact ⟨⟦γ⟧, Subgroupoid.subset_generated _ _ _ ⟨j, π, γ, fun t => rfl, rfl⟩⟩
  | one =>
    obtain ⟨p, hp⟩ : ∃ p : FundamentalGroupoid.mk (bp π) ⟶ FundamentalGroupoid.mk (bp π),
        p ∈ (Subgroupoid.generated (halfTurnArrows 2)).arrows _ _ := by
      let γ : Path (bp π) (bp (Equiv.swap (0 : Fin 2).castSucc (0 : Fin 2).succ * π)) :=
        { toFun := fun t => permC π ⟨genPath 0 t, kzRegion_subset_injective _ (genPath_mem 0 t.2)⟩
          continuous_toFun := by
            refine (permC π).continuous.comp (Continuous.subtype_mk ?_ _)
            exact (continuous_iff_continuousAt.mpr fun t =>
              (hasDerivAt_genPath 0 t).continuousAt).comp continuous_subtype_val
          source' := Subtype.ext (by rw [bp_val]; simp [permC, genPath_zero, basePt_comp])
          target' := Subtype.ext (by rw [bp_val]; simp [permC, genPath_one, basePt_comp]) }
      have h : (⟦γ⟧ : FundamentalGroupoid.mk (bp π) ⟶ FundamentalGroupoid.mk _) ∈
          (Subgroupoid.generated (halfTurnArrows 2)).arrows _ _ :=
        Subgroupoid.subset_generated _ _ _ ⟨0, π, γ, fun t => rfl, rfl⟩
      exact ⟨_, Subgroupoid.mul _ h (Subgroupoid.inv _ h)⟩
    rw [one_mul]
    exact ⟨p, hp⟩
  | mul τ τ' _ _ h h' =>
    obtain ⟨p, hp⟩ := h' π
    obtain ⟨q, hq⟩ := h (τ' * π)
    rw [mul_assoc]
    exact ⟨p ≫ q, Subgroupoid.mul _ hp hq⟩

/-- Every arrow from the base configuration to one of its orders acts as a braid. -/
lemma mem_braidArrows (π : Equiv.Perm (Fin 3))
    (p : FundamentalGroupoid.mk (bp 1) ⟶ FundamentalGroupoid.mk (bp π)) :
    p ∈ braidArrows.arrows _ _ := by
  have hle : ∀ {x y} (q : x ⟶ y), q ∈ (Subgroupoid.generated (halfTurnArrows 2)).arrows _ _ →
      q ∈ braidArrows.arrows _ _ := fun q hq =>
    Subgroupoid.mem_sInf_arrows.mp hq braidArrows halfTurn_mem
  have ha := exists_arrow π 1
  rw [mul_one] at ha
  obtain ⟨h, hh⟩ := ha
  have hl : p ≫ Groupoid.inv h ∈ braidArrows.arrows _ _ := by
    have e : bp 1 = basePt₁ 2 := Subtype.ext (by rw [bp_val]; rfl)
    refine hle _ ?_
    have := artin_generation (m := 2) two_pos
    rw [← e] at this
    exact this _
  have := Subgroupoid.mul _ hl (hle _ hh)
  rwa [Category.assoc, Groupoid.inv_comp, Category.comp_id] at this

/-- **The monodromy of every motion is that of a braid.** -/
theorem exists_braid {x : confSet 3} (π : Equiv.Perm (Fin 3)) (α : Path (bp 1) x)
    (γ : Path x (permC π x)) :
    ∃ b : BraidGroup 2, braidPerm 2 b = π ∧
      ∀ (A : Type) [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
        (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ),
        permU ρ π * transp ρ κ c γ =
          transp ρ κ c α * kzBraidRep ρ κ c b * (transp ρ κ c α)⁻¹ := by
  have e : permC π (bp 1) = bp π := Subtype.ext (by rw [bp_val]; simp [bp, permC, basePt₁, basePt_comp])
  let δ : Path (bp π) (permC π x) := (α.map (permC π).continuous).cast e.symm rfl
  obtain ⟨π₀, π', b, h1, h2, hb, h⟩ := mem_braidArrows π ⟦(α.trans γ).trans δ.symm⟧
  obtain rfl : 1 = π₀ := bp_injective h1
  obtain rfl : π = π' := bp_injective h2
  refine ⟨b, by rw [hb, inv_one, mul_one], fun A _ _ _ ρ κ c => ?_⟩
  have h3 := h A ρ κ c
  have h4 : transp ρ κ c δ = (permU ρ π)⁻¹ * transp ρ κ c α * permU ρ π := by
    rw [← transp_perm]
    rfl
  have h5 : transp ρ κ c δ.symm = (transp ρ κ c δ)⁻¹ := by
    unfold transp; rw [LocalCocycle.transport_symm, MulOpposite.unop_inv]
  have h6 : permU ρ (1 : Equiv.Perm (Fin 3)) = 1 := map_one _
  rw [transpQ_mk, transp_trans, transp_trans, h5, h4, h6] at h3
  rw [← h3]
  group

end QOU.Mass.RootHalfTurn
