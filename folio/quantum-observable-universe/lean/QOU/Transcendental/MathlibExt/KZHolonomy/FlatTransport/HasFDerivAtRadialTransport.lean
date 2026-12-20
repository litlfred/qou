import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport.NormLeOfDistLt
import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport`: `hasFDerivAt_radialTransport`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Filter Topology Metric
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A]
variable [CompleteSpace A]

set_option maxHeartbeats 1600000 in
/-- **Radial transport is differentiable**, with `DΦ(x) h = ω(x)(h) · Φ(x)`, at every `x`
whose segment from `c` lies in the open set `D` on which `ω` is flat. -/
theorem hasFDerivAt_radialTransport {ω : E → E →L[ℝ] A} {ω' : E → E →L[ℝ] E →L[ℝ] A}
    {D : Set E} {c x : E} (hD : IsOpen D) (hfl : IsFlatOn ω ω' D)
    (hseg : ∀ t ∈ Icc (0:ℝ) 1, c + t • (x - c) ∈ D) :
    HasFDerivAt (radialTransport ω c)
      ((ContinuousLinearMap.mul ℝ A).flip (radialTransport ω c x) ∘L ω x) x := by
  set v := x - c with hv
  set γ : ℝ → E := fun t => c + t • v with hγ
  have hωc : ∀ y ∈ D, ContinuousAt ω y := fun y hy => (hfl.hasFDerivAt y hy).continuousAt
  have hω'c : ∀ y ∈ D, ContinuousAt ω' y := fun y hy =>
    hfl.continuousOn.continuousAt (hD.mem_nhds hy)
  set K := γ '' Icc 0 1 with hK
  have hKc : IsCompact K := isCompact_Icc.image (by fun_prop)
  have hKD : K ⊆ D := by rintro _ ⟨t, ht, rfl⟩; exact hseg t ht
  have hγK : ∀ t ∈ Icc (0:ℝ) 1, γ t ∈ K := fun t ht => ⟨t, ht, rfl⟩
  obtain ⟨δ₀, hδ₀, hδ₀D⟩ := hKc.exists_thickening_subset_open hD hKD
  have hnearD : ∀ y ∈ K, ∀ z, dist y z < δ₀ → z ∈ D := fun y hy z hz =>
    hδ₀D (mem_thickening_iff.2 ⟨y, hy, by rwa [dist_comm]⟩)
  obtain ⟨M₀, hM₀⟩ := hKc.exists_bound_of_continuousOn (f := ω)
    (fun y hy => (hωc y (hKD hy)).continuousWithinAt)
  obtain ⟨M₀', hM₀'⟩ := hKc.exists_bound_of_continuousOn (f := ω')
    (fun y hy => (hω'c y (hKD hy)).continuousWithinAt)
  obtain ⟨η₁, hη₁, hη₁'⟩ := exists_uniform_near_compact_norm hKc ω (fun y hy => hωc y (hKD hy)) one_pos
  set M := max M₀ 0 + 1 with hM
  set M' := max M₀' 0 + 1 with hM'
  have hM0 : 0 ≤ M := by positivity
  have hM'0 : 0 ≤ M' := by positivity
  have hωK : ∀ y ∈ K, ‖ω y‖ ≤ M := fun y hy => by
    have := (hM₀ y hy).trans (le_max_left M₀ 0); linarith
  have hω'K : ∀ y ∈ K, ‖ω' y‖ ≤ M' := fun y hy => by
    have := (hM₀' y hy).trans (le_max_left M₀' 0); linarith
  have hωM : ∀ y ∈ K, ∀ z, dist y z < η₁ → ‖ω z‖ ≤ M := fun y hy z hz => by
    have h1 := hη₁' y hy z hz
    have h2 := norm_sub_norm_le (ω z) (ω y)
    have h3 := hωK y hy
    have h4 : ‖ω y‖ ≤ max M₀ 0 := (hM₀ y hy).trans (le_max_left _ _)
    linarith
  -- the unperturbed fundamental solution
  have hXc : ContinuousOn (radialX ω c x) (Icc 0 1) :=
    continuousOn_radialX (fun t ht => hωc _ (hseg t ht))
  obtain ⟨U, hU⟩ := exists_isFundSol hXc
  have hΦx : radialTransport ω c x = U 1 := radialTransport_eq hXc hU
  obtain ⟨B₀, hB₀⟩ := isCompact_Icc.exists_bound_of_continuousOn hU.continuousOn
  set BU := max B₀ 0 with hBU
  have hBU0 : 0 ≤ BU := le_max_right _ _
  have hUB : ∀ t ∈ Icc (0:ℝ) 1, ‖U t‖ ≤ BU := fun t ht => (hB₀ t ht).trans (le_max_left _ _)
  set Kg := M * (‖v‖ + 1) with hKg
  set g := gronwallBound 0 Kg 1 1 with hgdef
  have hg : 0 ≤ g := gronwallBound_zero_nonneg _ _ zero_le_one
  set C1 := M' + M ^ 2 + (1 + M') * (‖v‖ + 1) * M with hC1
  have hC10 : 0 ≤ C1 := by positivity
  clear_value g Kg C1 BU M M'
  -- derivative of `t ↦ ω (γ t) h`
  have hγd : ∀ t : ℝ, HasDerivAt γ v t := fun t => by
    show HasDerivAt (fun s : ℝ => c + s • v) v t
    simpa using ((hasDerivAt_id t).smul_const v).const_add c
  have hb : ∀ h : E, ∀ t ∈ Icc (0:ℝ) 1,
      HasDerivWithinAt (fun s => ω (γ s) h) (ω' (γ t) v h) (Icc 0 1) t := by
    intro h t ht
    have h1 : HasDerivAt (fun s => ω (γ s)) (ω' (γ t) v) t :=
      (hfl.hasFDerivAt _ (hseg t ht)).comp_hasDerivAt t (hγd t)
    simpa using (h1.clm_apply (hasDerivAt_const t h)).hasDerivWithinAt
  -- the core estimate
  have core : ∀ ε, 0 < ε → ε ≤ 1 → ∃ η > 0, ∀ h : E, ‖h‖ < η →
      ‖radialTransport ω c (x + h) - radialTransport ω c x - ω x h * radialTransport ω c x‖
        ≤ g * (‖h‖ * BU * (ε * (‖v‖ + 1) + ‖h‖ * C1)) := by
    intro ε hε hε1
    obtain ⟨η₃, hη₃, hη₃'⟩ :=
      exists_uniform_near_compact_norm hKc ω' (fun y hy => hω'c y (hKD hy)) hε
    refine ⟨min (min δ₀ 1) (min η₁ η₃), by positivity, ?_⟩
    intro h hh
    have hhδ : ‖h‖ < δ₀ := hh.trans_le ((min_le_left _ _).trans (min_le_left _ _))
    have hh1 : ‖h‖ ≤ 1 := (hh.trans_le ((min_le_left _ _).trans (min_le_right _ _))).le
    have hhη₁ : ‖h‖ < η₁ := hh.trans_le ((min_le_right _ _).trans (min_le_left _ _))
    have hhη₃ : ‖h‖ < η₃ := hh.trans_le ((min_le_right _ _).trans (min_le_right _ _))
    have hth : ∀ t ∈ Icc (0:ℝ) 1, ‖t • h‖ ≤ ‖h‖ := fun t ht => by
      rw [norm_smul, Real.norm_of_nonneg ht.1]
      exact mul_le_of_le_one_left (norm_nonneg _) ht.2
    have hdist : ∀ t ∈ Icc (0:ℝ) 1, dist (γ t) (γ t + t • h) ≤ ‖h‖ := fun t ht => by
      rw [dist_self_add_right]; exact hth t ht
    have hseg' : ∀ t : ℝ, c + t • (x + h - c) = γ t + t • h := fun t => by
      rw [show x + h - c = v + h by rw [hv]; abel, smul_add, ← add_assoc]
    have hXc' : ContinuousOn (radialX ω c (x + h)) (Icc 0 1) :=
      continuousOn_radialX (fun t ht => by
        rw [hseg' t]
        exact hωc _ (hnearD _ (hγK t ht) _ ((hdist t ht).trans_lt hhδ)))
    obtain ⟨W, hW⟩ := exists_isFundSol hXc'
    rw [radialTransport_eq hXc' hW, hΦx]
    -- the comparison function and its derivative
    set G : ℝ → A := fun t => W t - U t - t • (ω (γ t) h * U t) with hG
    set G' : ℝ → A := fun t => radialX ω c (x + h) t * W t - radialX ω c x t * U t
      - (t • (ω' (γ t) v h * U t + ω (γ t) h * (radialX ω c x t * U t))
        + (1:ℝ) • (ω (γ t) h * U t)) with hG'
    have hGd : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt G (G' t) (Icc 0 1) t := fun t ht =>
      ((hW.2 t ht).sub (hU.2 t ht)).sub
        ((hasDerivWithinAt_id t _).smul ((hb h t ht).fun_mul (hU.2 t ht)))
    have hG0 : G 0 = 0 := by simp [hG, hW.1, hU.1]
    have hp : ∀ t ∈ Icc (0:ℝ) 1, ‖radialX ω c (x + h) t‖ ≤ Kg := fun t ht => by
      have e : radialX ω c (x + h) t = ω (γ t + t • h) (v + h) := by
        rw [radialX, hseg' t, show x + h - c = v + h by rw [hv]; abel]
      rw [e]
      calc ‖ω (γ t + t • h) (v + h)‖ ≤ ‖ω (γ t + t • h)‖ * ‖v + h‖ := (ω _).le_opNorm _
        _ ≤ M * (‖v‖ + 1) := by
          gcongr
          · exact hωM _ (hγK t ht) _ ((hdist t ht).trans_lt hhη₁)
          · exact (norm_add_le _ _).trans (by linarith)
        _ = Kg := hKg.symm
    have hr : ∀ t ∈ Icc (0:ℝ) 1, ‖G' t - radialX ω c (x + h) t * G t‖
        ≤ ‖h‖ * BU * (ε * (‖v‖ + 1) + ‖h‖ * C1) := by
      intro t ht
      set Ω := ω (γ t) with hΩ
      set L := ω' (γ t) with hL
      set Δ := ω (γ t + t • h) - Ω with hΔ
      have hP : radialX ω c (x + h) t = Ω v + Ω h + Δ (v + h) := by
        rw [radialX, hseg' t, show x + h - c = v + h by rw [hv]; abel, hΔ,
          ContinuousLinearMap.sub_apply]
        simp only [map_add]
        abel
      have hid := defect_identity t (radialX ω c (x + h) t) (Ω v) (Ω h) (Δ (v + h)) (U t) (W t)
        (L h v) (L v h) (L h h) hP (hfl.flat (γ t) (hseg t ht) h v)
      have hGt : G' t - radialX ω c (x + h) t * G t
          = (Δ (v + h) - t • (L h v + L h h)) * U t
            + t • ((L h h + Ω h * Ω h + Δ (v + h) * Ω h) * U t) := hid
      rw [hGt]
      -- the estimates
      have e1 : Δ (v + h) - t • (L h v + L h h) = (Δ - L (t • h)) (v + h) := by
        simp only [ContinuousLinearMap.sub_apply, map_smul, ContinuousLinearMap.smul_apply,
          map_add, smul_add]
        abel
      have hmvt : ‖Δ - L (t • h)‖ ≤ ε * ‖h‖ := by
        have hball : ∀ z ∈ ball (γ t) (min η₃ δ₀), HasFDerivWithinAt ω (ω' z)
            (ball (γ t) (min η₃ δ₀)) z := fun z hz =>
          (hfl.hasFDerivAt z (hnearD _ (hγK t ht) z
            ((mem_ball'.1 hz).trans_le (min_le_right _ _)))).hasFDerivWithinAt
        have hbd : ∀ z ∈ ball (γ t) (min η₃ δ₀), ‖ω' z - L‖ ≤ ε := fun z hz => by
          exact (hη₃' (γ t) (hγK t ht) z ((mem_ball'.1 hz).trans_le (min_le_left _ _))).le
        have hys : γ t + t • h ∈ ball (γ t) (min η₃ δ₀) :=
          mem_ball'.2 ((hdist t ht).trans_lt (lt_min hhη₃ hhδ))
        have := (convex_ball (γ t) (min η₃ δ₀)).norm_image_sub_le_of_norm_hasFDerivWithin_le'
          hball hbd (mem_ball_self (lt_min hη₃ hδ₀)) hys
        rw [add_sub_cancel_left] at this
        calc ‖Δ - L (t • h)‖ = ‖ω (γ t + t • h) - ω (γ t) - L (t • h)‖ := by rw [hΔ, hΩ]
          _ ≤ ε * ‖t • h‖ := this
          _ ≤ ε * ‖h‖ := by gcongr; exact hth t ht
      have hΩb : ‖Ω‖ ≤ M := hωK _ (hγK t ht)
      have hLb : ‖L‖ ≤ M' := hω'K _ (hγK t ht)
      have hLth : ‖L (t • h)‖ ≤ M' * ‖h‖ :=
        (L.le_opNorm _).trans (mul_le_mul hLb (hth t ht) (norm_nonneg _) hM'0)
      have hΔb : ‖Δ‖ ≤ (ε + M') * ‖h‖ := by
        calc ‖Δ‖ = ‖(Δ - L (t • h)) + L (t • h)‖ := by rw [sub_add_cancel]
          _ ≤ ‖Δ - L (t • h)‖ + ‖L (t • h)‖ := norm_add_le _ _
          _ ≤ ε * ‖h‖ + M' * ‖h‖ := add_le_add hmvt hLth
          _ = (ε + M') * ‖h‖ := by ring
      have hvh : ‖v + h‖ ≤ ‖v‖ + 1 := (norm_add_le _ _).trans (by linarith)
      have hnh := norm_nonneg h
      have hnv := norm_nonneg v
      have hεM : 0 ≤ ε + M' := by linarith
      have hMh : 0 ≤ M * ‖h‖ := mul_nonneg hM0 hnh
      have hb' : ‖Ω h‖ ≤ M * ‖h‖ :=
        (Ω.le_opNorm h).trans (mul_le_mul_of_nonneg_right hΩb hnh)
      have hLhh : ‖L h h‖ ≤ M' * ‖h‖ * ‖h‖ :=
        ((L h).le_opNorm h).trans (mul_le_mul_of_nonneg_right
          ((L.le_opNorm h).trans (mul_le_mul_of_nonneg_right hLb hnh)) hnh)
      have hd : ‖Δ (v + h)‖ ≤ (ε + M') * ‖h‖ * (‖v‖ + 1) :=
        (Δ.le_opNorm _).trans (mul_le_mul hΔb hvh (norm_nonneg _) (mul_nonneg hεM hnh))
      have hUt := hUB t ht
      have ht0 : |t| ≤ 1 := by rw [abs_of_nonneg ht.1]; exact ht.2
      have hX : ‖Δ (v + h) - t • (L h v + L h h)‖ ≤ ε * ‖h‖ * (‖v‖ + 1) := by
        rw [e1]
        exact ((Δ - L (t • h)).le_opNorm _).trans
          (mul_le_mul hmvt hvh (norm_nonneg _) (mul_nonneg hε.le hnh))
      have hY : ‖L h h + Ω h * Ω h + Δ (v + h) * Ω h‖
          ≤ M' * ‖h‖ * ‖h‖ + (M * ‖h‖) * (M * ‖h‖)
            + ((ε + M') * ‖h‖ * (‖v‖ + 1)) * (M * ‖h‖) :=
        (norm_add_le _ _).trans (add_le_add ((norm_add_le _ _).trans (add_le_add hLhh
          ((norm_mul_le _ _).trans (mul_le_mul hb' hb' (norm_nonneg _) hMh))))
          ((norm_mul_le _ _).trans (mul_le_mul hd hb' (norm_nonneg _)
            (mul_nonneg (mul_nonneg hεM hnh) (by linarith)))))
      have hA1 : 0 ≤ ε * ‖h‖ * (‖v‖ + 1) := mul_nonneg (mul_nonneg hε.le hnh) (by linarith)
      have hA2 : 0 ≤ M' * ‖h‖ * ‖h‖ + (M * ‖h‖) * (M * ‖h‖)
            + ((ε + M') * ‖h‖ * (‖v‖ + 1)) * (M * ‖h‖) := by
        have := norm_nonneg (L h h + Ω h * Ω h + Δ (v + h) * Ω h)
        linarith
      have hfin : ‖h‖ * BU * (ε * (‖v‖ + 1) + ‖h‖ * C1)
          - ((ε * ‖h‖ * (‖v‖ + 1)) * BU + (M' * ‖h‖ * ‖h‖ + (M * ‖h‖) * (M * ‖h‖)
            + ((ε + M') * ‖h‖ * (‖v‖ + 1)) * (M * ‖h‖)) * BU)
          = ‖h‖ * ‖h‖ * (‖v‖ + 1) * M * BU * (1 - ε) := by
        rw [hC1]; ring
      have hfin0 : 0 ≤ ‖h‖ * ‖h‖ * (‖v‖ + 1) * M * BU * (1 - ε) :=
        mul_nonneg (mul_nonneg (mul_nonneg (mul_nonneg (mul_nonneg hnh hnh) (by linarith)) hM0)
          hBU0) (by linarith)
      calc _ ≤ ‖Δ (v + h) - t • (L h v + L h h)‖ * ‖U t‖
            + ‖(L h h + Ω h * Ω h + Δ (v + h) * Ω h)‖ * ‖U t‖ := by
            refine (norm_add_le _ _).trans (add_le_add (norm_mul_le _ _) ?_)
            rw [norm_smul, Real.norm_eq_abs]
            exact (mul_le_of_le_one_left (norm_nonneg _) ht0).trans (norm_mul_le _ _)
        _ ≤ (ε * ‖h‖ * (‖v‖ + 1)) * BU
            + (M' * ‖h‖ * ‖h‖ + (M * ‖h‖) * (M * ‖h‖)
              + ((ε + M') * ‖h‖ * (‖v‖ + 1)) * (M * ‖h‖)) * BU :=
            add_le_add (mul_le_mul hX hUt (norm_nonneg _) hA1)
              (mul_le_mul hY hUt (norm_nonneg _) hA2)
        _ ≤ ‖h‖ * BU * (ε * (‖v‖ + 1) + ‖h‖ * C1) := by linarith
    have key := norm_le_of_linear_defect hGd hG0 hp hr
    rw [gronwallBound_zero_eq, ← hgdef] at key
    have hG1 : G 1 = W 1 - U 1 - ω x h * U 1 := by
      simp only [hG, one_smul, hγ, hv, add_sub_cancel]
    rw [← hG1]
    exact key.trans_eq (mul_comm _ _)
  -- conclude
  rw [hasFDerivAt_iff_isLittleO_nhds_zero, Asymptotics.isLittleO_iff]
  intro ε' hε'
  set Q := g * BU with hQ
  have hQ0 : 0 ≤ Q := mul_nonneg hg hBU0
  set ε := min 1 (ε' / (2 * (Q * (‖v‖ + 1) + 1))) with hεdef
  have hε0 : 0 < ε := lt_min one_pos (by positivity)
  obtain ⟨η, hη, hηb⟩ := core ε hε0 (min_le_left _ _)
  have hmem : ball (0 : E) (min η (ε' / (2 * (Q * C1 + 1)))) ∈ 𝓝 (0 : E) :=
    ball_mem_nhds _ (lt_min hη (by positivity))
  filter_upwards [hmem] with h hh
  rw [mem_ball_zero_iff] at hh
  have h1 := hηb h (hh.trans_le (min_le_left _ _))
  simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.flip_apply,
    ContinuousLinearMap.mul_apply']
  refine h1.trans ?_
  have a1 : Q * (‖v‖ + 1) * ε ≤ ε' / 2 :=
    mul_le_half_of_le (by positivity) hε' hε0.le (min_le_right _ _)
  have a2 : Q * C1 * ‖h‖ ≤ ε' / 2 :=
    mul_le_half_of_le (by positivity) hε' (norm_nonneg _) (hh.trans_le (min_le_right _ _)).le
  have hnh := norm_nonneg h
  calc g * (‖h‖ * BU * (ε * (‖v‖ + 1) + ‖h‖ * C1))
      = ‖h‖ * (Q * (‖v‖ + 1) * ε + Q * C1 * ‖h‖) := by rw [hQ]; ring
    _ ≤ ‖h‖ * (ε' / 2 + ε' / 2) := by gcongr
    _ = ε' * ‖h‖ := by ring

end KZHolonomy
