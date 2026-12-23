import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation

/-!
# The linking integral of a cone and a curve in `ℝ⁴` does not change under deformations

`coneInt_deform`: Stokes' theorem on the product of `[0, 1]²` with the two parameter intervals.

Archimedean step: T2 `coneInt_deform`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

/-- Parameters `(σ, ρ, s, t)` and the two velocities. -/
abbrev Par := (ℝ × ℝ × ℝ × ℝ) × E4 × E4

variable {a b : ℝ} (x y : ℝ → E4) (p : E4) (A B D : Coef)

/-- `comb` as a function on `Par`. -/
noncomputable def cb (f g h : ℝ → ℝ → ℝ) (m : Par) : E4 := comb x y p f g h m.1.1 m.1.2.1 m.1.2.2.1 m.1.2.2.2

/-- A multiple of the first velocity. -/
noncomputable def vx (f : ℝ → ℝ → ℝ) (m : Par) : E4 := f m.1.1 m.1.2.1 • m.2.1

/-- A multiple of the second velocity. -/
noncomputable def vy (f : ℝ → ℝ → ℝ) (m : Par) : E4 := (-f m.1.1 m.1.2.1) • m.2.2

/-- The derivative in `σ`. -/
noncomputable def d1 (m : Par) : ℝ := dang (cb x y p A.f B.f D.f m) (cb x y p A.f₂ B.f₂ D.f₂ m) (vx A.f m) (vy B.f m)
  (cb x y p A.f₁ B.f₁ D.f₁ m) (cb x y p A.f₁₂ B.f₁₂ D.f₁₂ m) (vx A.f₁ m) (vy B.f₁ m)

/-- The derivative in `ρ`. -/
noncomputable def d2 (m : Par) : ℝ := dang (cb x y p A.f B.f D.f m) (cb x y p A.f₁ B.f₁ D.f₁ m) (vx A.f m) (vy B.f m)
  (cb x y p A.f₂ B.f₂ D.f₂ m) (cb x y p A.f₁₂ B.f₁₂ D.f₁₂ m) (vx A.f₂ m) (vy B.f₂ m)

/-- The derivative in `s`. -/
noncomputable def d3 (m : Par) : ℝ := dang (cb x y p A.f B.f D.f m) (cb x y p A.f₁ B.f₁ D.f₁ m) (cb x y p A.f₂ B.f₂ D.f₂ m) (vy B.f m)
  (vx A.f m) (vx A.f₁ m) (vx A.f₂ m) 0

/-- The derivative in `t`. -/
noncomputable def d4 (m : Par) : ℝ := dang (cb x y p A.f B.f D.f m) (cb x y p A.f₁ B.f₁ D.f₁ m) (cb x y p A.f₂ B.f₂ D.f₂ m) (vx A.f m)
  (vy B.f m) (vy B.f₁ m) (vy B.f₂ m) 0

/-- The compact set of the parameters. -/
def box (a b : ℝ) : Set (ℝ × ℝ × ℝ × ℝ) := Icc 0 1 ×ˢ Icc 0 1 ×ˢ Icc 0 a ×ˢ Icc 0 b

/-- The measure on the four parameters. -/
noncomputable def boxMeas (a b : ℝ) : Measure (ℝ × ℝ × ℝ × ℝ) := (volume.restrict (Ioc 0 1)).prod (coneMeas a b)

/-- The velocities at the parameters. -/
noncomputable def par (q : ℝ × ℝ × ℝ × ℝ) : Par := (q, deriv x q.2.2.1, deriv y q.2.2.2)

variable {x y p A B D} (hx : Closed4 a x) (hy : Closed4 b y) (hA : ∀ σ, A.f σ 0 = 0) (hB : ∀ σ, B.f σ 1 = 0)
  (h0 : ∀ σ ∈ Icc (0 : ℝ) 1, ∀ ρ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, comb x y p A.f B.f D.f σ ρ s t ≠ 0)

