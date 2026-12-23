import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell
import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere

The curl has no divergence (`div_curl`) and is symmetric in `L²` (`integral_curl`). So a field without divergence and curl is zero
(`eq_zero`), and the four properties determine the operator.

Archimedean step: T3 uniqueness of the magnetic field on `S³`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma contDiffOn_ray (n : ℕ∞) : ContDiffOn ℝ n (fun x => (ray x).v) {0}ᶜ := by
  have : ContDiffOn ℝ n (fun x : E4 => ‖x‖⁻¹ • x) {0}ᶜ := fun x hx =>
    (((contDiffAt_norm ℝ hx).inv (norm_ne_zero_iff.2 hx)).smul contDiffAt_id).contDiffWithinAt
  exact this.congr fun x hx => by rw [ray, dif_neg (show ¬x = 0 from hx)]

lemma contDiff_frame (n : ℕ∞) (b : T3) : ContDiff ℝ n fun x : E4 => frame x b := by
  refine contDiff_euclidean.2 fun i => ?_
  fin_cases i <;> simp [frame] <;> fun_prop

/-- The derivative along a frame vector is of class `Cᵐ`. -/
lemma CDiff.D {V : S3 → E} {m n : ℕ∞} (h : CDiff n V) (hmn : m + 1 ≤ n) (b : T3) : CDiff m fun y => D V y b := by
  have h1 : ContDiffOn ℝ m (fderiv ℝ fun x => V (ray x)) {0}ᶜ :=
    ContDiffOn.fderiv_of_isOpen h isOpen_compl_singleton (by exact_mod_cast hmn)
  exact (h1.comp (contDiffOn_ray m) fun x _ => (ray x).v_ne).clm_apply ((contDiff_frame m b).comp_contDiffOn (contDiffOn_ray m))

