import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.SumOverTiling
import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.MeasurableSetPlacedTet
import QOU.Transcendental.MassTheory.BlochWignerLobachevskyLowerHalf
import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance
import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.BlochDOfReal

/-!
# The volume of `ℍ³/Γ` is the signed sum of `D` over a signed ideal tiling

Content sibling of `prop:thurston-volume-additivity`: the signed form of
`quotientVolume_eq_sum_D`. A shape `z` with `Im z < 0` is a negatively oriented
tetrahedron: as a set it is the tetrahedron of shape `z̄`, counted with sign `-1`. A shape
on the real axis is flat and counted with sign `0`. The tiling condition is that the
signed indicator functions add up to the indicator of a fundamental domain almost
everywhere (the pseudo-developing map has degree one). Under it,
`Vol(ℍ³/Γ) = Σᵢ D(zᵢ)`, with `D` the Bloch–Wigner function, odd under conjugation and zero
on the real axis.

That a solution of the gluing and completeness equations gives such a tiling (degree one)
is the input of [neumann-zagier1985] and [francaviglia2003, §2]; here it is the defining
property of a signed ideal tiling, not a hypothesis on top of one.

Archimedean step: T3 `quotientVolume_eq_signed_sum_D`
Ref: [neumann-zagier1985] [francaviglia2003] §2
-/

namespace QOU.Archimedean.ThurstonVolumeAdditivity

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Archimedean.FiveTermProof
open _root_.BlochWignerLobachevsky

attribute [local instance] mobiusAction

/-- The upper-half-plane representative of a shape: `z` if `Im z > 0`, else `z̄`. -/
noncomputable def upperShape (z : ℂ) : ℂ := if 0 < z.im then z else (starRingEnd ℂ) z

/-- The orientation sign of a shape: `+1`, `-1` or `0` (flat) as `Im z` is positive,
negative or zero. -/
noncomputable def shapeSign (z : ℂ) : ℝ := (SignType.sign z.im : ℝ)

/-- **A signed ideal tiling of `ℍ³/Γ`**: finitely many placed ideal tetrahedra, the `i`-th
being the tetrahedron of the upper representative of its shape `zᵢ`, whose indicators,
weighted by the orientation signs of the `zᵢ`, add up almost everywhere to the indicator of
a fundamental domain of `Γ`. A geometric ideal tiling (`IdealTiling`) is the case where
every sign is `+1`. -/
structure SignedIdealTiling (Γ : Subgroup SL2C) (ι : Type*) [Fintype ι] where
  /-- The isometry placing the `i`-th tetrahedron. -/
  place : ι → SL2C
  /-- The base angle of the `i`-th tetrahedron. -/
  base : ι → ℝ
  /-- The shape parameter of the `i`-th tetrahedron, in `ℂ`. -/
  shape : ι → ℂ
  /-- The fundamental domain the signed tetrahedra cover. -/
  domain : Set (Fin 3 → ℝ)
  isFundamentalDomain : IsFundamentalDomain Γ domain hypVolume
  /-- Degree one: the signed tetrahedra cover the domain once, almost everywhere. -/
  degree_one : (fun x => ∑ i, shapeSign (shape i) *
      (placedTet (place i) (base i) (upperShape (shape i))).indicator (fun _ => (1 : ℝ)) x)
    =ᵐ[hypVolume] domain.indicator fun _ => (1 : ℝ)

lemma upperShape_im_pos {z : ℂ} (hz : z.im ≠ 0) : 0 < (upperShape z).im := by
  unfold upperShape
  split_ifs with h
  · exact h
  · rw [Complex.conj_im]; exact neg_pos.2 (lt_of_le_of_ne (not_lt.1 h) hz)

/-- One signed tetrahedron contributes `D(z)`. -/
lemma shapeSign_mul_lob_upperShape (z : ℂ) :
    shapeSign z * BlochWigner_lob (upperShape z) = blochD z := by
  rcases lt_trichotomy z.im 0 with h | h | h
  · have hn : ¬ 0 < z.im := not_lt.2 h.le
    simp only [shapeSign, upperShape, hn, if_false, sign_neg h, SignType.coe_neg,
      SignType.coe_one, neg_one_mul]
    exact (blochD_eq_neg_lob_conj h).symm
  · have hz : z = ((z.re : ℝ) : ℂ) := Complex.ext (by simp) (by simp [h])
    simp only [shapeSign, h, sign_zero, SignType.coe_zero, zero_mul]
    rw [hz, blochD_ofReal]
  · simp only [shapeSign, upperShape, h, if_true, sign_pos h, SignType.coe_one, one_mul]
    exact (blochD_eq_lob h).symm

