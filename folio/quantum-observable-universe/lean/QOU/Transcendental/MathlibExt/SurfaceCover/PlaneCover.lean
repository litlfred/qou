import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Int.Interval
import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import MathlibExt.BrickTiling

/-!
# A compact set in the plane has closed covers of order three subordinate to any open cover

Let `K` be compact in the plane and `U` an open cover of `K`. There are closed sets `F i ⊆ U i ∩ K`
that cover `K` such that no four distinct ones have a common point: take bricks smaller than a
Lebesgue number of the cover, assign each brick that meets `K` to a member containing it, and let
`F i` be the part of `K` in the bricks assigned to `i`.

Archimedean step: T3 exists_closed_cover_plane

## References
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open Set Metric

namespace MathlibExt.SurfaceCover

/-- **Closed covers of order three in the plane.** -/
theorem exists_closed_cover_plane {J : Type*} {K : Set (ℝ × ℝ)} (hK : IsCompact K)
    {U : J → Set (ℝ × ℝ)} (hU : ∀ i, IsOpen (U i)) (hKU : K ⊆ ⋃ i, U i) :
    ∃ F : J → Set (ℝ × ℝ), (∀ i, IsCompact (F i)) ∧ (∀ i, F i ⊆ U i) ∧ ⋃ i, F i = K ∧
      ∀ (q : Fin 4 ↪ J) x, ∃ k, x ∉ F (q k) := by
  obtain ⟨δ, hδ, hLeb⟩ := lebesgue_number_lemma_of_metric hK hU hKU
  let B : ℤ × ℤ → Set (ℝ × ℝ) := fun b => {p | InBrick b (4 * p.1 / δ) (2 * p.2 / δ)}
  have hBc : ∀ b, IsClosed (B b) := fun b => by
    have h1 : Continuous fun p : ℝ × ℝ => 4 * p.1 / δ :=
      (continuous_const.mul continuous_fst).div_const δ
    have h2 : Continuous fun p : ℝ × ℝ => 2 * p.2 / δ :=
      (continuous_const.mul continuous_snd).div_const δ
    exact ((isClosed_le continuous_const h1).inter ((isClosed_le h1 continuous_const).inter
      ((isClosed_le continuous_const h2).inter (isClosed_le h2 continuous_const))))
  have hBd : ∀ b, ∀ p ∈ B b, ∀ p' ∈ B b, dist p p' < δ := by
    rintro b p ⟨h1, h2, h3, h4⟩ p' ⟨h1', h2', h3', h4'⟩
    push_cast at *
    rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, abs_sub_lt_iff, abs_sub_lt_iff]
    rw [le_div_iff₀ hδ] at h1 h1' h3 h3'
    rw [div_le_iff₀ hδ] at h2 h2' h4 h4'
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> nlinarith
  -- the bricks that meet `K`, assigned to members of the cover
  let T : Set (ℤ × ℤ) := {b | (K ∩ B b).Nonempty}
  have hT : T.Finite := by
    obtain ⟨R, hR⟩ := hK.isBounded.subset_closedBall 0
    obtain ⟨n, hn⟩ := exists_nat_ge (4 * R / δ)
    refine ((finite_Icc (-(n : ℤ) - 1) (n + 1)).prod (finite_Icc (-(n : ℤ) - 1) (n + 1))).subset ?_
    rintro b ⟨p, hpK, h1, h2, h3, h4⟩
    have hp := hR hpK
    rw [mem_closedBall, Prod.dist_eq, max_le_iff, Prod.fst_zero, Prod.snd_zero, dist_zero_right,
      dist_zero_right, Real.norm_eq_abs, Real.norm_eq_abs, abs_le, abs_le] at hp
    obtain ⟨⟨a1, a2⟩, a3, a4⟩ := hp
    rw [div_le_iff₀ hδ] at hn
    have e1 : -(n : ℝ) ≤ 4 * p.1 / δ := by rw [le_div_iff₀ hδ]; linarith
    have e2 : 4 * p.1 / δ ≤ n := by rw [div_le_iff₀ hδ]; linarith
    have e3 : -(n : ℝ) ≤ 2 * p.2 / δ := by rw [le_div_iff₀ hδ]; linarith
    have e4 : 2 * p.2 / δ ≤ n := by rw [div_le_iff₀ hδ]; linarith
    have f1 : 2 * b.1 + b.2 ≤ (n : ℤ) := by exact_mod_cast h1.trans e2
    have f2 : -(n : ℤ) ≤ 2 * b.1 + b.2 + 2 := by exact_mod_cast e1.trans h2
    have f3 : b.2 ≤ (n : ℤ) := by exact_mod_cast h3.trans e4
    have f4 : -(n : ℤ) ≤ b.2 + 1 := by exact_mod_cast e3.trans h4
    exact ⟨⟨by omega, by omega⟩, by omega, by omega⟩
  have hass : ∀ b : T, ∃ i, B b ⊆ U i := by
    rintro ⟨b, x, hxK, hxb⟩
    obtain ⟨i, hi⟩ := hLeb x hxK
    exact ⟨i, fun p hp => hi (mem_ball.2 (hBd b p hp x hxb))⟩
  choose i hi using hass
  haveI := hT.to_subtype
  refine ⟨fun j => ⋃ (b : T) (_ : i b = j), K ∩ B b, fun j => ?_, fun j => ?_, ?_, fun q x => ?_⟩
  · exact isCompact_iUnion fun b => isCompact_iUnion fun _ => hK.inter_right (hBc b)
  · exact iUnion₂_subset fun b hb => hb ▸ inter_subset_right.trans (hi b)
  · refine Subset.antisymm (iUnion_subset fun j => iUnion₂_subset fun b _ => inter_subset_left)
      fun x hx => ?_
    obtain ⟨b, hb⟩ := exists_inBrick (4 * x.1 / δ) (2 * x.2 / δ)
    have hbT : b ∈ T := ⟨x, hx, hb⟩
    exact mem_iUnion.2 ⟨i ⟨b, hbT⟩, mem_iUnion₂.2 ⟨⟨b, hbT⟩, rfl, hx, hb⟩⟩
  · by_contra h
    push_neg at h
    simp only [mem_iUnion] at h
    choose b hb hx using h
    have hinj : Function.Injective fun k => (b k : ℤ × ℤ) := fun k l hkl =>
      q.injective (by rw [← hb k, ← hb l, Subtype.ext hkl])
    have h4 := inBrick_four (hx 0).2 (hx 1).2 (hx 2).2 (hx 3).2
    rcases h4 with h | h | h | h | h | h <;> exact absurd (hinj h) (by decide)

end MathlibExt.SurfaceCover
