import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.ConeTerm
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogPath

/-!
# A vector that moves along an edge

Let `x a` be linear forms on `ℂ²` and let `e` be a nonzero vector that moves along a path. Choose logarithms `L a` of the values `± x a (e)`
along the path, and logarithms `c a b` of the determinants. For three forms the integral of
`½ Σ (L a dL b - L b dL a)` over the three pairs is the change of the Rogers dilogarithm of `(e, a, b, d)`, with a correction that is a sum
over the pairs.

Archimedean step: T3 integral_edge
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open ExtendedBloch MeasureTheory Set

variable {A : Type*}

/-- **The integral over an edge.** -/
theorem integral_edge {x : A → Fin 2 → ℂ} {c : A → A → ℂ} {e : ℝ → Fin 2 → ℂ} {L : A → ℝ → ℂ} {U : Set ℝ} (hU : IsOpen U)
    (h01 : Icc (0 : ℝ) 1 ⊆ U) (he : ∀ i, ∀ t ∈ U, DifferentiableAt ℝ (fun t => e t i) t) {a b d : A}
    (hL : ∀ i ∈ ({a, b, d} : Set A), ContDiffOn ℝ 1 (L i) U)
    (hp : ∀ i ∈ ({a, b, d} : Set A), ∀ t ∈ U, IsLogPair (coneP x (e t)) (coneC c fun i => L i t) none (some i))
    (hab : IsLogPair (coneP x (e 0)) (coneC c fun i => L i 0) (some a) (some b)) (had : IsLogPair (coneP x (e 0)) (coneC c fun i => L i 0) (some a) (some d))
    (hbd : IsLogPair (coneP x (e 0)) (coneC c fun i => L i 0) (some b) (some d)) :
    cls (∫ t in (0 : ℝ)..1, (theta (L a) (L b) t - theta (L a) (L d) t + theta (L b) (L d) t)) =
      coneTerm x c (e 1) (fun i => L i 1) a b d - coneTerm x c (e 0) (fun i => L i 0) a b d := by
  have ma : a ∈ ({a, b, d} : Set A) := by simp
  have mb : b ∈ ({a, b, d} : Set A) := by simp
  have md : d ∈ ({a, b, d} : Set A) := by simp
  have hd : ∀ i ∈ ({a, b, d} : Set A), ∀ t ∈ U, HasDerivAt (L i) (deriv (L i) t) t := fun i hi t ht =>
    (((hL i hi).contDiffAt (hU.mem_nhds ht)).differentiableAt (by simp)).hasDerivAt
  have hdc : ∀ i ∈ ({a, b, d} : Set A), ContinuousOn (deriv (L i)) U := fun i hi => (hL i hi).continuousOn_deriv_of_isOpen hU le_rfl
  have hc : ∀ i ∈ ({a, b, d} : Set A), ContinuousOn (L i) U := fun i hi => (hL i hi).continuousOn
  have hlift : ∀ t ∈ U, IsLift (coneZ x (e t) a b d, coneA c (fun i => L i t) a b d, coneB c (fun i => L i t) a b d) := fun t ht =>
    isLift_cone (hp a ma t ht) (hp b mb t ht) (hp d md t ht) hab had hbd
  have hzd : ∀ t ∈ U, DifferentiableAt ℝ (fun t => coneZ x (e t) a b d) t := fun t ht => by
    have h1 : ∀ i, DifferentiableAt ℝ (fun t => coneP x (e t) none (some i)) t := fun i =>
      ((he 0 t ht).const_mul (x i 0)).add ((he 1 t ht).const_mul (x i 1))
    exact ((h1 d).mul_const _).div ((h1 b).mul_const _) (mul_ne_zero (hp b mb t ht).1 had.1)
  have key := rog_sub_eq_integral hU h01 hlift hzd (a' := fun t => deriv (L d) t - deriv (L b) t) (b' := fun t => -(deriv (L a) t - deriv (L b) t))
    (fun t ht => (((hd d md t ht).add_const (c a b)).sub (hd b mb t ht)).sub_const (c a d))
    (fun t ht => ((((hd a ma t ht).add_const (c b d)).sub (hd b mb t ht)).sub_const (c a d)).neg)
    ((hdc d md).sub (hdc b mb)) ((hdc a ma).sub (hdc b mb)).neg
  -- the correction
  have hU01 : uIcc (0 : ℝ) 1 ⊆ U := by rwa [uIcc_of_le zero_le_one]
  have hcor : ∫ t in (0 : ℝ)..1, (c a b * (deriv (L b) t - deriv (L a) t) - c a d * (deriv (L d) t - deriv (L a) t) +
      c b d * (deriv (L d) t - deriv (L b) t)) / 2 = pairSum c (fun i => L i 1) a b d - pairSum c (fun i => L i 0) a b d := by
    refine intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun t => pairSum c (fun i => L i t) a b d) (fun t ht => ?_) ?_
    · have ht' := hU01 ht
      exact (((((hd b mb t ht').sub (hd a ma t ht')).const_mul (c a b)).sub (((hd d md t ht').sub (hd a ma t ht')).const_mul (c a d))).add
        (((hd d md t ht').sub (hd b mb t ht')).const_mul (c b d))).div_const 2
    · exact (((((continuousOn_const.mul ((hdc b mb).sub (hdc a ma))).sub (continuousOn_const.mul ((hdc d md).sub (hdc a ma)))).add
        (continuousOn_const.mul ((hdc d md).sub (hdc b mb)))).div_const 2).mono hU01).intervalIntegrable
  have hi1 : IntervalIntegrable (fun t => (coneB c (fun i => L i t) a b d * (deriv (L d) t - deriv (L b) t) - coneA c (fun i => L i t) a b d * -(deriv (L a) t - deriv (L b) t)) / 2) volume 0 1 :=
    ((((((((hc a ma).add continuousOn_const).sub (hc b mb)).sub continuousOn_const).neg.mul ((hdc d md).sub (hdc b mb))).sub
      ((((hc d md).add continuousOn_const).sub (hc b mb)).sub continuousOn_const |>.mul ((hdc a ma).sub (hdc b mb)).neg)).div_const 2).mono
        hU01).intervalIntegrable
  have hi2 : IntervalIntegrable (fun t => (c a b * (deriv (L b) t - deriv (L a) t) - c a d * (deriv (L d) t - deriv (L a) t) +
      c b d * (deriv (L d) t - deriv (L b) t)) / 2) volume 0 1 :=
    (((((continuousOn_const.mul ((hdc b mb).sub (hdc a ma))).sub (continuousOn_const.mul ((hdc d md).sub (hdc a ma)))).add
        (continuousOn_const.mul ((hdc d md).sub (hdc b mb)))).div_const 2).mono hU01).intervalIntegrable
  have hsum : ∫ t in (0 : ℝ)..1, (theta (L a) (L b) t - theta (L a) (L d) t + theta (L b) (L d) t) =
      (∫ t in (0 : ℝ)..1, (coneB c (fun i => L i t) a b d * (deriv (L d) t - deriv (L b) t) - coneA c (fun i => L i t) a b d * -(deriv (L a) t - deriv (L b) t)) / 2) +
        (pairSum c (fun i => L i 1) a b d - pairSum c (fun i => L i 0) a b d) := by
    rw [← hcor, ← intervalIntegral.integral_add hi1 hi2]
    refine intervalIntegral.integral_congr fun t _ => ?_
    simp only [theta, coneA, coneB]; ring
  rw [hsum, map_add, ← key, map_sub]
  have coneTerm_eq : ∀ (e : Fin 2 → ℂ) (L : A → ℂ), coneTerm x c e L a b d = rog (coneZ x e a b d, coneA c L a b d, coneB c L a b d) +
    cls (pairSum c L a b d) := fun _ _ => rfl
  simp only [coneTerm_eq]
  abel

end QOU.HyperbolicVolume.Neumann
