import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The frame depends smoothly on the cosines of the angles

Archimedean step: T3 differentiableAt_zpt
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

theorem differentiableAt_quot {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedField F]
    [NormedAlgebra ℝ F] {f g : E → F} {e : E} (hf : DifferentiableAt ℝ f e)
    (hg : DifferentiableAt ℝ g e) (h : g e ≠ 0) : DifferentiableAt ℝ (fun x => f x / g x) e := by
  simp only [div_eq_mul_inv]
  exact hf.mul (hg.inv h)

theorem differentiable_gcof (i j : Fin 4) : Differentiable ℝ fun x : Fin 6 → ℝ => gcof x i j := by
  fin_cases i <;> fin_cases j
  · show Differentiable ℝ fun x : Fin 6 → ℝ => 1 - x 2 ^ 2 - x 1 ^ 2 - x 0 ^ 2 - 2 * x 2 * x 1 *
    x 0
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 4 + x 0 * x 5) * (x 2 + x 0 * x 1) + (1 - x 0
    ^ 2) * (x 5 * x 1 + x 3)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 3 + x 1 * x 5) * (x 2 + x 1 * x 0) + (1 - x 1
    ^ 2) * (x 5 * x 0 + x 4)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 3 + x 2 * x 4) * (x 1 + x 2 * x 0) + (1 - x 2
    ^ 2) * (x 4 * x 0 + x 5)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 4 + x 0 * x 5) * (x 2 + x 0 * x 1) + (1 - x 0
    ^ 2) * (x 5 * x 1 + x 3)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => 1 - x 4 ^ 2 - x 5 ^ 2 - x 0 ^ 2 - 2 * x 4 * x 5 *
    x 0
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 3 + x 5 * x 1) * (x 4 + x 5 * x 0) + (1 - x 5
    ^ 2) * (x 1 * x 0 + x 2)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 3 + x 4 * x 2) * (x 5 + x 4 * x 0) + (1 - x 4
    ^ 2) * (x 2 * x 0 + x 1)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 3 + x 1 * x 5) * (x 2 + x 1 * x 0) + (1 - x 1
    ^ 2) * (x 5 * x 0 + x 4)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 3 + x 5 * x 1) * (x 4 + x 5 * x 0) + (1 - x 5
    ^ 2) * (x 1 * x 0 + x 2)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => 1 - x 3 ^ 2 - x 5 ^ 2 - x 1 ^ 2 - 2 * x 3 * x 5 *
    x 1
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 4 + x 3 * x 2) * (x 5 + x 3 * x 1) + (1 - x 3
    ^ 2) * (x 2 * x 1 + x 0)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 3 + x 2 * x 4) * (x 1 + x 2 * x 0) + (1 - x 2
    ^ 2) * (x 4 * x 0 + x 5)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 3 + x 4 * x 2) * (x 5 + x 4 * x 0) + (1 - x 4
    ^ 2) * (x 2 * x 0 + x 1)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 4 + x 3 * x 2) * (x 5 + x 3 * x 1) + (1 - x 3
    ^ 2) * (x 2 * x 1 + x 0)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => 1 - x 3 ^ 2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 *
    x 2
    fun_prop

theorem differentiable_gdet : Differentiable ℝ fun x : Fin 6 → ℝ => gdet x := by
  unfold gdet; fun_prop

variable {x : Fin 6 → ℝ}

theorem differentiableAt_vnorm (h : Signs x) (i : Fin 4) :
    DifferentiableAt ℝ (fun x => vnorm x i) x :=
  ((differentiable_gcof i i).differentiableAt.mul differentiable_gdet.differentiableAt).sqrt
    (mul_pos_of_neg_of_neg (h.diag i) h.det).ne'

