import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Data.Sign.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# The cancellation behind the straight volume cocycle

Five vectors in a four-dimensional space satisfy one linear relation `Σ λᵢ Xᵢ = 0`, and a
vector `Y = Σ mᵢ Xᵢ` then has the representations `m + t λ`. `Y` lies in the cone on the facet
missing `j` exactly when one representation is `≥ 0` and vanishes at `j`.

The representations are taken projectively, `s m + t λ` with `s > 0`, so that no division is
needed: everything holds over any linearly ordered commutative ring. The signed count of the
facets containing `Y` is zero when `λ` has entries of both signs and no representation vanishes
at two indices (`sum_sign_mul_onFacet`). Over `ℝ` the projective form is the affine one
(`onFacet_iff_real`, `generic_of_real`).
-/

namespace QOU.HyperbolicVolume

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] {ι : Type*}

/-- `Y = Σ mᵢ Xᵢ` lies in the cone on the facet missing `j`: some representation `s m + t λ`,
`s > 0`, is nonnegative and vanishes at `j`. -/
def OnFacet (m l : ι → 𝕜) (j : ι) : Prop :=
  ∃ s t : 𝕜, 0 < s ∧ s * m j + t * l j = 0 ∧ ∀ i, 0 ≤ s * m i + t * l i

/-- No representation vanishes at two indices. -/
def Generic (m l : ι → 𝕜) : Prop :=
  ∀ i j, i ≠ j → ∀ s t : 𝕜, 0 < s → s * m i + t * l i = 0 → s * m j + t * l j ≠ 0

theorem onFacet_neg {m l : ι → 𝕜} {j : ι} : OnFacet m (-l) j ↔ OnFacet m l j := by
  constructor
  · rintro ⟨s, t, hs, h0, h⟩
    exact ⟨s, -t, hs, by simpa using h0, fun i => by simpa using h i⟩
  · rintro ⟨s, t, hs, h0, h⟩
    exact ⟨s, -t, hs, by simpa using h0, fun i => by simpa using h i⟩

theorem generic_neg {m l : ι → 𝕜} (hgen : Generic m l) : Generic m (-l) := by
  intro i j hij s t hs h1 h2
  exact hgen i j hij s (-t) hs (by simpa using h1) (by simpa using h2)

