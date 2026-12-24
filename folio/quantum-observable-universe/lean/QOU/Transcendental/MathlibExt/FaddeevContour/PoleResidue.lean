/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.IteratedShift
import QOU.Transcendental.MathlibExt.FaddeevContour.StateIntegralRelations
import QOU.Transcendental.MathlibExt.SeparatedContour.SimplePole

/-!
# The residues of the integrand at the left poles

Off resonance the left poles are simple. The residue at `-B_j - (m b⁻¹ + n b)` is the residue at `-B_j` times one
factor for the `m` steps and one for the `n` steps.

Archimedean step: T3 `residue_leftPole`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] {b z c w : ℂ} {A B : ι → ℂ}

/-- The only relation `B_i − B_j ∈ ℤ b⁻¹ + ℤ b` is the trivial one. -/
def Generic (b : ℂ) (B : ι → ℂ) : Prop := ∀ i j, ∀ k l : ℤ, B i - B j = k * b⁻¹ + l * b → i = j ∧ k = 0 ∧ l = 0

/-- `Res_{-B_j}` of the integrand, without its exponential. -/
noncomputable def resFactor [DecidableEq ι] (b : ℂ) (A B : ι → ℂ) (j : ι) : ℂ :=
  extension b b * (-(2 * Real.pi * I * b))⁻¹ * (∏ i ∈ Finset.univ.erase j, extension b (B i - B j)) *
    ∏ i, recip b (A i - B j)

theorem expMul_eq_one_iff (hc : c ≠ 0) : expMul c w = 1 ↔ ∃ n : ℤ, w = n * c⁻¹ := by
  unfold expMul
  rw [exp_eq_one_iff]
  refine exists_congr fun n => ⟨fun h => ?_, fun h => by rw [h]; field_simp⟩
  have h2 : w * c = n := mul_left_cancel₀ two_pi_I_ne_zero (by linear_combination h)
  rw [← h2]; field_simp

theorem expMul_dual_sub (hb : b ≠ 0) (hc : c = b ∨ c = b⁻¹) (x : ℂ) (n : ℕ) : expMul c (x - n * c⁻¹) = expMul c x := by
  have hc0 : c ≠ 0 := by rcases hc with rfl | rfl; exacts [hb, inv_ne_zero hb]
  rw [sub_eq_add_neg, expMul_add_right, (expMul_eq_one_iff (w := -(n * c⁻¹)) hc0).2 ⟨-n, by push_cast; ring⟩, mul_one]

omit [Fintype ι] in
theorem Generic.denominator_ne (hb : b ≠ 0) (hg : Generic b B) (hc : c = b ∨ c = b⁻¹) (i j : ι) (s : ℕ) :
    1 - expMul c (-B j + B i) * (expMul c c)⁻¹ ^ (s + 1) ≠ 0 := by
  have hc0 : c ≠ 0 := by rcases hc with rfl | rfl; exacts [hb, inv_ne_zero hb]
  rw [← expMul_sub_nat_mul]
  intro h
  obtain ⟨n, hn⟩ := (expMul_eq_one_iff hc0).1 (sub_eq_zero.1 h).symm
  rcases hc with rfl | rfl
  · have := (hg i j n (s + 1 : ℕ) (by push_cast at hn ⊢; linear_combination hn)).2.2
    omega
  · have := (hg i j (s + 1 : ℕ) n (by rw [inv_inv] at hn; push_cast at hn ⊢; linear_combination hn)).2.1
    omega

omit [Fintype ι] in
theorem Generic.not_pole (hg : Generic b B) {i j : ι} (hij : i ≠ j) : ¬ Pole b (B i - B j) := by
  rintro ⟨m, n, h⟩
  exact hij (hg i j (-m) (-n) (by push_cast; linear_combination h)).1

