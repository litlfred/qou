import MathlibExt.CuspChains.Orbits
import QOU.Transcendental.HyperbolicVolume.Neumann.IdealOrbit.EqOneOfFixes
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.IdealPointOf
import QOU.Transcendental.HyperbolicVolume.ThickThin.EqOneOfPow

/-!
# Ideal points with nontrivial stabilizers

Archimedean step: T3 exists_idealOrbit
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set MathlibExt.CuspChains
open QOU.Core.SlTwoEntries QOU.Core.VectorAction
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

/-- **Ideal points that `Γ` permutes**, each with a nontrivial stabilizer, such that only `1` fixes two of them or permutes three of them. -/
structure IdealOrbits {Γ S : Type} [Group Γ] [MulAction Γ S] (ψ : Γ → SL2) (pt : S → Option ℂ) : Prop where
  inj : Function.Injective pt
  smul : ∀ γ c, pt (γ • c) = smulB (ψ γ) (pt c)
  free : Free2 Γ S
  perm : ∀ (γ : Γ) (s : Fin 3 → S) (π : Equiv.Perm (Fin 3)), Function.Injective s → γ • s = s ∘ π → γ = 1
  stab : ∀ c : S, ∃ γ : Γ, γ ≠ 1 ∧ γ • c = c

/-- **The orbit of a fixed point.** Let `Γ` be a nontrivial group that acts freely with a fundamental domain. The orbit of an ideal point that is fixed by an
element `γ ≠ 1` has these properties. -/
theorem exists_idealOrbit {Γ : Subgroup SL2C} [Countable Γ] [Nontrivial Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {ψ : Γ →* SL2} (hψ : ∀ γ, toSL2C (ψ γ) = γ) :
    ∃ (S : Type) (_ : MulAction Γ S) (_ : Nonempty S) (pt : S → Option ℂ), IdealOrbits ψ pt := by
  -- an eigenvector of an element that is not trivial
  obtain ⟨γ₀, hγ₀⟩ := exists_ne (1 : Γ)
  obtain ⟨u₀, k₀, hu₀, hk₀⟩ : ∃ (u : Fin 2 → ℂ) (k : ℂ), u ≠ 0 ∧ act (γ₀ : SL2C) u = k • u := by
    have d := sl_det (γ₀ : SL2C)
    by_cases h1 : (γ₀ : SL2C) 1 0 = 0
    · refine ⟨![1, 0], (γ₀ : SL2C) 0 0, fun e => one_ne_zero (congrFun e 0), funext fun i => ?_⟩
      fin_cases i <;> simp [act, h1]
    · obtain ⟨k, hk⟩ := IsAlgClosed.exists_eval₂_eq_zero (RingHom.id ℂ)
        (Polynomial.X ^ 2 - Polynomial.C ((γ₀ : SL2C) 0 0 + (γ₀ : SL2C) 1 1) * Polynomial.X + Polynomial.C 1) (by
          rw [show (Polynomial.X ^ 2 - Polynomial.C ((γ₀ : SL2C) 0 0 + (γ₀ : SL2C) 1 1) * Polynomial.X + Polynomial.C 1 : Polynomial ℂ) =
            Polynomial.C 1 * Polynomial.X ^ 2 + Polynomial.C (-((γ₀ : SL2C) 0 0 + (γ₀ : SL2C) 1 1)) * Polynomial.X + Polynomial.C 1 by simp; ring,
            Polynomial.degree_quadratic one_ne_zero]
          decide)
      simp at hk
      refine ⟨![k - (γ₀ : SL2C) 1 1, (γ₀ : SL2C) 1 0], k, fun e => h1 (congrFun e 1), funext fun i => ?_⟩
      fin_cases i
      · show (γ₀ : SL2C) 0 0 * (k - (γ₀ : SL2C) 1 1) + (γ₀ : SL2C) 0 1 * (γ₀ : SL2C) 1 0 = k * (k - (γ₀ : SL2C) 1 1)
        linear_combination -hk - d
      · show (γ₀ : SL2C) 1 0 * (k - (γ₀ : SL2C) 1 1) + (γ₀ : SL2C) 1 1 * (γ₀ : SL2C) 1 0 = k * (γ₀ : SL2C) 1 0
        ring
  have hact0 : ∀ (δ : Γ) {u : Fin 2 → ℂ}, u ≠ 0 → act (δ : SL2C) u ≠ 0 := fun δ u hu h1 => hu (by
    rw [← act_one u, ← Subgroup.coe_one Γ, ← inv_mul_cancel δ, Subgroup.coe_mul, act_mul, h1]
    funext i
    simp [act])
  have hψ' : ∀ (δ : Γ) {u : Fin 2 → ℂ}, u ≠ 0 → smulB (ψ δ) (idealOf u) = idealOf (act (δ : SL2C) u) := fun δ u hu => by rw [smulB_idealOf _ hu, hψ]
  -- the orbit
  let S : Type := {c : Option ℂ // ∃ δ : Γ, c = smulB (ψ δ) (idealOf u₀)}
  letI act' : MulAction Γ S :=
    { smul := fun δ c => ⟨smulB (ψ δ) c.1, by
        obtain ⟨c, δ', rfl⟩ := c
        exact ⟨δ * δ', by rw [map_mul, smulB_mul]⟩⟩
      one_smul := fun c => Subtype.ext (by show smulB (ψ 1) c.1 = c.1; rw [map_one, smulB_one])
      mul_smul := fun δ δ' c => Subtype.ext (by show smulB (ψ (δ * δ')) c.1 = smulB (ψ δ) (smulB (ψ δ') c.1); rw [map_mul, smulB_mul]) }
  let c₀ : S := ⟨idealOf u₀, 1, by rw [map_one, smulB_one]⟩
  have hS : ∀ c : S, ∃ δ : Γ, c = δ • c₀ := fun ⟨c, δ, hc⟩ => ⟨δ, Subtype.ext hc⟩
  have hfix : ∀ (γ δ : Γ), γ • δ • c₀ = δ • c₀ → ∃ k : ℂ, act (γ : SL2C) (act (δ : SL2C) u₀) = k • act (δ : SL2C) u₀ := fun γ δ e => by
    have e1 : smulB (ψ γ) (smulB (ψ δ) (idealOf u₀)) = smulB (ψ δ) (idealOf u₀) := congrArg Subtype.val e
    rw [hψ' _ hu₀, hψ' _ (hact0 _ hu₀)] at e1
    obtain ⟨k, -, hk⟩ := idealOf_eq (hact0 _ (hact0 _ hu₀)) (hact0 _ hu₀) e1
    exact ⟨k, hk⟩
  have hfree2 : Free2 Γ S := fun γ c c' hne h1 h2 => by
    obtain ⟨δ, rfl⟩ := hS c
    obtain ⟨δ', rfl⟩ := hS c'
    obtain ⟨k, hk⟩ := hfix γ δ h1
    obtain ⟨k', hk'⟩ := hfix γ δ' h2
    refine eq_one_of_fixes_orbit h hfree (u := act (δ : SL2C) u₀) (v := act (δ' : SL2C) u₀) (δ := δ' * δ⁻¹) (fun e => hne ?_) ?_ hk hk'
    · refine Subtype.ext ?_
      show smulB (ψ δ) (idealOf u₀) = smulB (ψ δ') (idealOf u₀)
      rw [hψ' _ hu₀, hψ' _ hu₀]
      exact idealOf_eq_of_br (hact0 _ hu₀) (hact0 _ hu₀) e
    · rw [← act_mul, ← Subgroup.coe_mul, inv_mul_cancel_right]
  refine ⟨S, act', ⟨c₀⟩, Subtype.val, Subtype.val_injective, fun _ _ => rfl, hfree2, fun γ s π hs e => ?_, fun c => ?_⟩
  · -- the sixth power fixes the three points
    have h1 : ∀ n : ℕ, γ ^ n • s = s ∘ (π ^ n : Equiv.Perm (Fin 3)) := fun n => by
      induction n with
      | zero => rw [pow_zero, pow_zero, one_smul]; rfl
      | succ n ih =>
        rw [pow_succ', mul_smul, ih, pow_succ']
        funext i
        exact congrFun e ((π ^ n) i)
    have h2 : π ^ 6 = 1 := by
      have := pow_card_eq_one (x := π)
      rwa [Fintype.card_perm, Fintype.card_fin] at this
    have h3 := h1 6
    rw [h2] at h3
    have h4 : γ ^ 6 = 1 := hfree2 _ (s 0) (s 1) (hs.ne (by decide)) (congrFun h3 0) (congrFun h3 1)
    obtain ⟨y, hy⟩ := exists_smulH_eq_of_pow_eq_one (g := ψ γ) (n := 6) (by decide) fun y => by rw [← map_pow, h4, map_one, smulH_one]
    refine hfree γ _ (coordPt_mem y) ?_
    have h5 : toSL2C (ψ γ) • coordPt y = coordPt (smulH (ψ γ) y) := (mobiusSMul_of_mem (coordPt_mem y)).trans (poincareExt_smulH (ψ γ) y)
    rw [hψ, hy] at h5
    exact h5
  · obtain ⟨δ, rfl⟩ := hS c
    refine ⟨δ * γ₀ * δ⁻¹, fun e => hγ₀ (by rwa [mul_inv_eq_one, mul_eq_left] at e), ?_⟩
    rw [smul_smul, inv_mul_cancel_right, mul_smul]
    congr 1
    refine Subtype.ext ?_
    show smulB (ψ γ₀) (idealOf u₀) = idealOf u₀
    have hk1 : k₀ ≠ 0 := fun e => hact0 γ₀ hu₀ (by rw [hk₀, e, zero_smul])
    rw [hψ' _ hu₀, hk₀, idealOf_smul hk1]

end QOU.HyperbolicVolume.Neumann
