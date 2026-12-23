import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy

/-!
# A Biot–Savart field of infinite energy

Let `V i` be a smooth field with support near the base point, positive multiple of the coordinate field `∂/∂kᵢ` for the coordinates
`k = Y/c` of the projective model. At the distance `ρ` the field `BS(V i)` has at least the length `κ/cosh ρ` at the points where the
direction `i` is not close to the radius. For `i = 0` and `i = 1` together these are all points outside a ball. Since `1/cosh² ρ` is not
integrable, at least one of the two fields `BS(V 0)`, `BS(V 1)` has infinite energy. So property (1) of the source does not hold for all
smooth fields of compact support.

Archimedean step: T3 growth of the volume in hyperbolic space

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

/-- Left translations act linearly on the hyperboloid. -/
lemma hy_mul (g p : H3) : hy (g * p) = ch p • hy g + dhy g (hy p) := by
  have hg := mul_inv_cancel₀ g.pos.ne'
  have hh : 2 * (1 / 2 : ℝ) = 1 := by norm_num
  refine PiLp.ext fun i => ?_
  fin_cases i
  · have h := Y₀_mul (a := g.z.re) (x := p.z.re) (y := p.z.im) (s := p.t) (v := p.t⁻¹) hh hg
    rw [← ch_core, ← hy_core] at h
    simpa [dhy, hy, mul_comm] using h
  · have h := Y₀_mul (a := g.z.im) (x := p.z.im) (y := p.z.re) (s := p.t) (v := p.t⁻¹) hh hg
    rw [C_comm, Y_comm, ← ch_core, ← hy_core] at h
    simpa [dhy, hy, mul_comm] using h
  · have h := Y_mul (a := g.z.re) (b := g.z.im) (x := p.z.re) (y := p.z.im) (s := p.t) (v := p.t⁻¹) hh hg
    rw [← ch_core, ← hy_core, ← hy_core] at h
    change hy (g * p) 2 = ch p * hy g 2 + (g.t * (hy g 0 * hy p 0 + hy g 1 * hy p 1 + hy p 2) - hy g 2 * hy p 2)
    rw [hy_core (g * p)]
    refine Eq.trans ?_ h
    simp [mul_comm]

lemma dhy_mul (g p : H3) (v : T3) : dhy (g * p) v = (inner ℝ (gch p) v : ℝ) • hy g + dhy g (dhy p v) := by
  have h1 := g.pos.ne'
  have h2 := p.pos.ne'
  refine PiLp.ext fun i => ?_
  simp only [inner3, ch_eq, gch, hy, dhy, mul_z, mul_t, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]
  fin_cases i <;> simp <;> field_simp <;> ring

