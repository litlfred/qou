import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# Almost every height function on a smooth closed curve is Morse

First step of Milnor's theorem for smooth links (`prop:milnor-total-curvature-bridge`, Milnor 1950).
Let `v : ℝ → V` be the velocity of a `C²` closed curve with parameter of period `1`. The height in
the direction `u` has derivative `⟪u, v⟫`; it is Morse if `⟪u, v'(t)⟫ ≠ 0` wherever `⟪u, v(t)⟫ = 0`
(`Morse`). Then `ae_morse`: almost every `u` is Morse.

**Proof.** Divide the period into `n` parts. If `u` is not Morse because of a point `t` of the
`i`-th part, then `⟪u, v(i/n)⟫` is `o(1/n)`, uniformly in `u` of bounded norm, by the mean value
theorem and the uniform continuity of `v'`. So `u` lies in one of `n` slabs of width `o(1/n)`, whose
total volume tends to `0`. The volume of a slab is bounded by packing disjoint translates of it
(`mul_volume_slab_le`). This is Sard's theorem for this family, with no chart on the sphere.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The height function of velocity `⟪u, v⟫` has only nondegenerate critical points. -/
def Morse (v : ℝ → V) (u : V) : Prop := ∀ t, ⟪u, v t⟫ = 0 → ⟪u, deriv v t⟫ ≠ 0

omit [InnerProductSpace ℝ V] in
lemma periodic_deriv [NormedSpace ℝ V] {v : ℝ → V} (hper : Function.Periodic v 1) :
    Function.Periodic (deriv v) 1 := fun t => by
  have : (fun s => v (s + 1)) = v := funext hper
  rw [← deriv_comp_add_const, this]

section Volume

variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

/-- **Volume of a slab.** `K` disjoint translates of `B(0, R) ∩ {|⟪·, w⟫| ≤ δ}` fit into
`B(0, R + 1)`, if `3 K δ ≤ c ≤ ‖w‖`. -/
theorem mul_volume_slab_le {w : V} {c δ R : ℝ} (hc : 0 < c) (hw : c ≤ ‖w‖) (hδ : 0 < δ) {K : ℕ}
    (hK : 3 * K * δ ≤ c) :
    (K : ENNReal) * volume (Metric.ball (0 : V) R ∩ {u | |⟪u, w⟫| ≤ δ})
      ≤ volume (Metric.ball (0 : V) (R + 1)) := by
  set S := Metric.ball (0 : V) R ∩ {u | |⟪u, w⟫| ≤ δ}
  have hw0 : 0 < ‖w‖ := hc.trans_le hw
  have hSm : MeasurableSet S :=
    Metric.isOpen_ball.measurableSet.inter
      (isClosed_le (continuous_id.inner continuous_const).abs continuous_const).measurableSet
  let τ : ℕ → V := fun k => (k * (3 * δ / ‖w‖ ^ 2)) • w
  have hτ : ∀ k, ⟪τ k, w⟫ = k * (3 * δ) := fun k => by
    simp only [τ, inner_smul_left, real_inner_self_eq_norm_sq, RCLike.conj_to_real]
    field_simp
  let A : ℕ → Set V := fun k => (fun u => -τ k + u) ⁻¹' S
  have hAm : ∀ k, MeasurableSet (A k) := fun k => (measurable_const_add _) hSm
  have hAv : ∀ k, volume (A k) = volume S := fun k => measure_preimage_add volume _ S
  have hdisj : Pairwise (Function.onFun Disjoint A) := by
    intro k l hkl
    rw [Function.onFun, Set.disjoint_left]
    intro u hk hl
    have h1 : |⟪-τ k + u, w⟫| ≤ δ := hk.2
    have h2 : |⟪-τ l + u, w⟫| ≤ δ := hl.2
    rw [inner_add_left, inner_neg_left, hτ, abs_le] at h1 h2
    rcases lt_or_gt_of_ne hkl with h | h
    · have : (k : ℝ) + 1 ≤ l := by exact_mod_cast h
      nlinarith
    · have : (l : ℝ) + 1 ≤ k := by exact_mod_cast h
      nlinarith
  have hsub : ∀ k ∈ Finset.range K, A k ⊆ Metric.ball (0 : V) (R + 1) := by
    intro k hk u hu
    have h1 : -τ k + u ∈ Metric.ball (0 : V) R := hu.1
    rw [mem_ball_zero_iff] at h1 ⊢
    have h2 : ‖τ k‖ ≤ 1 := by
      have hk' : (k : ℝ) ≤ K := by exact_mod_cast (Finset.mem_range.1 hk).le
      have e : ‖τ k‖ = k * (3 * δ) / ‖w‖ := by
        rw [norm_smul, Real.norm_of_nonneg (by positivity)]
        field_simp
      rw [e, div_le_one hw0]
      nlinarith
    calc ‖u‖ = ‖τ k + (-τ k + u)‖ := by congr 1; abel
      _ ≤ ‖τ k‖ + ‖-τ k + u‖ := norm_add_le _ _
      _ < R + 1 := by linarith
  calc (K : ENNReal) * volume S = ∑ k ∈ Finset.range K, volume (A k) := by
        simp [hAv]
    _ = volume (⋃ k ∈ Finset.range K, A k) :=
        (measure_biUnion_finset (fun k _ l _ h => hdisj h) fun k _ => hAm k).symm
    _ ≤ _ := measure_mono (Set.iUnion₂_subset hsub)