lemma continuous_vx {f : ℝ → ℝ → ℝ} (hf : Continuous fun q : ℝ × ℝ => f q.1 q.2) : Continuous (vx f) :=
  (hf.comp (by fun_prop : Continuous fun m : Par => (m.1.1, m.1.2.1))).smul (by fun_prop)

lemma continuous_vy {f : ℝ → ℝ → ℝ} (hf : Continuous fun q : ℝ × ℝ => f q.1 q.2) : Continuous (vy f) :=
  (hf.comp (by fun_prop : Continuous fun m : Par => (m.1.1, m.1.2.1))).neg.smul (by fun_prop)

include hx hy in
lemma continuousOn_cb {f g h : ℝ → ℝ → ℝ} (hf : Continuous fun q : ℝ × ℝ => f q.1 q.2)
    (hg : Continuous fun q : ℝ × ℝ => g q.1 q.2) (hh : Continuous fun q : ℝ × ℝ => h q.1 q.2) :
    ContinuousOn (cb x y p f g h) (box a b ×ˢ univ) :=
  continuousOn_comb hf hg hh (by fun_prop) (by fun_prop) (hx.cont.comp (by fun_prop) fun _ hm => hm.1.2.2.1)
    (hy.cont.comp (by fun_prop) fun _ hm => hm.1.2.2.2)

include hx hy in
lemma integrable_box {G : Par → ℝ} (hG : ContinuousOn G (box a b ×ˢ univ)) : Integrable (fun q => G (par x y q)) (boxMeas a b) := by
  obtain ⟨B₁, h1⟩ := hx.ae_reg
  obtain ⟨B₂, h2⟩ := hy.ae_reg
  have hm := fun c : ℝ => ae_restrict_mem (μ := volume) (measurableSet_Ioc (a := (0 : ℝ)) (b := c))
  have q1 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) 1)) (ν := coneMeas a b)
  have q2 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) 1)) (ν := coneMeas a b)
  have q3 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) 1))
    (ν := (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)))
  have q4 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) 1))
    (ν := (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)))
  have q5 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  have q6 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  haveI : IsFiniteMeasure (boxMeas a b) := by unfold boxMeas; infer_instance
  have hK : IsCompact (box a b) := isCompact_Icc.prod (isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc))
  refine integrable_vel (μ := boxMeas a b) hK ?_ (U := fun q => deriv x q.2.2.1) (V := fun q => deriv y q.2.2.2)
    ((measurable_deriv x).comp (by fun_prop)) ((measurable_deriv y).comp (by fun_prop)) (B := max B₁ B₂) ?_ hG
  · filter_upwards [q1.ae (hm 1), q2.ae (q3.ae (hm 1)), q2.ae (q4.ae (q5.ae (hm a))), q2.ae (q4.ae (q6.ae (hm b)))] with q h3 h4 h5 h6
    exact ⟨Ioc_subset_Icc_self h3, Ioc_subset_Icc_self h4, Ioc_subset_Icc_self h5, Ioc_subset_Icc_self h6⟩
  · filter_upwards [q2.ae (q4.ae (q5.ae h1)), q2.ae (q4.ae (q6.ae h2))] with q h3 h4
    exact ⟨h3.2.trans (le_max_left _ _), h4.2.trans (le_max_right _ _)⟩

section Pointwise

