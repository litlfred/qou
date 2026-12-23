/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.CrossingNumberLeChords
import QOU.Transcendental.MathlibExt.TripleChordNull
import QOU.Transcendental.MathlibExt.PointLineDirNull
import Mathlib.MeasureTheory.Function.Floor

/-!
# The crossing number of a knot polygon is at most its average crossing number

For a knot polygon `P` with its piecewise-linear parameter `x(s) = P.param s` (one unit of `s`
per edge) the Gauss integral

`∫∫ |det(x'(s), x'(t), x(t) - x(s))| / ‖x(t) - x(s)‖³ ds dt`,

taken over pairs of points inside two distinct edges, is at least `4π` times the crossing number
of the knot type of `P` (`crossingNumber_mul_le_lintegral_gauss`; `4π` is the area of the unit
sphere, written `volume.toSphere univ`).

The Gauss map `u(s, t) = (x(t) - x(s))/‖x(t) - x(s)‖` sends a pair to the direction of its chord.
By the area formula (`lintegral_toSphere_encard_gauss_eq`) the Gauss integral is the integral over
the sphere of the number of pairs with chord direction `v`. Away from a null set of directions
(horizontal ones, those through a vertex, `toSphere_setOf_pointLine_eq_zero`, and those through
three points, `toSphere_setOf_tripleChord_eq_zero`) the projection along `v` is a diagram of the
knot type, and each of its crossings is a chord in direction `v`
(`crossingNumber_knotOf_le_encard_chords`). So the number of pairs is at least the crossing number
for almost every `v`, and integrating over the sphere gives the bound. For `v₂ < 0` the projection
along `-v` is used and the pairs are swapped.

Archimedean step: T3 crossingNumber_mul_le_lintegral_gauss

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open MeasureTheory Set Fin.CommRing
open scoped ENNReal

