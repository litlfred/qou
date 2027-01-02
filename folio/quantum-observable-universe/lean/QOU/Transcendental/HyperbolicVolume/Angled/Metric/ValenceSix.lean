import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompleteIffCurveProd
import QOU.Transcendental.HyperbolicVolume.Angled.VolumeMaximization

/-!
# Triangulations in which all edges have valence six

Regular ideal tetrahedra solve all equations. The consistency equations hold because six angles `π
/ 3` have the sum `2 π`. For the completeness equations the source gives each vertex link the
metric in which all sides have length `1`. Here the reason is that the derivative of the volume at
equal angles is a multiple of the sum of the changes of the angles, which is `0`. So the equal
angles are a critical point of the volume, and the critical points are the solutions of the
completeness equations (`volumeMaximization`).

Archimedean step: T3 valence_six_complete

-- Ref: [martelli2016] B. Martelli, An introduction to geometric topology, arXiv:1610.02592v3,
--   Proposition 14.1.8.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics
open QOU.Core.IdealGluingCycles Topology
open QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Proposition 14.1.8** of B. Martelli, *An introduction to geometric topology*. In an oriented
ideal triangulation let all edges have valence six. Then the shapes `z_i = e ^ (π i / 3)` solve the
consistency equations and the completeness equations. They define a complete hyperbolic structure
of finite volume, in which all simplices are regular ideal tetrahedra: their dihedral angles are `π
/ 3`.

Cited result: arxiv-1610.02592v3#proposition:14.1.8 -/
theorem valence_six_complete {n : ℕ} [NeZero n] {G : Gluing n} (h : G.WellFormed)
    (hc : ∀ i j : Fin n, Relation.ReflTransGen (fun a b => ∃ k, (G.partner a k).1 = b) i j)
    (h6 : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → Function.minimalPeriod G.next φ = 6) :
    let z : Fin n × Fin 3 → ℂ := fun _ => Complex.exp (Real.pi / 3 * Complex.I)
    EdgeEquations G z ∧
    (∀ (s : ℕ → Seg n) (N : ℕ), IsClosedCurve G s N → curveProd z s N = 1) ∧
    ∃ A : Set (OpenPartialHomeomorph (Glue.Space (Glue.ofGluing G) ℝ 2) H3), IsHyperbolicAtlas A ∧
      IsCompleteAtlasOfFiniteVolume A ∧
      ∃ φ : Fin n → Point (Fin 4) ℝ 2 → H3, (∀ i, IsIdealTet (fun _ => Real.pi / 3) (φ i)) ∧
        ∀ e ∈ A, ∀ i x, Glue.pt _ i x ∈ e.source →
          ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ i y) = g (φ i y) := by
  intro z
  have hr := noReversedEdge_of_wellFormed h
  have hpi := Real.pi_pos
  have hzr : Complex.exp (Real.pi / 3 * Complex.I) = 1 / 2 + (Real.sqrt 3 / 2 : ℝ) * Complex.I := by
    rw [show (Real.pi / 3 * Complex.I : ℂ) = ((Real.pi / 3 : ℝ) : ℂ) * Complex.I by push_cast; ring,
      Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin, Real.cos_pi_div_three,
      Real.sin_pi_div_three]
    push_cast; ring
  have harg : ∀ x, Complex.arg (z x) = Real.pi / 3 := fun x => by
    simp only [z]
    rw [show (Real.pi / 3 * Complex.I : ℂ) = ((Real.pi / 3 : ℝ) : ℂ) * Complex.I by push_cast; ring,
      Complex.arg_exp_mul_I, toIocMod_eq_self]
    constructor <;> linarith
  have hlog : ∀ x, Complex.log (z x) = (Real.pi / 3 : ℝ) * Complex.I := fun x => by
    simp only [z]
    rw [Complex.log_exp] <;> simp <;> linarith
  have hq : (Complex.exp (Real.pi / 3 * Complex.I)) ^ 2 -
      Complex.exp (Real.pi / 3 * Complex.I) + 1 = 0 := by
    have h3 : ((Real.sqrt 3 : ℝ) : ℂ) ^ 2 = 3 := by
      rw [← Complex.ofReal_pow, Real.sq_sqrt (by norm_num)]; norm_num
    rw [hzr]
    push_cast
    linear_combination (Complex.I ^ 2 / 4) * h3 + (3 / 4) * Complex.I_sq
  have hz : IsShape z := by
    have h0 : Complex.exp (Real.pi / 3 * Complex.I) ≠ 0 := Complex.exp_ne_zero _
    have h1 : 1 - Complex.exp (Real.pi / 3 * Complex.I) ≠ 0 := fun h => by
      apply h0
      have : Complex.exp (Real.pi / 3 * Complex.I) ^ 2 = 0 := by linear_combination hq - h
      exact pow_eq_zero_iff (two_ne_zero) |>.1 this
    refine fun i => ⟨?_, ?_, ?_⟩
    · simp only [z]
      rw [hzr]
      simp
    · simp only [z]
      rw [eq_div_iff h1]
      linear_combination -hq
    · simp only [z]
      rw [eq_div_iff h0]
      linear_combination hq
  have hE : EdgeEquations G z := fun φ hφ => by
    rw [edgeSum, cycleSum, h6 φ hφ]
    simp only [hlog, List.map_const', List.length_range, List.sum_replicate, nsmul_eq_mul]
    push_cast; ring
  obtain ⟨hp, hzp⟩ := isAngled_arg hz hE
  have hcrit : IsCritical G (fun x => Complex.arg (z x)) := by
    refine (isCritical_iff hp).2 fun w hw => ?_
    simp only [harg, ← Finset.sum_mul]
    rw [Fintype.sum_prod_type, Finset.sum_eq_zero fun i _ => hw.tet i, zero_mul]
  have hC : CompletenessEquations G z := by
    have := ((volumeMaximization n G h hr _ hp).1 hcrit).2
    rwa [hzp] at this
  have hprod : ∀ (s : ℕ → Seg n) (N : ℕ), IsClosedCurve G s N → curveProd z s N = 1 :=
    fun s N hs => (exp_holonomy_log hz s N).symm.trans (hC s N hs)
  refine ⟨hE, hprod, ?_⟩
  obtain ⟨A, hA, ⟨φ, hφ, hφA⟩, hiff, -, hv⟩ := complete_iff_curveProd h hc hz hE
  refine ⟨A, hA, hv (hiff.2 hprod), φ, ?_, hφA⟩
  simpa only [harg] using hφ

end QOU.HyperbolicVolume.Angled
