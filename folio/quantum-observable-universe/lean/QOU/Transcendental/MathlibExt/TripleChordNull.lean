/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussMapAreaFormula
import QOU.Transcendental.MathlibExt.VolumeBilinearZero
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

/-!
# Directions of collinear triples on three lines are null

Fix three lines `x(s) = a + s a'`, `y(t) = b + t b'` and `z(r) = c + r d` in `ℝ³` with `d ≠ 0`.
The set of unit directions `v` in which some three distinct points `x(s), y(t), z(r)` lie on one
line parallel to `v` has measure zero for the surface measure of the sphere
(`toSphere_setOf_tripleChord_eq_zero`). This is the step that makes the projection of a polygonal
knot in almost every direction free of triple points.

The reason is a dimension count. If `x, y, z` are collinear, `y - x` lies in the plane spanned by
`c - x` and `d`, so `P(s, t) = det(c - x(s), d, y(t) - x(s)) = 0`. The `s²` term of `P`
cancels, so `P` is affine-bilinear in `(s, t)`. If `P` is not identically zero its zero set is a
null set of the parameter plane, and the Gauss map `(s, t) ↦ (y - x)/‖y - x‖` sends a null set to
a null set of the sphere (the area formula `lintegral_toSphere_encard_gauss_eq`). If `P` vanishes
identically, its two partial derivatives say that `b'` and `a'` also lie in that plane (for `a'`
through the Lagrange-type identity `hlag`), so all three columns of the Gauss Jacobian
`det(a', b', y - x)` lie in a plane and the Jacobian is zero: the image is again null. The
degenerate cases, where `c - x` or `c - y` is parallel to `d`, force `v = ± d/‖d‖`, two points of
the sphere.

Archimedean step: T3 toSphere_setOf_tripleChord_eq_zero

No `sorry`, no axiom, no empirical input.
-/

namespace MathlibExt

open MeasureTheory Set
open scoped ENNReal