theorem differentiableAt_coordA (h : Signs x) : DifferentiableAt ℝ (fun x => coordA x) x := by
  have h1 : DifferentiableAt ℝ (fun x : Fin 6 → ℝ => x 2 + x 3 * x 4) x := by fun_prop
  exact h1.add ((differentiable_gcof 3 3).differentiableAt.neg.sqrt (neg_pos.2 (h.diag 3)).ne')

theorem differentiableAt_vec {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {f p q y : E → ℝ}
    {e : E} (hf : DifferentiableAt ℝ f e) (hp : DifferentiableAt ℝ p e) (hq : DifferentiableAt ℝ q e)
    (hy : DifferentiableAt ℝ y e) : DifferentiableAt ℝ (fun e => vec (f e) (p e) (q e) (y e)) e := by
  have h : (fun e => vec (f e) (p e) (q e) (y e)) = fun e => (f e + (q e - p e) / 2,
      (((p e + q e) / 2 : ℝ) : ℂ) + ((y e : ℝ) : ℂ) * Complex.I, -f e + (q e - p e) / 2) := by
    funext e
    refine Prod.ext rfl (Prod.ext ?_ rfl)
    apply Complex.ext <;> simp [vec]
  rw [h]
  have hc : ∀ {g : E → ℝ}, DifferentiableAt ℝ g e → DifferentiableAt ℝ (fun e => ((g e : ℝ) : ℂ)) e :=
    fun hg => Complex.ofRealCLM.differentiableAt.comp e hg
  have h1 := differentiableAt_quot (hq.fun_sub hp) (differentiableAt_const (2 : ℝ)) two_ne_zero
  have h2 := differentiableAt_quot (hp.fun_add hq) (differentiableAt_const (2 : ℝ)) two_ne_zero
  exact (hf.add h1).prodMk (((hc h2).add ((hc hy).mul_const Complex.I)).prodMk (hf.neg.add h1))

theorem differentiableAt_face (h : Signs x) (i : Fin 4) :
    DifferentiableAt ℝ (fun x => face x i) x := by
  have hA := differentiableAt_coordA h
  have hA0 := (coordA_pos h.diag h.pos).ne'
  have g := fun j => (differentiable_gcof 3 j).differentiableAt (x := x)
  have f0 : DifferentiableAt ℝ (fun x => face x 0) x := differentiableAt_const _
  have f1 : DifferentiableAt ℝ (fun x => face x 1) x :=
    differentiableAt_vec (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop)
  have hq : DifferentiableAt ℝ (fun x : Fin 6 → ℝ => 1 - x 4 ^ 2) x := by fun_prop
  have hq' := differentiableAt_quot hq hA hA0
  have f2 : DifferentiableAt ℝ (fun x => face x 2) x :=
    differentiableAt_vec (by fun_prop) hq' hA (by fun_prop)
  have f3 : DifferentiableAt ℝ (fun x => face x 3) x :=
    ((g 3).inv (h.diag 3).ne).smul (((((differentiableAt_vnorm h 3).smul_const _).add
      ((g 0).neg.smul f0)).add ((g 1).neg.smul f1)).add ((g 2).neg.smul f2))
  fin_cases i
  exacts [f0, f1, f2, f3]

theorem differentiableAt_vert (h : Signs x) (i : Fin 4) :
    DifferentiableAt ℝ (fun x => vert x i) x := by
  have g := fun j => ((differentiable_gcof i j).differentiableAt (x := x)).smul
    (differentiableAt_face h j)
  exact ((differentiableAt_vnorm h i).inv (vnorm_pos h.diag h.det i).ne').smul
    ((((g 0).add (g 1)).add (g 2)).add (g 3))

theorem differentiableAt_coshL (h : Signs x) (i j : Fin 4) :
    DifferentiableAt ℝ (fun x => coshL x i j) x := by
  have h1 := differentiable_gdet.differentiableAt (x := x) |>.neg.mul
    (differentiable_gcof i j).differentiableAt
  have h2 := (differentiableAt_vnorm h i).fun_mul (differentiableAt_vnorm h j)
  have h3 := differentiableAt_quot h1 h2 (mul_pos (vnorm_pos h.diag h.det i) (vnorm_pos h.diag h.det j)).ne'
  exact h3

theorem differentiableAt_expNeg (h : Signs x) {i j : Fin 4} (hij : i ≠ j) (h1 : x (ev i j) ^ 2 < 1) :
    DifferentiableAt ℝ (fun x => expNeg x i j) x := by
  refine (differentiableAt_coshL h i j).sub ((((differentiableAt_coshL h i j).pow 2).sub_const 1).sqrt
    ?_)
  show coshL x i j ^ 2 - 1 ≠ 0
  rw [coshL_sq_sub_one h.diag h.det hij]
  exact (div_pos (mul_pos (neg_pos.2 h.det) (sub_pos.2 h1))
    (mul_pos_of_neg_of_neg (h.diag i) (h.diag j))).ne'

theorem continuousAt_expNeg (h : Signs x) (i j : Fin 4) :
    ContinuousAt (fun x => expNeg x i j) x :=
  have hc := (differentiableAt_coshL h i j).continuousAt
  hc.sub (((hc.pow 2).sub continuousAt_const).sqrt)

theorem continuousAt_zpt (h : Signs x) {a : Fin 4 × Fin 4} (ha : a.1 ≠ a.2) :
    ContinuousAt (fun x => zpt x a) x := by
  have hu : ContinuousAt (fun x => edgePt (vert x) (expNeg x) a) x :=
    (differentiableAt_vert h a.1).continuousAt.add
      ((continuousAt_expNeg h a.1 a.2).smul (differentiableAt_vert h a.2).continuousAt)
  exact hu.snd.fst.div (Complex.continuous_ofReal.continuousAt.comp hu.snd.snd)
    (Complex.ofReal_ne_zero.2 (edgePt_snd_pos h ha).2.ne')

theorem differentiableAt_zpt (h : Signs x) {a : Fin 4 × Fin 4} (ha : a.1 ≠ a.2)
    (h1 : x (ev a.1 a.2) ^ 2 < 1) : DifferentiableAt ℝ (fun x => zpt x a) x := by
  have hu : DifferentiableAt ℝ (fun x => edgePt (vert x) (expNeg x) a) x :=
    (differentiableAt_vert h a.1).add
      ((differentiableAt_expNeg h ha h1).smul (differentiableAt_vert h a.2))
  have h2 := Complex.ofRealCLM.differentiableAt.comp x hu.snd.snd
  have h3 := differentiableAt_quot hu.snd.fst h2 (Complex.ofReal_ne_zero.2 (edgePt_snd_pos h ha).2.ne')
  exact h3

end QOU.HyperbolicVolume.TruncatedTetrahedron