lemma ch_mul' (g p : H3) : ch (g * p) = ch g * ch p + inner ℝ (gch g) (hy p) := by
  have h := C_mul (h := 1 / 2) (a := g.z.re) (b := g.z.im) (x := p.z.re) (y := p.z.im) (s := p.t) (v := p.t⁻¹) (by norm_num)
    (mul_inv_cancel₀ g.pos.ne')
  rw [← hy_core, ← ch_core, ← ch_core] at h
  rw [inner3, ch_core (g * p)]
  simpa [gch, show hy p 0 = p.z.re * p.t⁻¹ from rfl, show hy p 1 = p.z.im * p.t⁻¹ from rfl, show hy g 0 = g.z.re * g.t⁻¹ from rfl,
    show hy g 1 = g.z.im * g.t⁻¹ from rfl, mul_comm] using h

lemma gch_inv (y : H3) : gch y⁻¹ = -hy y := by
  have h1 := y.pos.ne'
  refine PiLp.ext fun i => ?_
  fin_cases i <;> simp [gch, hy, ch_eq, inv_z, inv_t] <;> field_simp; ring

lemma ch_inv (y : H3) : ch y⁻¹ = ch y := by
  have h := C_inv (h := 1 / 2) (a := y.z.re) (b := y.z.im) (mul_inv_cancel₀ y.pos.ne')
  rw [ch_core, ch_core y, ← h]; simp

lemma dhy_inner (x : H3) (v w : T3) : (inner ℝ (dhy x v) (dhy x w) : ℝ) = inner ℝ v w + inner ℝ (gch x) v * inner ℝ (gch x) w := by
  have h2 := t_mul x
  have h3 := ch_sq x
  rw [inner3, inner3, inner3, inner3]
  simp only [dhy, gch]
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  simp
  grind

lemma hy_dhy (x : H3) (v : T3) : (inner ℝ (hy x) (dhy x v) : ℝ) = ch x * inner ℝ (gch x) v := by
  have h2 := t_mul x
  have h3 := ch_sq x
  rw [inner3, inner3]
  simp only [dhy, gch]
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  simp
  grind

/-- `|O × ∂ₑO|² = c² - 1 - (∂ₑc)²`. -/
lemma norm_main_sq (g : H3) (v : T3) (hv : ‖v‖ = 1) : ‖cross (hy g) (dhy g v)‖ ^ 2 = ch g ^ 2 - 1 - (inner ℝ (gch g) v : ℝ) ^ 2 := by
  rw [norm_cross_sq, norm_hy_sq, dhy_sq, hy_dhy, hv]; ring

/-- The cofactors of `v ↦ ∂ᵥO` are of the order `c`. -/
lemma norm_cof_le (g : H3) (P Q : T3) : ‖cross (dhy g P) (dhy g Q)‖ ≤ 2 * ch g * (‖P‖ * ‖Q‖) := by
  have hC := one_le_ch g
  have hN : ‖gch g‖ ^ 2 = ch g ^ 2 - 1 := by rw [norm_gch, norm_hy_sq]
  have b1 := abs_real_inner_le_norm (gch g) P
  have b2 := abs_real_inner_le_norm (gch g) Q
  have b3 := abs_real_inner_le_norm P Q
  refine abs_le_of_sq_le_sq' ?_ (by positivity) |>.2
  rw [norm_cross_sq, dhy_sq, dhy_sq, dhy_inner]
  set p := (inner ℝ (gch g) P : ℝ)
  set q := (inner ℝ (gch g) Q : ℝ)
  set r := (inner ℝ P Q : ℝ)
  have e1 : p ^ 2 ≤ (‖gch g‖ * ‖P‖) ^ 2 := by rw [← sq_abs]; gcongr
  have e2 : q ^ 2 ≤ (‖gch g‖ * ‖Q‖) ^ 2 := by rw [← sq_abs]; gcongr
  have e3 : |r * (p * q)| ≤ ‖P‖ * ‖Q‖ * (‖gch g‖ * ‖P‖ * (‖gch g‖ * ‖Q‖)) := by rw [abs_mul, abs_mul]; gcongr
  have e4 := neg_le_of_abs_le e3
  have e5 : ‖P‖ * ‖Q‖ * (‖gch g‖ * ‖P‖ * (‖gch g‖ * ‖Q‖)) = (ch g ^ 2 - 1) * (‖P‖ ^ 2 * ‖Q‖ ^ 2) := by rw [← hN]; ring
  have e6 : ‖P‖ ^ 2 * q ^ 2 ≤ (ch g ^ 2 - 1) * (‖P‖ ^ 2 * ‖Q‖ ^ 2) := by
    calc _ ≤ ‖P‖ ^ 2 * (‖gch g‖ * ‖Q‖) ^ 2 := by gcongr
      _ = _ := by rw [← hN]; ring
  have e7 : ‖Q‖ ^ 2 * p ^ 2 ≤ (ch g ^ 2 - 1) * (‖P‖ ^ 2 * ‖Q‖ ^ 2) := by
    calc _ ≤ ‖Q‖ ^ 2 * (‖gch g‖ * ‖P‖) ^ 2 := by gcongr
      _ = _ := by rw [← hN]; ring
  have e8 : 0 ≤ ‖P‖ ^ 2 * ‖Q‖ ^ 2 := by positivity
  nlinarith [sq_nonneg r]

/-! ### The fields -/

/-- The bump. -/
noncomputable def bu (p : H3) : ℝ := smoothTransition (1 / 4096 - (ch p - 1))

/-- The coordinate fields of the projective model, up to the factor `c²`. -/
noncomputable def kv (i : Fin 3) (p : H3) : T3 :=
  (ch p)⁻¹ • !₂[(bas i 0 + hy p i * hy p 0) + p.t * hy p 0 * (bas i 2 + hy p i * hy p 2),
    (bas i 1 + hy p i * hy p 1) + p.t * hy p 1 * (bas i 2 + hy p i * hy p 2),
    -(hy p 0 * (bas i 0 + hy p i * hy p 0)) - hy p 1 * (bas i 1 + hy p i * hy p 1) + (p.t - hy p 2) * (bas i 2 + hy p i * hy p 2)]
  - hy p i • gch p

lemma dhy_kv (i : Fin 3) (p : H3) : dhy p (kv i p) = (ch p)⁻¹ • (bas i + hy p i • hy p) := by
  have h0 := (ch_pos p).ne'
  have h2 := t_mul p
  have h3 := ch_sq p
  refine PiLp.ext fun j => ?_
  simp only [dhy, kv, gch, PiLp.sub_apply, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, bas_apply]
  have h4 : ch p * (ch p)⁻¹ = 1 := mul_inv_cancel₀ h0
  generalize (ch p)⁻¹ = r at *
  generalize ch p = c at *
  generalize hy p = Y at *
  generalize p.t = t at *
  fin_cases i <;> fin_cases j <;> simp <;> grind

lemma gch_kv (i : Fin 3) (p : H3) : (inner ℝ (gch p) (kv i p) : ℝ) = hy p i := by
  have h0 := (ch_pos p).ne'
  have h2 := t_mul p
  have h3 := ch_sq p
  rw [inner3]
  simp only [kv, gch, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, bas_apply]
  have h4 : ch p * (ch p)⁻¹ = 1 := mul_inv_cancel₀ h0
  generalize (ch p)⁻¹ = r at *
  generalize ch p = c at *
  generalize hy p = Y at *
  generalize p.t = t at *
  fin_cases i <;> simp <;> grind

/-- The field with infinite energy, for `i = 0` or `i = 1`. -/
noncomputable def bf (i : Fin 3) (p : H3) : T3 := bu p • kv i p

lemma cdiff_t (n : ℕ∞) : CDiff n H3.t :=
  ContDiffOn.congr (f := fun x : T3 => x 2) (by fun_prop) fun x hx => by rw [ofPos, dif_pos (show 0 < x 2 from hx)]

lemma cdiff_tinv (n : ℕ∞) : CDiff n fun p => p.t⁻¹ := ContDiffOn.inv (cdiff_t n) fun x _ => (ofPos x).pos.ne'

lemma cdiff_re (n : ℕ∞) : CDiff n fun p => p.z.re :=
  ContDiffOn.congr (f := fun x : T3 => x 0) (by fun_prop) fun x hx => by rw [ofPos, dif_pos (show 0 < x 2 from hx)]

lemma cdiff_im (n : ℕ∞) : CDiff n fun p => p.z.im :=
  ContDiffOn.congr (f := fun x : T3 => x 1) (by fun_prop) fun x hx => by rw [ofPos, dif_pos (show 0 < x 2 from hx)]

lemma cdiff_hy (n : ℕ∞) (i : Fin 3) : CDiff n fun p => hy p i := by
  have h0 := cdiff_re n; have h1 := cdiff_im n; have h2 := cdiff_t n; have h3 := cdiff_tinv n
  unfold CDiff at *
  fin_cases i
  · simpa [hy] using h0.mul h3
  · simpa [hy] using h1.mul h3
  · simpa [hy] using ((((h0.pow 2).add (h1.pow 2)).add (h2.pow 2)).sub contDiffOn_const).mul h3 |>.div_const 2

lemma cdiff_ch (n : ℕ∞) : CDiff n ch := by
  have h0 := cdiff_re n; have h1 := cdiff_im n; have h2 := cdiff_t n; have h3 := cdiff_tinv n
  unfold CDiff at *
  simp only [ch_eq]
  exact ((((h0.pow 2).add (h1.pow 2)).add (h2.pow 2)).add contDiffOn_const).mul h3 |>.div_const 2

lemma cdiff_bu (n : ℕ∞) : CDiff n bu :=
  (smoothTransition.contDiff (n := n)).comp_contDiffOn (contDiffOn_const.sub (ContDiffOn.sub (cdiff_ch n) contDiffOn_const))

lemma cdiff_kv (n : ℕ∞) (i : Fin 3) : CDiff n (kv i) := by
  have h0 := cdiff_hy n 0; have h1 := cdiff_hy n 1; have h2 := cdiff_hy n 2; have h3 := cdiff_hy n i
  have h4 := cdiff_t n; have h5 := cdiff_ch n
  have h6 : CDiff n fun p => (ch p)⁻¹ := ContDiffOn.inv h5 fun x _ => (ch_pos _).ne'
  unfold CDiff at *
  have k : ∀ (a : ℝ) {f : T3 → ℝ}, ContDiffOn ℝ n f {x | 0 < x 2} → ContDiffOn ℝ n (fun x => a + hy (ofPos x) i * f x) {x | 0 < x 2} :=
    fun a f hf => contDiffOn_const.add (h3.mul hf)
  refine contDiffOn_euclidean.2 fun j => ?_
  fin_cases j
  · simpa [kv, gch] using (h6.mul ((k _ h0).add ((h4.mul h0).mul (k _ h2)))).sub (h3.mul (h4.mul h0))
  · simpa [kv, gch] using (h6.mul ((k _ h1).add ((h4.mul h1).mul (k _ h2)))).sub (h3.mul (h4.mul h1))
  · simpa [kv, gch] using (h6.mul ((((h0.mul (k _ h0)).neg).sub (h1.mul (k _ h1))).add ((h4.sub h2).mul (k _ h2)))).sub (h3.mul (h4.sub h5))

lemma cdiff_bf (n : ℕ∞) (i : Fin 3) : CDiff n (bf i) := ContDiffOn.smul (cdiff_bu n) (cdiff_kv n i)

lemma bu_support {p : H3} (h : bu p ≠ 0) : ch p < 1 + 1 / 4096 := by
  by_contra h1
  exact h (smoothTransition.zero_of_nonpos (by linarith [not_lt.1 h1]))

lemma isCompact_tsupport_bu : IsCompact (tsupport bu) :=
  HasCompactSupport.intro (isCompact_ch_le (1 + 1 / 4096)) fun x hx => by by_contra h; exact hx (bu_support h).le

lemma hasCompactSupport_bf (i : Fin 3) : HasCompactSupport (bf i) :=
  HasCompactSupport.smul_right (f := bu) isCompact_tsupport_bu

lemma norm_bas (i : Fin 3) : ‖bas i‖ = 1 := by simp [bas]

/-- The kernel applied to the field. -/
lemma ker_bf (i : Fin 3) (y x : H3) : ker x (bf i (y * x)) = (kp (ch x) * bu (y * x)) • cross (hy y⁻¹) (dhy y⁻¹ (bas i)) +
    (kp (ch x) * bu (y * x)) • cross (dhy y⁻¹ (hy (y * x))) (dhy y⁻¹ (dhy (y * x) (kv i (y * x)))) := by
  have e : x = y⁻¹ * (y * x) := by simp
  have h1 : hy x = ch (y * x) • hy y⁻¹ + dhy y⁻¹ (hy (y * x)) := by conv_lhs => rw [e, hy_mul]
  have h2 : dhy x (kv i (y * x)) = hy (y * x) i • hy y⁻¹ + dhy y⁻¹ (dhy (y * x) (kv i (y * x))) := by
    conv_lhs => rw [e, dhy_mul, ← e, gch_kv]
  have h3 : dhy y⁻¹ (dhy (y * x) (kv i (y * x))) = (ch (y * x))⁻¹ • (dhy y⁻¹ (bas i) + hy (y * x) i • dhy y⁻¹ (hy (y * x))) := by
    rw [dhy_kv]; simp only [← dhyL_apply, map_add, map_smul]
  have h4 : ker x (bf i (y * x)) = (kp (ch x) * bu (y * x)) • cross (hy x) (dhy x (kv i (y * x))) := by
    rw [bf, ← kerL_apply, map_smul, kerL_apply, ker, smul_smul, mul_comm]
  have h5 := (ch_pos (y * x)).ne'
  rw [h4, h1, h2, ← smul_add]
  congr 1
  rw [h3]
  refine PiLp.ext fun j => ?_
  simp only [PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  field_simp
  ring

/-- **The lower bound.** -/
lemma BS_bf_lower : ∃ κ : ℝ, 0 < κ ∧ ∀ (i : Fin 3) (y : H3), 8 ≤ ch y → hy y i ^ 2 ≤ (ch y ^ 2 - 1) / 2 → κ / ch y ≤ ‖BS (bf i) y‖ := by
  have cb := (cdiff_bu 1).continuous
  have hI : 0 < ∫ p, bu p ∂vol := by
    haveI := vol_isOpenPos
    refine (integral_pos_iff_support_of_nonneg (fun p => smoothTransition.nonneg _) (cb.integrable_of_hasCompactSupport isCompact_tsupport_bu)).2 ?_
    refine (cb.isOpen_support).measure_pos vol ⟨1, ?_⟩
    rw [Function.mem_support, bu, ch_one]
    exact (smoothTransition.pos_of_pos (by norm_num)).ne'
  refine ⟨1 / (4 * π) * ((∫ p, bu p ∂vol) / 36), by positivity, fun i y hy8 hyi => ?_⟩
  have hC := ch_pos y
  set w : H3 → ℝ := fun x => kp (ch x) * bu (y * x) with hw
  set M := cross (hy y⁻¹) (dhy y⁻¹ (bas i)) with hM
  set E : H3 → T3 := fun x => cross (dhy y⁻¹ (hy (y * x))) (dhy y⁻¹ (dhy (y * x) (kv i (y * x)))) with hE
  have bu0 : ∀ p, 0 ≤ bu p := fun p => smoothTransition.nonneg _
  -- on the support
  have sup : ∀ x, bu (y * x) ≠ 0 → 2 ≤ ch x ∧ ch x ≤ 3 * ch y ∧ ‖E x‖ ≤ ch y / 8 := fun x hx => by
    have h1 := bu_support hx
    have h2 := one_le_ch (y * x)
    have h3 := ch_inv_le y x
    have h0 := ch_pos x
    rw [ch_inv] at h3
    have hP : ‖hy (y * x)‖ ≤ 1 / 32 := by
      refine abs_le_of_sq_le_sq' ?_ (by norm_num) |>.2
      rw [norm_hy_sq]; nlinarith
    have hPi : |hy (y * x) i| ≤ 1 / 32 := (PiLp.norm_apply_le (hy (y * x)) i).trans hP
    have hN : ‖gch y⁻¹‖ ≤ ch y := by
      refine abs_le_of_sq_le_sq' ?_ hC.le |>.2
      rw [norm_gch, norm_hy_sq, ch_inv]; linarith
    refine ⟨by nlinarith, ?_, ?_⟩
    · have h4 := ch_mul' y⁻¹ (y * x)
      rw [inv_mul_cancel_left, ch_inv] at h4
      have h5 := (le_abs_self _).trans (abs_real_inner_le_norm (gch y⁻¹) (hy (y * x)))
      have h6 : ‖gch y⁻¹‖ * ‖hy (y * x)‖ ≤ ch y * (1 / 32) := mul_le_mul hN hP (norm_nonneg _) hC.le
      nlinarith
    · have hQ : ‖dhy (y * x) (kv i (y * x))‖ ≤ 2 := by
        rw [dhy_kv, norm_smul, norm_inv, Real.norm_of_nonneg (ch_pos _).le]
        have h4 : ‖bas i + hy (y * x) i • hy (y * x)‖ ≤ 2 := by
          refine (norm_add_le _ _).trans ?_
          rw [norm_bas, norm_smul, Real.norm_eq_abs]
          have := mul_le_mul hPi hP (norm_nonneg _) (by norm_num)
          linarith
        exact (mul_le_of_le_one_left (norm_nonneg _) (inv_le_one_of_one_le₀ h2)).trans h4
      refine (norm_cof_le _ _ _).trans ?_
      rw [ch_inv]
      calc _ ≤ 2 * ch y * (1 / 32 * 2) := by gcongr
        _ = _ := by ring
  have w1 : ∀ x, 0 ≤ w x ∧ w x ≤ 2 * bu (y * x) ∧ bu (y * x) / (9 * ch y ^ 2) ≤ w x := fun x => by
    by_cases hx : bu (y * x) = 0
    · simp [hw, hx]
    obtain ⟨h1, h2, -⟩ := sup x hx
    have h0 := ch_pos x
    obtain ⟨q1, q2⟩ := kq_le h1
    have hk : kp (ch x) = ch x ^ 3 * kq (ch x) / ch x ^ 2 := by rw [kp]; field_simp
    have h4 : 4 / ch x ^ 2 ≤ 1 := by rw [div_le_one (by positivity)]; nlinarith
    have h5 : 1 / ch x ^ 2 ≤ kp (ch x) := by rw [hk]; gcongr
    have h6 : kp (ch x) ≤ 2 := by
      rw [hk, div_le_iff₀ (by positivity)]; nlinarith
    have h7 : 1 / (9 * ch y ^ 2) ≤ 1 / ch x ^ 2 := one_div_le_one_div_of_le (by positivity) (by nlinarith)
    refine ⟨mul_nonneg (le_trans (by positivity) h5) (bu0 _), mul_le_mul_of_nonneg_right h6 (bu0 _), ?_⟩
    rw [div_eq_mul_one_div, mul_comm]
    exact mul_le_mul_of_nonneg_right (h7.trans h5) (bu0 _)
  have cby : Continuous fun x => bu (y * x) := cb.comp (continuous_const.mul continuous_id)
  have ib : Integrable (fun x => bu (y * x)) vol := cby.integrable_of_hasCompactSupport (isCompact_tsupport_mul isCompact_tsupport_bu y)
  have iw : Integrable w vol := (ib.const_mul 2).mono' ((aesm_of_continuousOn continuousOn_kp).mul cby.aestronglyMeasurable)
    (Eventually.of_forall fun x => by rw [Real.norm_of_nonneg (w1 x).1]; exact (w1 x).2.1)
  have hs := hasCompactSupport_bf i
  have i1 := integrable_apply locallyIntegrable_kerL ((cdiff_bf 1 i).hasFlow y).cont (isCompact_tsupport_mul hs y)
  have e1 : ∀ x, kerL x (bf i (y * x)) = w x • M + w x • E x := fun x => by rw [kerL_apply, ker_bf]
  have iE : Integrable (fun x => w x • E x) vol :=
    (i1.sub (iw.smul_const M)).congr (Eventually.of_forall fun x => by simp only [Pi.sub_apply, e1, add_sub_cancel_left])
  have e2 : BS (bf i) y = (1 / (4 * π)) • ((∫ x, w x ∂vol) • M + ∫ x, w x • E x ∂vol) := by
    rw [BS_eq]; beta_reduce; rw [H3.conv, ← integral_smul_const, ← integral_add (iw.smul_const M) iE]
    simp only [e1]
  have s0 : 0 ≤ ∫ x, w x ∂vol := integral_nonneg fun x => (w1 x).1
  have s1 : (∫ p, bu p ∂vol) / (9 * ch y ^ 2) ≤ ∫ x, w x ∂vol := by
    rw [← integral_mul_left_eq_self bu y, ← MeasureTheory.integral_div]
    exact integral_mono (ib.div_const _) iw fun x => (w1 x).2.2
  have b1 : ‖∫ x, w x • E x ∂vol‖ ≤ (∫ x, w x ∂vol) * (ch y / 8) := by
    rw [← integral_mul_const]
    refine norm_integral_le_of_norm_le (iw.mul_const _) (Eventually.of_forall fun x => ?_)
    rw [norm_smul, Real.norm_of_nonneg (w1 x).1]
    by_cases hx : bu (y * x) = 0
    · simp [hw, hx]
    · exact mul_le_mul_of_nonneg_left (sup x hx).2.2 (w1 x).1
  have b2 : ch y / 2 ≤ ‖M‖ := by
    refine abs_le_of_sq_le_sq' ?_ (norm_nonneg _) |>.2
    have : (inner ℝ (gch y⁻¹) (bas i) : ℝ) = -hy y i := by
      rw [gch_inv, inner_neg_left, inner3]; fin_cases i <;> simp [bas_apply]
    rw [hM, norm_main_sq _ _ (norm_bas i), ch_inv, this]
    nlinarith
  have b3 : (∫ x, w x ∂vol) * (ch y / 2) - (∫ x, w x ∂vol) * (ch y / 8) ≤ ‖(∫ x, w x ∂vol) • M + ∫ x, w x • E x ∂vol‖ := by
    have h1 := norm_sub_le ((∫ x, w x ∂vol) • M + ∫ x, w x • E x ∂vol) (∫ x, w x • E x ∂vol)
    rw [add_sub_cancel_right, norm_smul, Real.norm_of_nonneg s0] at h1
    have h2 := mul_le_mul_of_nonneg_left b2 s0
    linarith
  rw [e2, norm_smul, Real.norm_of_nonneg (by positivity), mul_div_assoc]
  refine mul_le_mul_of_nonneg_left (le_trans ?_ b3) (by positivity)
  calc _ = (∫ p, bu p ∂vol) / (9 * ch y ^ 2) * (ch y / 4) := by field_simp; norm_num
    _ ≤ (∫ x, w x ∂vol) * (ch y / 4) := by gcongr
    _ ≤ _ := by nlinarith [mul_nonneg s0 hC.le]

/-- **`1/cosh² d` is not integrable at infinity.** -/
lemma not_integrable_ch {f : H3 → ℝ} (hf : Integrable f vol) (hf0 : ∀ y, 0 ≤ f y) {κ : ℝ} (hκ : 0 < κ)
    (h : ∀ y, 8 ≤ ch y → κ / ch y ^ 2 ≤ f y) : False := by
  set G : ℝ → ENNReal := (Ici 8).indicator fun r => ENNReal.ofReal (κ / cosh r ^ 2) with hG
  have hm : Measurable G := Measurable.indicator (by fun_prop) measurableSet_Ici
  have hd : Measurable fun x : H3 => dist x 1 := (continuous_id.dist continuous_const).measurable
  have h8 : ∀ {r : ℝ}, 8 ≤ r → 8 ≤ cosh r := fun hr => (hr.trans (self_le_sinh_iff.2 (by linarith))).trans (sinh_lt_cosh _).le
  set I := ∫⁻ x, ENNReal.ofReal (f x) ∂vol with hI
  have hIf : I < ⊤ := by
    have := hf.2
    rwa [HasFiniteIntegral, lintegral_congr fun r => (ofReal_norm (f r)).symm, lintegral_congr fun r => by rw [Real.norm_of_nonneg (hf0 r)]] at this
  have hb : ∀ n : ℕ, ENNReal.ofReal (2 * π * κ) * n ≤ I := fun n => by
    have hR : (0 : ℝ) < 8 + n := by positivity
    calc ENNReal.ofReal (2 * π * κ) * n = ∫⁻ _ in Ioo (8 : ℝ) (8 + n), ENNReal.ofReal (2 * π * κ) := by
          rw [setLIntegral_const, Real.volume_Ioo, add_sub_cancel_left, ENNReal.ofReal_natCast]
      _ ≤ ∫⁻ r in Ioo (8 : ℝ) (8 + n), ENNReal.ofReal (DeTurckGluck.sphereArea .hyperbolic r) * G r := by
          refine setLIntegral_mono' measurableSet_Ioo fun r hr => ?_
          rw [hG, indicator_of_mem (show r ∈ Ici (8 : ℝ) from hr.1.le), ← ENNReal.ofReal_mul (by unfold DeTurckGluck.sphereArea; positivity)]
          refine ENNReal.ofReal_le_ofReal ?_
          have h1 := h8 hr.1.le
          have h2 := cosh_sq r
          rw [DeTurckGluck.sphereArea, mul_div_assoc', le_div_iff₀ (by positivity)]
          have h3 : cosh r ^ 2 ≤ 2 * sinh r ^ 2 := by nlinarith
          calc _ ≤ 2 * π * κ * (2 * sinh r ^ 2) := by gcongr
            _ = _ := by ring
      _ ≤ ∫⁻ r in Ioo (0 : ℝ) (8 + n), ENNReal.ofReal (DeTurckGluck.sphereArea .hyperbolic r) * G r :=
          lintegral_mono_set (Ioo_subset_Ioo_left (by norm_num))
      _ = ∫⁻ x in Metric.ball (1 : H3) (8 + n), G (dist x 1) ∂vol := by
          have e := lintegral_withDensity_eq_lintegral_mul (volume.restrict (Ioo 0 ((8 : ℝ) + n)))
            (f := fun r => ENNReal.ofReal (DeTurckGluck.sphereArea .hyperbolic r)) (by unfold DeTurckGluck.sphereArea; fun_prop) hm
          rw [← DeTurckGluck.map_dist_restrict_ball (g := .hyperbolic) (μ := vol) (x := (1 : H3)) hR
              (fun r h0 _ => vol_ball 1 h0), lintegral_map hm hd] at e
          exact e.symm
      _ ≤ ∫⁻ x in Metric.ball (1 : H3) (8 + n), ENNReal.ofReal (f x) ∂vol := by
          refine lintegral_mono fun x => ?_
          by_cases hx : dist x 1 ∈ Ici (8 : ℝ)
          · rw [hG, indicator_of_mem hx, ← ch]
            exact ENNReal.ofReal_le_ofReal (h x (by rw [ch]; exact h8 hx))
          · rw [hG, indicator_of_notMem hx]; exact zero_le _
      _ ≤ I := setLIntegral_le_lintegral _ _
  have hp : ENNReal.ofReal (2 * π * κ) ≠ 0 := (ENNReal.ofReal_pos.2 (by positivity)).ne'
  obtain ⟨n, hn⟩ := ENNReal.exists_nat_mul_gt hp hIf.ne
  exact absurd (hb n) (not_le.2 (by rwa [mul_comm]))

/-- **A smooth field of compact support whose Biot–Savart field has infinite energy.** So `div V = 0` is needed for property (1). -/
theorem exists_infinite_energy : ∃ V : H3 → T3, (∀ n, CDiff n V) ∧ HasCompactSupport V ∧ ¬MemLp (BS V) 2 vol := by
  by_contra hcon
  push_neg at hcon
  have hE : ∀ i, MemLp (BS (bf i)) 2 vol := fun i => hcon _ (fun n => cdiff_bf n i) (hasCompactSupport_bf i)
  have hi : ∀ i, Integrable (fun y => ‖BS (bf i) y‖ ^ 2) vol := fun i => (hE i).norm.integrable_sq
  obtain ⟨κ, hκ, hl⟩ := BS_bf_lower
  refine not_integrable_ch ((hi 0).add (hi 1)) (fun y => by simp only [Pi.add_apply]; positivity) (κ := κ ^ 2) (by positivity) fun y hy8 => ?_
  have hC := ch_pos y
  have hsq := ch_sq y
  have low : ∀ i, hy y i ^ 2 ≤ (ch y ^ 2 - 1) / 2 → κ ^ 2 / ch y ^ 2 ≤ ‖BS (bf i) y‖ ^ 2 := fun i h => by
    rw [← div_pow]; exact pow_le_pow_left₀ (by positivity) (hl i y hy8 h) 2
  simp only [Pi.add_apply]
  by_cases h : hy y 0 ^ 2 ≤ (ch y ^ 2 - 1) / 2
  · linarith [low 0 h, sq_nonneg ‖BS (bf 1) y‖]
  · linarith [low 1 (by nlinarith [sq_nonneg (hy y 2)]), sq_nonneg ‖BS (bf 0) y‖]

end QOU.FluidDynamics.H3