/-- **Almost every height function is Morse**, for a `C¹` periodic nowhere zero velocity `v`. -/
theorem ae_morse {v : ℝ → V} (hv : ContDiff ℝ 1 v) (hper : Function.Periodic v 1)
    (hv0 : ∀ t, v t ≠ 0) : ∀ᵐ u ∂(volume : Measure V), Morse v u := by
  have hd : Differentiable ℝ v := hv.differentiable le_rfl
  have hdc : Continuous (deriv v) := hv.continuous_deriv le_rfl
  have hdper : Function.Periodic (deriv v) 1 := periodic_deriv hper
  -- a lower bound for the speed
  obtain ⟨c, hc, hcv⟩ : ∃ c, 0 < c ∧ ∀ t ∈ Icc (0 : ℝ) 1, c ≤ ‖v t‖ := by
    obtain ⟨t₀, _, ht₀⟩ := isCompact_Icc.exists_isMinOn (nonempty_Icc.2 zero_le_one)
      (hv.continuous.norm.continuousOn (s := Icc (0 : ℝ) 1))
    exact ⟨‖v t₀‖, norm_pos_iff.2 (hv0 t₀), fun t ht => ht₀ ht⟩
  let bad : ℕ → Set V := fun R =>
    {u | u ∈ Metric.ball (0 : V) R ∧ ∃ t ∈ Icc (0 : ℝ) 1, ⟪u, v t⟫ = 0 ∧ ⟪u, deriv v t⟫ = 0}
  have hbad : ∀ R : ℕ, volume (bad R) = 0 := by
    intro R
    have hW : volume (Metric.ball (0 : V) ((R : ℝ) + 1)) ≠ ⊤ := measure_ball_lt_top.ne
    have key : ∀ K : ℕ, 0 < K →
        (K : ENNReal) * volume (bad R) ≤ volume (Metric.ball (0 : V) ((R : ℝ) + 1)) := by
      intro K hK
      have hK' : (0 : ℝ) < K := by exact_mod_cast hK
      set ω : ℝ := c / (3 * K * (R + 1))
      have hω : 0 < ω := by positivity
      obtain ⟨η, hη, huc⟩ := Metric.uniformContinuousOn_iff.1
        (isCompact_Icc.uniformContinuousOn_of_continuous (hdc.continuousOn (s := Icc (0 : ℝ) 1)))
        ω hω
      obtain ⟨n, hn⟩ := exists_nat_gt (1 / η)
      have hn0 : (0 : ℝ) < n := lt_trans (by positivity) hn
      have hnη : 1 / (n : ℝ) < η := by
        rw [div_lt_iff₀ hη] at hn; rw [div_lt_iff₀ hn0]; linarith
      set δ : ℝ := c / (3 * K * n)
      have hδ : 0 < δ := by positivity
      let S : ℕ → Set V := fun i =>
        Metric.ball (0 : V) R ∩ {u | |⟪u, v (i / n)⟫| ≤ δ}
      have hcover : bad R ⊆ ⋃ i ∈ Finset.range n, S i := by
        rintro u ⟨huR, t, ht, h1, h2⟩
        -- the sample point next to `t`
        obtain ⟨i, hi, hit⟩ : ∃ i ∈ Finset.range n, |(i : ℝ) / n - t| ≤ 1 / n := by
          by_cases ht1 : t = 1
          · refine ⟨n - 1, Finset.mem_range.2 (Nat.sub_lt (by exact_mod_cast hn0) one_pos), ?_⟩
            rw [Nat.cast_sub (by exact_mod_cast hn0), ht1, sub_div, div_self hn0.ne', Nat.cast_one,
              show (1 : ℝ) - 1 / n - 1 = -(1 / n) by ring, abs_neg, abs_of_pos (by positivity)]
          · have hlt : t < 1 := lt_of_le_of_ne ht.2 ht1
            refine ⟨⌊t * n⌋₊, Finset.mem_range.2 ?_, ?_⟩
            · rw [Nat.floor_lt (by nlinarith [ht.1])]; nlinarith
            · have a1 := Nat.floor_le (mul_nonneg ht.1 hn0.le)
              have a2 := Nat.lt_floor_add_one (t * n)
              rw [abs_le]
              constructor
              · rw [le_sub_iff_add_le, ← sub_nonneg]
                have : (⌊t * n⌋₊ : ℝ) / n - (-(1 / n) + t) = (⌊t * n⌋₊ + 1 - t * n) / n := by
                  field_simp; ring
                rw [this]; exact div_nonneg (by linarith) hn0.le
              · rw [sub_le_iff_le_add]
                have : (⌊t * n⌋₊ : ℝ) / n ≤ t := by rw [div_le_iff₀ hn0]; exact a1
                have : (0 : ℝ) < 1 / n := by positivity
                linarith
        refine Set.mem_iUnion₂.2 ⟨i, hi, huR, ?_⟩
        have hin : (i : ℝ) / n ∈ Icc (0 : ℝ) 1 := by
          have : (i : ℝ) < n := by exact_mod_cast Finset.mem_range.1 hi
          exact ⟨by positivity, by rw [div_le_one hn0]; exact this.le⟩
        set x : ℝ := i / n
        have hmv : ‖(v x - x • deriv v t) - (v t - t • deriv v t)‖ ≤ ω * ‖x - t‖ := by
          have hsub : uIcc t x ⊆ Icc (0 : ℝ) 1 := (convex_Icc _ _).ordConnected.uIcc_subset ht hin
          refine (convex_uIcc t x).norm_image_sub_le_of_norm_hasDerivWithin_le
            (f := fun s => v s - s • deriv v t) (f' := fun s => deriv v s - deriv v t)
            (fun s _ => ?_) (fun s hs => ?_) left_mem_uIcc right_mem_uIcc
          · have := (hd s).hasDerivAt.sub ((hasDerivAt_id s).smul_const (deriv v t))
            rw [one_smul] at this
            exact this.hasDerivWithinAt
          · have hst : dist s t < η := by
              have h3 : |s - t| ≤ |x - t| := abs_sub_left_of_mem_uIcc hs
              rw [Real.dist_eq]
              exact (h3.trans hit).trans_lt hnη
            rw [← dist_eq_norm]
            exact (huc s (hsub hs) t ht hst).le
        have e : ⟪u, v x⟫ = ⟪u, (v x - x • deriv v t) - (v t - t • deriv v t)⟫ := by
          simp only [inner_sub_right, inner_smul_right, h1, h2]; ring
        have huR' : ‖u‖ ≤ R := (mem_ball_zero_iff.1 huR).le
        change |⟪u, v x⟫| ≤ δ
        rw [e]
        calc _ ≤ ‖u‖ * ‖(v x - x • deriv v t) - (v t - t • deriv v t)‖ := abs_real_inner_le_norm _ _
          _ ≤ (R + 1) * (ω * (1 / n)) := by
              refine mul_le_mul (by linarith) (hmv.trans ?_) (norm_nonneg _) (by positivity)
              exact mul_le_mul_of_nonneg_left hit hω.le
          _ = δ := by simp only [ω, δ]; field_simp
      have hslab : ∀ i ∈ Finset.range n, ((K * n : ℕ) : ENNReal) * volume (S i)
          ≤ volume (Metric.ball (0 : V) ((R : ℝ) + 1)) := by
        intro i hi
        have hin : (i : ℝ) / n ∈ Icc (0 : ℝ) 1 := by
          have : (i : ℝ) < n := by exact_mod_cast Finset.mem_range.1 hi
          exact ⟨by positivity, by rw [div_le_one hn0]; exact this.le⟩
        refine mul_volume_slab_le hc (hcv _ hin) hδ (le_of_eq ?_)
        simp only [δ]; push_cast; field_simp
      have h1 : (n : ENNReal) * (K * volume (bad R))
          ≤ n * volume (Metric.ball (0 : V) ((R : ℝ) + 1)) := by
        calc (n : ENNReal) * (K * volume (bad R)) = ((K * n : ℕ) : ENNReal) * volume (bad R) := by
              push_cast; ring
          _ ≤ ((K * n : ℕ) : ENNReal) * ∑ i ∈ Finset.range n, volume (S i) :=
              mul_le_mul_left' ((measure_mono hcover).trans (measure_biUnion_finset_le _ _)) _
          _ = ∑ i ∈ Finset.range n, ((K * n : ℕ) : ENNReal) * volume (S i) := Finset.mul_sum _ _ _
          _ ≤ ∑ i ∈ Finset.range n, volume (Metric.ball (0 : V) ((R : ℝ) + 1)) :=
              Finset.sum_le_sum hslab
          _ = _ := by simp
      exact (ENNReal.mul_le_mul_left (by exact_mod_cast (Nat.cast_pos.1 hn0).ne')
        (ENNReal.natCast_ne_top n)).1 h1
    by_contra h0
    obtain ⟨K, hK⟩ := ENNReal.exists_nat_gt (ENNReal.div_ne_top hW h0)
    have hK0 : 0 < K := by
      rcases Nat.eq_zero_or_pos K with h | h
      · rw [h, Nat.cast_zero] at hK; exact absurd hK (not_lt.2 zero_le')
      · exact h
    have hb : volume (bad R) ≠ ⊤ :=
      ((measure_mono fun u hu => hu.1).trans_lt measure_ball_lt_top).ne
    rw [ENNReal.div_lt_iff (Or.inl h0) (Or.inl hb)] at hK
    exact absurd (key K hK0) (not_le.2 hK)
  refine measure_mono_null (t := ⋃ R : ℕ, bad R) (fun u hu => ?_) (measure_iUnion_null hbad)
  have hu' : ¬ Morse v u := hu
  unfold Morse at hu'
  push_neg at hu'
  obtain ⟨t, h1, h2⟩ := hu'
  obtain ⟨R, hR⟩ := exists_nat_gt ‖u‖
  refine Set.mem_iUnion.2 ⟨R, mem_ball_zero_iff.2 hR, Int.fract t,
    ⟨Int.fract_nonneg t, (Int.fract_lt_one t).le⟩, ?_, ?_⟩
  · rw [Int.fract, show t - (⌊t⌋ : ℝ) = t - ⌊t⌋ * 1 by ring, hper.sub_int_mul_eq]; exact h1
  · rw [Int.fract, show t - (⌊t⌋ : ℝ) = t - ⌊t⌋ * 1 by ring, hdper.sub_int_mul_eq]; exact h2

end Volume

end QOU.Transcendental.Knot.MilnorSmooth
