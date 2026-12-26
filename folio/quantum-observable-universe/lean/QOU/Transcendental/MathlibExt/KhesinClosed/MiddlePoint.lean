import QOU.Transcendental.MathlibExt.KhesinClosed.BrokenChords
import QOU.Transcendental.MathlibExt.KhesinClosed.LinkMeasurable
import QOU.Transcendental.MathlibExt.KhesinClosed.OrbitSplit

/-!
# The choice of the middle points

The chord from `v(g_T x)` to `v(x)` in `ℝ³` is broken at `A + v₀(x) B`, where `v₀` is the first
coordinate. For almost all `(A, B)`, for almost all times, almost all of these chords miss two given
points, and the chords of almost all pairs do not meet (`exists_middle`).

Archimedean step: T2 a proper affine subspace of `ℝ³` is a null set
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The middle point. -/
def mid (A B w : R3) : R3 := A + w 0 • B

/-- The segment from `p` to `q`. -/
def sg (p q : R3) (t : ℝ) : R3 := p + t • (q - p)

lemma sg_mem (p q : R3) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : sg p q t ∈ segment ℝ p q := by
  rw [segment_eq_image']; exact ⟨t, ht, rfl⟩

/-- The broken chord as a curve. -/
def chord (u m v : R3) : ℝ → R3 := jn (sg u m) (sg m v)

lemma chord_mem (u m v : R3) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : chord u m v t ∈ brokenChord u m v :=
  jn_mem (A := brokenChord u m v) (fun _ hs => Or.inl (sg_mem _ _ hs))
    (fun _ hs => Or.inr (segment_symm ℝ m v ▸ sg_mem _ _ hs)) t ht

lemma continuous_chord (u m v : R3) : Continuous (chord u m v) := by
  unfold chord jn sg
  refine Continuous.if_le (by fun_prop) (by fun_prop) continuous_id continuous_const fun t ht => ?_
  rw [ht]; norm_num

lemma measurable_chord {Z : Type*} [MeasurableSpace Z] {u m v : Z → R3} (hu : Measurable u)
    (hm : Measurable m) (hv : Measurable v) (t : ℝ) :
    Measurable fun z => chord (u z) (m z) (v z) t := by
  unfold chord jn sg
  split_ifs
  · exact hu.add (measurable_const.smul (hm.sub hu))
  · exact hm.add (measurable_const.smul (hv.sub hm))

/-- Almost no broken chord meets a point that is not an end. -/
lemma ae_chord_ne {u v z : R3} (hu : u ≠ z) (hv : v ≠ z) (s : ℝ) :
    ∀ᵐ p : R3 × R3, ∀ t ∈ Icc (0 : ℝ) 1, chord u (p.1 + s • p.2) v t ≠ z := by
  have h1 : ∀ s' : ℝ, brokenChord z z z = {z} := fun _ => by simp [brokenChord]
  have h2 := ae_disjoint_brokenChord (s := s) (s' := s + 1) (h1 := hu) hu hv hv (by simp)
  filter_upwards [h2] with p hp t ht h
  exact disjoint_left.1 hp (h ▸ chord_mem _ _ _ ht) (Or.inl (left_mem_segment ℝ _ _))

variable {M : Type*} [MeasurableSpace M] {ν : Measure M} [IsFiniteMeasure ν]

/-- **The choice of the middle points.** -/
theorem exists_middle {v : M → R3} (hv : Measurable v) (hv0 : ∀ N : Set R3, volume N = 0 →
      ν {x | v x ∈ N} = 0) {g : ℝ → M → M} (hg : Measurable fun q : ℝ × M => g q.1 q.2)
    (hgp : ∀ t, MeasurePreserving (g t) ν ν) (z₁ z₂ : R3) :
    ∃ A B : R3, (∀ᵐ T : ℝ, ∀ᵐ x ∂ν, ∀ t ∈ Icc (0 : ℝ) 1,
        chord (v (g T x)) (mid A B (v x)) (v x) t ≠ z₁ ∧
        chord (v (g T x)) (mid A B (v x)) (v x) t ≠ z₂) ∧
      ∀ᵐ T : ℝ × ℝ, ∀ᵐ p ∂(ν.prod ν), ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
        chord (v (g T.1 p.1)) (mid A B (v p.1)) (v p.1) s ≠
          chord (v (g T.2 p.2)) (mid A B (v p.2)) (v p.2) t := by
  have hvg : ∀ T, ∀ N : Set R3, volume N = 0 → ∀ᵐ x ∂ν, v (g T x) ∉ N := fun T N hN =>
    (hgp T).quasiMeasurePreserving.ae (measure_eq_zero_iff_ae_notMem.1 (hv0 N hN))
  have hv1 : ∀ N : Set R3, volume N = 0 → ∀ᵐ x ∂ν, v x ∉ N := fun N hN =>
    measure_eq_zero_iff_ae_notMem.1 (hv0 N hN)
  have hpl : ∀ α : ℝ, volume {w : R3 | w 0 = α} = 0 := fun α =>
    Measure.pi_hyperplane (fun _ : Fin 3 => (volume : Measure ℝ)) 0 α
  have hm1 : ∀ {Z : Type _} [MeasurableSpace Z] {q : Z → R3 × R3} {T : Z → ℝ} {x : Z → M} (t : ℝ),
      Measurable q → Measurable T → Measurable x → Measurable fun z =>
        chord (v (g (T z) (x z))) (mid (q z).1 (q z).2 (v (x z))) (v (x z)) t :=
    fun t hq hT hx => by
      have hx' := hv.comp hx
      exact measurable_chord (hv.comp (hg.comp (hT.prodMk hx)))
        (hq.fst.add (((measurable_pi_apply (0 : Fin 3)).comp hx').smul hq.snd)) hx' t
  have ne1 : ∀ T, ∀ z, ∀ᵐ x ∂ν, v (g T x) ≠ z := fun T z => hvg T {z} (measure_singleton _)
  have ne2 : ∀ z, ∀ᵐ x ∂ν, v x ≠ z := fun z => hv1 {z} (measure_singleton _)
  -- the first statement, for one point
  have hone : ∀ z : R3, ∀ᵐ q : R3 × R3, ∀ᵐ T : ℝ, ∀ᵐ x ∂ν, ∀ t ∈ Icc (0 : ℝ) 1,
      chord (v (g T x)) (mid q.1 q.2 (v x)) (v x) t ≠ z := fun z => by
    let S : Set ((R3 × R3) × (ℝ × M)) := {w | ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
      chord (v (g w.2.1 w.2.2)) (mid w.1.1 w.1.2 (v w.2.2)) (v w.2.2) s ≠ z}
    have hm : MeasurableSet S :=
      measurableSet_apart (Y := fun _ _ => z)
        (fun t _ => hm1 t measurable_fst measurable_snd.fst measurable_snd.snd)
        (fun _ _ => measurable_const) (fun _ => (continuous_chord _ _ _).continuousOn)
          fun _ => continuousOn_const
    have hm2 : MeasurableSet {w : ℝ × M | v (g w.1 w.2) ≠ z ∧ v w.2 ≠ z} :=
      ((hv.comp hg) (measurableSet_singleton z).compl).inter
        ((hv.comp measurable_snd) (measurableSet_singleton z).compl)
    have h2 := (Measure.ae_prod_mem_iff_ae_ae_mem hm2 (μ := volume) (ν := ν)).2
      (Eventually.of_forall fun T => (ne1 T z).and (ne2 z))
    have h3 := (Measure.ae_ae_comm (p := fun q w => (q, w) ∈ S) (μ := (volume : Measure (R3 × R3)))
      (ν := (volume : Measure ℝ).prod ν) hm).2 (by
        filter_upwards [h2] with w hw
        filter_upwards [ae_chord_ne hw.1 hw.2 (v w.2 0)] with q hq s hs _ _ using hq s hs)
    filter_upwards [h3] with q hq
    filter_upwards [Measure.ae_ae_of_ae_prod hq] with T hT
    filter_upwards [hT] with x hx s hs using hx s hs 0 ⟨le_rfl, zero_le_one⟩
  have htwo : ∀ᵐ q : R3 × R3, ∀ᵐ T : ℝ × ℝ, ∀ᵐ p ∂(ν.prod ν),
      ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
        chord (v (g T.1 p.1)) (mid q.1 q.2 (v p.1)) (v p.1) s ≠
          chord (v (g T.2 p.2)) (mid q.1 q.2 (v p.2)) (v p.2) t := by
    let S : Set ((R3 × R3) × ((ℝ × ℝ) × (M × M))) := {w | ∀ s ∈ Icc (0 : ℝ) 1,
      ∀ t ∈ Icc (0 : ℝ) 1, chord (v (g w.2.1.1 w.2.2.1)) (mid w.1.1 w.1.2 (v w.2.2.1))
        (v w.2.2.1) s ≠ chord (v (g w.2.1.2 w.2.2.2)) (mid w.1.1 w.1.2 (v w.2.2.2))
          (v w.2.2.2) t}
    have hm : MeasurableSet S :=
      measurableSet_apart
        (fun t _ => hm1 t measurable_fst measurable_snd.fst.fst measurable_snd.snd.fst)
        (fun t _ => hm1 t measurable_fst measurable_snd.fst.snd measurable_snd.snd.snd)
        (fun _ => (continuous_chord _ _ _).continuousOn)
          fun _ => (continuous_chord _ _ _).continuousOn
    have m1 : Measurable fun w : (ℝ × ℝ) × (M × M) => v (g w.1.1 w.2.1) :=
      hv.comp (hg.comp (measurable_fst.fst.prodMk measurable_snd.fst))
    have m2 : Measurable fun w : (ℝ × ℝ) × (M × M) => v (g w.1.2 w.2.2) :=
      hv.comp (hg.comp (measurable_fst.snd.prodMk measurable_snd.snd))
    have m3 : Measurable fun w : (ℝ × ℝ) × (M × M) => v w.2.1 := hv.comp measurable_snd.fst
    have m4 : Measurable fun w : (ℝ × ℝ) × (M × M) => v w.2.2 := hv.comp measurable_snd.snd
    have m0 : ∀ {f : (ℝ × ℝ) × (M × M) → R3}, Measurable f → Measurable fun w => f w 0 :=
      fun hf => (measurable_pi_apply (0 : Fin 3)).comp hf
    have hm2 : MeasurableSet {w : (ℝ × ℝ) × (M × M) | v (g w.1.1 w.2.1) ≠ v (g w.1.2 w.2.2) ∧
        v (g w.1.1 w.2.1) ≠ v w.2.2 ∧ v w.2.1 ≠ v (g w.1.2 w.2.2) ∧ v w.2.1 ≠ v w.2.2 ∧
          v w.2.1 0 ≠ v w.2.2 0} :=
      (measurableSet_eq_fun m1 m2).compl.inter ((measurableSet_eq_fun m1 m4).compl.inter
        ((measurableSet_eq_fun m3 m2).compl.inter ((measurableSet_eq_fun m3 m4).compl.inter
          (measurableSet_eq_fun (m0 m3) (m0 m4)).compl)))
    have h2 := (Measure.ae_prod_mem_iff_ae_ae_mem hm2 (μ := volume) (ν := ν.prod ν)).2
      (Eventually.of_forall fun T => (Measure.ae_prod_mem_iff_ae_ae_mem
        (measurable_prodMk_left hm2) (μ := ν) (ν := ν)).2 (Eventually.of_forall fun x => by
          filter_upwards [ne1 T.2 (v (g T.1 x)), ne2 (v (g T.1 x)), ne1 T.2 (v x), ne2 (v x),
            hv1 _ (hpl (v x 0))] with y a b c d e
          exact ⟨a.symm, b.symm, c.symm, d.symm, fun h => e h.symm⟩))
    have h3 := (Measure.ae_ae_comm (p := fun q w => (q, w) ∈ S) (μ := (volume : Measure (R3 × R3)))
      (ν := (volume : Measure (ℝ × ℝ)).prod (ν.prod ν)) hm).2 (by
        filter_upwards [h2] with w hw
        obtain ⟨a, b, c, d, e⟩ := hw
        filter_upwards [ae_disjoint_brokenChord a b c d e] with q hq s hs t ht h
        exact disjoint_left.1 hq (chord_mem _ _ _ hs) (h ▸ chord_mem _ _ _ ht))
    filter_upwards [h3] with q hq using Measure.ae_ae_of_ae_prod hq
  obtain ⟨q, h1, h2, h3⟩ := ((hone z₁).and ((hone z₂).and htwo)).exists
  refine ⟨q.1, q.2, ?_, h3⟩
  filter_upwards [h1, h2] with T a b
  filter_upwards [a, b] with x a b t ht using ⟨a t ht, b t ht⟩

end

end MathlibExt.KhesinClosed
