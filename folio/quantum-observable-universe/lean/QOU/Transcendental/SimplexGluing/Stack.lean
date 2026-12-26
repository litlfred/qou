import QOU.Core.TriangleFlip
import QOU.Transcendental.SimplexGluing.Space
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Maps.Proper.Basic

/-!
# SimplexGluing: tetrahedra stacked over a surface

The tetrahedra `0, …, N - 1` lie over a surface `Z`, one after the other: `q i p` is the place under `p`, and
`H i` is the thickness of the tetrahedron `i`. The point `p` of the tetrahedron `i` has the height
`∑ j < i, H j + min p₂ p₃` over its place.

The tetrahedra are mapped to a space `X` by `u i`. `V i` is what is to be the map of the `i`-th surface to
`X`: it agrees with `u i` on the bottom of the tetrahedron `i` and with `u (i - 1)` on the top of `i - 1`.

* `exists_stack`: then the points between the first and the last surface have a continuous map to `X`, which
  is `u i` on the tetrahedron `i`, `V 0` at the bottom and `V N` at the top.

Archimedean step: T3 `exists_stack`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing

open Point

/-- **Tetrahedra stacked over a surface.** -/
theorem exists_stack {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z] [T2Space Z] (N : ℕ)
    {q : ℕ → Point (Fin 4) ℝ 2 → Z} {H : ℕ → Z → ℝ} {u : ℕ → Point (Fin 4) ℝ 2 → X} {V : ℕ → Z → X}
    (hq : ∀ i < N, IsProperMap (q i)) (hH : ∀ i < N, Continuous (H i))
    (hu : ∀ i < N, Continuous (u i)) (hqf : ∀ i < N, ∀ p p', foot p = foot p' → q i p = q i p')
    (hqq : ∀ i < N, ∀ p p', q i p = q i p' → foot p = foot p' ∨ (thick p = 0 ∧ thick p' = 0))
    (hHq : ∀ i < N, ∀ p, H i (q i p) = thick p) (hH0 : ∀ i < N, ∀ z, (∀ p, q i p ≠ z) → H i z = 0)
    (hb : ∀ i < N, ∀ p, min (p.coord 2) (p.coord 3) = 0 → V i (q i p) = u i p)
    (ht : ∀ i < N, ∀ p, min (p.coord 0) (p.coord 1) = 0 → V (i + 1) (q i p) = u i p)
    (hV : ∀ i < N, ∀ z, H i z = 0 → V (i + 1) z = V i z) (hcov : ∀ z, ∃ i < N, ∃ p, q i p = z) :
    ∃ Φ : Z × ℝ → X,
      ContinuousOn Φ {x | 0 ≤ x.2 ∧ x.2 ≤ ∑ j ∈ Finset.range N, H j x.1} ∧
      (∀ i < N, ∀ p, Φ (q i p, ∑ j ∈ Finset.range i, H j (q i p) + min (p.coord 2) (p.coord 3)) =
        u i p) ∧ (∀ z, Φ (z, 0) = V 0 z) ∧ (∀ z, Φ (z, ∑ j ∈ Finset.range N, H j z) = V N z) ∧
      ∀ x : Z × ℝ, 0 ≤ x.2 → x.2 ≤ ∑ j ∈ Finset.range N, H j x.1 → ∃ i < N, ∃ p,
        (q i p, ∑ j ∈ Finset.range i, H j (q i p) + min (p.coord 2) (p.coord 3)) = x := by
  let h : ℕ → Z → ℝ := fun i z => ∑ j ∈ Finset.range i, H j z
  have hs : ∀ i z, h (i + 1) z = h i z + H i z := fun i z => Finset.sum_range_succ _ _
  let J : ℕ → Point (Fin 4) ℝ 2 → Z × ℝ := fun i p =>
    (q i p, h i (q i p) + min (p.coord 2) (p.coord 3))
  have m0 : ∀ p : Point (Fin 4) ℝ 2, 0 ≤ min (p.coord 2) (p.coord 3) := fun p =>
    le_min (p.nonneg 2) (p.nonneg 3)
  have t0 : ∀ p : Point (Fin 4) ℝ 2, 0 ≤ min (p.coord 0) (p.coord 1) := fun p =>
    le_min (p.nonneg 0) (p.nonneg 1)
  have H0 : ∀ i < N, ∀ z, 0 ≤ H i z := fun i hi z => by
    by_cases hz : ∃ p, q i p = z
    · obtain ⟨p, rfl⟩ := hz
      rw [hHq i hi]; exact add_nonneg (t0 p) (m0 p)
    · exact (hH0 i hi z fun p hp => hz ⟨p, hp⟩).ge
  have mono : ∀ i j, i ≤ j → j ≤ N → ∀ z, h i z ≤ h j z := fun i j hij hj z =>
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono hij) fun k hk _ =>
      H0 k ((Finset.mem_range.1 hk).trans_le hj) z
  -- Where nothing lies between two surfaces, they go to the same point.
  have hVV : ∀ i j, i ≤ j → j ≤ N → ∀ z, h j z ≤ h i z → V j z = V i z := by
    intro i j hij
    induction j, hij using Nat.le_induction with
    | base => intro _ z _; rfl
    | succ j hij ih =>
      intro hj z hz
      have h1 := mono i j hij (Nat.le_of_succ_le hj) z
      have h2 := H0 j hj z
      rw [hs] at hz
      rw [hV j hj z (by linarith), ih (Nat.le_of_succ_le hj) z (by linarith)]
  -- Two points at one place and height go to the same point.
  have key : ∀ i j, i ≤ j → j < N → ∀ p p', J i p = J j p' → u i p = u j p' := by
    intro i j hij hj p p' hp
    obtain ⟨h1, h2⟩ := Prod.mk.inj hp
    have hi := hij.trans_lt hj
    rcases hij.eq_or_lt with rfl | hlt
    · have h2' : min (p.coord 2) (p.coord 3) = min (p'.coord 2) (p'.coord 3) := by
        rw [h1] at h2; exact add_left_cancel h2
      rcases hqq i hi p p' h1 with hf | ⟨hf, hf'⟩
      · rw [foot_ext hf h2']
      · rw [thick] at hf hf'
        have a := t0 p; have b := m0 p; have a' := t0 p'; have b' := m0 p'
        rw [← hb i hi p (by linarith), ← hb i hi p' (by linarith), h1]
    · have h3 := mono (i + 1) j hlt hj.le (q i p)
      rw [hs, hHq i hi, thick] at h3
      have a := t0 p; have b' := m0 p'
      change h i (q i p) + _ = h j (q j p') + _ at h2
      rw [← h1] at h2
      rw [← ht i hi p (by linarith), ← hb j hj p' (by linarith), ← h1]
      refine (hVV (i + 1) j hlt hj.le _ ?_).symm
      rw [hs, hHq i hi, thick]; linarith
  have key' : ∀ i < N, ∀ j < N, ∀ p p', J i p = J j p' → u i p = u j p' := fun i hi j hj p p' hp => by
    rcases le_total i j with h | h
    · exact key i j h hj p p' hp
    · exact (key j i h hi p' p hp.symm).symm
  -- The tetrahedra cover everything between the surfaces.
  have cov : ∀ x : Z × ℝ, 0 ≤ x.2 → x.2 ≤ h N x.1 → ∃ i < N, ∃ p, J i p = x := by
    rintro ⟨z, s⟩ hs0 hs1
    have lift : ∀ i < N, ∀ p, q i p = z → h i z ≤ s → s ≤ h (i + 1) z → ∃ p, J i p = (z, s) := by
      intro i hi p hp h1 h2
      rw [hs, ← hp, hHq i hi, hp] at h2
      obtain ⟨p', e1, e2⟩ := exists_height p (sub_nonneg.2 h1) (by linarith)
      refine ⟨p', ?_⟩
      change (q i p', h i (q i p') + _) = _
      rw [hqf i hi p' p e1, hp, e2, add_sub_cancel]
    rcases hs0.eq_or_lt with h0 | h0
    · obtain ⟨i, ⟨hi, p, hp⟩, hmin⟩ : ∃ i, (i < N ∧ ∃ p, q i p = z) ∧
          ∀ j < i, ¬(j < N ∧ ∃ p, q j p = z) := by
        obtain ⟨i, hi⟩ := hcov z
        induction i using Nat.strong_induction_on with
        | _ i ih =>
          by_cases hj : ∃ j < i, j < N ∧ ∃ p, q j p = z
          · obtain ⟨j, hj, h⟩ := hj; exact ih j hj h
          · exact ⟨i, hi, fun j hj' h => hj ⟨j, hj', h⟩⟩
      have hz : h i z = 0 := Finset.sum_eq_zero fun j hj => by
        have hj := Finset.mem_range.1 hj
        exact hH0 j (hj.trans hi) z fun p' hp' => hmin j hj ⟨hj.trans hi, p', hp'⟩
      refine ⟨i, hi, lift i hi p hp (by rw [hz]; exact hs0) ?_⟩
      rw [hs, hz, zero_add]
      exact h0.symm.le.trans (H0 i hi z)
    · have : ∀ n ≤ N, s ≤ h n z → ∃ i < N, h i z < s ∧ s ≤ h (i + 1) z := by
        intro n
        induction n with
        | zero => intro _ h1; exact absurd (h1.trans_eq (Finset.sum_range_zero _)) (not_le.2 h0)
        | succ n ih =>
          intro hn h1
          rcases le_or_gt s (h n z) with h2 | h2
          · exact ih (Nat.le_of_succ_le hn) h2
          · exact ⟨n, hn, h2, h1⟩
      obtain ⟨i, hi, h1, h2⟩ := this N le_rfl hs1
      have hz : ∃ p, q i p = z := by
        by_contra hz
        have := hH0 i hi z fun p hp => hz ⟨p, hp⟩
        rw [hs, this, add_zero] at h2
        exact absurd h1 (not_lt.2 h2)
      obtain ⟨p, hp⟩ := hz
      exact ⟨i, hi, lift i hi p hp h1.le h2⟩
  have hΦ : ∀ x : Z × ℝ, ∃ v, ∀ i < N, ∀ p, J i p = x → v = u i p := fun x => by
    by_cases hx : ∃ i < N, ∃ p, J i p = x
    · obtain ⟨i, hi, p, hp⟩ := hx
      exact ⟨u i p, fun j hj p' hp' => key' i hi j hj p p' (hp.trans hp'.symm)⟩
    · exact ⟨V 0 x.1, fun i hi p hp => absurd ⟨i, hi, p, hp⟩ hx⟩
  choose Φ hΦ using hΦ
  have hN0 : ∀ z, 0 ≤ h N z := fun z => (Finset.sum_range_zero _).ge.trans (mono 0 N N.zero_le le_rfl z)
  refine ⟨Φ, ?_, fun i hi p => hΦ _ i hi p rfl, fun z => ?_, fun z => ?_, cov⟩
  · -- The tetrahedra are closed.
    have pJ : ∀ i < N, IsProperMap (J i) := fun i hi => by
      have ind : IsInducing (coord : Point (Fin 4) ℝ 2 → Fin 4 → ℝ) := ⟨rfl⟩
      have hco : ∀ k, Continuous fun p : Point (Fin 4) ℝ 2 => p.coord k := fun k =>
        (continuous_apply k).comp ind.continuous
      have hh : Continuous (h i) := continuous_finset_sum _ fun j hj =>
        hH j ((Finset.mem_range.1 hj).trans hi)
      have hc := (hq i hi).continuous
      exact isProperMap_of_comp_of_t2 (hc.prodMk ((hh.comp hc).add ((hco 2).min (hco 3))))
        continuous_fst (hq i hi)
    refine continuousOn_iff_isClosed.2 fun C hC =>
      ⟨⋃ i : Fin N, J i '' (u i ⁻¹' C), isClosed_iUnion_of_finite fun i =>
        (pJ i i.2).isClosedMap _ (hC.preimage (hu i i.2)), ?_⟩
    ext x
    refine and_congr_left fun hx => ?_
    rw [mem_iUnion]
    constructor
    · intro hxC
      obtain ⟨i, hi, p, hp⟩ := cov x hx.1 hx.2
      exact ⟨⟨i, hi⟩, p, by change u i p ∈ C; rw [← hΦ x i hi p hp]; exact hxC, hp⟩
    · rintro ⟨i, p, hp, hpx⟩
      change Φ x ∈ C
      rw [hΦ x i i.2 p hpx]; exact hp
  · obtain ⟨i, hi, p, hp⟩ := cov (z, 0) le_rfl (hN0 z)
    rw [hΦ _ i hi p hp]
    obtain ⟨rfl, h2⟩ := Prod.mk.inj hp
    have h3 : 0 ≤ h i (q i p) := (Finset.sum_range_zero _).ge.trans (mono 0 i i.zero_le hi.le _)
    have b := m0 p
    rw [← hb i hi p (by linarith)]
    exact hVV 0 i i.zero_le hi.le _ ((by linarith : h i (q i p) ≤ 0).trans_eq
      (Finset.sum_range_zero _).symm)
  · obtain ⟨i, hi, p, hp⟩ := cov (z, h N z) (hN0 z) le_rfl
    refine (hΦ _ i hi p hp).trans ?_
    obtain ⟨rfl, h2⟩ := Prod.mk.inj hp
    have h3 := mono (i + 1) N hi le_rfl (q i p)
    rw [hs, hHq i hi, thick] at h3
    have a := t0 p
    rw [← ht i hi p (by linarith)]
    refine (hVV (i + 1) N hi le_rfl _ ?_).symm
    rw [hs, hHq i hi, thick]; linarith

end QOU.Core.SimplexGluing