/-- **`4π` times the crossing number of a knot polygon is at most its Gauss integral.** -/
theorem crossingNumber_mul_le_lintegral_gauss {P : Polygon ℝ (Fin 3 → ℝ)} (hP : P.IsSimple) :
    (crossingNumber (⟦knotOf P hP⟧ : Quotient (deltaSetoid (𝕜 := ℝ) (E := Fin 3 → ℝ))) : ℝ≥0∞) *
        (volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere univ ≤
      ∫⁻ q in {q : ℝ × ℝ | q.1 ∈ Ico (0 : ℝ) ((P.n + 1 : ℕ) : ℝ) ∧
          q.2 ∈ Ico (0 : ℝ) ((P.n + 1 : ℕ) : ℝ) ∧ Int.fract q.1 ≠ 0 ∧ Int.fract q.2 ≠ 0 ∧
          P.idx q.1 ≠ P.idx q.2},
        ENNReal.ofReal (|(EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det
          ![WithLp.toLp 2 (P.v (P.next (P.idx q.1)) - P.v (P.idx q.1)),
            WithLp.toLp 2 (P.v (P.next (P.idx q.2)) - P.v (P.idx q.2)),
            WithLp.toLp 2 (P.param q.2) - WithLp.toLp 2 (P.param q.1)]| /
          ‖WithLp.toLp 2 (P.param q.2) - WithLp.toLp 2 (P.param q.1)‖ ^ 3) := by
  set U : Set (ℝ × ℝ) := {q : ℝ × ℝ | q.1 ∈ Ico (0 : ℝ) ((P.n + 1 : ℕ) : ℝ) ∧
      q.2 ∈ Ico (0 : ℝ) ((P.n + 1 : ℕ) : ℝ) ∧ Int.fract q.1 ≠ 0 ∧ Int.fract q.2 ≠ 0 ∧
      P.idx q.1 ≠ P.idx q.2} with hUdef
  let x : ℝ → EuclideanSpace ℝ (Fin 3) := fun s => WithLp.toLp 2 (P.param s)
  let x' : ℝ → EuclideanSpace ℝ (Fin 3) := fun s =>
    WithLp.toLp 2 (P.v (P.next (P.idx s)) - P.v (P.idx s))
  have hidx : Measurable fun s : ℝ => P.idx s :=
    (measurable_of_countable (fun z : ℤ => (z : Fin (P.n + 1)))).comp Int.measurable_floor
  have hU : MeasurableSet U :=
    (measurableSet_Ico.preimage measurable_fst).inter ((measurableSet_Ico.preimage
        measurable_snd).inter
      (((measurableSet_eq_fun (measurable_fract.comp measurable_fst) measurable_const).compl).inter
      (((measurableSet_eq_fun (measurable_fract.comp measurable_snd) measurable_const).compl).inter
      (measurableSet_eq_fun_of_countable (hidx.comp measurable_fst) (hidx.comp
          measurable_snd)).compl)))
  have hx : ∀ s : ℝ, Int.fract s ≠ 0 → HasDerivAt x (x' s) s := by
    intro s hs
    have hk : (⌊s⌋ : ℝ) < s := lt_of_le_of_ne (Int.floor_le s) (fun h => hs (by
      rw [Int.fract, ← h]; simp))
    have hev : (fun y => WithLp.toLp 2 (P.v (P.idx s)) + (y - ⌊s⌋) • x' s) =ᶠ[nhds s] x := by
      filter_upwards [isOpen_Ioo.mem_nhds ⟨hk, Int.lt_floor_add_one s⟩] with y hy
      have hfl : ⌊y⌋ = ⌊s⌋ := Int.floor_eq_iff.mpr ⟨hy.1.le, hy.2⟩
      have hi : P.idx y = P.idx s := by simp only [Polygon.idx, hfl]
      simp only [x, x', Polygon.param, hi, Int.fract, hfl, WithLp.toLp_add, WithLp.toLp_smul]
    refine HasDerivAt.congr_of_eventuallyEq ?_ hev.symm
    convert (((hasDerivAt_id s).sub_const (⌊s⌋ : ℝ)).smul_const (x' s)).const_add
      (WithLp.toLp 2 (P.v (P.idx s))) using 1
    simp
  have hne : ∀ q ∈ U, x q.2 ≠ x q.1 := by
    rintro q ⟨h1, h2, -, -, hi⟩ h
    have := hP.param_injOn h2 h1 (WithLp.toLp_injective 2 h)
    exact hi (by rw [this])
  have G := (MathlibExt.lintegral_toSphere_encard_gauss_eq hU (fun q hq => hx q.1 hq.2.2.1)
    (fun q hq => hx q.2 hq.2.2.2.1) hne).1
  rw [← G, ← lintegral_const]
  refine lintegral_mono_ae ?_
  -- the bad directions: horizontal, through a vertex, or through three points
  let e : Fin (P.n + 1) → EuclideanSpace ℝ (Fin 3) := fun i =>
    WithLp.toLp 2 (P.v (P.next i) - P.v i)
  let p : Fin (P.n + 1) → EuclideanSpace ℝ (Fin 3) := fun i => WithLp.toLp 2 (P.v i)
  have he0 : ∀ i, e i ≠ 0 := fun i h => (P.next_ne i) (hP.1 (by
    have := congrArg WithLp.ofLp h; simpa [e, sub_eq_zero] using this))
  let S2 := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
  let B0 : Set S2 := {v | (v : EuclideanSpace ℝ (Fin 3)) 2 = 0}
  let Bpl : Fin (P.n + 1) → Fin (P.n + 1) → Set S2 := fun k j =>
    {v | ∃ t : ℝ, p j + t • e j ≠ p k ∧
      ∃ l : ℝ, (p j + t • e j) - p k = l • (v : EuclideanSpace ℝ (Fin 3))}
  let Btr : Fin (P.n + 1) → Fin (P.n + 1) → Fin (P.n + 1) → Set S2 := fun i j k =>
    {v | ∃ s t r : ℝ, p i + s • e i ≠ p j + t • e j ∧ p i + s • e i ≠ p k + r • e k ∧
      p j + t • e j ≠ p k + r • e k ∧
      (∃ l : ℝ, (p j + t • e j) - (p i + s • e i) = l • (v : EuclideanSpace ℝ (Fin 3))) ∧
      (∃ m : ℝ, (p k + r • e k) - (p i + s • e i) = m • (v : EuclideanSpace ℝ (Fin 3)))}
  have hunit : ∀ V : EuclideanSpace ℝ (Fin 3), ‖V‖ = 1 → ∀ k : ℝ, 0 < k →
      ‖k • V‖⁻¹ • (k • V) = V := fun V hv k hk => by
    rw [norm_smul, hv, mul_one, Real.norm_eq_abs, abs_of_pos hk, smul_smul,
      inv_mul_cancel₀ hk.ne', one_smul]
  have hV0 : ∀ V : EuclideanSpace ℝ (Fin 3), ‖V‖ = 1 → ¬ (V 0 = 0 ∧ V 1 = 0 ∧ V 2 = 0) := by
    rintro V hV ⟨h0, h1, h2⟩
    have : V = 0 := by ext i; fin_cases i <;> simp [h0, h1, h2]
    rw [this, norm_zero] at hV; exact zero_ne_one hV
  have hB0 : (volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere B0 = 0 := by
    let b1 : EuclideanSpace ℝ (Fin 3) := EuclideanSpace.single 0 1
    let b2 : EuclideanSpace ℝ (Fin 3) := EuclideanSpace.single 1 1
    refine measure_mono_null ?_ (measure_union_null
      (MathlibExt.toSphere_setOf_pointLine_eq_zero 0 b1 b2)
      (MathlibExt.toSphere_setOf_pointLine_eq_zero 0 b2 b1))
    intro v hv
    have hv1 : ‖(v : EuclideanSpace ℝ (Fin 3))‖ = 1 := norm_eq_of_mem_sphere v
    have hv2 : (v : EuclideanSpace ℝ (Fin 3)) 2 = 0 := hv
    by_cases h0 : (v : EuclideanSpace ℝ (Fin 3)) 0 = 0
    · have h1 : (v : EuclideanSpace ℝ (Fin 3)) 1 ≠ 0 := fun h1 => hV0 _ hv1 ⟨h0, h1, hv2⟩
      right
      refine ⟨0, ?_, ((v : EuclideanSpace ℝ (Fin 3)) 1)⁻¹, ?_⟩
      · intro h; have := congrArg (fun z : EuclideanSpace ℝ (Fin 3) => z 1) h
        simp [b2] at this
      · ext i; fin_cases i <;> simp [b1, b2, h0, hv2, h1, EuclideanSpace.single_apply]
    · left
      refine ⟨(v : EuclideanSpace ℝ (Fin 3)) 1 / (v : EuclideanSpace ℝ (Fin 3)) 0, ?_,
        ((v : EuclideanSpace ℝ (Fin 3)) 0)⁻¹, ?_⟩
      · intro h; have := congrArg (fun z : EuclideanSpace ℝ (Fin 3) => z 0) h
        simp [b1, b2] at this
      · ext i; fin_cases i <;> simp [b1, b2, h0, hv2, EuclideanSpace.single_apply]
        field_simp
  have hB : (volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere
      (B0 ∪ (⋃ k, ⋃ j, Bpl k j) ∪ ⋃ i, ⋃ j, ⋃ k, Btr i j k) = 0 :=
    measure_union_null (measure_union_null hB0 (measure_iUnion_null fun k =>
      measure_iUnion_null fun j => MathlibExt.toSphere_setOf_pointLine_eq_zero (p k) (p j) (e j)))
      (measure_iUnion_null fun i => measure_iUnion_null fun j => measure_iUnion_null fun k =>
        MathlibExt.toSphere_setOf_tripleChord_eq_zero (p i) (e i) (p j) (e j) (p k) (e k) (he0 k))
  -- points of the polygon lie on the edge lines
  have hcar : ∀ y ∈ P.carrier, ∃ j : Fin (P.n + 1), ∃ t : ℝ, WithLp.toLp 2 y = p j + t • e j := by
    intro y hy
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    rw [Polygon.edge, segment_eq_image'] at hj
    obtain ⟨t, -, rfl⟩ := hj
    exact ⟨j, t, by simp [p, e]⟩
  have hparw : ∀ w : Fin 3 → ℝ, 0 < w 2 → ∀ a b : Fin 3 → ℝ,
      pr (shear w 1 a) = pr (shear w 1 b) → a - b = ((a 2 - b 2) / w 2) • w := by
    intro w hw a b h
    obtain ⟨h0, h1⟩ := (pr_shear_one_eq_iff (v := w) (x := a) b).mp h
    funext i
    fin_cases i
    · show a 0 - b 0 = (a 2 - b 2) / w 2 * w 0; field_simp; linear_combination h0
    · show a 1 - b 1 = (a 2 - b 2) / w 2 * w 1; field_simp; linear_combination h1
    · show a 2 - b 2 = (a 2 - b 2) / w 2 * w 2; field_simp
  let u : ℝ × ℝ → EuclideanSpace ℝ (Fin 3) := fun q => ‖x q.2 - x q.1‖⁻¹ • (x q.2 - x q.1)
  refine (ae_iff).mpr (measure_mono_null ?_ hB)
  intro v hbad
  by_contra hgood
  apply hbad
  simp only [mem_union, mem_iUnion, not_or, not_exists] at hgood
  obtain ⟨⟨h0, hpl⟩, htr⟩ := hgood
  set V : EuclideanSpace ℝ (Fin 3) := (v : EuclideanSpace ℝ (Fin 3)) with hVdef
  have hv1 : ‖V‖ = 1 := norm_eq_of_mem_sphere v
  have claim : ∀ (w : Fin 3 → ℝ) (c : ℝ) (g : ℝ × ℝ → ℝ × ℝ), 0 < w 2 →
      WithLp.toLp 2 w = c • V → Function.Injective g → (∀ q ∈ U, g q ∈ U) →
      (∀ q : ℝ × ℝ, ∀ l : ℝ, 0 < l → x q.2 - x q.1 = l • WithLp.toLp 2 w → u (g q) = V) →
      (crossingNumber (⟦knotOf P hP⟧ : Quotient (deltaSetoid (𝕜 := ℝ) (E := Fin 3 → ℝ))) :
        ℝ≥0∞) ≤ ((U ∩ u ⁻¹' {V}).encard : ℝ≥0∞) := by
    intro w c g hw hwc hg hgU hgu
    have hlin : ∀ z : Fin 3 → ℝ, ∀ l : ℝ, z = l • w → WithLp.toLp 2 z = (l * c) • V := by
      rintro z l rfl; rw [WithLp.toLp_smul, hwc, smul_smul]
    obtain ⟨hcr, hint⟩ := crossingNumber_knotOf_le_encard_chords hP hw
      (fun k y hy l hl => by
        by_contra hne
        obtain ⟨j, t, hjt⟩ := hcar y hy
        refine hpl k j ⟨t, ?_, l * c, ?_⟩
        · rw [← hjt]; exact fun h => hne (WithLp.toLp_injective 2 h)
        · rw [← hjt, show p k = WithLp.toLp 2 (P.v k) from rfl, ← WithLp.toLp_sub]
          exact hlin _ _ hl)
      (fun a ha b hb z hz ⟨l, hl⟩ ⟨m, hm⟩ => by
        by_contra hne
        simp only [not_or] at hne
        obtain ⟨hab, haz, hbz⟩ := hne
        obtain ⟨i, s, his⟩ := hcar a ha
        obtain ⟨j, t, hjt⟩ := hcar b hb
        obtain ⟨k, r, hkr⟩ := hcar z hz
        refine htr i j k ⟨s, t, r, ?_, ?_, ?_, ⟨l * c, ?_⟩, ⟨m * c, ?_⟩⟩
        · rw [← his, ← hjt]; exact fun h => hab (WithLp.toLp_injective 2 h)
        · rw [← his, ← hkr]; exact fun h => haz (WithLp.toLp_injective 2 h)
        · rw [← hjt, ← hkr]; exact fun h => hbz (WithLp.toLp_injective 2 h)
        · rw [← his, ← hjt, ← WithLp.toLp_sub]; exact hlin _ _ hl
        · rw [← his, ← hkr, ← WithLp.toLp_sub]; exact hlin _ _ hm)
    rw [← ENat.toENNReal_coe, ENat.toENNReal_le]
    refine hcr.trans (encard_le_encard_of_injOn (f := g) ?_ hg.injOn)
    rintro q hq
    have hqU : q ∈ U := ⟨hq.1, hq.2.1, hint q hq⟩
    refine ⟨hgU q hqU, ?_⟩
    obtain ⟨-, -, hpr, hlt⟩ := hq
    have hd := hparw w hw _ _ hpr.symm
    have hl : 0 < (P.param q.2 2 - P.param q.1 2) / w 2 :=
      div_pos (sub_pos.mpr (by simpa using hlt)) hw
    refine hgu q _ hl ?_
    show WithLp.toLp 2 (P.param q.2) - WithLp.toLp 2 (P.param q.1) = _
    rw [← WithLp.toLp_sub, hd, WithLp.toLp_smul]
  rcases lt_or_gt_of_ne h0 with hneg | hpos
  · refine claim (-WithLp.ofLp V) (-1) Prod.swap (by simpa using neg_pos.mpr hneg)
      (by simp) Prod.swap_injective (fun q hq => ⟨hq.2.1, hq.1, hq.2.2.2.1, hq.2.2.1,
        Ne.symm hq.2.2.2.2⟩) (fun q l hl h => ?_)
    show ‖x q.1 - x q.2‖⁻¹ • (x q.1 - x q.2) = V
    rw [← neg_sub, h, WithLp.toLp_neg, WithLp.toLp_ofLp,
      show -(l • -V) = l • V by rw [smul_neg, neg_neg]]
    exact hunit V hv1 l hl
  · refine claim (WithLp.ofLp V) 1 id (by simpa using hpos) (by simp) Function.injective_id
      (fun q hq => hq) (fun q l hl h => ?_)
    show ‖x q.2 - x q.1‖⁻¹ • (x q.2 - x q.1) = V
    rw [h, WithLp.toLp_ofLp]
    exact hunit V hv1 l hl

end QOU.MathlibExt.PL