/-- `E(u) · u` near `0`. -/
theorem exists_extension_eq_div (hb : 0 < b.re) : ∃ g : ℂ → ℂ, AnalyticAt ℂ g 0 ∧
    g 0 = extension b b * (-(2 * Real.pi * I * b))⁻¹ ∧ ∀ᶠ u in 𝓝[≠] 0, extension b u = g u / u := by
  have hb0 := ne_zero_of_re_pos hb
  have hk : HasDerivAt (fun u => 1 - expMul b u) (-(2 * Real.pi * I * b)) 0 := by
    have : HasDerivAt (fun u => expMul b u) (exp (0 * (2 * Real.pi * I * b)) * (1 * (2 * Real.pi * I * b))) 0 :=
      ((hasDerivAt_id (0 : ℂ)).mul_const (2 * Real.pi * I * b)).cexp
    simpa using this.const_sub 1
  have hne : -(2 * Real.pi * I * b) ≠ 0 := neg_ne_zero.2 (mul_ne_zero two_pi_I_ne_zero hb0)
  have hda : AnalyticAt ℂ (dslope (fun u => 1 - expMul b u) 0) 0 := by
    have : Differentiable ℂ (dslope (fun u => 1 - expMul b u) 0) := fun x =>
      ((differentiableOn_dslope univ_mem).2 (fun y _ => by unfold expMul; fun_prop)).differentiableAt univ_mem
    exact this.analyticAt 0
  have h0 : dslope (fun u => 1 - expMul b u) 0 0 = -(2 * Real.pi * I * b) := by rw [dslope_same, hk.deriv]
  have hE : AnalyticAt ℂ (fun u => extension b (u + b)) 0 :=
    AnalyticAt.comp' (g := extension b) (f := fun u => u + b) (analyticAt_extension_left hb
      (not_pole_of_re_pos hb (by simpa using hb))) (by fun_prop)
  refine ⟨fun u => extension b (u + b) * (dslope (fun u => 1 - expMul b u) 0 u)⁻¹, hE.mul (hda.inv (by rwa [h0])),
    by simp only [h0, zero_add], ?_⟩
  have hnp : ∀ᶠ u in 𝓝[≠] (0 : ℂ), ¬ Pole b u := by
    have := eventually_not_mem_leftPoles (ι := Unit) hb (fun _ => 0) 0
    exact this.mono fun u hu h => hu ⟨(), by simpa using h⟩
  filter_upwards [eventually_expMul_ne_one hb0 0, self_mem_nhdsWithin, hnp] with u hu hu0 hp
  have hu0' : u ≠ 0 := hu0
  rw [extension_step hb (Or.inl rfl) hp, dslope_of_ne _ hu0', slope_def_field]
  have e0 : expMul b 0 = 1 := by simp [expMul]
  simp only [e0, sub_self, sub_zero]
  field_simp

/-- Near `-B_j` the integrand is a simple pole. -/
theorem exists_integrand_eq_div [DecidableEq ι] (hb : 0 < b.re) (hg : Generic b B) (hA : ∀ j, -B j ∉ rightPoles b A) (j : ι) :
    ∃ g : ℂ → ℂ, AnalyticAt ℂ g (-B j) ∧ g (-B j) = resFactor b A B j * exp (2 * Real.pi * I * z * B j) ∧
      ∀ᶠ w in 𝓝[≠] (-B j), integrand b z A B w = g w / (w - -B j) := by
  obtain ⟨g, h1, h2, h3⟩ := exists_extension_eq_div hb
  refine ⟨fun w => g (w + B j) * (∏ i ∈ Finset.univ.erase j, extension b (w + B i)) * (∏ i, recip b (w + A i)) *
    exp (-(2 * Real.pi * I * z * w)), ?_, ?_, ?_⟩
  · refine ((AnalyticAt.mul ?_ ?_).mul ?_).mul (by fun_prop)
    · exact AnalyticAt.comp' (g := g) (f := fun w => w + B j) (by simpa using h1) (by fun_prop)
    · refine Finset.analyticAt_fun_prod _ fun i hi => ?_
      refine AnalyticAt.comp' (g := extension b) (f := fun w => w + B i) (analyticAt_extension_left hb ?_) (by fun_prop)
      beta_reduce; rw [neg_add_eq_sub]; exact hg.not_pole (Finset.ne_of_mem_erase hi)
    · refine Finset.analyticAt_fun_prod _ fun i _ => ?_
      exact AnalyticAt.comp' (g := recip b) (f := fun w => w + A i)
        (analyticAt_recip_left hb fun h => hA j ⟨i, h⟩) (by fun_prop)
  · simp only [neg_add_cancel, h2, neg_add_eq_sub, resFactor]
    congr 2; ring
  · have ht : Tendsto (fun w : ℂ => w + B j) (𝓝[≠] (-B j)) (𝓝[≠] 0) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · have : Continuous fun w : ℂ => w + B j := by fun_prop
        simpa using (this.tendsto (-B j)).mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with w hw h
        exact hw (eq_neg_of_add_eq_zero_left h)
    filter_upwards [ht.eventually h3] with w hw
    simp only [integrand, ← Finset.mul_prod_erase _ _ (Finset.mem_univ j), hw, sub_neg_eq_add]
    ring

theorem analyticAt_ratio {s : ℕ} (hd : ∀ i, 1 - expMul c (w + B i) * (expMul c c)⁻¹ ^ (s + 1) ≠ 0) :
    AnalyticAt ℂ (fun w => ratio c A B w s) w := by
  have h : ∀ C : ι → ℂ, ∀ i, AnalyticAt ℂ (fun w => 1 - expMul c (w + C i) * (expMul c c)⁻¹ ^ (s + 1)) w := fun C i => by
    have : AnalyticAt ℂ (fun w => expMul c (w + C i)) w := by unfold expMul; fun_prop
    exact analyticAt_const.sub (this.mul analyticAt_const)
  exact Finset.analyticAt_fun_prod _ fun i _ => (h A i).div (h B i) (hd i)

omit [Fintype ι] in
theorem leftPoles_sub_nat_mul (hc : c = b ∨ c = b⁻¹) (h : w ∈ leftPoles b B) : ∀ n : ℕ, w - n * c ∈ leftPoles b B
  | 0 => by simpa using h
  | n + 1 => by
    have := leftPoles_sub hc (leftPoles_sub_nat_mul hc h n)
    rwa [show w - (n + 1 : ℕ) * c = w - n * c - c by push_cast; ring]

omit [Fintype ι] in
theorem not_rightPoles_sub_nat_mul (hc : c = b ∨ c = b⁻¹) (h : w ∉ rightPoles b A) : ∀ n : ℕ, w - n * c ∉ rightPoles b A
  | 0 => by simpa using h
  | n + 1 => by
    have := not_rightPoles_sub hc (not_rightPoles_sub_nat_mul hc h n)
    rwa [show w - (n + 1 : ℕ) * c = w - n * c - c by push_cast; ring]

theorem ratio_dual (hb : b ≠ 0) (n s : ℕ) : ratio b⁻¹ A B (w - n * b) s = ratio b⁻¹ A B w s := by
  have h : ∀ x, expMul b⁻¹ (w - n * b + x) = expMul b⁻¹ (w + x) := fun x => by
    have := expMul_dual_sub hb (Or.inr rfl) (w + x) n
    rw [inv_inv] at this
    rw [← this]; congr 1; ring
  simp only [ratio, h]

/-- The factor of `N` steps from `w`. -/
noncomputable def steps (c z : ℂ) (A B : ι → ℂ) (w : ℂ) (N : ℕ) : ℂ :=
  expMul c z ^ N * ∏ s ∈ Finset.range N, ratio c A B w s

/-- Both families of steps. -/
theorem integrand_sub_cone (hb : 0 < b.re) {m n : ℕ} (hR : w ∉ rightPoles b A)
    (hL : w - (m * b⁻¹ + n * b) ∉ leftPoles b B)
    (h1 : ∀ s < n, ∀ i, 1 - expMul b (w + B i) * (expMul b b)⁻¹ ^ (s + 1) ≠ 0)
    (h2 : ∀ s < m, ∀ i, 1 - expMul b⁻¹ (w + B i) * (expMul b⁻¹ b⁻¹)⁻¹ ^ (s + 1) ≠ 0) :
    integrand b z A B (w - (m * b⁻¹ + n * b)) =
      steps b⁻¹ z A B w m * steps b z A B w n * integrand b z A B w := by
  have hb0 := ne_zero_of_re_pos hb
  have low : ∀ {c v : ℂ} {N s : ℕ}, (c = b ∨ c = b⁻¹) → s < N → v - N * c ∉ leftPoles b B →
      v - (s + 1 : ℕ) * c ∉ leftPoles b B := fun {c v N s} hc hs h h' => h (by
    have := leftPoles_sub_nat_mul hc h' (N - (s + 1))
    rwa [sub_sub, ← add_mul, ← Nat.cast_add, Nat.add_sub_cancel' hs] at this)
  have hL' : w - n * b - m * b⁻¹ ∉ leftPoles b B := by rwa [sub_sub, add_comm]
  have hLn : w - n * b ∉ leftPoles b B := fun h => hL' (leftPoles_sub_nat_mul (Or.inr rfl) h m)
  have e : ∀ i, expMul b⁻¹ (w - n * b + B i) = expMul b⁻¹ (w + B i) := fun i => by
    have := expMul_dual_sub hb0 (Or.inr rfl) (w + B i) n
    rw [inv_inv] at this
    rw [← this]; congr 1; ring
  rw [show w - (m * b⁻¹ + n * b) = w - n * b - m * b⁻¹ by ring,
    integrand_sub_nat_mul hb (Or.inr rfl) (not_rightPoles_sub_nat_mul (Or.inl rfl) hR n) m
      (fun s hs => low (Or.inr rfl) hs hL') (fun s hs i => by rw [e]; exact h2 s hs i),
    integrand_sub_nat_mul hb (Or.inl rfl) hR n (fun s hs => low (Or.inl rfl) hs hLn) h1]
  simp only [ratio_dual hb0, steps]
  ring

/-- **The residue at a left pole.** -/
theorem residue_leftPole [DecidableEq ι] (hb : 0 < b.re) (hg : Generic b B) (hA : ∀ j, -B j ∉ rightPoles b A)
    (p : ι × ℕ × ℕ) : SeparatedContour.residue (integrand b z A B) (leftPole b B p) =
      resFactor b A B p.1 * exp (2 * Real.pi * I * z * B p.1) *
        (steps b⁻¹ z A B (-B p.1) p.2.1 * steps b z A B (-B p.1) p.2.2) := by
  obtain ⟨j, m, n⟩ := p
  have hb0 := ne_zero_of_re_pos hb
  obtain ⟨g, g1, g2, g3⟩ := exists_integrand_eq_div (z := z) hb hg hA j
  have hd : ∀ {c : ℂ}, (c = b ∨ c = b⁻¹) → ∀ s i, 1 - expMul c (-B j + B i) * (expMul c c)⁻¹ ^ (s + 1) ≠ 0 :=
    fun hc s i => hg.denominator_ne hb0 hc i j s
  have hsa : ∀ {c : ℂ}, (c = b ∨ c = b⁻¹) → ∀ N, AnalyticAt ℂ (fun w => steps c z A B w N) (-B j) := fun hc N =>
    analyticAt_const.mul (Finset.analyticAt_fun_prod _ fun s _ => analyticAt_ratio (hd hc s))
  set C : ℂ := m * b⁻¹ + n * b
  have hp : leftPole b B (j, m, n) + C = -B j := by simp only [leftPole, C]; ring
  have hda : ∀ {c : ℂ}, (c = b ∨ c = b⁻¹) → ∀ N : ℕ, ∀ᶠ w in 𝓝 (-B j), ∀ s < N, ∀ i,
      1 - expMul c (w + B i) * (expMul c c)⁻¹ ^ (s + 1) ≠ 0 := fun {c} hc N => by
    have : ∀ᶠ w in 𝓝 (-B j), ∀ s ∈ Finset.range N, ∀ i, 1 - expMul c (w + B i) * (expMul c c)⁻¹ ^ (s + 1) ≠ 0 := by
      refine (Finset.eventually_all _).2 fun s _ => eventually_all.2 fun i => ?_
      have hcont : Continuous fun w => 1 - expMul c (w + B i) * (expMul c c)⁻¹ ^ (s + 1) := by
        unfold expMul; fun_prop
      exact hcont.continuousAt.eventually_ne (hd hc s i)
    exact this.mono fun w h s hs => h s (Finset.mem_range.2 hs)
  have ht : Tendsto (fun w : ℂ => w - C) (𝓝[≠] (-B j)) (𝓝[≠] (-B j - C)) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : Continuous fun w : ℂ => w - C := by fun_prop
      exact (this.tendsto (-B j)).mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with w hw h
      exact hw (sub_left_injective h)
  have ht' : Tendsto (fun w : ℂ => w + C) (𝓝[≠] (leftPole b B (j, m, n))) (𝓝[≠] (-B j)) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : Continuous fun w : ℂ => w + C := by fun_prop
      have := (this.tendsto (leftPole b B (j, m, n))).mono_left (nhdsWithin_le_nhds (s := {leftPole b B (j, m, n)}ᶜ))
      rwa [hp] at this
    · filter_upwards [self_mem_nhdsWithin] with w hw h
      exact hw (add_left_injective C (by simpa only [hp] using h))
  have key : ∀ᶠ w in 𝓝[≠] (-B j), integrand b z A B (w - C) =
      steps b⁻¹ z A B w m * steps b z A B w n * g w / (w - -B j) := by
    filter_upwards [g3, (hda (Or.inl rfl) n).filter_mono nhdsWithin_le_nhds,
      (hda (Or.inr rfl) m).filter_mono nhdsWithin_le_nhds, ht.eventually (eventually_not_mem_leftPoles hb B _),
      (eventually_not_mem_rightPoles hb (hA j)).filter_mono nhdsWithin_le_nhds] with w h1 h2 h3 h4 h5
    rw [integrand_sub_cone hb h5 h4 h2 h3, h1, mul_div_assoc]
  have hG : AnalyticAt ℂ (fun w => steps b⁻¹ z A B (w + C) m * steps b z A B (w + C) n * g (w + C)) (leftPole b B (j, m, n)) :=
    AnalyticAt.comp' (g := fun w => steps b⁻¹ z A B w m * steps b z A B w n * g w) (f := fun w => w + C)
      (by beta_reduce; rw [hp]; exact ((hsa (Or.inr rfl) m).mul (hsa (Or.inl rfl) n)).mul g1) (by fun_prop)
  rw [SeparatedContour.residue_of_simple hG]
  · simp only [hp, g2]; ring
  · filter_upwards [ht'.eventually key] with w hw
    rw [add_sub_cancel_right] at hw
    rw [hw, ← hp]; congr 1; ring

end Complex.Faddeev