lemma hasDerivAt_comb₁ {f f' g g' h h' : ℝ → ℝ → ℝ} (hf : ∀ σ ρ, HasDerivAt (fun σ => f σ ρ) (f' σ ρ) σ)
    (hg : ∀ σ ρ, HasDerivAt (fun σ => g σ ρ) (g' σ ρ) σ) (hh : ∀ σ ρ, HasDerivAt (fun σ => h σ ρ) (h' σ ρ) σ) (σ ρ s t : ℝ) :
    HasDerivAt (fun σ => comb x y p f g h σ ρ s t) (comb x y p f' g' h' σ ρ s t) σ :=
  (((hf σ ρ).smul_const _).sub ((hg σ ρ).smul_const _)).add ((hh σ ρ).smul_const _)

lemma hasDerivAt_comb₂ {f f' g g' h h' : ℝ → ℝ → ℝ} (hf : ∀ σ ρ, HasDerivAt (f σ) (f' σ ρ) ρ)
    (hg : ∀ σ ρ, HasDerivAt (g σ) (g' σ ρ) ρ) (hh : ∀ σ ρ, HasDerivAt (h σ) (h' σ ρ) ρ) (σ ρ s t : ℝ) :
    HasDerivAt (fun ρ => comb x y p f g h σ ρ s t) (comb x y p f' g' h' σ ρ s t) ρ :=
  (((hf σ ρ).smul_const _).sub ((hg σ ρ).smul_const _)).add ((hh σ ρ).smul_const _)

lemma hasDerivAt_comb₃ (f g h : ℝ → ℝ → ℝ) (σ ρ t : ℝ) {s : ℝ} {x' : E4} (hs : HasDerivAt x x' s) :
    HasDerivAt (fun s => comb x y p f g h σ ρ s t) (f σ ρ • x') s :=
  ((hs.const_smul (f σ ρ)).sub_const _).add_const _

lemma hasDerivAt_comb₄ (f g h : ℝ → ℝ → ℝ) (σ ρ s : ℝ) {t : ℝ} {y' : E4} (ht : HasDerivAt y y' t) :
    HasDerivAt (fun t => comb x y p f g h σ ρ s t) ((-g σ ρ) • y') t := by
  rw [neg_smul]
  exact ((ht.const_smul (g σ ρ)).const_sub _).add_const _

end Pointwise

/-- The four derivatives, at the parameters `q`. -/
lemma derivs {q : ℝ × ℝ × ℝ × ℝ} (h : comb x y p A.f B.f D.f q.1 q.2.1 q.2.2.1 q.2.2.2 ≠ 0) :
    d1 x y p A B D (par x y q) - d2 x y p A B D (par x y q) + d3 x y p A B D (par x y q) - d4 x y p A B D (par x y q) = 0 :=
  dang_closed h _ _ _ _ _ _ _ _ _ 0

lemma vx_zero {f : ℝ → ℝ → ℝ} {σ ρ : ℝ} (h : f σ ρ = 0) (c : ℝ × ℝ) (w : E4 × E4) : vx f ((σ, ρ, c), w) = 0 := by
  simp only [vx, h, zero_smul]

lemma vy_zero {f : ℝ → ℝ → ℝ} {σ ρ : ℝ} (h : f σ ρ = 0) (c : ℝ × ℝ) (w : E4 × E4) : vy f ((σ, ρ, c), w) = 0 := by
  simp only [vy, h, neg_zero, zero_smul]

lemma ang_zero₃ (z u w : E4) : ang z u 0 w = 0 := by simp [ang, det4]

lemma ang_zero₄ (z u v : E4) : ang z u v 0 = 0 := by simp [ang, det4]

include hx hy h0

lemma continuousOn_d (i : Fin 4) :
    ContinuousOn (![d1 x y p A B D, d2 x y p A B D, d3 x y p A B D, d4 x y p A B D] i) (box a b ×ˢ univ) := by
  have c0 := continuousOn_cb (p := p) hx hy A.cf B.cf D.cf
  have c1 := continuousOn_cb (p := p) hx hy A.cf₁ B.cf₁ D.cf₁
  have c2 := continuousOn_cb (p := p) hx hy A.cf₂ B.cf₂ D.cf₂
  have c12 := continuousOn_cb (p := p) hx hy A.cf₁₂ B.cf₁₂ D.cf₁₂
  have u0 := (continuous_vx A.cf).continuousOn (s := box a b ×ˢ univ)
  have u1 := (continuous_vx A.cf₁).continuousOn (s := box a b ×ˢ univ)
  have u2 := (continuous_vx A.cf₂).continuousOn (s := box a b ×ˢ univ)
  have w0 := (continuous_vy B.cf).continuousOn (s := box a b ×ˢ univ)
  have w1 := (continuous_vy B.cf₁).continuousOn (s := box a b ×ˢ univ)
  have w2 := (continuous_vy B.cf₂).continuousOn (s := box a b ×ˢ univ)
  have n : ∀ m ∈ box a b ×ˢ univ, cb x y p A.f B.f D.f m ≠ 0 := fun m hm => h0 _ hm.1.1 _ hm.1.2.1 _ hm.1.2.2.1 _ hm.1.2.2.2
  fin_cases i
  · exact continuousOn_dang c0 c2 u0 w0 c1 c12 u1 w1 n
  · exact continuousOn_dang c0 c1 u0 w0 c2 c12 u2 w2 n
  · exact continuousOn_dang c0 c1 c2 w0 u0 u1 u2 continuousOn_const n
  · exact continuousOn_dang c0 c1 c2 u0 w0 w1 w2 continuousOn_const n

lemma integrable_d (i : Fin 4) :
    Integrable (fun q => ![d1 x y p A B D, d2 x y p A B D, d3 x y p A B D, d4 x y p A B D] i (par x y q)) (boxMeas a b) :=
  integrable_box hx hy (continuousOn_d hx hy h0 i)

/-- The integral over `s` vanishes. -/
lemma integral_d3 : ∫ q, d3 x y p A B D (par x y q) ∂boxMeas a b = 0 := by
  refine integral_zero_snd (integrable_d hx hy h0 2) ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with σ hσ hi
  refine integral_zero_snd hi ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with ρ hρ hi
  refine integral_zero_fst hi ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with t ht hi
  replace hσ := Ioc_subset_Icc_self hσ
  replace hρ := Ioc_subset_Icc_self hρ
  replace ht := Ioc_subset_Icc_self ht
  refine hx.integral_deriv (F := fun s => ang (comb x y p A.f B.f D.f σ ρ s t) (comb x y p A.f₁ B.f₁ D.f₁ σ ρ s t)
    (comb x y p A.f₂ B.f₂ D.f₂ σ ρ s t) ((-B.f σ ρ) • deriv y t)) ?_ ?_ (fun s hs h1 => ?_) hi
  · have c := fun {f g h : ℝ → ℝ → ℝ} (hf : Continuous fun q : ℝ × ℝ => f q.1 q.2) (hg : Continuous fun q : ℝ × ℝ => g q.1 q.2)
        (hh : Continuous fun q : ℝ × ℝ => h q.1 q.2) =>
      continuousOn_comb (x := x) (y := y) (p := p) (S := Icc 0 a) hf hg hh (σ := fun _ : ℝ => σ) (ρ := fun _ => ρ) (s := id)
        (t := fun _ => t) continuous_const continuous_const hx.cont continuousOn_const
    exact continuousOn_ang (c A.cf B.cf D.cf) (c A.cf₁ B.cf₁ D.cf₁) (c A.cf₂ B.cf₂ D.cf₂) continuousOn_const
      fun s hs => h0 σ hσ ρ hρ s hs t ht
  · simp only [comb, hx.closed]
  · exact hasDerivAt_ang (hasDerivAt_comb₃ _ _ _ σ ρ t h1) (hasDerivAt_comb₃ _ _ _ σ ρ t h1) (hasDerivAt_comb₃ _ _ _ σ ρ t h1)
      (hasDerivAt_const s _) (h0 σ hσ ρ hρ s (Ioo_subset_Icc_self hs) t ht)

/-- The integral over `t` vanishes. -/
lemma integral_d4 : ∫ q, d4 x y p A B D (par x y q) ∂boxMeas a b = 0 := by
  refine integral_zero_snd (integrable_d hx hy h0 3) ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with σ hσ hi
  refine integral_zero_snd hi ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with ρ hρ hi
  refine integral_zero_snd hi ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with s hs hi
  replace hσ := Ioc_subset_Icc_self hσ
  replace hρ := Ioc_subset_Icc_self hρ
  replace hs := Ioc_subset_Icc_self hs
  refine hy.integral_deriv (F := fun t => ang (comb x y p A.f B.f D.f σ ρ s t) (comb x y p A.f₁ B.f₁ D.f₁ σ ρ s t)
    (comb x y p A.f₂ B.f₂ D.f₂ σ ρ s t) (A.f σ ρ • deriv x s)) ?_ ?_ (fun t ht h1 => ?_) hi
  · have c := fun {f g h : ℝ → ℝ → ℝ} (hf : Continuous fun q : ℝ × ℝ => f q.1 q.2) (hg : Continuous fun q : ℝ × ℝ => g q.1 q.2)
        (hh : Continuous fun q : ℝ × ℝ => h q.1 q.2) =>
      continuousOn_comb (x := x) (y := y) (p := p) (S := Icc 0 b) hf hg hh (σ := fun _ : ℝ => σ) (ρ := fun _ => ρ) (s := fun _ => s)
        (t := id) continuous_const continuous_const continuousOn_const hy.cont
    exact continuousOn_ang (c A.cf B.cf D.cf) (c A.cf₁ B.cf₁ D.cf₁) (c A.cf₂ B.cf₂ D.cf₂) continuousOn_const
      fun t ht => h0 σ hσ ρ hρ s hs t ht
  · simp only [comb, hy.closed]
  · exact hasDerivAt_ang (hasDerivAt_comb₄ _ _ _ σ ρ s h1) (hasDerivAt_comb₄ _ _ _ σ ρ s h1) (hasDerivAt_comb₄ _ _ _ σ ρ s h1)
      (hasDerivAt_const t _) (h0 σ hσ ρ hρ s hs t (Ioo_subset_Icc_self ht))

include hA hB in
/-- The integral over `ρ` vanishes, because the form vanishes at both ends. -/
lemma integral_d2 : ∫ q, d2 x y p A B D (par x y q) ∂boxMeas a b = 0 := by
  refine integral_zero_snd (integrable_d hx hy h0 1) ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with σ hσ hi
  refine integral_zero_fst hi ?_
  have q5 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  have q6 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  filter_upwards [q5.ae (ae_restrict_mem measurableSet_Ioc), q6.ae (ae_restrict_mem measurableSet_Ioc)] with c hs ht hi
  replace hσ := Ioc_subset_Icc_self hσ
  replace hs := Ioc_subset_Icc_self hs
  replace ht := Ioc_subset_Icc_self ht
  let F : ℝ → ℝ := fun ρ => ang (comb x y p A.f B.f D.f σ ρ c.1 c.2) (comb x y p A.f₁ B.f₁ D.f₁ σ ρ c.1 c.2)
    (A.f σ ρ • deriv x c.1) ((-B.f σ ρ) • deriv y c.2)
  have hd : ∀ ρ ∈ uIcc (0 : ℝ) 1, HasDerivAt F (d2 x y p A B D (par x y (σ, ρ, c))) ρ := fun ρ hρ => by
    rw [uIcc_of_le zero_le_one] at hρ
    exact hasDerivAt_ang (hasDerivAt_comb₂ A.d₂ B.d₂ D.d₂ σ ρ _ _) (hasDerivAt_comb₂ A.d₁₂ B.d₁₂ D.d₁₂ σ ρ _ _)
      ((A.d₂ σ ρ).smul_const _) ((B.d₂ σ ρ).neg.smul_const _) (h0 σ hσ ρ hρ _ hs _ ht)
  rw [← intervalIntegral.integral_of_le zero_le_one, intervalIntegral.integral_eq_sub_of_hasDerivAt hd
    ((intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one).2 hi)]
  simp only [F, hA, hB, neg_zero, zero_smul, ang_zero₃, ang_zero₄, sub_zero]

include hA hB in
/-- **The integral of the angular form over a cone and a curve does not change under a deformation.** -/
theorem coneInt_deform :
    ∫ q, coneForm x y p A B D 0 q ∂coneMeas a b = ∫ q, coneForm x y p A B D 1 q ∂coneMeas a b := by
  have i1 : Integrable (fun q => d1 x y p A B D (par x y q)) (boxMeas a b) := integrable_d hx hy h0 0
  have i2 : Integrable (fun q => d2 x y p A B D (par x y q)) (boxMeas a b) := integrable_d hx hy h0 1
  have i3 : Integrable (fun q => d3 x y p A B D (par x y q)) (boxMeas a b) := integrable_d hx hy h0 2
  have i4 : Integrable (fun q => d4 x y p A B D (par x y q)) (boxMeas a b) := integrable_d hx hy h0 3
  have hm := fun c : ℝ => ae_restrict_mem (μ := volume) (measurableSet_Ioc (a := (0 : ℝ)) (b := c))
  have q3 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) 1))
    (ν := (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)))
  have q4 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) 1))
    (ν := (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)))
  have q5 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  have q6 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  have hc : ∀ᵐ c ∂coneMeas a b, c.1 ∈ Icc (0 : ℝ) 1 ∧ c.2.1 ∈ Icc 0 a ∧ c.2.2 ∈ Icc 0 b := by
    filter_upwards [q3.ae (hm 1), q4.ae (q5.ae (hm a)), q4.ae (q6.ae (hm b))] with c h1 h2 h3
    exact ⟨Ioc_subset_Icc_self h1, Ioc_subset_Icc_self h2, Ioc_subset_Icc_self h3⟩
  -- the sum of the four integrals
  have e1 : ∫ q, d1 x y p A B D (par x y q) ∂boxMeas a b = 0 := by
    have e : ∫ q, (d2 x y p A B D (par x y q) - d3 x y p A B D (par x y q) + d4 x y p A B D (par x y q)) ∂boxMeas a b = 0 := by
      refine (integral_add (i2.sub i3) i4).trans ?_
      rw [integral_d4 hx hy h0, add_zero]
      refine (integral_sub i2 i3).trans ?_
      rw [integral_d2 hx hy hA hB h0, integral_d3 hx hy h0, sub_zero]
    rw [← e]
    refine integral_congr_ae ?_
    have r1 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) 1)) (ν := coneMeas a b)
    have r2 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) 1)) (ν := coneMeas a b)
    filter_upwards [r1.ae (hm 1), r2.ae hc] with q h1 h2
    have h3 := derivs (h0 q.1 (Ioc_subset_Icc_self h1) q.2.1 h2.1 q.2.2.1 h2.2.1 q.2.2.2 h2.2.2)
    linarith
  -- the integral over `σ`
  have hz : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have ho : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  have e2 : ∫ c, (coneForm x y p A B D 1 c - coneForm x y p A B D 0 c) ∂coneMeas a b = 0 := by
    refine Eq.trans ?_ ((integral_prod_symm _ i1).symm.trans e1)
    refine integral_congr_ae ?_
    filter_upwards [hc, i1.prod_left_ae] with c h1 hi
    have hd : ∀ σ ∈ uIcc (0 : ℝ) 1, HasDerivAt (fun σ => coneForm x y p A B D σ c) (d1 x y p A B D (par x y (σ, c))) σ :=
      fun σ hσ => by
        rw [uIcc_of_le zero_le_one] at hσ
        exact hasDerivAt_ang (hasDerivAt_comb₁ A.d₁ B.d₁ D.d₁ σ _ _ _) (hasDerivAt_comb₁ A.d₂₁ B.d₂₁ D.d₂₁ σ _ _ _)
          ((A.d₁ σ _).smul_const _) ((B.d₁ σ _).neg.smul_const _) (h0 σ hσ _ h1.1 _ h1.2.1 _ h1.2.2)
    exact (intervalIntegral.integral_eq_sub_of_hasDerivAt hd
      ((intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one).2 hi)).symm.trans (intervalIntegral.integral_of_le zero_le_one)
  rw [integral_sub (integrable_coneForm hx hy h0 ho) (integrable_coneForm hx hy h0 hz), sub_eq_zero] at e2
  exact e2.symm

end QOU.FluidDynamics.S3