/-- **Collinear triples on three lines occur in a null set of directions.** -/
theorem toSphere_setOf_tripleChord_eq_zero (a a' b b' c d : EuclideanSpace ℝ (Fin 3))
    (hd : d ≠ 0) :
    (volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere
      {v | ∃ s t r : ℝ, a + s • a' ≠ b + t • b' ∧ a + s • a' ≠ c + r • d ∧
        b + t • b' ≠ c + r • d ∧
        (∃ l : ℝ, (b + t • b') - (a + s • a') = l • (v : EuclideanSpace ℝ (Fin 3))) ∧
        (∃ m : ℝ, (c + r • d) - (a + s • a') = m • (v : EuclideanSpace ℝ (Fin 3)))} = 0 := by
  -- coordinates: cross and dot products
  let cr : (Fin 3 → ℝ) → (Fin 3 → ℝ) → Fin 3 → ℝ := fun u v =>
    ![u 1 * v 2 - u 2 * v 1, u 2 * v 0 - u 0 * v 2, u 0 * v 1 - u 1 * v 0]
  let dt : (Fin 3 → ℝ) → (Fin 3 → ℝ) → ℝ := fun u v => u 0 * v 0 + u 1 * v 1 + u 2 * v 2
  have hspan : ∀ A D z : EuclideanSpace ℝ (Fin 3), dt (cr A D) (cr A D) ≠ 0 → dt (cr A D) z = 0 →
      z = (dt z (cr D (cr A D)) / dt (cr A D) (cr A D)) • A +
        (dt z (cr (cr A D) A) / dt (cr A D) (cr A D)) • D := by
    intro A D z hn hz
    have hid : ∀ i, dt (cr A D) (cr A D) * z i = dt z (cr D (cr A D)) * A i +
        dt z (cr (cr A D) A) * D i + dt (cr A D) z * cr A D i := by
      intro i; fin_cases i <;> simp [dt, cr] <;> ring
    ext i
    simp only [PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]
    have := hid i
    rw [hz, zero_mul, add_zero] at this
    field_simp
    linear_combination this
  have hlag : ∀ n n' d α w : Fin 3 → ℝ, n' = n - cr w d → dt d n = 0 →
      dt n' n' * dt n α = dt n n' * dt n' α - dt w n * dt d (cr n' α) := by
    intro n n' d α w hn' hdn
    have key : dt n' n' * dt n α = dt n n' * dt n' α - dt w n * dt d (cr n' α) +
        dt d n * dt w (cr n' α) := by
      subst hn'
      simp only [dt, cr, Pi.sub_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons]
      ring
    rw [key, hdn, zero_mul, add_zero]
  have hsq : ∀ x : EuclideanSpace ℝ (Fin 3), ‖x‖ ^ 2 = dt x x := fun x => by
    rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_three]
    simp only [dt, Real.norm_eq_abs, sq_abs]; ring
  have hpar : ∀ v w : EuclideanSpace ℝ (Fin 3), w ≠ 0 → ‖v‖ = 1 → cr v w = 0 →
      v = ‖w‖⁻¹ • w ∨ v = ‖-w‖⁻¹ • -w := by
    intro v w hw hv hc
    have hww : dt w w = ‖w‖ ^ 2 := (hsq w).symm
    have hwpos : 0 < ‖w‖ := norm_pos_iff.mpr hw
    have hid : ∀ i, dt w w * v i = dt w v * w i + cr w (cr v w) i := by
      intro i; fin_cases i <;> simp [dt, cr] <;> ring
    have hlag : dt v v * dt w w = dt w v ^ 2 + dt (cr v w) (cr v w) := by
      simp only [dt, cr, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]; ring
    have hc0 : ∀ i, cr w (cr v w) i = 0 := by
      intro i; rw [hc]; fin_cases i <;> simp [cr]
    have hvv : dt v v = 1 := by rw [← hsq, hv, one_pow]
    have hk : dt w v ^ 2 = ‖w‖ ^ 2 := by
      have h0 : dt (cr v w) (cr v w) = 0 := by rw [hc]; simp [dt]
      rw [h0, hvv, one_mul, add_zero] at hlag; rw [← hww, hlag]
    have hk' : dt w v = ‖w‖ ∨ dt w v = -‖w‖ := sq_eq_sq_iff_eq_or_eq_neg.mp hk
    have hvi : ∀ i, v i = dt w v / ‖w‖ ^ 2 * w i := fun i => by
      have := hid i; rw [hc0, add_zero, hww] at this
      field_simp; linarith
    rcases hk' with hk' | hk'
    · left; ext i; rw [hvi i, hk']; simp only [PiLp.smul_apply, smul_eq_mul]; field_simp
    · right; ext i; rw [hvi i, hk']; simp only [PiLp.smul_apply, PiLp.neg_apply, smul_eq_mul,
        norm_neg]
      field_simp
  let e : ℝ → EuclideanSpace ℝ (Fin 3) := fun s => a + s • a'
  let f : ℝ → EuclideanSpace ℝ (Fin 3) := fun t => b + t • b'
  let P : ℝ × ℝ → ℝ := fun q => dt (cr (c - e q.1) d) (f q.2 - e q.1)
  let Z : Set (ℝ × ℝ) := {q | f q.2 ≠ e q.1 ∧ P q = 0 ∧
    dt (cr (c - e q.1) d) (cr (c - e q.1) d) ≠ 0 ∧ dt (cr (c - f q.2) d) (cr (c - f q.2) d) ≠ 0}
  have hZ : MeasurableSet Z := by
    refine ((measurableSet_eq_fun ?_ ?_).compl).inter
      ((measurableSet_eq_fun ?_ measurable_const).inter
      (((measurableSet_eq_fun ?_ measurable_const).compl).inter
        ((measurableSet_eq_fun ?_ measurable_const).compl))) <;>
    simp only [e, f, P, dt, cr, PiLp.sub_apply, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons] <;> fun_prop
  let bd := (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det
  -- on `Z` either the Jacobian vanishes, or `Z` is null
  have hJ : ∫⁻ q in Z, ENNReal.ofReal (|bd ![a', b', f q.2 - e q.1]| / ‖f q.2 - e q.1‖ ^ 3) = 0 ∧
      ∫⁻ q in Prod.swap ⁻¹' Z,
        ENNReal.ofReal (|bd ![b', a', e q.2 - f q.1]| / ‖e q.2 - f q.1‖ ^ 3) = 0 := by
    have hPs : ∀ s t : ℝ, P (s, t) = P (0, 0) + (P (0, 1) - P (0, 0)) * t +
        (P (1, 0) - P (0, 0)) * s + (P (1, 1) - P (1, 0) - P (0, 1) + P (0, 0)) * (s * t) := by
      intro s t; simp only [P, e, f, dt, cr, PiLp.sub_apply, PiLp.add_apply, PiLp.smul_apply,
          smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]; ring
    have hswap : (volume : Measure (ℝ × ℝ)) (Prod.swap ⁻¹' Z) = volume Z := by
      rw [Measure.volume_eq_prod]
      exact (Measure.measurePreserving_swap).measure_preimage hZ.nullMeasurableSet
    by_cases hK : P (0, 0) = 0 ∧ P (0, 1) - P (0, 0) = 0 ∧ P (1, 0) - P (0, 0) = 0 ∧
        P (1, 1) - P (1, 0) - P (0, 1) + P (0, 0) = 0
    · have hP0 : ∀ s t : ℝ, P (s, t) = 0 := by
        intro s t; obtain ⟨h0, h1, h2, h3⟩ := hK; rw [hPs]
        linear_combination h0 + t * h1 + s * h2 + (s * t) * h3
      have hsp : ∀ q ∈ Z, ∃ x₁ x₂ y₁ y₂ z₁ z₂ : ℝ, a' = x₁ • (c - e q.1) + x₂ • d ∧
          b' = y₁ • (c - e q.1) + y₂ • d ∧ f q.2 - e q.1 = z₁ • (c - e q.1) + z₂ • d := by
        intro q hq
        obtain ⟨_, _, hn, hn'⟩ := hq
        have hb : dt (cr (c - e q.1) d) b' = 0 := by
          have : dt (cr (c - e q.1) d) b' = P (q.1, 1) - P (q.1, 0) := by
            simp only [P, e, f, dt, cr, PiLp.sub_apply, PiLp.add_apply, PiLp.smul_apply,
              smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
              Matrix.head_cons, Matrix.tail_cons]
            ring
          rw [this, hP0, hP0, sub_zero]
        have ha' : dt (cr (c - f q.2) d) a' = P (0, q.2) - P (1, q.2) := by
          simp only [P, e, f, dt, cr, PiLp.sub_apply, PiLp.add_apply, PiLp.smul_apply,
            smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
            Matrix.head_cons, Matrix.tail_cons]
          ring
        have hw : dt (cr (c - e q.1) d) (f q.2 - e q.1) = 0 := hP0 q.1 q.2
        have hwn : dt (f q.2 - e q.1) (cr (c - e q.1) d) = 0 := by
          rw [← hw]; simp only [dt]; ring
        have hdn : dt d (cr (c - e q.1) d) = 0 := by
          simp only [dt, cr, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
              Matrix.head_cons, Matrix.tail_cons]; ring
        have hn'eq : (cr (c - f q.2) d : Fin 3 → ℝ) =
            cr (c - e q.1) d - cr (f q.2 - e q.1) d := by
          funext i; fin_cases i <;> simp [cr] <;> ring
        have hL := hlag _ _ _ a' _ hn'eq hdn
        rw [ha', hP0, hP0, sub_zero, mul_zero, hwn, zero_mul, sub_zero] at hL
        have ha : dt (cr (c - e q.1) d) a' = 0 := (mul_eq_zero.mp hL).resolve_left hn'
        exact ⟨_, _, _, _, _, _, hspan _ _ _ hn ha, hspan _ _ _ hn hb, hspan _ _ _ hn hw⟩
      constructor
      · rw [setLIntegral_congr_fun hZ (g := fun _ => 0) (fun q hq => ?_), lintegral_zero]
        obtain ⟨x₁, x₂, y₁, y₂, z₁, z₂, h1, h2, h3⟩ := hsp q hq
        simp only
        rw [h3, h1, h2, QOU.MathlibExt.alternatingThree_span_two]; simp
      · rw [setLIntegral_congr_fun (measurable_swap hZ) (g := fun _ => 0) (fun q hq => ?_),
          lintegral_zero]
        obtain ⟨x₁, x₂, y₁, y₂, z₁, z₂, h1, h2, h3⟩ := hsp _ hq
        simp only [Prod.fst_swap, Prod.snd_swap] at h1 h2 h3
        have h3' : e q.2 - f q.1 = (-z₁) • (c - e q.2) + (-z₂) • d := by
          rw [← neg_sub, neg_smul, neg_smul, ← neg_add]; exact congrArg Neg.neg h3
        simp only
        rw [h3', h1, h2, QOU.MathlibExt.alternatingThree_span_two]; simp
    · have hZnull : (volume : Measure (ℝ × ℝ)) Z = 0 := by
        refine measure_mono_null (fun q hq => ?_) (volume_setOf_affineBilinear_eq_zero hK)
        show _ = _
        rw [← hPs q.1 q.2]; exact hq.2.1
      exact ⟨setLIntegral_measure_zero _ _ hZnull, setLIntegral_measure_zero _ _ (hswap ▸ hZnull)⟩
  -- the two Gauss maps
  have hα : ∀ q : ℝ × ℝ, HasDerivAt e a' q.1 := fun q => by
    convert ((hasDerivAt_id q.1).smul_const a').const_add a using 1; simp
  have hβ : ∀ q : ℝ × ℝ, HasDerivAt f b' q.2 := fun q => by
    convert ((hasDerivAt_id q.2).smul_const b').const_add b using 1; simp
  have hα' : ∀ q : ℝ × ℝ, HasDerivAt f b' q.1 := fun q => by
    convert ((hasDerivAt_id q.1).smul_const b').const_add b using 1; simp
  have hβ' : ∀ q : ℝ × ℝ, HasDerivAt e a' q.2 := fun q => by
    convert ((hasDerivAt_id q.2).smul_const a').const_add a using 1; simp
  have G1 := (lintegral_toSphere_encard_gauss_eq (α' := fun _ => a') (β' := fun _ => b') hZ
    (fun q _ => hα q) (fun q _ => hβ q) (fun q hq => hq.1)).2
  have G2 := (lintegral_toSphere_encard_gauss_eq (α' := fun _ => b') (β' := fun _ => a')
    (measurable_swap hZ) (fun q _ => hα' q) (fun q _ => hβ' q) (fun q hq => Ne.symm hq.1)).2
  rw [hJ.1] at G1
  rw [hJ.2] at G2
  -- the two directions `± d / ‖d‖`
  have hpt : ∀ w : EuclideanSpace ℝ (Fin 3), w ≠ 0 →
      (volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere
        {v | (v : EuclideanSpace ℝ (Fin 3)) = ‖w‖⁻¹ • w} = 0 := by
    intro w hw
    have G := (lintegral_toSphere_encard_gauss_eq (α := fun _ => (0 : EuclideanSpace ℝ (Fin 3)))
      (α' := fun _ => 0) (β := fun _ => w) (β' := fun _ => 0) (U := {((0 : ℝ), (0 : ℝ))})
      (measurableSet_singleton _) (fun _ _ => hasDerivAt_const _ _)
      (fun _ _ => hasDerivAt_const _ _) (fun _ _ => by simpa using hw)).2
    have h00 : (volume : Measure (ℝ × ℝ)) {((0 : ℝ), (0 : ℝ))} = 0 := by
      rw [← Set.singleton_prod_singleton, Measure.volume_eq_prod, Measure.prod_prod]; simp
    rw [setLIntegral_measure_zero _ _ h00] at G
    refine measure_mono_null (fun v hv => ?_) (le_zero_iff.mp G)
    exact ⟨(0, 0), rfl, by simpa using hv.symm⟩
  -- every direction of a collinear triple is one of these
  refine measure_mono_null ?_ (measure_union_null (measure_union_null (le_zero_iff.mp G1)
    (le_zero_iff.mp G2)) (measure_union_null (hpt d hd) (hpt (-d) (neg_ne_zero.mpr hd))))
  rintro v ⟨s, t, r, hxy, hxz, hyz, ⟨l, hl⟩, ⟨m, hm⟩⟩
  have hv : ‖(v : EuclideanSpace ℝ (Fin 3))‖ = 1 := norm_eq_of_mem_sphere v
  set V : EuclideanSpace ℝ (Fin 3) := (v : EuclideanSpace ℝ (Fin 3)) with hV
  have hl0 : l ≠ 0 := by rintro rfl; rw [zero_smul, sub_eq_zero] at hl; exact hxy hl.symm
  have hm0 : m ≠ 0 := by rintro rfl; rw [zero_smul, sub_eq_zero] at hm; exact hxz hm.symm
  have hml : m - l ≠ 0 := by
    intro h; rw [sub_eq_zero] at h
    have : (b + t • b') - (a + s • a') = (c + r • d) - (a + s • a') := by rw [hl, hm, h]
    exact hyz (sub_left_injective this)
  -- `c - x = m • V - r • d` and `c - y = (m - l) • V - r • d`
  have hcx : c - e s = m • V - r • d := by
    rw [← hm]; simp only [e]; abel
  have hcy : c - f t = (m - l) • V - r • d := by
    rw [sub_smul, ← hm, ← hl]; simp only [f]; abel
  have hcr0 : ∀ k : ℝ, cr (k • V - r • d) d = k • cr V d := fun k => by
    funext i; fin_cases i <;> simp [cr] <;> ring
  have hsq0 : ∀ n : Fin 3 → ℝ, dt n n = 0 → n = 0 := fun n hn => by
    simp only [dt] at hn
    have h0 : n 0 = 0 := mul_self_eq_zero.mp (by
      linarith [mul_self_nonneg (n 0), mul_self_nonneg (n 1), mul_self_nonneg (n 2)])
    have h1 : n 1 = 0 := mul_self_eq_zero.mp (by
      linarith [mul_self_nonneg (n 0), mul_self_nonneg (n 1), mul_self_nonneg (n 2)])
    have h2 : n 2 = 0 := mul_self_eq_zero.mp (by
      linarith [mul_self_nonneg (n 0), mul_self_nonneg (n 1), mul_self_nonneg (n 2)])
    funext i; fin_cases i <;> simp [h0, h1, h2]
  have hdir : ∀ k : ℝ, k ≠ 0 → cr (k • V - r • d) d = 0 →
      v ∈ {v : Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 |
          (v : EuclideanSpace ℝ (Fin 3)) = ‖d‖⁻¹ • d} ∪
        {v : Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 |
          (v : EuclideanSpace ℝ (Fin 3)) = ‖-d‖⁻¹ • -d} := by
    intro k hk h
    rw [hcr0, smul_eq_zero] at h
    exact hpar V d hd hv (h.resolve_left hk)
  by_cases h1 : dt (cr (c - e s) d) (cr (c - e s) d) = 0
  · right; rw [hcx] at h1; exact hdir m hm0 (hsq0 _ h1)
  by_cases h2 : dt (cr (c - f t) d) (cr (c - f t) d) = 0
  · right; rw [hcy] at h2; exact hdir (m - l) hml (hsq0 _ h2)
  have hyx : f t - e s = l • V := hl
  have hmem : (s, t) ∈ Z := by
    refine ⟨fun h => hxy h.symm, ?_, h1, h2⟩
    show dt (cr (c - e s) d) (f t - e s) = 0
    rw [hcx, hyx, hcr0]
    simp only [dt, cr, Pi.smul_apply, PiLp.smul_apply, smul_eq_mul, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    ring
  have hunit : ∀ k : ℝ, 0 < k → ‖k • V‖⁻¹ • (k • V) = V := fun k hk => by
    rw [norm_smul, hv, mul_one, Real.norm_eq_abs, abs_of_pos hk, smul_smul,
      inv_mul_cancel₀ hk.ne', one_smul]
  left
  rcases hl0.lt_or_gt with hneg | hpos
  · right
    refine ⟨(t, s), hmem, ?_⟩
    show ‖e s - f t‖⁻¹ • (e s - f t) = V
    rw [← neg_sub, hyx, ← neg_smul]; exact hunit _ (neg_pos.mpr hneg)
  · left
    refine ⟨(s, t), hmem, ?_⟩
    show ‖f t - e s‖⁻¹ • (f t - e s) = V
    rw [hyx]; exact hunit _ hpos

end MathlibExt
