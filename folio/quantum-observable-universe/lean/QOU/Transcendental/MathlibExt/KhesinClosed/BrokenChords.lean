import QOU.Transcendental.MathlibExt.KhesinClosed.SmoothChart
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Group.Prod
import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional

/-!
# Broken chords with independent break points are disjoint

Two chords in `ℝ³`, from `u` to `v` and from `u'` to `v'`, are broken at the points `a + s b` and
`a + s' b`. If `s ≠ s'` and the ends of one chord differ from the ends of the other, then for almost
all `(a, b)` the two broken chords do not meet (`ae_disjoint_brokenChord`). Straight chords can
all meet at one point, for a set of ends of positive measure; see `KhesinCorrected`.

Archimedean step: T2 a proper affine subspace of `ℝ³` is a null set
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set

/-- The chord from `u` to `v`, broken at `m`. -/
def brokenChord (u m v : R3) : Set R3 := segment ℝ u m ∪ segment ℝ v m

/-- If the segments `[u, m]` and `[w, n]` meet and `u` is not on `[w, n]`, then `m` lies in the
affine span of `u`, `w` and `n`. -/
lemma mem_affineSpan_of_meet {u m w n q : R3} (h1 : q ∈ segment ℝ u m) (h2 : q ∈ segment ℝ w n)
    (hu : u ∉ segment ℝ w n) : m ∈ affineSpan ℝ ({u, w, n} : Set R3) := by
  have hq : q ∈ affineSpan ℝ ({u, w, n} : Set R3) := by
    refine affineSpan_mono ℝ (subset_insert u {w, n}) ?_
    rw [← convexHull_pair] at h2
    exact convexHull_subset_affineSpan _ h2
  have hu' : u ∈ affineSpan ℝ ({u, w, n} : Set R3) := subset_affineSpan ℝ _ (mem_insert _ _)
  rw [segment_eq_image_lineMap] at h1
  obtain ⟨r, -, rfl⟩ := h1
  have hr : r ≠ 0 := by
    rintro rfl
    exact hu (by simpa using h2)
  have := AffineMap.lineMap_mem r⁻¹ hu' hq
  have e : AffineMap.lineMap u (AffineMap.lineMap u m r) r⁻¹ = m := by
    simp [AffineMap.lineMap_apply, smul_smul, inv_mul_cancel₀ hr]
  rwa [e] at this

/-- The affine span of a finite set of at most three points is a null set of `ℝ³`. -/
lemma volume_affineSpan_eq_zero (s : Finset R3) (hs : s.card ≤ 3) :
    volume (affineSpan ℝ (s : Set R3) : Set R3) = 0 := by
  refine Measure.addHaar_affineSubspace volume _ fun h => ?_
  rcases s.eq_empty_or_nonempty with rfl | hne
  · simp at h
  have h1 : vectorSpan ℝ (s : Set R3) = ⊤ := by
    rw [← direction_affineSpan, h, AffineSubspace.direction_top]
  have h3 : Module.finrank ℝ (vectorSpan ℝ (s : Set R3)) + 1 ≤ s.card := by
    have hp := hne.card_pos
    have h2 := finrank_vectorSpan_image_finset_le ℝ (id : R3 → R3) s
      (n := s.card - 1) (by omega)
    rw [Finset.image_id] at h2
    omega
  rw [h1, finrank_top, Module.finrank_fin_fun] at h3
  omega

lemma isClosed_meet (u w : R3) :
    IsClosed {p : R3 × R3 | ¬ Disjoint (segment ℝ u p.1) (segment ℝ w p.2)} := by
  have h : {p : R3 × R3 | ¬ Disjoint (segment ℝ u p.1) (segment ℝ w p.2)} =
      Prod.snd '' {r : (Icc (0 : ℝ) 1 × Icc (0 : ℝ) 1) × (R3 × R3) |
        AffineMap.lineMap u r.2.1 (r.1.1 : ℝ) = AffineMap.lineMap w r.2.2 (r.1.2 : ℝ)} := by
    ext p
    simp only [mem_setOf_eq, not_disjoint_iff, segment_eq_image_lineMap, mem_image, Prod.exists,
      Subtype.exists]
    constructor
    · rintro ⟨q, ⟨s, hs, rfl⟩, t, ht, e⟩
      exact ⟨s, hs, t, ht, p.1, p.2, e.symm, rfl⟩
    · rintro ⟨s, hs, t, ht, a, b, e, rfl⟩
      exact ⟨_, ⟨s, hs, rfl⟩, t, ht, e.symm⟩
  rw [h]
  refine isClosedMap_snd_of_compactSpace _ (isClosed_eq ?_ ?_) <;>
  · simp only [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add]
    fun_prop

