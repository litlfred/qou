/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspLinkRing
import QOU.Core.CuspWalkHolonomy
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedLinkData
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedLinkTurnAny
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PolarOfTurns
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.CuspLinkStarVertex

/-!
# The developed cusp link of a placed ideal gluing is a star at each of its vertices

Let `D` be a placed ideal gluing satisfying the hypotheses of Poincaré's theorem, and develop
the link of the cusp of the corner `c₀` with `g₀` putting that cusp at `∞`. Every vertex
`v = linkVertex j x` of the developed link has a neighbourhood covered by the finitely many
tiles round it, any two of which that meet there are glued there.

The tiles round `v` are those met walking round the edge `{m, x}` (`QOU.Core.CuspLinkRing`).
Each turns the outer vertex `p_s` about `v` to `p_{s+1}` by `ρ_s e^{iθ_s}` with `ρ_s > 0` and
`θ_s` the dihedral angle at the edge (`placed_link_turn_any`, `Turn.shadow_sub`), so the
`p_s` have polar data about `v` (`polar_of_turns`); the angles lie in `(0, π)` and add up
to `2π` by the edge condition, and the walk closes with trivial holonomy. The star then
follows from `cuspLink_star_vertex`.

Archimedean step: T3 placed_link_vertex_star

-- Ref: [thurston1978] Ch. 4 (the link of an ideal vertex is tiled by Euclidean triangles;
-- the edge condition makes the angles round each vertex add up to 2π)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles
open QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop
open QOU.Core.CuspLinkTurn QOU.Core.CuspLinkTriangle QOU.Core.CuspLinkShadow
open QOU.Core.PlaneTriangle QOU.Core.CuspLinkTiles QOU.Core.CuspLinkCycle
open QOU.Core.CuspLinkRing QOU.Core.CuspWalk QOU.Core.CuspWalkHolonomy
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Every vertex of the developed cusp link of a placed ideal gluing is a star.** -/
theorem placed_link_vertex_star {n : ℕ} [NeZero n] (D : PlacedIdealGluing n)
    (hC : D.Conditions) {c₀ : Fin n × Fin 4} (g₀ : SL2C) {μ₀ : ℂ} (hμ₀ : μ₀ ≠ 0)
    (hg₀ : linSL g₀ (D.vtx c₀) = (μ₀, 0)) (j : LinkIdx D.toGluing D.pair c₀) (x : Fin 4)
    (hx : x ≠ j.1.1.2) :
    ∃ St : Finset (LinkIdx D.toGluing D.pair c₀), ∃ r > 0,
      (∀ k ∈ St, linkVertex D.vtx g₀ j x ∈ linkTile D.vtx g₀ k) ∧
      (Metric.ball (linkVertex D.vtx g₀ j x) r ⊆ ⋃ k ∈ St, linkTile D.vtx g₀ k) ∧
      (∀ k ∈ St, ∀ k' ∈ St, ∀ y ∈ Metric.ball (linkVertex D.vtx g₀ j x) r,
        y ∈ linkTile D.vtx g₀ k → y ∈ linkTile D.vtx g₀ k' → linkRel D.vtx g₀ y k k') ∧
      (∀ k ∈ St, ∀ y ∈ Metric.ball (linkVertex D.vtx g₀ j x) r, y ∈ linkTile D.vtx g₀ k →
        ∀ k', linkRel D.vtx g₀ y k k' → k' ∈ St) ∧
      (∀ k ∈ St, linkRel D.vtx g₀ (linkVertex D.vtx g₀ j x) j k) := by
  have hwf := hC.wellFormed
  obtain ⟨⟨ψ, hψ0, hpvψ⟩, hform, hdet⟩ := D.placed_link_data hC
  set W := D.vtx with hWdef
  have hpv : ∀ i k y, y ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (D.pair i k) (W (i, y)) =
      d • W ((D.partner i k).1, D.perm i k y) := fun i k y hy => by
    obtain ⟨d, hd, h1, -⟩ := hpvψ i k y hy; exact ⟨d, hd, h1⟩
  have hpv' : ∀ i k y, y ≠ k → ∃ d : ℂ, linSL (D.pair i k) (W (i, y)) =
      d • W ((D.partner i k).1, D.perm i k y) ∧
        d ^ 2 * ψ ((D.partner i k).1, D.perm i k y) = ψ (i, y) := fun i k y hy => by
    obtain ⟨d, -, h1, h2⟩ := hpvψ i k y hy; exact ⟨d, h1, h2⟩
  have hnd : ∀ i a b (κ : ℂ), W (i, a) = κ • W (i, b) → a = b := by
    intro i a b κ h
    by_contra hab
    apply hdet i a b hab
    rw [h]
    simp only [vdet, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    ring
  -- every developed cusp vertex is at `∞`
  have hinf : ∀ k : LinkIdx D.toGluing D.pair c₀, ∃ μ : ℂ, μ ≠ 0 ∧
      linSL (g₀ * k.1.2) (W k.1.1) = (μ, 0) := by
    intro k
    obtain ⟨κ, hκ, hψκ⟩ := cuspReach_vertex W ψ hψ0 hpv' k.2
    have hκ0 : κ ≠ 0 := by
      rintro rfl
      rw [zero_pow two_ne_zero, zero_mul] at hψκ
      exact hψ0 _ hψκ
    refine ⟨κ * μ₀, mul_ne_zero hκ0 hμ₀, ?_⟩
    rw [linSL_mul, hκ, linSL_smul, hg₀]
    simp
  -- the ring round the edge `{m, x}`
  set m := j.1.1.2 with hm
  obtain ⟨y, z, hzm, hE⟩ := linkEdge_exists m x hx
  obtain ⟨-, hym, -, hyz, -⟩ := linkEdge_ne m z hzm.symm
  rw [hE] at hym hyz
  set φ : Flag n := (j.1.1.1, y, z) with hφ
  have hk : m ≠ φ.2.1 := Ne.symm hym
  have hl : m ≠ φ.2.2 := Ne.symm hzm
  have hx' : linkEdge m φ.2.2 = (x, φ.2.1) := hE
  have hr : CuspReach D.toGluing D.pair c₀ (φ.1, m) j.1.2 := j.2
  obtain ⟨N, hN0, hNφ, -, hsum, hhol⟩ := hC.edge φ hyz
  have hc := edgeCorner_closed hwf W ψ hψ0 hpv' hnd φ m hk hl hr hNφ hhol
  set R := ringIdx hwf φ m hk hl hr with hR
  have hjN : R N = R 0 := ring_closed hwf φ m hk hl hr hc hhol
  have hR0 : R 0 = j := ringIdx_zero hwf φ m hk hl hr
  set v := linkVertex W g₀ (R 0) x with hv
  set p : ℕ → ℂ := fun s => linkVertex W g₀ (R s) (D.next^[s] φ).2.1 with hp
  set θ : ℕ → ℝ := fun s => D.angleOf (edgeKey (D.next^[s] φ)) with hθ
  -- the angles lie in `(0, π)`
  have hang : ∀ s, 0 < θ s ∧ θ s < Real.pi := by
    intro s
    simp only [hθ, angleOf, edgeKey]
    generalize (D.next^[s] φ).1 = i
    generalize edgeLabel _ _ = l
    have := hC.α_pos i; have := hC.β_pos i; have := hC.γ_pos i; have := hC.angle_sum i
    fin_cases l <;> simp <;> constructor <;> linarith
  -- each step turns `p s` about `v` by `ρ e^{iθ}`
  have hturn : ∀ s, ∃ ρ : ℝ, 0 < ρ ∧
      p (s + 1) - v = ((ρ : ℂ) * Complex.exp (↑(θ s) * I)) * (p s - v) := by
    intro s
    set i := (R s).1.1.1 with hi
    have hi' : i = (D.next^[s] φ).1 := edgeCorner_fst D.toGluing φ m s
    set ms := (edgeCorner D.toGluing φ m s).2 with hms
    set xs := (edgeCorner D.toGluing φ x s).2 with hxs
    set ys := (D.next^[s] φ).2.1 with hys
    set zs := (D.next^[s] φ).2.2 with hzs
    have hEs : linkEdge ms zs = (xs, ys) := ring_linkEdge hwf φ m hk hl hx' s
    have hzms : zs ≠ ms := (edgeCorner_ne hwf φ m hk hl s).2.symm
    obtain ⟨h1, h2, h3, h4, h5⟩ := linkEdge_ne ms zs hzms.symm
    rw [hEs] at h1 h2 h3 h4 h5
    obtain ⟨κ, hκ, hvk⟩ := hform i
    obtain ⟨ρ, hρ, hT⟩ := placed_link_turn_any (D.g i) (D.t i) (D.α i) (D.β i) (D.γ i)
      (hC.α_pos i) (hC.β_pos i) (hC.γ_pos i) (hC.angle_sum i) κ ms zs hzms
    rw [hEs] at hT
    have hT' : Turn (↑ρ * Complex.exp (↑(θ s) * I)) (W (i, ms)) (W (i, xs)) (W (i, ys))
        (W (i, zs)) := by
      have ht : θ s = ![D.α i, D.β i, D.γ i] (edgeLabel ys zs) := by
        simp only [hθ, angleOf, edgeKey]; rw [← hi']
      rw [ht, hvk, hvk, hvk, hvk]
      exact hT
    obtain ⟨μ, -, hμ⟩ := hinf (R s)
    have hsub := hT'.shadow_sub hμ (hdet i ms xs h1.symm) (hdet i ms ys h2.symm)
      (hdet i ms zs hzms.symm) (hdet i ys xs (Ne.symm h5))
    refine ⟨ρ, hρ, ?_⟩
    have ec := ring_center hwf φ m hk hl hr W g₀ hpv hx' s
    have en := ring_next_vertex hwf φ m hk hl hr W g₀ hpv hx' s
    simp only [linkVertex] at ec en
    simp only [hp, hv, linkVertex]
    rw [en, ← ec]
    exact hsub
  choose ρ hρ hρturn using hturn
  -- the first outer vertex is off the centre
  have hp0 : p 0 ≠ v := by
    intro h0
    obtain ⟨μ, hμ0, hμ⟩ := hinf (R 0)
    have hxm : x ≠ m := hx
    obtain ⟨h1, h2, -, -, h5⟩ := linkEdge_ne m z hzm.symm
    rw [hE] at h1 h2 h5
    have key := shadow_sub_mul hμ (hdet j.1.1.1 m x (Ne.symm h1)) (hdet j.1.1.1 m y (Ne.symm h2))
    have h00 : shadow (linSL (g₀ * (R 0).1.2) (W ((R 0).1.1.1, y))) -
        shadow (linSL (g₀ * (R 0).1.2) (W ((R 0).1.1.1, x))) = 0 := by
      simp only [hp, hv, linkVertex] at h0
      exact sub_eq_zero.mpr h0
    change (shadow (linSL (g₀ * (R 0).1.2) (W ((R 0).1.1.1, y))) -
        shadow (linSL (g₀ * (R 0).1.2) (W ((R 0).1.1.1, x)))) * _ = _ at key
    rw [h00, zero_mul] at key
    exact hdet j.1.1.1 y x (Ne.symm h5)
      ((mul_eq_zero.mp key.symm).resolve_left (pow_ne_zero 2 hμ0))
  obtain ⟨ρ', φ', hρ', hφ', hpol⟩ := polar_of_turns v p ρ θ hρ hp0 hρturn
  -- the angles add up to `2π`
  have hacc : ∀ s, φ' s = φ' 0 + cycleSum D.toGluing D.angleOf φ s := by
    intro s
    induction s with
    | zero => simp [cycleSum]
    | succ s ih => rw [hφ', ih, cycleSum_succ]; ring
  have hsum' : φ' N = φ' 0 + 2 * Real.pi := by rw [hacc, hsum]
  have hmono : ∀ s < N, φ' s < φ' (s + 1) := fun s _ => by rw [hφ']; linarith [(hang s).1]
  have hlt : ∀ s < N, φ' (s + 1) - φ' s < Real.pi := fun s _ => by
    rw [hφ']; linarith [(hang s).2]
  have hτ : ∀ s < N, linkTile W g₀ (R s) = tri v (p s) (p (s + 1)) := fun s _ =>
    ring_tile hwf φ m hk hl hr W g₀ hpv hx' s
  have hnext : ∀ s < N, ∃ f, ∃ hf : f ≠ (R s).1.1.2, R (s + 1) = linkCross (R s) f hf :=
    fun s _ => ⟨_, ringIdx_ne hwf φ m hk hl hr s, ringIdx_succ hwf φ m hk hl hr s⟩
  have hfaces := ring_faces hwf φ m hk hl hr W g₀ hpv hC.pair_partner hx' hN0 hNφ hjN
  have hstar := cuspLink_star_vertex W g₀ hwf hC.pair_partner hN0 v ρ' φ' hρ' hmono hlt hsum'
    p hpol R hτ hnext hjN hfaces
  rw [hv, hR0] at hstar
  exact hstar

end QOU.Archimedean.IdealPoincareGlobalStep
