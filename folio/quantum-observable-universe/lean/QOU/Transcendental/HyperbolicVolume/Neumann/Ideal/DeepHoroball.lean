import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.IdealCoord
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.CoshDist

/-!
# A small horoball at a cusp misses the translates of a compact set

Archimedean step: T1 exists_deep_horoball
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.Core.QuaternionPoincare QOU.Core.SlTwoEntries QOU.HyperbolicVolume QOU.FluidDynamics

attribute [local instance] mobiusAction

set_option quotPrecheck false in
local notation "o" => (⟨0, 1, one_pos⟩ : H3)

/-- **A deep horoball** at a cusp misses all translates of a compact set, because a parabolic element moves its points only a little. -/
theorem exists_deep_horoball {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume) {K : Set (Fin 3 → ℝ)}
    (hK : IsCompact K) (hKU : K ⊆ upperHalfSpace) {H : SL2} (hc : ∃ b : ℂ, b ≠ 0 ∧ ∃ γ ∈ Γ, SameFrame γ ((toSL2C H)⁻¹ * slMk 1 b 0 1 (by simp) * toSL2C H)) :
    ∃ T : ℝ, 0 < T ∧ ∀ p ∈ upperHalfSpace, T < (toSL2C H • p) 2 → ∀ γ : Γ, γ • p ∉ K := by
  obtain ⟨b, hb, γ₁, hγ₁, hs⟩ := hc
  have hsu : ∀ g : SL2C, ∀ p ∈ upperHalfSpace, g • p ∈ upperHalfSpace := fun g p hp => (mobiusSMul_mem_iff g p).2 hp
  -- the powers of the parabolic element in the coordinates of the cusp
  have hpow : ∀ n : ℕ, ∀ p ∈ upperHalfSpace, (⟨(toSL2C H • γ₁ ^ n • p) 0, (toSL2C H • γ₁ ^ n • p) 1⟩ : ℂ) = ⟨(toSL2C H • p) 0, (toSL2C H • p) 1⟩ + n * b ∧
      (toSL2C H • γ₁ ^ n • p) 2 = (toSL2C H • p) 2 := fun n p hp => by
    induction n with
    | zero => rw [pow_zero, one_smul, Nat.cast_zero, zero_mul, add_zero]; exact ⟨rfl, rfl⟩
    | succ n ih =>
      have e1 : ∀ q : Fin 3 → ℝ, q ∈ upperHalfSpace → toSL2C H • γ₁ • q = slMk 1 b 0 1 (by simp) • (toSL2C H • q) := fun q hq => by
        rcases hs with e | e
        · rw [e, ← mul_smul, ← mul_smul]; congr 1; group
        · rw [e, neg_smul_eq, ← mul_smul, ← mul_smul]; congr 1; group
      obtain ⟨a0, a1, a2, a3⟩ := slMk_entries (1 : ℂ) b 0 1 (by simp)
      obtain ⟨u1, u2⟩ := smul_of_upper a2 (hsu (toSL2C H) _ (hsu (γ₁ ^ n) p hp))
      rw [pow_succ', mul_smul, e1 _ (hsu _ _ hp), u1, u2, a0, a1, ih.1, ih.2, map_one]
      refine ⟨?_, one_mul _⟩
      push_cast; ring
  -- a compact set that contains the points at distance at most `2` from `K`
  have hA : IsCompact (coordPt ⁻¹' K) := by
    have : Topology.IsInducing coordPt := Topology.IsInducing.subtypeVal.comp vecHomeo.isInducing
    exact (this.isCompact_preimage_iff fun p hp => (exists_coordPt (hKU hp)).imp fun _ => id).2 hK
  obtain ⟨R, hR⟩ := hA.isBounded.subset_closedBall o
  have hfin := finite_smul_mem h ((isCompact_closedBall o (R + 2)).image continuous_coordPt) (by rintro _ ⟨y, -, rfl⟩; exact coordPt_mem y)
  set M := hfin.toFinset.card with hM
  refine ⟨M * ‖b‖ + 1, by positivity, fun p hp ht γ hγ => ?_⟩
  obtain ⟨y, rfl⟩ := exists_coordPt hp
  have hγu : ∀ n : ℕ, ∃ z, coordPt z = γ₁ ^ n • coordPt y := fun n => exists_coordPt (hsu _ _ hp)
  have hy : 0 < (toSL2C H • coordPt y) 2 := hsu _ _ hp
  have hdist : ∀ n ≤ M, ∀ z, coordPt z = γ₁ ^ n • coordPt y → dist z y ≤ 2 := fun n hn z hz => by
    obtain ⟨v1, v2⟩ := hpow n _ hp
    rw [← hz] at v1 v2
    have hact : ∀ y, toSL2C H • coordPt y = coordPt (smulH H y) := fun y => (mobiusSMul_of_mem (coordPt_mem y)).trans (poincareExt_smulH H y)
    rw [hact, hact] at v1 v2
    rw [hact] at ht hy
    rw [← dist_smulH H z y]
    have v3 : (smulH H z).z = (smulH H y).z + n * b := v1
    have v4 : (smulH H z).t = (smulH H y).t := v2
    have ht' : M * ‖b‖ + 1 < (smulH H y).t := ht
    by_contra hlt
    push_neg at hlt
    have w1 := Real.cosh_lt_cosh.2 (show |(2 : ℝ)| < |dist (smulH H z) (smulH H y)| by rwa [abs_of_pos two_pos, abs_of_nonneg dist_nonneg])
    have w2 : (3 : ℝ) / 2 ≤ Real.cosh 2 := by
      rw [Real.cosh_eq]; linarith [Real.add_one_le_exp (2 : ℝ), Real.exp_pos (-2 : ℝ)]
    have w3 : ‖(n * b : ℂ)‖ ≤ (smulH H y).t := by
      rw [norm_mul, Complex.norm_natCast]
      have : (n : ℝ) * ‖b‖ ≤ M * ‖b‖ := mul_le_mul_of_nonneg_right (by exact_mod_cast hn) (norm_nonneg b)
      linarith
    rw [H3.cosh_dist, v3, v4, add_sub_cancel_left, sub_self] at w1
    have w4 := (smulH H y).pos
    have w5 : (‖(n * b : ℂ)‖ ^ 2 + 0 ^ 2) / (2 * (smulH H y).t * (smulH H y).t) ≤ 1 / 2 := by
      rw [div_le_iff₀ (by positivity)]
      nlinarith [pow_le_pow_left₀ (norm_nonneg _) w3 2]
    linarith
  -- too many elements that move `K` close to itself
  let δ : ℕ → Γ := fun n => γ * ⟨γ₁, hγ₁⟩ ^ n * γ⁻¹
  have hδ : ∀ n, δ n • γ • coordPt y = γ • γ₁ ^ n • coordPt y := fun n => by
    rw [← mul_smul, show δ n * γ = γ * ⟨γ₁, hγ₁⟩ ^ n by simp [δ], mul_smul]; rfl
  have hinj : Function.Injective δ := fun n m e => by
    have e1 : γ₁ ^ n • coordPt y = γ₁ ^ m • coordPt y := smul_left_cancel γ (by rw [← hδ, ← hδ, e])
    have e2 := (hpow n _ hp).1
    rw [e1, (hpow m _ hp).1] at e2
    exact_mod_cast (mul_right_cancel₀ hb (add_left_cancel e2)).symm
  obtain ⟨γ', hγ'⟩ := exists_toSL2C (γ : SL2C)
  have hactγ : ∀ z, γ • coordPt z = coordPt (smulH γ' z) := fun z => by
    have : toSL2C γ' • coordPt z = coordPt (smulH γ' z) := (mobiusSMul_of_mem (coordPt_mem z)).trans (poincareExt_smulH γ' z)
    rwa [hγ'] at this
  have hsub : (Finset.range (M + 1)).map ⟨δ, hinj⟩ ⊆ hfin.toFinset := fun g hg => by
    obtain ⟨n, hn, rfl⟩ := Finset.mem_map.1 hg
    rw [Set.Finite.mem_toFinset]
    show ∃ p ∈ _, δ n • p ∈ _
    obtain ⟨z, hz⟩ := hγu n
    have hyR : dist (smulH γ' y) o ≤ R := hR (show coordPt _ ∈ K by rw [← hactγ]; exact hγ)
    have hzR := hdist n (Nat.lt_succ_iff.1 (Finset.mem_range.1 hn)) z hz
    refine ⟨γ • coordPt y, ⟨smulH γ' y, mem_closedBall.2 (by linarith), (hactγ y).symm⟩, smulH γ' z, mem_closedBall.2 ?_, ?_⟩
    · have := dist_triangle (smulH γ' z) (smulH γ' y) o
      rw [dist_smulH] at this
      linarith
    · rw [hδ, ← hz, hactγ]
  have hcard := Finset.card_le_card hsub
  rw [Finset.card_map, Finset.card_range] at hcard
  exact absurd hcard (by omega)

end QOU.HyperbolicVolume.Neumann