/-- Two segments from different points to independent end points do not meet, almost always. -/
lemma ae_disjoint_segment {u w : R3} (h : u ≠ w) :
    ∀ᵐ p : R3 × R3, Disjoint (segment ℝ u p.1) (segment ℝ w p.2) := by
  have hc := isClosed_meet u w
  rw [ae_iff, Measure.volume_eq_prod, Measure.measure_prod_null hc.measurableSet]
  have h1 : ∀ᵐ m : R3, m ∉ (affineSpan ℝ (({u, w, w} : Finset R3) : Set R3) : Set R3) :=
    measure_eq_zero_iff_ae_notMem.1 (volume_affineSpan_eq_zero _ Finset.card_le_three)
  filter_upwards [h1] with m hm
  have hw : w ∉ segment ℝ u m := fun hw => hm <| by
    have := mem_affineSpan_of_meet hw (right_mem_segment ℝ w w) (by simpa using h)
    simpa using this
  refine measure_mono_null (fun n hn => ?_)
    (volume_affineSpan_eq_zero ({w, u, m} : Finset R3) Finset.card_le_three)
  obtain ⟨q, h2, h3⟩ := not_disjoint_iff.1 hn
  simpa using mem_affineSpan_of_meet h3 h2 hw

/-- For independent break points two broken chords with different ends do not meet. -/
lemma ae_disjoint_brokenChord_prod {u v u' v' : R3} (h1 : u ≠ u') (h2 : u ≠ v') (h3 : v ≠ u')
    (h4 : v ≠ v') :
    ∀ᵐ p : R3 × R3, Disjoint (brokenChord u p.1 v) (brokenChord u' p.2 v') := by
  filter_upwards [ae_disjoint_segment h1, ae_disjoint_segment h2, ae_disjoint_segment h3,
    ae_disjoint_segment h4] with p a b c d
  exact disjoint_union_left.2 ⟨disjoint_union_right.2 ⟨a, b⟩, disjoint_union_right.2 ⟨c, d⟩⟩

/-- The two break points `(a + s b, a + s' b)`, as a function of `(a, b)`. -/
noncomputable def breakPoints (s s' : ℝ) : (R3 × R3) →ₗ[ℝ] R3 × R3 :=
  (LinearMap.fst ℝ R3 R3 + s • LinearMap.snd ℝ R3 R3).prod
    (LinearMap.fst ℝ R3 R3 + s' • LinearMap.snd ℝ R3 R3)

lemma breakPoints_injective {s s' : ℝ} (h : s ≠ s') : Function.Injective (breakPoints s s') := by
  rw [injective_iff_map_eq_zero]
  rintro ⟨a, b⟩ e
  have e1 : a + s • b = 0 := congrArg Prod.fst e
  have e2 : a + s' • b = 0 := congrArg Prod.snd e
  have e3 : (s - s') • b = 0 := by
    rw [sub_smul, ← add_sub_add_left_eq_sub _ _ a, e1, e2, sub_zero]
  have hb : b = 0 := (smul_eq_zero.1 e3).resolve_left (sub_ne_zero.2 h)
  subst hb
  simpa using e1

/-- **Broken chords.** If the two chords have different ends and `s ≠ s'`, then for almost all
`(a, b)` the chords broken at `a + s b` and `a + s' b` do not meet. -/
theorem ae_disjoint_brokenChord {u v u' v' : R3} (h1 : u ≠ u') (h2 : u ≠ v') (h3 : v ≠ u')
    (h4 : v ≠ v') {s s' : ℝ} (hs : s ≠ s') :
    ∀ᵐ p : R3 × R3, Disjoint (brokenChord u (p.1 + s • p.2) v)
      (brokenChord u' (p.1 + s' • p.2) v') := by
  have hdet : LinearMap.det (breakPoints s s') ≠ 0 := fun h0 =>
    (LinearMap.bot_lt_ker_of_det_eq_zero h0).ne'
      (LinearMap.ker_eq_bot.2 (breakPoints_injective hs))
  have h := ae_iff.1 (ae_disjoint_brokenChord_prod h1 h2 h3 h4)
  rw [Measure.volume_eq_prod] at h ⊢
  haveI : ((volume : Measure R3).prod (volume : Measure R3)).IsAddHaarMeasure :=
    Measure.prod.instIsAddHaarMeasure _ _
  have := Measure.addHaar_preimage_linearMap ((volume : Measure R3).prod volume) hdet
    {p | ¬ Disjoint (brokenChord u p.1 v) (brokenChord u' p.2 v')}
  rw [h, mul_zero] at this
  exact ae_iff.2 this

end MathlibExt.KhesinClosed
