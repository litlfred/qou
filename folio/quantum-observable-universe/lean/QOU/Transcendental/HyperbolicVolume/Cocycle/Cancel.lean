import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Sign.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The cancellation behind the straight volume cocycle

Five vectors in a four-dimensional space satisfy one linear relation `Σ λᵢ Xᵢ = 0`, and a
vector `Y = Σ mᵢ Xᵢ` then has the representations `m + t λ`. `Y` lies in the cone on the facet
missing `j` exactly when one representation is `≥ 0` and vanishes at `j`. This file proves,
over any linearly ordered field, that the signed count of such facets is zero when `λ` has
entries of both signs and no representation vanishes at two indices.
-/

namespace QOU.HyperbolicVolume

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] {ι : Type*}

/-- `Y = Σ mᵢ Xᵢ` lies in the cone on the facet missing `j`: some representation `m + t λ` is
nonnegative and vanishes at `j`. -/
def OnFacet (m l : ι → 𝕜) (j : ι) : Prop :=
  ∃ t : 𝕜, m j + t * l j = 0 ∧ ∀ i, 0 ≤ m i + t * l i

theorem onFacet_neg {m l : ι → 𝕜} {j : ι} : OnFacet m (-l) j ↔ OnFacet m l j := by
  constructor
  · rintro ⟨t, h0, h⟩
    exact ⟨-t, by simpa using h0, fun i => by simpa using h i⟩
  · rintro ⟨t, h0, h⟩
    exact ⟨-t, by simpa using h0, fun i => by simpa using h i⟩

/-- At most one facet with `λⱼ > 0` contains `Y`. -/
theorem onFacet_pos_unique {m l : ι → 𝕜}
    (hgen : ∀ i j, i ≠ j → ∀ t : 𝕜, m i + t * l i = 0 → m j + t * l j ≠ 0)
    {j j' : ι} (hj : 0 < l j) (hj' : 0 < l j') (Fj : OnFacet m l j) (Fj' : OnFacet m l j') :
    j = j' := by
  obtain ⟨t, h0, h⟩ := Fj
  obtain ⟨t', h0', h'⟩ := Fj'
  have e1 : t' ≤ t := by nlinarith [h j']
  have e2 : t ≤ t' := by nlinarith [h' j]
  have : t = t' := le_antisymm e2 e1
  subst this
  by_contra hne
  exact hgen j j' hne t h0 h0'

/-- If a facet with `λⱼ > 0` contains `Y`, so does one with `λₖ < 0`. -/
theorem exists_onFacet_neg_of_pos [Fintype ι] {m l : ι → 𝕜} (hneg : ∃ k, l k < 0)
    {j : ι} (Fj : OnFacet m l j) : ∃ k, l k < 0 ∧ OnFacet m l k := by
  obtain ⟨t, -, h⟩ := Fj
  set N := Finset.univ.filter fun k => l k < 0
  have hN : N.Nonempty := by
    obtain ⟨k, hk⟩ := hneg; exact ⟨k, by simp [N, hk]⟩
  obtain ⟨k, hkN, hmin⟩ := N.exists_min_image (fun k => -m k / l k) hN
  have hk : l k < 0 := by simpa [N] using hkN
  refine ⟨k, hk, -m k / l k, by rw [div_mul_cancel₀ _ hk.ne]; ring, fun i => ?_⟩
  set s := -m k / l k
  have hs : m k + s * l k = 0 := by simp only [s]; rw [div_mul_cancel₀ _ hk.ne]; ring
  rcases lt_trichotomy (l i) 0 with hi | hi | hi
  · have hsi : s ≤ -m i / l i := hmin i (by simp [N, hi])
    have hi0 : m i + (-m i / l i) * l i = 0 := by rw [div_mul_cancel₀ _ hi.ne]; ring
    nlinarith
  · have := h i; rw [hi] at this ⊢; simpa using this
  · have hkt : t ≤ s := by nlinarith [h k]
    nlinarith [h i]

open Classical in
/-- **The signed count of facets containing a generic `Y` is zero.** -/
theorem sum_sign_onFacet [Fintype ι] {m l : ι → 𝕜} (hpos : ∃ i, 0 < l i) (hneg : ∃ i, l i < 0)
    (hgen : ∀ i j, i ≠ j → ∀ t : 𝕜, m i + t * l i = 0 → m j + t * l j ≠ 0) :
    ∑ j, (if OnFacet m l j then ((SignType.sign (l j) : SignType) : 𝕜) else 0) = 0 := by
  set A := Finset.univ.filter fun j => 0 < l j ∧ OnFacet m l j
  set B := Finset.univ.filter fun j => 0 < (-l) j ∧ OnFacet m (-l) j
  have hgen' : ∀ i j, i ≠ j → ∀ t : 𝕜, m i + t * (-l) i = 0 → m j + t * (-l) j ≠ 0 := by
    intro i j hij t h1 h2
    exact hgen i j hij (-t) (by simpa using h1) (by simpa using h2)
  have hsplit : ∑ j, (if OnFacet m l j then ((SignType.sign (l j) : SignType) : 𝕜) else 0)
      = (A.card : 𝕜) - B.card := by
    rw [Finset.card_filter, Finset.card_filter, Nat.cast_sum, Nat.cast_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp only [onFacet_neg, Pi.neg_apply, neg_pos]
    by_cases hF : OnFacet m l j
    · rcases lt_trichotomy (l j) 0 with h | h | h
      · simp [hF, h, h.not_lt, sign_neg h]
      · simp [hF, h]
      · simp [hF, h, h.not_lt, sign_pos h]
    · simp [hF]
  rw [hsplit, sub_eq_zero]
  have hA : A.card ≤ 1 := by
    rw [Finset.card_le_one]
    intro a ha b hb
    simp only [A, Finset.mem_filter, Finset.mem_univ, true_and] at ha hb
    exact onFacet_pos_unique hgen ha.1 hb.1 ha.2 hb.2
  have hB : B.card ≤ 1 := by
    rw [Finset.card_le_one]
    intro a ha b hb
    simp only [B, Finset.mem_filter, Finset.mem_univ, true_and] at ha hb
    exact onFacet_pos_unique hgen' ha.1 hb.1 ha.2 hb.2
  have hAB : A.Nonempty ↔ B.Nonempty := by
    constructor
    · rintro ⟨j, hj⟩
      simp only [A, Finset.mem_filter, Finset.mem_univ, true_and] at hj
      obtain ⟨k, hk, Fk⟩ := exists_onFacet_neg_of_pos hneg hj.2
      exact ⟨k, by simp [B, hk, onFacet_neg, Fk]⟩
    · rintro ⟨j, hj⟩
      simp only [B, Finset.mem_filter, Finset.mem_univ, true_and] at hj
      have hneg' : ∃ k, (-l) k < 0 := by
        obtain ⟨i, hi⟩ := hpos; exact ⟨i, by simpa using hi⟩
      obtain ⟨k, hk, Fk⟩ := exists_onFacet_neg_of_pos hneg' hj.2
      exact ⟨k, by simp only [A, Finset.mem_filter, Finset.mem_univ, true_and]
                   exact ⟨by simpa using hk, onFacet_neg.1 Fk⟩⟩
  congr 1
  by_cases h : A.Nonempty
  · have h' := hAB.1 h
    have := h.card_pos; have := h'.card_pos; omega
  · have h' : ¬ B.Nonempty := fun hb => h (hAB.2 hb)
    rw [Finset.not_nonempty_iff_eq_empty] at h h'
    rw [h, h']

end QOU.HyperbolicVolume
