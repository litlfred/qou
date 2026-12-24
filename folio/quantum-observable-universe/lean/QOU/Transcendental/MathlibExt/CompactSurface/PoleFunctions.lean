import QOU.Transcendental.MathlibExt.CompactSurface.Solvability

/-!
# Functions with exactly one pole exist

`DiscCover.finite_gaps`: for a point `P` of a compact Riemann surface, only finitely many `n ≥ 1`
are not the order of a pole at `P` of a function that is holomorphic outside `P`.

Archimedean step: T3 finite_gaps
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

universe u

open Set Filter Topology Metric Dolbeault
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X]

/-- A function that is holomorphic in a coordinate is holomorphic. -/
theorem mdifferentiableAt_of_coordinate {e : OpenPartialHomeomorph X ℂ}
    (h : e.MDifferentiable 𝓘(ℂ) 𝓘(ℂ)) {f : X → ℂ} {x : X} (hx : x ∈ e.source)
    (hf : DifferentiableAt ℂ (fun w => f (e.symm w)) (e x)) :
    MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) f x := by
  have h1 : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) (fun y => f (e.symm (e y))) x :=
    (mdifferentiableAt_iff_differentiableAt.2 hf).comp x (h.mdifferentiableAt hx)
  refine h1.congr_of_eventuallyEq ?_
  filter_upwards [e.open_source.eventually_mem hx] with y hy
  rw [e.left_inv hy]

theorem differentiableAt_coordinate {e : OpenPartialHomeomorph X ℂ}
    (h : e.MDifferentiable 𝓘(ℂ) 𝓘(ℂ)) {f : X → ℂ} {x : X} (hx : x ∈ e.source)
    (hf : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) f x) :
    DifferentiableAt ℂ (fun w => f (e.symm w)) (e x) := by
  refine mdifferentiableAt_iff_differentiableAt.1 (MDifferentiableAt.comp (g := f) (e x) ?_
    (h.mdifferentiableAt_symm (e.map_source hx)))
  rwa [e.left_inv hx]

/-- `f` has a pole of order exactly `n` at `P`, in the coordinate `e`. -/
def HasPole (e : OpenPartialHomeomorph X ℂ) (P : X) (n : ℕ) (f : X → ℂ) : Prop :=
  ∃ h : ℂ → ℂ, AnalyticAt ℂ h (e P) ∧ h (e P) ≠ 0 ∧
    ∀ᶠ w in 𝓝[≠] (e P), f (e.symm w) = ((w - e P) ^ n)⁻¹ * h w

namespace DiscCover

variable {ι : Type u} [Fintype ι] (C : DiscCover X ι)

