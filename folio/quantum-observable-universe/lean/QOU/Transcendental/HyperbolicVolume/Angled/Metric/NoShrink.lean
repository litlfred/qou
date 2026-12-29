import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric
import QOU.Transcendental.SimplexGluing.Space

/-!
# No closed curve round a vertex shrinks

Let `ℍ³ → X` be a map to a space of glued simplices without their vertices, and let a simplex be drawn
in `ℍ³` so that it contains a vertical line. If the map does not change under
`(z, t) ↦ (a z, r t)` with `1 < ‖a‖` and `1 < r`, there is a contradiction: the points of the line at the
heights `rⁿ` leave every compact part of the simplex, but in `X` they converge.

Archimedean step: T3 not_invariant_of_one_lt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.FluidDynamics QOU.Core.SimplexGluing Filter Topology

/-- **A map to glued simplices is not invariant under a scaling at a vertex.** -/
theorem not_invariant_of_one_lt {V I : Type*} [Fintype I] [DecidableEq I] {G : Glue V I} {i : V}
    {Φ : H3 → Glue.Space G ℝ 2} (hΦ : Continuous Φ) {φ : Point I ℝ 2 → H3} (hφ : Continuous φ)
    (h : ∀ x, Φ (φ x) = Glue.pt G i x) {z₀ : ℂ} (hray : ∀ s (hs : 0 < s), ∃ x, φ x = ⟨z₀, s, hs⟩)
    {a : ℂ} {r : ℝ} (ha : 1 < ‖a‖) (hr : 1 < r)
    (hinv : ∀ z s (hs : 0 < s), Φ ⟨z, s, hs⟩ = Φ ⟨a * z, r * s, by positivity⟩) : False := by
  have r0 : 0 < r := one_pos.trans hr
  have a0 : a ≠ 0 := norm_pos_iff.1 (one_pos.trans ha)
  have hn : ∀ (n : ℕ) z s (hs : 0 < s), Φ ⟨z, s, hs⟩ = Φ ⟨a ^ n * z, r ^ n * s, by positivity⟩ := by
    intro n
    induction n with
    | zero => intro z s hs; simp
    | succ n ih =>
      intro z s hs
      rw [ih, hinv]
      congr 2 <;> ring
  choose x hx using fun n : ℕ => hray (r ^ n) (pow_pos r0 n)
  have hlim : Tendsto (fun n => Glue.pt G i (x n)) atTop (𝓝 (Φ ⟨0, 1, one_pos⟩)) := by
    have e : ∀ n, Glue.pt G i (x n) = Φ ⟨a⁻¹ ^ n * z₀, 1, one_pos⟩ := fun n => by
      rw [← h, hx, hn n (a⁻¹ ^ n * z₀)]
      congr 2
      · rw [← mul_assoc, ← mul_pow, mul_inv_cancel₀ a0, one_pow, one_mul]
      · rw [mul_one]
    simp only [e]
    refine (hΦ.tendsto _).comp ?_
    rw [H3.isOpenEmbedding_coords.toIsEmbedding.tendsto_nhds_iff]
    have h0 : Tendsto (fun n : ℕ => a⁻¹ ^ n * z₀) atTop (𝓝 0) := by
      have := (tendsto_pow_atTop_nhds_zero_of_norm_lt_one
        (x := a⁻¹) (by rw [norm_inv]; exact inv_lt_one_of_one_lt₀ ha)).mul_const z₀
      rwa [zero_mul] at this
    exact h0.prodMk_nhds tendsto_const_nhds
  obtain ⟨⟨j, p⟩, hp⟩ := Quot.exists_rep (Φ ⟨0, 1, one_pos⟩)
  obtain ⟨ε, hε, hs⟩ := Glue.exists_small p
  obtain ⟨hopen, hmem, hiff⟩ := (Glue.isOpen_nbhdSet (G := G)).2 (ε / 2) j p (half_pos hε)
    fun k hk => (half_le_self hε.le).trans (hs k hk)
  let K : Set (Point I ℝ 2) := {q | 2 ≤ (Finset.univ.filter fun k => ε / 2 ≤ q.coord k).card}
  have hev : ∀ᶠ n in atTop, x n ∈ K := by
    filter_upwards [hlim.eventually (hopen.mem_nhds (by rw [← hp]; exact hmem))] with n hn'
    obtain ⟨p', hrel, hnear⟩ := (hiff _ _).1 hn'
    have hs' := Glue.Small.of_rel (x := (j, p)) hs hrel
    refine p'.card.trans (Finset.card_le_card fun k hk => ?_)
    have h1 := hs' k (Finset.mem_filter.1 hk).2
    have h2 := (abs_lt.1 (hnear k)).2
    exact Finset.mem_filter.2 ⟨Finset.mem_univ _, by linarith⟩
  have hK : IsCompact K := by
    have hind : IsInducing (Point.coord : Point I ℝ 2 → I → ℝ) := ⟨rfl⟩
    rw [hind.isCompact_iff]
    have e : Point.coord '' K = stdSimplex ℝ I ∩
        ⋃ S ∈ {S : Finset I | 2 ≤ S.card}, ⋂ k ∈ S, {c : I → ℝ | ε / 2 ≤ c k} := by
      ext c
      simp only [Set.mem_image, Set.mem_inter_iff, Set.mem_iUnion, Set.mem_iInter, Set.mem_setOf_eq,
        exists_prop]
      constructor
      · rintro ⟨q, hq, rfl⟩
        exact ⟨⟨q.nonneg, q.sum_eq⟩, _, hq, fun k hk => (Finset.mem_filter.1 hk).2⟩
      · rintro ⟨⟨h1, h2⟩, S, hS, h3⟩
        have h4 : S ⊆ Finset.univ.filter fun k => ε / 2 ≤ c k := fun k hk =>
          Finset.mem_filter.2 ⟨Finset.mem_univ _, h3 k hk⟩
        refine ⟨⟨c, h1, h2, hS.trans (Finset.card_le_card fun k hk => ?_)⟩,
          hS.trans (Finset.card_le_card h4), rfl⟩
        exact Finset.mem_filter.2 ⟨Finset.mem_univ _, ((half_pos hε).trans_le (h3 k hk)).ne'⟩
    rw [e]
    exact (isCompact_stdSimplex ℝ I).inter_right ((Set.toFinite _).isClosed_biUnion fun S _ =>
      isClosed_biInter fun k _ => isClosed_le continuous_const (continuous_apply k))
  have ht : Continuous H3.t := continuous_snd.comp H3.isOpenEmbedding_coords.continuous
  obtain ⟨B, hB⟩ := (hK.image (ht.comp hφ)).bddAbove
  obtain ⟨n, h1, h2⟩ := (hev.and ((tendsto_pow_atTop_atTop_of_one_lt hr).eventually_gt_atTop B)).exists
  refine absurd (hB ⟨x n, h1, rfl⟩) (not_le.2 ?_)
  rw [Function.comp_apply, hx]
  exact h2

end QOU.HyperbolicVolume.Angled