/-- **Signed additivity.** `Vol(ℍ³/Γ) = Σᵢ D(zᵢ)` for every signed ideal tiling of `ℍ³/Γ`,
negatively oriented tetrahedra counting negatively and flat ones not at all; in particular
the signed sum is non-negative. -/
theorem quotientVolume_eq_signed_sum_D (Γ : Subgroup SL2C) [Countable Γ] {ι : Type*}
    [Fintype ι] (T : SignedIdealTiling Γ ι) :
    0 ≤ ∑ i, blochD (T.shape i) ∧
      quotientVolume Γ = ENNReal.ofReal (∑ i, blochD (T.shape i)) := by
  set R : ι → Set (Fin 3 → ℝ) := fun i =>
    placedTet (T.place i) (T.base i) (upperShape (T.shape i)) with hR
  -- Each signed term is integrable, with integral `D(zᵢ)`.
  have hterm : ∀ i, Integrable (fun x => shapeSign (T.shape i) *
        (R i).indicator (fun _ => (1 : ℝ)) x) hypVolume ∧
      ∫ x, shapeSign (T.shape i) * (R i).indicator (fun _ => (1 : ℝ)) x ∂hypVolume
        = blochD (T.shape i) := by
    intro i
    by_cases h0 : (T.shape i).im = 0
    · have hs : shapeSign (T.shape i) = 0 := by simp [shapeSign, h0]
      refine ⟨by simp [hs], ?_⟩
      rw [← shapeSign_mul_lob_upperShape, hs]; simp
    · have hm := measurableSet_placedTet (T.place i) (T.base i) (upperShape (T.shape i))
      have hvol := hypVolume_placedTet (T.place i) (T.base i) (upperShape_im_pos h0)
      have hfin : hypVolume (R i) ≠ ⊤ := by rw [hR]; simp only; rw [hvol]; exact ENNReal.ofReal_ne_top
      have hint : Integrable ((R i).indicator fun _ => (1 : ℝ)) hypVolume :=
        (integrable_indicator_iff hm).2 (integrableOn_const hfin)
      refine ⟨hint.const_mul _, ?_⟩
      rw [integral_const_mul]
      change shapeSign _ * ∫ a, (R i).indicator 1 a ∂hypVolume = _
      rw [integral_indicator_one hm, Measure.real, hvol, ENNReal.toReal_ofReal (QOU.Archimedean.BlochWignerNonneg.blochWigner_lob_nonneg
        (upperShape_im_pos h0))]
      exact shapeSign_mul_lob_upperShape _
  have hsumInt : Integrable (fun x => ∑ i, shapeSign (T.shape i) *
      (R i).indicator (fun _ => (1 : ℝ)) x) hypVolume :=
    integrable_finset_sum _ fun i _ => (hterm i).1
  have hsumEq : ∫ x, (∑ i, shapeSign (T.shape i) * (R i).indicator (fun _ => (1 : ℝ)) x)
      ∂hypVolume = ∑ i, blochD (T.shape i) := by
    rw [integral_finset_sum _ fun i _ => (hterm i).1]
    exact Finset.sum_congr rfl fun i _ => (hterm i).2
  -- The domain has finite volume, equal to that integral (via a measurable a.e. copy).
  set D := toMeasurable hypVolume T.domain with hD
  have hDm : MeasurableSet D := measurableSet_toMeasurable _ _
  have hDae : (D.indicator fun _ => (1 : ℝ)) =ᵐ[hypVolume] T.domain.indicator fun _ => 1 :=
    indicator_ae_eq_of_ae_eq_set T.isFundamentalDomain.nullMeasurableSet.toMeasurable_ae_eq
  have hcov := T.degree_one.trans hDae.symm
  have hDint : Integrable (D.indicator fun _ => (1 : ℝ)) hypVolume := hsumInt.congr hcov
  have hDvol : hypVolume D = hypVolume T.domain := measure_toMeasurable _
  have hFfin : hypVolume D ≠ ⊤ :=
    ((integrableOn_const_iff (C := (1 : ℝ))).1 ((integrable_indicator_iff hDm).1 hDint)
      |>.resolve_left (by simp)).ne
  have hval : (hypVolume D).toReal = ∑ i, blochD (T.shape i) := by
    rw [← hsumEq, integral_congr_ae hcov]
    change _ = ∫ a, D.indicator 1 a ∂hypVolume
    rw [integral_indicator_one hDm]
    rfl
  refine ⟨hval ▸ ENNReal.toReal_nonneg, ?_⟩
  rw [quotientVolume, T.isFundamentalDomain.covolume_eq_volume, ← hDvol, ← hval,
    ENNReal.ofReal_toReal hFfin]

end QOU.Archimedean.ThurstonVolumeAdditivity
