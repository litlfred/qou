import QOU.Core.GluingEdgeProduct
import QOU.Core.GluingOfCycle
import QOU.Transcendental.HyperbolicVolume.Cusped.CuspFree
import QOU.Transcendental.HyperbolicVolume.Cusped.CuspStabilizer
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.DevelopedGluing
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.IdealPointOf

/-!
# Every cycle of ideal tetrahedra at the cusps is a gluing of ideal simplices

Archimedean step: T3 CuspSystem.exists_developed
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finsupp QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.GluingFlags QOU.Core.MobiusDivisionRing Equiv
open QOU.Core.QuaternionPoincare QOU.Core.SlTwoEntries QOU.Core.VectorAction QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume MathlibExt.OrbitChains

/-- **Every cycle of ideal tetrahedra at the cusps is a gluing of ideal simplices** by elements of the group. The vertices of every tetrahedron are four
different cusps, and the boundary vanishes modulo translates and signed permutations. -/
theorem CuspSystem.exists_developed {S : Type} {Γ : Subgroup SL2C} [Countable Γ] [MulAction Γ S] [MulAction Γ H3] {ψ : Γ →* SL2}
    (hψ : ∀ γ, toSL2C (ψ γ) = γ) {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem ψ pt κ) (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1)
    {n : ℕ} {c : Fin n → Fin 4 → S} (hc : ∀ i, Function.Injective (c i)) (hz : d ℤ S 3 (∑ i, single (c i) 1) ∈ rel ℤ Γ S 3) :
    ∃ (G : Gluing n) (T : DevelopedGluing G Γ), G.WellFormed ∧ ∀ i a, idealOf (T.U i a) = pt (c i a) := by
  obtain ⟨hinj, hperm⟩ := h.free_of_perm
  obtain ⟨-, hpt, hfree2⟩ := h.toHoro
  obtain ⟨G, γ, hG, hγ⟩ := exists_gluing_of_cycle hc (hperm hfree) hz
  -- vectors for the ideal points
  have hV : ∀ b : Option ℂ, ∃ u : Fin 2 → ℂ, u ≠ 0 ∧ idealOf u = b := fun b => by
    cases b with
    | none => exact ⟨![1, 0], fun e => one_ne_zero (congrFun e 0), if_pos rfl⟩
    | some z => exact ⟨![z, 1], fun e => one_ne_zero (congrFun e 1), (if_neg one_ne_zero).trans (congrArg some (div_one z))⟩
  choose V hV0 hV1 using hV
  let U : Fin n → Fin 4 → Fin 2 → ℂ := fun i a => V (pt (c i a))
  have hU : ∀ i a b, a ≠ b → br (U i a) (U i b) ≠ 0 := fun i a b hab e => by
    have h1 := idealOf_eq_of_br (hV0 _) (hV0 _) e
    rw [hV1, hV1] at h1
    exact hab (hc i (hinj h1))
  have hact0 : ∀ (δ : Γ) {u : Fin 2 → ℂ}, u ≠ 0 → act (δ : SL2C) u ≠ 0 := fun δ u hu h1 => hu (by
    rw [← act_one u, ← Subgroup.coe_one Γ, ← inv_mul_cancel δ, Subgroup.coe_mul, act_mul, h1]
    funext i
    simp [act])
  -- the action on the vectors
  have hact : ∀ (δ : Γ) s s', δ • s = s' ↔ ∃ k : ℂ, act (δ : SL2C) (V (pt s)) = k • V (pt s') := fun δ s s' => by
    have h1 : idealOf (act (δ : SL2C) (V (pt s))) = pt (δ • s) := by rw [hpt, ← hψ, ← smulB_idealOf _ (hV0 _), hV1]
    constructor
    · rintro rfl
      obtain ⟨k, -, hk⟩ := idealOf_eq (hact0 δ (hV0 _)) (hV0 _) (h1.trans (hV1 _).symm)
      exact ⟨k, hk⟩
    · rintro ⟨k, hk⟩
      have hk0 : k ≠ 0 := fun e => hact0 δ (hV0 (pt s)) (by rw [hk, e, zero_smul])
      rw [hk, idealOf_smul hk0, hV1] at h1
      exact hinj h1.symm
  have hcross : ∀ i k a, a ≠ k → ∃ e : ℂ, act (γ i k : SL2C) (U i a) = e • U (G.partner i k).1 (G.perm i k a) := fun i k a ha =>
    (hact _ _ _).1 (hγ i k a ha).symm
  refine ⟨G, {
    U := U
    ne := hU
    γ := γ
    cross := hcross
    edge := fun φ hφ => ?_
    stab := fun i a => ?_ }, hG, fun i a => hV1 _⟩
  · rw [edgeSum, cycleSum_eq_sum_range, Complex.exp_sum]
    exact prod_edge_eq_one hG hU hcross (fun δ i a b hab h1 h2 => hfree2 hfree δ _ _ (fun e => hab (hc i e)) ((hact _ _ _).2 h1) ((hact _ _ _).2 h2))
      (Z := fun x => exp (logParam (fun i => crossRatio (U i)) x)) (fun i => (crossRatio_eq hU i).2) φ hφ
  · obtain ⟨δ, h1, h2⟩ := (h.exists_stabilizer (c i a)).2
    exact ⟨δ, h1, (hact _ _ _).1 h2⟩

end QOU.HyperbolicVolume.Neumann
