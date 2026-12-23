import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SmoothIntegral
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BiotSavart

/-!
# Convolutions in hyperbolic space

`conv K V y = ∫ K(x) V(y x) dx`, for `V` with compact support.

Archimedean step: T2 derivatives of a convolution on `H³`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open scoped Pointwise

namespace QOU.FluidDynamics.H3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The half-space. -/
def half : Set T3 := {x | 0 < x 2}

lemma isOpen_half : IsOpen half := isOpen_lt continuous_const (EuclideanSpace.proj (𝕜 := ℝ) (2 : Fin 3)).continuous

lemma pos'_mem (x : H3) : pos' x ∈ half := by simp [half, pos', x.pos]

lemma ofPos_pos' (x : H3) : ofPos (pos' x) = x := by
  rw [ofPos, dif_pos (show 0 < pos' x 2 from pos'_mem x)]; exact H3.ext (by simp [pos']) (by simp [pos'])

lemma pos'_ofPos {x : T3} (hx : x ∈ half) : pos' (ofPos x) = x := by
  rw [ofPos, dif_pos (show 0 < x 2 from hx)]; ext i; fin_cases i <;> simp [pos']

lemma continuous_pos' : Continuous pos' := by
  have h1 := continuous_re'; have h2 := continuous_im'; have h3 := continuous_t
  exact (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop)

/-- The product in coordinates. -/
noncomputable def mulP (p x : T3) : T3 := !₂[p 0 + p 2 * x 0, p 1 + p 2 * x 1, p 2 * x 2]

lemma pos'_mul (y x : H3) : pos' (y * x) = mulP (pos' y) (pos' x) := by
  ext i; fin_cases i <;> simp [pos', mulP, mul_z, mul_t]

lemma mulP_mem {p x : T3} (hp : p ∈ half) (hx : x ∈ half) : mulP p x ∈ half := by
  have := mul_pos (show 0 < p 2 from hp) (show 0 < x 2 from hx); simpa [half, mulP] using this

lemma ofPos_mulP {p x : T3} (hp : p ∈ half) (hx : x ∈ half) : ofPos (mulP p x) = ofPos p * ofPos x := by
  rw [← ofPos_pos' (ofPos p * ofPos x), pos'_mul, pos'_ofPos hp, pos'_ofPos hx]

lemma isOpenEmbedding_pos' : IsOpenEmbedding pos' := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_pos' (fun x y h => by rw [← ofPos_pos' x, h, ofPos_pos']) ?_
  have hc : ContinuousOn ofPos half := by
    refine (isOpenEmbedding_coords.isInducing.continuousOn_iff).2 ?_
    have h : ContinuousOn (fun x : T3 => ((x 0 : ℂ) + (x 1 : ℂ) * Complex.I, x 2)) half := by
      refine Continuous.continuousOn (Continuous.prodMk ?_ ?_) <;> fun_prop
    refine h.congr fun x hx => ?_
    simp only [Function.comp, ofPos, dif_pos (show 0 < x 2 from hx), coords]
    refine Prod.ext (Complex.ext ?_ ?_) rfl <;> simp
  intro U hU
  have e : pos' '' U = half ∩ ofPos ⁻¹' U := by
    ext x; constructor
    · rintro ⟨y, hy, rfl⟩; exact ⟨pos'_mem y, by rwa [mem_preimage, ofPos_pos']⟩
    · rintro ⟨h1, h2⟩; exact ⟨ofPos x, h2, pos'_ofPos h1⟩
  rw [e]; exact hc.isOpen_inter_preimage isOpen_half hU

variable {V : H3 → E}

lemma CDiff.mono {m n : ℕ∞} (h : CDiff n V) (hmn : m ≤ n) : CDiff m V := ContDiffOn.of_le h (by exact_mod_cast hmn)

lemma CDiff.hasFDerivAt (h : CDiff 1 V) (x : H3) :
    HasFDerivAt (fun x => V (ofPos x)) (fderiv ℝ (fun x => V (ofPos x)) (pos' x)) (pos' x) :=
  ((h.differentiableOn le_rfl).differentiableAt (isOpen_half.mem_nhds (pos'_mem x))).hasFDerivAt

lemma CDiff.continuous {n : ℕ∞} (h : CDiff n V) : Continuous V := by
  have := h.continuousOn.comp_continuous continuous_pos' pos'_mem
  simpa only [Function.comp_def, ofPos_pos'] using this

lemma CDiff.continuous_D (h : CDiff 1 V) : Continuous fun p : H3 × T3 => D V p.1 p.2 := by
  have h1 : ContinuousOn (fderiv ℝ fun x => V (ofPos x)) half := h.continuousOn_fderiv_of_isOpen isOpen_half le_rfl
  have h2 : Continuous fun p : H3 × T3 => fderiv ℝ (fun x => V (ofPos x)) (pos' p.1) :=
    h1.comp_continuous (continuous_pos'.comp continuous_fst) fun p => pos'_mem p.1
  exact h2.clm_apply ((continuous_t.comp continuous_fst).smul continuous_snd)

lemma D_add (V : H3 → E) (y : H3) (a b : T3) : D V y (a + b) = D V y a + D V y b := by simp [D]

lemma D_smul (V : H3 → E) (y : H3) (r : ℝ) (a : T3) : D V y (r • a) = r • D V y a := by
  simp only [D, map_smul]; rw [smul_comm]

/-- The chain rule along a curve. -/
lemma CDiff.comp_curve (h : CDiff 1 V) {c : ℝ → H3} {t : ℝ} {b : T3} (hc : HasDerivAt (fun s => pos' (c s)) ((c t).t • b) t) :
    HasDerivAt (fun s => V (c s)) (D V (c t) b) t := by
  have := (h.hasFDerivAt (c t)).comp_hasDerivAt t hc
  refine this.congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)
  simp only [Function.comp, ofPos_pos']

lemma hasDerivAt_mul_flow (a : Fin 3) (y : H3) : HasDerivAt (fun s => pos' (y * flow a s)) (y.t • bas a) 0 := by
  have hid := hasDerivAt_id (0 : ℝ)
  have he := Real.hasDerivAt_exp 0
  rw [Real.exp_zero] at he
  refine hasDerivAt_coords fun i => ?_
  fin_cases a <;> fin_cases i <;> simp [pos', mul_z, mul_t, flow, bas_apply] <;>
    first
    | exact hasDerivAt_const _ _
    | simpa using (hid.const_mul y.t).const_add _
    | simpa using he.const_mul y.t
    | exact (hid.const_mul y.t).congr_deriv (mul_one _)

lemma mul_flow_zero (a : Fin 3) (y : H3) : y * flow a 0 = y := by rw [flows.zero, mul_one]

/-- The derivative along a frame vector. -/
lemma CDiff.hasDerivAt_mul_flow (h : CDiff 1 V) (a : Fin 3) (y : H3) : HasDerivAt (fun s => V (y * flow a s)) (D V y (bas a)) 0 := by
  have := h.comp_curve (c := fun s => y * flow a s) (t := 0) (b := bas a) (by simpa only [mul_flow_zero] using H3.hasDerivAt_mul_flow a y)
  simpa only [mul_flow_zero] using this

lemma continuous_row (a : Fin 3) : Continuous (row a) := by
  have h1 := continuous_hy_apply 0; have h2 := continuous_hy_apply 1; have h4 := continuous_t
  have h : row a = fun x => !₂[row a x 0, row a x 1, row a x 2] := funext fun x => by ext i; fin_cases i <;> rfl
  rw [h]
  refine (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => ?_)
  fin_cases a <;> fin_cases i <;> simp [row] <;> fun_prop

/-- The flow of `exp(s eₐ)` in the frame at `x`. -/
noncomputable def fr (a : Fin 3) (x : H3) : T3 :=
  if a = 0 then !₂[ch x - hy x 2, 0, 0] else if a = 1 then !₂[0, ch x - hy x 2, 0] else !₂[hy x 0, hy x 1, 1]

lemma continuous_fr (a : Fin 3) : Continuous (fr a) := by
  have h1 := continuous_hy_apply 0; have h2 := continuous_hy_apply 1; have h3 := continuous_hy_apply 2; have h4 := continuous_ch
  have h : fr a = fun x => !₂[fr a x 0, fr a x 1, fr a x 2] := funext fun x => by ext i; fin_cases i <;> rfl
  rw [h]
  refine (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => ?_)
  fin_cases a <;> fin_cases i <;> simp [fr] <;> fun_prop

/-- The derivative of `x ↦ V(y x)` along the flows. -/
lemma CDiff.hasFlow (h : CDiff 1 V) (y : H3) : HasFlow flow (fun x => V (y * x)) fun a x => D V (y * x) (fr a x) where
  cont := h.continuous.comp (continuous_const.mul continuous_id)
  cont' a := h.continuous_D.comp ((continuous_const.mul continuous_id).prodMk (continuous_fr a))
  deriv a x := by
    have hc : HasDerivAt (fun s => pos' (y * (flow a s * x))) ((y * x).t • fr a x) 0 := by
      obtain ⟨h0, h1, h2⟩ := hasDerivAt_flow a x
      have e := t_mul x
      have r0 := re_eq x
      have r1 := im_eq x
      refine hasDerivAt_coords fun i => ?_
      fin_cases i
      · have k := (h0.const_mul y.t).const_add y.z.re
        refine (k.congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)).congr_deriv ?_
        · simp [pos', mul_z]
        · fin_cases a <;> simp [fr, mul_t, r0] <;> first | ring1 | (linear_combination -y.t * e)
      · have k := (h1.const_mul y.t).const_add y.z.im
        refine (k.congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)).congr_deriv ?_
        · simp [pos', mul_z]
        · fin_cases a <;> simp [fr, mul_t, r1] <;> first | ring1 | (linear_combination -y.t * e)
      · refine ((h2.const_mul y.t).congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)).congr_deriv ?_
        · simp [pos', mul_t]
        · fin_cases a <;> simp [fr, mul_t]
    have := h.comp_curve (c := fun s => y * (flow a s * x)) (t := 0) (b := fr a x) (by simpa only [flow_zero] using hc)
    simpa only [flow_zero] using this

omit [NormedSpace ℝ E] in
/-- The support of `x ↦ V(y x)` is compact. -/
lemma isCompact_tsupport_mul (hs : HasCompactSupport V) (y : H3) : IsCompact (tsupport fun x => V (y * x)) :=
  hs.comp_homeomorph (Homeomorph.mulLeft y)

/-- The convolution. -/
noncomputable def conv (K : H3 → E →L[ℝ] F) (V : H3 → E) (y : H3) : F := ∫ x, K x (V (y * x)) ∂vol

variable {K : H3 → E →L[ℝ] F}

lemma hasDerivAt_conv_flow (hK : LocallyIntegrable K vol) (h : CDiff 1 V) (hs : HasCompactSupport V) (a : Fin 3) (y : H3) :
    HasDerivAt (fun s => conv K V (y * flow a s)) (∫ x, K x (D V (y * x) (fr a x)) ∂vol) 0 := by
  have := hasDerivAt_conv (μ := vol) flows (h.hasFlow y) (isCompact_tsupport_mul hs y) hK a
  simpa only [conv, mul_assoc] using this

/-- **The convolution is of class `Cⁿ`.** -/
theorem CDiff.conv (hK : LocallyIntegrable K vol) {n : ℕ∞} (h : CDiff n V) (hs : HasCompactSupport V) : CDiff n (H3.conv K V) := by
  refine fun p₀ hp₀ => ?_
  -- a neighbourhood of the point with compact closure
  obtain ⟨B, hB, hB0, hBh⟩ := exists_compact_subset isOpen_half (show p₀ ∈ half from hp₀)
  have hBc : IsCompact (ofPos '' B) := by
    have : ofPos '' B = pos' ⁻¹' B := by
      ext x; constructor
      · rintro ⟨p, hp, rfl⟩; rwa [mem_preimage, pos'_ofPos (hBh hp)]
      · exact fun hx => ⟨pos' x, hx, ofPos_pos' x⟩
    rw [this]
    refine isOpenEmbedding_pos'.isInducing.isCompact_preimage' hB fun p hp => ⟨ofPos p, pos'_ofPos (hBh hp)⟩
  set S : Set H3 := (ofPos '' B)⁻¹ * tsupport V with hS
  have hSc : IsCompact S := hBc.inv.mul hs
  have hmem : ∀ p ∈ B, ∀ x, V (ofPos p * x) ≠ 0 → x ∈ S := fun p hp x hx =>
    ⟨(ofPos p)⁻¹, Set.inv_mem_inv.2 ⟨p, hp, rfl⟩, ofPos p * x, subset_tsupport V hx, by simp⟩
  have key := contDiffOn_integral (μ := vol.restrict S) (φ := pos') isOpenEmbedding_pos'.measurableEmbedding
    (hK.integrableOn_isCompact hSc) (n := n) (s := interior B) isOpen_interior (K := pos' '' S) (hSc.image continuous_pos')
    (Φ := fun p x => half.indicator (fun x => V (ofPos (mulP p x))) x) (fun p x hp hx => ?_) ?_
  · refine ((key p₀ hB0).contDiffAt (isOpen_interior.mem_nhds hB0)).contDiffWithinAt.congr_of_eventuallyEq ?_ ?_
    · exact mem_nhdsWithin_of_mem_nhds (Filter.mem_of_superset (isOpen_interior.mem_nhds hB0) fun p hp => conv_eq hmem hBh (interior_subset hp))
    · exact conv_eq hmem hBh (interior_subset hB0)
  · beta_reduce
    by_cases h' : x ∈ half
    · rw [indicator_of_mem h', ofPos_mulP (hBh (interior_subset hp)) h']
      by_contra hne
      exact hx ⟨ofPos x, hmem p (interior_subset hp) _ hne, pos'_ofPos h'⟩
    · exact indicator_of_notMem h' _
  · rintro ⟨p, x⟩ ⟨hp, -⟩
    refine ContDiffAt.contDiffWithinAt ?_
    have hp' := hBh (interior_subset hp)
    by_cases hx : x ∈ half
    · have hq : ContDiff ℝ n fun q : T3 × T3 => mulP q.1 q.2 := by
        refine contDiff_euclidean.2 fun i => ?_
        fin_cases i <;> simp [mulP] <;> fun_prop
      have h1 : ContDiffAt ℝ n (fun x => V (ofPos x)) (mulP p x) := h.contDiffAt (isOpen_half.mem_nhds (mulP_mem hp' hx))
      refine (h1.comp (p, x) hq.contDiffAt).congr_of_eventuallyEq ?_
      have : ∀ᶠ q : T3 × T3 in 𝓝 (p, x), q.2 ∈ half := continuous_snd.continuousAt.eventually (isOpen_half.mem_nhds hx)
      exact this.mono fun q hq' => by simp only [Function.uncurry, indicator_of_mem hq', Function.comp]
    · -- near a point outside the half-space the function vanishes
      have hcl : x ∉ pos' '' S := by rintro ⟨y, -, rfl⟩; exact hx (pos'_mem y)
      have hN : (pos' '' S)ᶜ ∈ 𝓝 x := (hSc.image continuous_pos').isClosed.isOpen_compl.mem_nhds hcl
      have h1 : ∀ᶠ q : T3 × T3 in 𝓝 (p, x), q.1 ∈ interior B ∧ q.2 ∉ pos' '' S :=
        (continuous_fst.continuousAt.eventually (isOpen_interior.mem_nhds hp)).and
          ((continuous_snd.tendsto (p, x)).eventually hN)
      refine (contDiffAt_const (c := (0 : E))).congr_of_eventuallyEq (h1.mono fun q hq => ?_)
      simp only [Function.uncurry]
      by_cases h' : q.2 ∈ half
      · rw [indicator_of_mem h', ofPos_mulP (hBh (interior_subset hq.1)) h']
        by_contra hne
        exact hq.2 ⟨ofPos q.2, hmem q.1 (interior_subset hq.1) _ hne, pos'_ofPos h'⟩
      · exact indicator_of_notMem h' _
  where
  conv_eq {S : Set H3} {B : Set T3} (hmem : ∀ p ∈ B, ∀ x, V (ofPos p * x) ≠ 0 → x ∈ S) (hBh : B ⊆ half) {p : T3} (hp : p ∈ B) :
      H3.conv K V (ofPos p) = ∫ x in S, K x (half.indicator (fun x => V (ofPos (mulP p x))) (pos' x)) ∂vol := by
    rw [H3.conv, ← setIntegral_eq_integral_of_forall_compl_eq_zero (s := S) fun x hx => ?_]
    · refine integral_congr_ae (Eventually.of_forall fun x => ?_)
      beta_reduce
      rw [indicator_of_mem (pos'_mem x), ofPos_mulP (hBh hp) (pos'_mem x), ofPos_pos']
    · by_contra hne
      exact hx (hmem p hp x fun h => hne (by rw [h, map_zero]))

/-- **The derivative of the convolution.** -/
theorem D_conv (hK : LocallyIntegrable K vol) (h : CDiff 1 V) (hs : HasCompactSupport V) (a : Fin 3) (y : H3) :
    D (H3.conv K V) y (bas a) = ∫ x, K x (D V (y * x) (fr a x)) ∂vol :=
  ((h.conv hK hs).hasDerivAt_mul_flow a y).unique (hasDerivAt_conv_flow hK h hs a y)

end QOU.FluidDynamics.H3