lemma CDiff.add {V W : S3 → E} {n : ℕ∞} (h : CDiff n V) (h' : CDiff n W) : CDiff n fun y => V y + W y := ContDiffOn.add h h'

lemma CDiff.sub {V W : S3 → E} {n : ℕ∞} (h : CDiff n V) (h' : CDiff n W) : CDiff n fun y => V y - W y := ContDiffOn.sub h h'

lemma CDiff.clm {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {V : S3 → E} {n : ℕ∞} (h : CDiff n V) (L : E →L[ℝ] F) :
    CDiff n fun y => L (V y) := L.contDiff.comp_contDiffOn h

lemma CDiff.crossC {V W : S3 → T3} {n : ℕ∞} (h : CDiff n V) (h' : CDiff n W) : CDiff n fun y => cross (V y) (W y) :=
  (crossL.contDiff.comp_contDiffOn h).clm_apply h'

lemma CDiff.sum {n : ℕ∞} {V : Fin 3 → S3 → E} (h : ∀ a, CDiff n (V a)) : CDiff n fun y => ∑ a, V a y :=
  ContDiffOn.sum fun a _ => h a

lemma CDiff.curl {V : S3 → T3} {m n : ℕ∞} (h : CDiff n V) (hmn : m + 1 ≤ n) : CDiff m (curl V) := by
  have : S3.curl V = fun y => ∑ a, crossL (bas a) (S3.D V y (bas a)) - (2 : ℝ) • V y := funext (curl_eq V)
  rw [this]
  exact (CDiff.sum fun a => (h.D hmn (bas a)).clm (crossL (bas a))).sub
    ((h.mono (le_self_add.trans hmn)).clm ((2 : ℝ) • ContinuousLinearMap.id ℝ T3))

lemma CDiff.grad {f : S3 → ℝ} {m n : ℕ∞} (h : CDiff n f) (hmn : m + 1 ≤ n) : CDiff m (grad f) :=
  CDiff.sum fun a => (h.D hmn (bas a)).clm (ContinuousLinearMap.toSpanSingleton ℝ (bas a))

/-- The commutator of two frame vectors. -/
lemma frame_frame (y : E4) (a b : T3) : frame (frame y a) b - frame (frame y b) a = frame y ((2 : ℝ) • cross a b) := by
  refine PiLp.ext fun i => ?_
  fin_cases i <;> simp [frame, cross_apply3] <;> ring

/-- **The commutator of two derivatives.** -/
lemma D_D {V : S3 → E} (h : CDiff 2 V) (i j : Fin 3) (y : S3) :
    S3.D (fun y => S3.D V y (bas j)) y (bas i) - S3.D (fun y => S3.D V y (bas i)) y (bas j) =
      (2 : ℝ) • S3.D V y (cross (bas i) (bas j)) := by
  have hat : ContDiffAt ℝ 2 (fun x => V (ray x)) y.v := h.contDiffAt (isOpen_compl_singleton.mem_nhds y.v_ne)
  have hd : HasFDerivAt (fderiv ℝ fun x => V (ray x)) (fderiv ℝ (fderiv ℝ fun x => V (ray x)) y.v) y.v :=
    ((hat.fderiv_right (m := 1) (by norm_num)).differentiableAt le_rfl).hasFDerivAt
  have key : ∀ i j : Fin 3, S3.D (fun y => S3.D V y (bas j)) y (bas i) =
      fderiv ℝ (fderiv ℝ fun x => V (ray x)) y.v (frame y.v (bas i)) (frame y.v (bas j)) +
        fderiv ℝ (fun x => V (ray x)) y.v (frame (frame y.v (bas i)) (bas j)) := fun i j => by
    refine ((h.D (m := 1) (by norm_num) (bas j)).hasDerivAt_mul_flow i y).unique ?_
    have h1 := hasDerivAt_mul_flow i y
    have h2 : HasDerivAt (fun s => fderiv ℝ (fun x => V (ray x)) (y * flow i s).v)
        (fderiv ℝ (fderiv ℝ fun x => V (ray x)) y.v (frame y.v (bas i))) 0 :=
      HasFDerivAt.comp_hasDerivAt (0 : ℝ) (by rwa [mul_flow_zero]) h1
    have h3 : HasDerivAt (fun s => frame (y * flow i s).v (bas j)) (frame (frame y.v (bas i)) (bas j)) 0 := by
      refine hasDerivAt_coords fun k => ?_
      have c := hasDerivAt_coord' h1
      fin_cases k
      · exact ((((c 1).neg.mul_const (bas j 0)).sub ((c 2).mul_const (bas j 1))).sub ((c 3).mul_const (bas j 2))).congr_of_eventuallyEq
          (Eventually.of_forall fun s => by simp [frame]) |>.congr_deriv (by simp [frame]; ring)
      · exact ((((c 0).mul_const (bas j 0)).sub ((c 3).mul_const (bas j 1))).add ((c 2).mul_const (bas j 2))).congr_of_eventuallyEq
          (Eventually.of_forall fun s => by simp [frame]) |>.congr_deriv (by simp [frame])
      · exact ((((c 3).mul_const (bas j 0)).add ((c 0).mul_const (bas j 1))).sub ((c 1).mul_const (bas j 2))).congr_of_eventuallyEq
          (Eventually.of_forall fun s => by simp [frame]) |>.congr_deriv (by simp [frame])
      · exact ((((c 2).neg.mul_const (bas j 0)).add ((c 1).mul_const (bas j 1))).add ((c 0).mul_const (bas j 2))).congr_of_eventuallyEq
          (Eventually.of_forall fun s => by simp [frame]) |>.congr_deriv (by simp [frame]; ring)
    have := h2.clm_apply h3
    simpa only [mul_flow_zero] using this
  have hs := (hat.isSymmSndFDerivAt (by simp)).eq (frame y.v (bas i)) (frame y.v (bas j))
  rw [key i j, key j i, hs, add_sub_add_left_eq_sub, ← map_sub, frame_frame, map_smul, map_smul]
  rfl

/-- **The curl has no divergence.** -/
theorem div_curl {V : S3 → T3} (h : CDiff 2 V) (y : S3) : div (curl V) y = 0 := by
  have h1 : CDiff 1 V := h.mono (by norm_num)
  have e : ∀ i, S3.D (curl V) y (bas i) = ∑ a, cross (bas a) (S3.D (fun y => S3.D V y (bas a)) y (bas i)) - (2 : ℝ) • S3.D V y (bas i) :=
    fun i => by
      refine ((h.curl (m := 1) (by norm_num)).hasDerivAt_mul_flow i y).unique ?_
      have k := (HasDerivAt.sum (u := Finset.univ) fun a _ => (crossL (bas a)).hasFDerivAt.comp_hasDerivAt (0 : ℝ)
        ((h.D (m := 1) (by norm_num) (bas a)).hasDerivAt_mul_flow i y)).sub ((h1.hasDerivAt_mul_flow i y).const_smul (2 : ℝ))
      refine k.congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)
      simp [curl_eq, crossL_apply]
  have c01 := D_D h 0 1 y
  have c12 := D_D h 1 2 y
  have c20 := D_D h 2 0 y
  have b01 : cross (bas 0) (bas 1) = bas 2 := by ext i; fin_cases i <;> simp [cross_apply3, bas_apply]
  have b12 : cross (bas 1) (bas 2) = bas 0 := by ext i; fin_cases i <;> simp [cross_apply3, bas_apply]
  have b20 : cross (bas 2) (bas 0) = bas 1 := by ext i; fin_cases i <;> simp [cross_apply3, bas_apply]
  rw [b01] at c01
  rw [b12] at c12
  rw [b20] at c20
  have d01 := congrArg (fun v : T3 => v 2) c01
  have d12 := congrArg (fun v : T3 => v 0) c12
  have d20 := congrArg (fun v : T3 => v 1) c20
  rw [div_eq]
  simp only [e, Fin.sum_univ_three, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, bas_apply] at *
  simp at *
  linarith

/-- **The integral of a divergence is zero.** -/
theorem integral_div {X : S3 → T3} (h : CDiff 1 X) : ∫ z, div X z ∂vol = 0 := by
  have hU : Continuous (tr X 1) := (h.hasFlow 1).cont
  have hW : ∀ a, Continuous (tr' X 1 a) := (h.hasFlow 1).cont'
  have hf : ∀ a, HasFlow (fun _ : Unit => flow a) (fun z => rot z (tr X 1 z) a) fun _ z => rot' a z (tr X 1 z) (tr' X 1 a z) a := fun a =>
    ⟨(EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp (continuous_rot.comp (f := fun z : S3 => (z, tr X 1 z)) (continuous_id.prodMk hU)),
      fun _ => (EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp (continuous_rot' hU (hW a) a), fun _ z => by
        have := hasDerivAt_coord' (hasDerivAt_rot a z (trd h 1 a z)) a
        simpa only [flow_zero] using this⟩
  have h0 := fun a => integral_flow (μ := vol) ⟨fun _ => flows.add a, fun _ => flows.cont a⟩ (hf a) (HasCompactSupport.of_compactSpace _) ()
  have h1 : ∫ z, ∑ a, rot' a z (tr X 1 z) (tr' X 1 a z) a ∂vol = 0 :=
    (integral_finset_sum _ fun a _ => integrable_of_continuous ((hf a).cont' ())).trans (Finset.sum_eq_zero fun a _ => h0 a)
  rw [← h1]
  refine integral_congr_ae (Eventually.of_forall fun z => ?_)
  have h3 := sum_rot_conj z fun a => D X (1 * z) (bas a)
  beta_reduce
  rw [sum_rot (z := z) (fun a => tr' X 1 a z) (tr X 1 z), div_eq]
  conv_lhs => rw [← one_mul z]
  rw [← h3]
  exact Finset.sum_congr rfl fun a _ => by rw [← D_eq_sum]

/-- **The curl is symmetric.** -/
theorem integral_curl {B C : S3 → T3} (hB : CDiff 1 B) (hC : CDiff 1 C) :
    ∫ z, (inner ℝ (C z) (curl B z) : ℝ) ∂vol = ∫ z, (inner ℝ (curl C z) (B z) : ℝ) ∂vol := by
  have cc : ∀ {X : S3 → T3}, CDiff 1 X → Continuous (curl X) := fun {X} h => by
    have : curl X = fun y => ∑ a, cross (bas a) (D X y (bas a)) - (2 : ℝ) • X y := funext (curl_eq X)
    rw [this]
    exact (continuous_finset_sum _ fun a _ => continuous_crossC continuous_const
      (h.continuous_D.comp (continuous_id.prodMk continuous_const))).sub (h.continuous.const_smul 2)
  rw [← sub_eq_zero, ← integral_sub (integrable_of_continuous (hC.continuous.inner (cc hB)))
    (integrable_of_continuous ((cc hC).inner hB.continuous)), ← integral_div (hB.crossC hC)]
  refine integral_congr_ae (Eventually.of_forall fun y => ?_)
  have e : ∀ a, D (fun y => cross (B y) (C y)) y (bas a) = cross (D B y (bas a)) (C y) + cross (B y) (D C y (bas a)) := fun a => by
    refine ((hB.crossC hC).hasDerivAt_mul_flow a y).unique ?_
    have := hasDerivAt_cross (hB.hasDerivAt_mul_flow a y) (hC.hasDerivAt_mul_flow a y)
    simpa only [mul_flow_zero] using this
  beta_reduce
  rw [div_eq, curl_eq, curl_eq]
  simp only [e, Fin.sum_univ_three, inner3, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, bas_apply]
  simp
  ring

end QOU.FluidDynamics.S3