/-- At most one facet with `λⱼ > 0` contains `Y`. -/
theorem onFacet_pos_unique {m l : ι → 𝕜} (hgen : Generic m l)
    {j j' : ι} (hj : 0 < l j) (hj' : 0 < l j') (Fj : OnFacet m l j) (Fj' : OnFacet m l j') :
    j = j' := by
  obtain ⟨s, t, hs, h0, h⟩ := Fj
  obtain ⟨s', t', hs', h0', h'⟩ := Fj'
  have e1 : s * t' ≤ s' * t := by
    have := h j'
    nlinarith [mul_le_mul_of_nonneg_left this hs'.le]
  have e2 : s' * t ≤ s * t' := by
    have := h' j
    nlinarith [mul_le_mul_of_nonneg_left this hs.le]
  have he : s' * t = s * t' := le_antisymm e2 e1
  by_contra hne
  refine hgen j j' hne (s * s') (s' * t) (mul_pos hs hs') ?_ ?_
  · linear_combination s' * h0
  · linear_combination s * h0' + l j' * he

/-- The minimum of the ratios `mᵢ / (−λᵢ)` over the indices with `λᵢ < 0`, by cross-multiplying. -/
theorem exists_min_ratio {m l : ι → 𝕜} (S : Finset ι) (hS : S.Nonempty)
    (hl : ∀ i ∈ S, l i < 0) : ∃ k ∈ S, ∀ i ∈ S, m k * -l i ≤ m i * -l k := by
  induction S using Finset.cons_induction with
  | empty => exact absurd hS Finset.not_nonempty_empty
  | cons a S ha ih =>
    have hla : l a < 0 := hl a (Finset.mem_cons_self a S)
    rcases S.eq_empty_or_nonempty with hE | hne
    · exact ⟨a, Finset.mem_cons_self a S, fun i hi => by
        rcases Finset.mem_cons.1 hi with rfl | hi
        · exact le_refl _
        · simp [hE] at hi⟩
    obtain ⟨k, hkS, hk⟩ := ih hne fun i hi => hl i (Finset.mem_cons_of_mem hi)
    have hlk : l k < 0 := hl k (Finset.mem_cons_of_mem hkS)
    rcases le_total (m a * -l k) (m k * -l a) with hak | hka
    · refine ⟨a, Finset.mem_cons_self a S, fun i hi => ?_⟩
      rw [Finset.mem_cons] at hi
      rcases hi with rfl | hi
      · exact le_refl _
      · have hli : l i < 0 := hl i (Finset.mem_cons_of_mem hi)
        have h1 := hk i hi
        have h2 : m a * -l k * -l i ≤ m i * -l a * -l k := by
          nlinarith [mul_le_mul_of_nonneg_right hak (neg_nonneg.2 hli.le),
            mul_le_mul_of_nonneg_right h1 (neg_nonneg.2 hla.le)]
        have h3 : (m a * -l i) * -l k ≤ (m i * -l a) * -l k := by linarith [h2]
        exact le_of_mul_le_mul_right h3 (neg_pos.2 hlk)
    · refine ⟨k, Finset.mem_cons_of_mem hkS, fun i hi => ?_⟩
      rw [Finset.mem_cons] at hi
      rcases hi with rfl | hi
      · exact hka
      · exact hk i hi

/-- If a facet contains `Y` and some `λₖ < 0`, a facet with `λₖ < 0` contains `Y`. -/
theorem exists_onFacet_neg_of_pos [Fintype ι] {m l : ι → 𝕜} (hneg : ∃ k, l k < 0)
    {j : ι} (Fj : OnFacet m l j) : ∃ k, l k < 0 ∧ OnFacet m l k := by
  obtain ⟨s0, t0, hs0, -, h⟩ := Fj
  have hS : ∀ i ∈ (Finset.univ.filter fun k => l k < 0), l i < 0 := fun i hi =>
    (Finset.mem_filter.1 hi).2
  obtain ⟨k0, hk0⟩ := hneg
  obtain ⟨k, hkS, hmin⟩ := exists_min_ratio (m := m) _ ⟨k0, by simp [hk0]⟩ hS
  have hk : l k < 0 := hS k hkS
  refine ⟨k, hk, -l k, m k, neg_pos.2 hk, by ring, fun i => ?_⟩
  rcases lt_trichotomy (l i) 0 with hi | hi | hi
  · have := hmin i (by simp [hi]); linarith
  · have := h i; rw [hi, mul_zero, add_zero] at this
    rw [hi, mul_zero, add_zero]
    exact mul_nonneg (neg_nonneg.2 hk.le) ((mul_nonneg_iff_of_pos_left hs0).1 this)
  · have hk' := h k
    have hi' := h i
    have key : 0 ≤ s0 * (-l k * m i + m k * l i) := by
      nlinarith [mul_le_mul_of_nonneg_left hi' (neg_nonneg.2 hk.le),
        mul_le_mul_of_nonneg_left hk' hi.le]
    exact (mul_nonneg_iff_of_pos_left hs0).1 key

/-- **The signed count of facets containing a generic `Y` is zero.** `f` is the indicator of
the facets containing `Y`. -/
theorem sum_sign_mul_onFacet [Fintype ι] [DecidableEq ι] {m l : ι → 𝕜} (hpos : ∃ i, 0 < l i)
    (hneg : ∃ i, l i < 0) (hgen : Generic m l) (f : ι → 𝕜)
    (hf1 : ∀ j, OnFacet m l j → f j = 1) (hf0 : ∀ j, ¬ OnFacet m l j → f j = 0) :
    ∑ j, ((SignType.sign (l j) : SignType) : 𝕜) * f j = 0 := by
  have hneg' : ∃ k, (-l) k < 0 := by
    obtain ⟨i, hi⟩ := hpos; exact ⟨i, by simpa using hi⟩
  have term0 : ∀ x, ¬ OnFacet m l x → ((SignType.sign (l x) : SignType) : 𝕜) * f x = 0 :=
    fun x hx => by rw [hf0 x hx, mul_zero]
  by_cases hA : ∃ j, 0 < l j ∧ OnFacet m l j
  · obtain ⟨j, hj, Fj⟩ := hA
    obtain ⟨k, hk, Fk⟩ := exists_onFacet_neg_of_pos hneg Fj
    have hjk : j ≠ k := by rintro rfl; exact absurd hj hk.le.not_gt
    rw [Fintype.sum_eq_add j k hjk fun x ⟨hxj, hxk⟩ => ?_]
    · rw [hf1 j Fj, hf1 k Fk, sign_pos hj, sign_neg hk]; simp
    · by_cases hF : OnFacet m l x
      · rcases lt_trichotomy (l x) 0 with hx | hx | hx
        · exact absurd (onFacet_pos_unique (generic_neg hgen) (by simpa using hx)
            (by simpa using hk) (onFacet_neg.2 hF) (onFacet_neg.2 Fk)) hxk
        · rw [hx, sign_zero]; simp
        · exact absurd (onFacet_pos_unique hgen hx hj hF Fj) hxj
      · exact term0 x hF
  · refine Finset.sum_eq_zero fun x _ => ?_
    by_cases hF : OnFacet m l x
    · rcases lt_trichotomy (l x) 0 with hx | hx | hx
      · obtain ⟨k, hk, Fk⟩ := exists_onFacet_neg_of_pos hneg' (onFacet_neg.2 hF)
        exact absurd ⟨k, by simpa using hk, onFacet_neg.1 Fk⟩ hA
      · rw [hx, sign_zero]; simp
      · exact absurd ⟨x, hx, hF⟩ hA
    · exact term0 x hF

/-! ### Over `ℝ` -/

theorem onFacet_iff_real {m l : ι → ℝ} {j : ι} :
    OnFacet m l j ↔ ∃ t : ℝ, m j + t * l j = 0 ∧ ∀ i, 0 ≤ m i + t * l i := by
  constructor
  · rintro ⟨s, t, hs, h0, h⟩
    refine ⟨t / s, ?_, fun i => ?_⟩
    · have : s * (m j + t / s * l j) = 0 := by rw [mul_add, ← mul_assoc, mul_div_cancel₀ _ hs.ne']; exact h0
      exact (mul_eq_zero.1 this).resolve_left hs.ne'
    · have : 0 ≤ s * (m i + t / s * l i) := by
        rw [mul_add, ← mul_assoc, mul_div_cancel₀ _ hs.ne']; exact h i
      exact (mul_nonneg_iff_of_pos_left hs).1 this
  · rintro ⟨t, h0, h⟩
    exact ⟨1, t, one_pos, by rw [one_mul]; exact h0, fun i => by rw [one_mul]; exact h i⟩

theorem generic_of_real {m l : ι → ℝ}
    (hgen : ∀ i j, i ≠ j → ∀ t : ℝ, m i + t * l i = 0 → m j + t * l j ≠ 0) : Generic m l := by
  intro i j hij s t hs h1 h2
  refine hgen i j hij (t / s) ?_ ?_
  · have : s * (m i + t / s * l i) = 0 := by rw [mul_add, ← mul_assoc, mul_div_cancel₀ _ hs.ne']; exact h1
    exact (mul_eq_zero.1 this).resolve_left hs.ne'
  · have : s * (m j + t / s * l j) = 0 := by rw [mul_add, ← mul_assoc, mul_div_cancel₀ _ hs.ne']; exact h2
    exact (mul_eq_zero.1 this).resolve_left hs.ne'

end QOU.HyperbolicVolume