/-- **Functions with one pole.** For all but finitely many `n` there is a function on `X`,
holomorphic outside `P`, with a pole of order `n + 1` at `P`. -/
theorem finite_gaps {P : X} {o : ι} (hP : P ∈ (C.e o).source) (hP0 : C.e o P = 0) :
    {n : ℕ | ¬∃ f : X → ℂ, (∀ x, x ≠ P → MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) f x) ∧
      HasPole (C.e o) P (n + 1) f}.Finite := by
  obtain ⟨χ', hχ', h1', h0', -⟩ := exists_cutoff (r := 2) (R := 3) (by norm_num) (by norm_num)
  obtain ⟨χ, hχ, h1, h0⟩ : ∃ χ : ℂ → ℂ, ContDiff ℝ 2 χ ∧ (∀ w, ‖w‖ ≤ 2 → χ w = 1) ∧
      ∀ w, 3 < ‖w‖ → χ w = 0 :=
    ⟨fun w => (χ' w : ℂ), Complex.ofRealCLM.contDiff.comp hχ',
      fun w hw => by simp only [h1' w hw, Complex.ofReal_one],
      fun w hw => by simp only [h0' w hw, Complex.ofReal_zero]⟩
  let p : ℕ → ℂ → ℂ := fun n z => (z ^ (n + 1))⁻¹
  have hpd : ∀ n z, z ≠ 0 → DifferentiableAt ℂ (p n) z := fun n z hz =>
    (differentiableAt_pow _).inv (pow_ne_zero _ hz)
  let Ω : ℕ → ι → ℂ → ℂ := fun n i w => C.θ χ i o w * p n (C.e o ((C.e i).symm w))
  let V : ℕ → X → ℂ := fun n x => ext (C.e o) χ x * p n (C.e o x)
  have hT : ∀ i w, ‖w‖ < 1 → w ∈ (C.e i).target := fun i w hw =>
    C.mem_target i (hw.le.trans (by norm_num))
  have hcompat : ∀ n, C.Compat (Ω n) := fun n i j w hw hs hj => by
    have h2 := dzbar_transition (C.md i) (C.md j) (hT i w hw) hs (v := ext (C.e o) χ)
      ((ext_contDiffAt (C.md j) (C.md o) (C.ball o) hχ (by norm_num) h0
        ((C.e j).map_source hs)).differentiableAt (by norm_num))
    change C.θ χ i o w * _ = C.θ χ j o _ * _ * _
    rw [show C.θ χ i o w = C.θ χ j o (C.e j ((C.e i).symm w)) *
      (starRingEnd ℂ) (deriv (fun w => C.e j ((C.e i).symm w)) w) from h2, (C.e j).left_inv hs]
    ring
  have hsmooth : ∀ n i w, ‖w‖ < 1 → ContDiffAt ℝ 1 (Ω n i) w := fun n i w hw => by
    have hwt := hT i w hw
    by_cases hx : (C.e i).symm w ∈ (C.e o).source → ‖C.e o ((C.e i).symm w)‖ < 2
    · refine (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq ?_
      filter_upwards [C.θ_eventually_zero hχ h1 h0 i o hwt hx] with v hv
      simp only [Ω, hv, zero_mul]
    · push_neg at hx
      obtain ⟨hs, h2⟩ := hx
      have h3 : C.e o ((C.e i).symm w) ≠ 0 := norm_pos_iff.1 (by linarith)
      refine (C.θ_contDiffAt hχ h1 h0 i o hwt).mul ?_
      have h4 : AnalyticAt ℂ (p n) (C.e o ((C.e i).symm w)) := by
        rw [Complex.analyticAt_iff_eventually_differentiableAt]
        filter_upwards [isOpen_ne.eventually_mem h3] with v hv
        exact hpd n v hv
      exact ContDiffAt.comp (g := p n) (f := fun w => C.e o ((C.e i).symm w)) w
        ((h4.contDiffAt (n := 1)).restrict_scalars ℝ)
        ((transition_contDiffAt (C.md i) (C.md o) hwt hs).of_le
          (show (1 : WithTop ℕ∞) ≤ 2 by norm_num))
  have hV : ∀ n i w, ‖w‖ < 1 → (C.e i).symm w ≠ P →
      DifferentiableAt ℝ (fun w => V n ((C.e i).symm w)) w ∧
        dzbar (fun w => V n ((C.e i).symm w)) w = Ω n i w := fun n i w hw hwP => by
    have hwt := hT i w hw
    have h2 := (ext_contDiffAt (C.md i) (C.md o) (C.ball o) hχ (by norm_num) h0
        hwt).differentiableAt
      (by norm_num)
    by_cases hs : (C.e i).symm w ∈ (C.e o).source
    · have h3 : C.e o ((C.e i).symm w) ≠ 0 := fun h => hwP (by
        rw [← (C.e o).left_inv hs, h, ← hP0, (C.e o).left_inv hP])
      have h4 : DifferentiableAt ℂ (fun w => p n (C.e o ((C.e i).symm w))) w :=
        DifferentiableAt.comp (g := p n) (f := fun w => C.e o ((C.e i).symm w)) w (hpd n _ h3)
          (transition (C.md i) (C.md o) hwt hs)
      exact ⟨h2.mul (h4.restrictScalars ℝ), dzbar_mul_holo h2 h4.hasDerivAt⟩
    · have h3 : (fun w => V n ((C.e i).symm w)) =ᶠ[𝓝 w] fun _ => 0 := by
        have h4 := ext_eventually (C.ball o) (r := 3) (by norm_num) (x := (C.e i).symm w)
          fun h => absurd h hs
        filter_upwards [((C.e i).continuousAt_symm hwt).eventually h4] with v hv
        by_cases hv' : (C.e i).symm v ∈ (C.e o).source
        · simp only [V, ext_of_mem hv', h0 _ (hv hv'), zero_mul]
        · simp only [V, ext_of_notMem hv', zero_mul]
      refine ⟨(differentiableAt_const (0 : ℂ)).congr_of_eventuallyEq h3, ?_⟩
      rw [dzbar_congr h3, dzbar_const]
      simp only [Ω, (C.θ_eventually_zero hχ h1 h0 i o hwt fun h => absurd h hs).self_of_nhds,
        zero_mul]
  refine (C.finite_obstruction Ω hcompat hsmooth).subset fun n hn h => hn ?_
  obtain ⟨a, u, hu⟩ := h
  let f : X → ℂ := fun x => V n x + ∑ m ∈ Finset.range n, a m * V m x - u x
  have hsum : ∀ (s : Finset ℕ) i w, ‖w‖ < 1 → (C.e i).symm w ≠ P →
      DifferentiableAt ℝ (fun w => ∑ m ∈ s, a m * V m ((C.e i).symm w)) w ∧
        dzbar (fun w => ∑ m ∈ s, a m * V m ((C.e i).symm w)) w = ∑ m ∈ s, a m * Ω m i w := by
    intro s i w hw hwP
    have hd : ∀ m ∈ s, DifferentiableAt ℝ (fun w => a m * V m ((C.e i).symm w)) w := fun m _ =>
      (hV m i w hw hwP).1.const_mul _
    refine ⟨DifferentiableAt.fun_sum hd, ?_⟩
    have h2 : dzbar (fun w => ∑ m ∈ s, a m * V m ((C.e i).symm w)) w =
        ∑ m ∈ s, dzbar (fun w => a m * V m ((C.e i).symm w)) w := by
      simp only [dzbar, fderiv_fun_sum hd, ContinuousLinearMap.sum_apply, Finset.mul_sum,
        ← Finset.sum_add_distrib, Finset.sum_div]
    rw [h2]
    exact Finset.sum_congr rfl fun m _ => by
      rw [dzbar_const_mul (hV m i w hw hwP).1, (hV m i w hw hwP).2]
  refine ⟨f, fun x hx => ?_, ?_⟩
  · obtain ⟨i, hi, hxi⟩ := C.cover x
    have hw : ‖C.e i x‖ < 1 := by linarith
    have hwP : (C.e i).symm (C.e i x) ≠ P := by rwa [(C.e i).left_inv hi]
    refine mdifferentiableAt_of_coordinate (C.md i) hi ?_
    have h2 := hV n i _ hw hwP
    have h3 := hsum (Finset.range n) i _ hw hwP
    have h4 := hu i _ hw
    have h5 : DifferentiableAt ℝ (fun w => f ((C.e i).symm w)) (C.e i x) :=
      (h2.1.add h3.1).sub h4.1
    refine (dzbar_eq_zero_iff h5).1 ?_
    have h6 : dzbar (fun w => f ((C.e i).symm w)) (C.e i x) = _ := dzbar_sub (h2.1.add h3.1) h4.1
    rw [h6, h4.2]
    have h7 := dzbar_add h2.1 h3.1
    have h8 : dzbar (fun w => V n ((C.e i).symm w) +
      ∑ m ∈ Finset.range n, a m * V m ((C.e i).symm w)) (C.e i x) = _ := h7
    refine sub_eq_zero.2 (h8.trans ?_)
    rw [h2.2, h3.2]
  · -- near `P` the correction is holomorphic
    have h2 : ∀ w, ‖w‖ < 1 → DifferentiableAt ℂ (fun w => u ((C.e o).symm w)) w := fun w hw => by
      refine (dzbar_eq_zero_iff (hu o w hw).1).1 ?_
      have h3 : C.θ χ o o w = 0 := (C.θ_eventually_zero hχ h1 h0 o o (hT o w hw) fun _ => by
        rw [(C.e o).right_inv (hT o w hw)]; linarith).self_of_nhds
      rw [(hu o w hw).2]
      simp only [Ω, h3, zero_mul, mul_zero, Finset.sum_const_zero, add_zero]
    have h3 : AnalyticAt ℂ (fun w => u ((C.e o).symm w)) 0 := by
      rw [Complex.analyticAt_iff_eventually_differentiableAt]
      filter_upwards [ball_mem_nhds (0 : ℂ) one_pos] with w hw
      exact h2 w (mem_ball_zero_iff.1 hw)
    refine ⟨fun w => 1 + ∑ m ∈ Finset.range n, a m * w ^ (n - m) -
      w ^ (n + 1) * u ((C.e o).symm w), ?_, ?_, ?_⟩
    · rw [hP0]
      refine (analyticAt_const.add ?_).sub ((analyticAt_id.pow _).mul h3)
      exact Finset.analyticAt_fun_sum _ fun m _ => analyticAt_const.mul (analyticAt_id.pow _)
    · rw [hP0]
      change 1 + ∑ m ∈ Finset.range n, a m * (0 : ℂ) ^ (n - m) - 0 ^ (n + 1) * _ ≠ 0
      rw [Finset.sum_eq_zero fun m hm => by
        rw [zero_pow (by have := Finset.mem_range.1 hm; omega), mul_zero]]
      simp
    · rw [hP0]
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
          (ball_mem_nhds (0 : ℂ) one_pos)]
        with w hw0 hw
      have hw0' : w ≠ 0 := hw0
      have hw1 : ‖w‖ < 1 := mem_ball_zero_iff.1 hw
      have hV' : ∀ m, V m ((C.e o).symm w) = (w ^ (m + 1))⁻¹ := fun m => by
        simp only [V, ext_of_mem ((C.e o).map_target (hT o w hw1)), (C.e o).right_inv (hT o w hw1),
          h1 w (by linarith), one_mul, p]
      simp only [f, hV', sub_zero]
      rw [mul_sub, mul_add, mul_one, inv_mul_cancel_left₀ (pow_ne_zero _ hw0'), Finset.mul_sum]
      congr 2
      refine Finset.sum_congr rfl fun m hm => ?_
      have hm' := Finset.mem_range.1 hm
      rw [show n + 1 = (n - m) + (m + 1) by omega, pow_add, mul_inv]
      have h4 : (w ^ (n - m))⁻¹ * w ^ (n - m) = 1 := inv_mul_cancel₀ (pow_ne_zero _ hw0')
      linear_combination -(a m * (w ^ (m + 1))⁻¹) * h4

end DiscCover

end CompactSurface
