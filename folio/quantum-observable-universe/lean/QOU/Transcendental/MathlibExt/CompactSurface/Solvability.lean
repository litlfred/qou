import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
import QOU.Transcendental.MathlibExt.CompactSurface.IntegralOperator
import QOU.Transcendental.MathlibExt.CompactSurface.Correction

/-!
# `∂̄ u = Ω` is solvable up to finitely many obstructions

`DiscCover.finite_obstruction`: given a sequence of `(0,1)`-forms `Ω 0, Ω 1, …`, for all but
finitely many `n` the form `Ω n` plus a combination of the earlier ones is `∂̄ u` for a function
`u`.

Archimedean step: T3 finite_obstruction
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

universe u

open Set Filter Topology Metric Dolbeault MeasureTheory
open scoped Manifold ContDiff

namespace CompactSurface

section algebra

variable {E : Type*} [AddCommGroup E] [Module ℂ E]

/-- In a finite-dimensional space, all but finitely many terms of a sequence are combinations of
earlier terms. -/
theorem finite_new [FiniteDimensional ℂ E] (b : ℕ → E) :
    {n | b n ∉ Submodule.span ℂ (b '' Iio n)}.Finite := by
  set S := {n | b n ∉ Submodule.span ℂ (b '' Iio n)} with hS
  have key : ∀ n, ∀ t : Finset ℕ, (∀ m ∈ t, m ∈ S ∧ m < n) →
      t.card ≤ Module.finrank ℂ (Submodule.span ℂ (b '' Iio n)) := by
    intro n
    induction n with
    | zero =>
      intro t ht
      have : t = ∅ := Finset.eq_empty_of_forall_notMem fun m hm => absurd (ht m hm).2 (by omega)
      rw [this, Finset.card_empty]; exact Nat.zero_le _
    | succ n ih =>
      intro t ht
      have hle : Submodule.span ℂ (b '' Iio n) ≤ Submodule.span ℂ (b '' Iio (n + 1)) :=
        Submodule.span_mono (image_mono (Iio_subset_Iio (Nat.le_succ n)))
      by_cases hn : n ∈ t
      · have h1 := ih (t.erase n) fun m hm => by
          have h2 := ht m (Finset.mem_of_mem_erase hm)
          exact ⟨h2.1, lt_of_le_of_ne (Nat.lt_succ_iff.1 h2.2) (Finset.ne_of_mem_erase hm)⟩
        rw [Finset.card_erase_of_mem hn] at h1
        have h3 : Submodule.span ℂ (b '' Iio n) < Submodule.span ℂ (b '' Iio (n + 1)) :=
          lt_of_le_of_ne hle fun h => (ht n hn).1 (h ▸ Submodule.subset_span
            (mem_image_of_mem b (mem_Iio.2 (Nat.lt_succ_self n))))
        have := Submodule.finrank_lt_finrank_of_lt h3
        omega
      · refine (ih t fun m hm => ⟨(ht m hm).1, ?_⟩).trans (Submodule.finrank_mono hle)
        exact lt_of_le_of_ne (Nat.lt_succ_iff.1 (ht m hm).2) fun h => hn (h ▸ hm)
  by_contra hinf
  obtain ⟨t, ht, hc⟩ := (show S.Infinite from hinf).exists_subset_card_eq
    (Module.finrank ℂ E + 1)
  have h1 := key (t.sup id + 1) t fun m hm =>
    ⟨ht hm, Nat.lt_succ_iff.2 (Finset.le_sup (f := id) hm)⟩
  have h2 := Submodule.finrank_le (Submodule.span ℂ (b '' Iio (t.sup id + 1)))
  omega

theorem exists_coeff {b : ℕ → E} {n : ℕ} {x : E} (h : x ∈ Submodule.span ℂ (b '' Iio n)) :
    ∃ c : ℕ → ℂ, x = ∑ m ∈ Finset.range n, c m • b m := by
  induction h using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨j, hj, rfl⟩ := hx
    refine ⟨Pi.single j 1, ?_⟩
    rw [Finset.sum_eq_single_of_mem j (Finset.mem_range.2 hj) fun m _ hm => by
      rw [Pi.single_eq_of_ne hm, zero_smul], Pi.single_eq_same, one_smul]
  | zero => exact ⟨0, by simp⟩
  | add x y _ _ hx hy =>
    obtain ⟨c, rfl⟩ := hx
    obtain ⟨d, rfl⟩ := hy
    exact ⟨c + d, by simp only [Pi.add_apply, add_smul, Finset.sum_add_distrib]⟩
  | smul a x _ hx =>
    obtain ⟨c, rfl⟩ := hx
    exact ⟨a • c, by simp only [Pi.smul_apply, smul_eq_mul, mul_smul, Finset.smul_sum]⟩

/-- The same modulo a subspace of finite codimension. -/
theorem finite_new_mod (R : Submodule ℂ E) [FiniteDimensional ℂ (E ⧸ R)] (b : ℕ → E) :
    {n | ¬∃ a : ℕ → ℂ, b n + ∑ m ∈ Finset.range n, a m • b m ∈ R}.Finite := by
  refine (finite_new fun n => R.mkQ (b n)).subset fun n hn h => hn ?_
  obtain ⟨c, hc⟩ := exists_coeff h
  refine ⟨fun m => -c m, ?_⟩
  rw [← Submodule.Quotient.mk_eq_zero, ← Submodule.mkQ_apply, map_add, map_sum]
  simp only [neg_smul, map_neg, map_smul, Finset.sum_neg_distrib]
  rw [← hc, add_neg_cancel]

end algebra

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] {ι : Type u} [Fintype ι]

namespace DiscCover

variable (C : DiscCover X ι)

/-- **All but finitely many conditions.** For a sequence of smooth `(0,1)`-forms, all but finitely
many are `∂̄u` up to a combination of earlier ones. -/
theorem finite_obstruction (Ω : ℕ → ι → ℂ → ℂ) (hΩ : ∀ n, C.Compat (Ω n))
    (hΩs : ∀ n i w, ‖w‖ < 1 → ContDiffAt ℝ 1 (Ω n i) w) :
    {n | ¬∃ (a : ℕ → ℂ) (u : X → ℂ), ∀ i w, ‖w‖ < 1 →
      DifferentiableAt ℝ (fun w => u ((C.e i).symm w)) w ∧
      dzbar (fun w => u ((C.e i).symm w)) w =
        Ω n i w + ∑ m ∈ Finset.range n, a m * Ω m i w}.Finite := by
  obtain ⟨χ', hχ', h1', h0', -⟩ := exists_cutoff (r := 2) (R := 3) (by norm_num) (by norm_num)
  obtain ⟨χ, hχ, h1, h0⟩ : ∃ χ : ℂ → ℂ, ContDiff ℝ 2 χ ∧ (∀ w, ‖w‖ ≤ 2 → χ w = 1) ∧
      ∀ w, 3 < ‖w‖ → χ w = 0 :=
    ⟨fun w => (χ' w : ℂ), Complex.ofRealCLM.contDiff.comp hχ',
      fun w hw => by simp only [h1' w hw, Complex.ofReal_one],
      fun w hw => by simp only [h0' w hw, Complex.ofReal_zero]⟩
  obtain ⟨ψ, hψ, hψ0, hψ1⟩ := C.exists_partition
  letI : TopologicalSpace ι := ⊥
  haveI : DiscreteTopology ι := ⟨rfl⟩
  letI : MeasurableSpace ι := ⊤
  haveI : BorelSpace ι := ⟨borel_eq_top_of_discrete.symm⟩
  let B := closedBall (0 : ℂ) 1
  haveI : CompactSpace B := isCompact_iff_compactSpace.1 (isCompact_closedBall _ _)
  let ν : Measure B := volume.comap Subtype.val
  haveI : IsFiniteMeasure ν := ⟨by
    rw [comap_subtype_coe_apply measurableSet_closedBall, image_univ, Subtype.range_coe]
    exact (isCompact_closedBall _ _).measure_lt_top⟩
  let μ : Measure (ι × B) := (Measure.count : Measure ι).prod ν
  have hBt : ∀ i (w : B), (w : ℂ) ∈ (C.e i).target := fun i w =>
    C.mem_target i ((mem_closedBall_zero_iff.1 w.2).trans (by norm_num))
  -- the kernel
  let κ : (ι × B) × (ι × B) → ℂ := fun p => ψ p.1.1 p.1.2 * (C.θ χ p.1.1 p.2.1 p.1.2 *
    ((Real.pi : ℂ)⁻¹ * (C.e p.2.1 ((C.e p.1.1).symm p.1.2) - p.2.2)⁻¹))
  have hκ : Continuous κ := by
    have h2 : ∀ i l, Continuous fun p : B × B => κ ((i, p.1), (l, p.2)) := fun i l => by
      refine continuous_iff_continuousAt.2 fun p => ?_
      have hw := hBt i p.1
      have hfst : ContinuousAt (fun p : B × B => (p.1 : ℂ)) p := by fun_prop
      have hψc : ContinuousAt (fun p : B × B => ψ i p.1) p :=
        ContinuousAt.comp (g := ψ i) (hψ i).continuous.continuousAt hfst
      refine hψc.mul ?_
      by_cases hx : (C.e i).symm p.1 ∈ (C.e l).source → ‖C.e l ((C.e i).symm p.1)‖ < 2
      · refine (continuousAt_const (y := (0 : ℂ))).congr ?_
        filter_upwards [hfst.eventually (C.θ_eventually_zero hχ h1 h0 i l hw hx)] with q hq
        rw [hq, zero_mul]
      · push_neg at hx
        obtain ⟨hs, h3⟩ := hx
        have hθ : ContinuousAt (fun p : B × B => C.θ χ i l p.1) p :=
          ContinuousAt.comp (g := C.θ χ i l) (C.θ_contDiffAt hχ h1 h0 i l hw).continuousAt hfst
        have hτ : ContinuousAt (fun p : B × B => C.e l ((C.e i).symm p.1)) p :=
          ContinuousAt.comp (g := fun w => C.e l ((C.e i).symm w))
            (transition (C.md i) (C.md l) hw hs).continuousAt hfst
        refine hθ.mul (continuousAt_const.mul ((hτ.sub (by fun_prop)).inv₀ fun h => ?_))
        rw [sub_eq_zero] at h
        rw [h] at h3
        linarith [mem_closedBall_zero_iff.1 p.2.2]
    have h3 : Continuous fun q : (ι × ι) × (B × B) => κ ((q.1.1, q.2.1), (q.1.2, q.2.2)) :=
      continuous_prod_of_discrete_left.2 fun q => h2 q.1 q.2
    exact h3.comp (f := fun p : (ι × B) × (ι × B) => ((p.1.1, p.2.1), (p.1.2, p.2.2)))
      (by fun_prop)
  obtain ⟨A, hA, hfin⟩ := IntegralOperator.finite_codim μ (ContinuousMap.curry ⟨κ, hκ⟩)
  -- the right-hand sides
  have hbc : ∀ n i, Continuous fun w : B => ψ i w * Ω n i w := fun n i => by
    have : Continuous fun w : ℂ => ψ i w * Ω n i w := by
      refine continuous_iff_continuousAt.2 fun w => ?_
      rcases lt_or_ge ‖w‖ 1 with hw | hw
      · exact (hψ i).continuous.continuousAt.mul (hΩs n i w hw).continuousAt
      · refine (continuousAt_const (y := (0 : ℂ))).congr ?_
        filter_upwards [(isOpen_lt continuous_const continuous_norm).eventually_mem
          (show (3 / 4 : ℝ) < ‖w‖ by linarith)] with v hv
        rw [hψ0 i v hv, zero_mul]
    exact this.comp continuous_subtype_val
  let b : ℕ → C(ι × B, ℂ) := fun n =>
    ⟨fun p => ψ p.1 p.2 * Ω n p.1 p.2, continuous_prod_of_discrete_left.2 (hbc n)⟩
  haveI := hfin
  refine (finite_new_mod (LinearMap.range ((1 : C(ι × B, ℂ) →L[ℂ] C(ι × B, ℂ)) + A)) b).subset fun
      n hn h => hn ?_
  obtain ⟨a, G, hG⟩ := h
  refine ⟨a, ?_⟩
  let Ω' : ι → ℂ → ℂ := fun i w => Ω n i w + ∑ m ∈ Finset.range n, a m * Ω m i w
  let g : ι → ℂ → ℂ := fun i => Function.extend (Subtype.val : B → ℂ) (fun w => G (i, w)) 0
  have hgB : ∀ i (w : B), g i w = G (i, w) := fun i w =>
    Subtype.val_injective.extend_apply _ _ w
  have hgn : ∀ i w, 1 < ‖w‖ → g i w = 0 := fun i w hw =>
    Function.extend_apply' _ _ _ (by
      rintro ⟨v, rfl⟩
      exact absurd (mem_closedBall_zero_iff.1 v.2) (not_le.2 hw))
  have hgc : ∀ i, ContinuousOn (g i) (closedBall 0 1) := fun i => by
    rw [continuousOn_iff_continuous_restrict]
    have : (closedBall (0 : ℂ) 1).restrict (g i) = fun w : B => G (i, w) := funext (hgB i)
    rw [this]
    fun_prop
  have hint : ∀ i (w : B), A G (i, w) = ψ i w * ∑ l, C.θ χ i l w *
      cauchy (g l) (C.e l ((C.e i).symm w)) := fun i w => by
    rw [hA, integral_prod _ (IntegralOperator.integrable_mul μ _ G), integral_count,
      Finset.mul_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [cauchy_eq (hgn l), ← integral_const_mul, ← integral_const_mul, ← integral_const_mul,
      ← integral_subtype_comap measurableSet_closedBall]
    refine integral_congr_ae (Eventually.of_forall fun ζ => ?_)
    change ψ i w * (C.θ χ i l w * ((Real.pi : ℂ)⁻¹ * (C.e l ((C.e i).symm w) - ζ)⁻¹)) * G (l, ζ) = _
    simp only [hgB]
    ring
  have heq : ∀ i w, ‖w‖ ≤ 1 → g i w +
      ψ i w * ∑ l, C.θ χ i l w * cauchy (g l) (C.e l ((C.e i).symm w)) = ψ i w * Ω' i w := by
    intro i w hw
    have h2 := congrArg (fun f : C(ι × B, ℂ) => f (i, ⟨w, mem_closedBall_zero_iff.2 hw⟩)) hG
    have h3 : G (i, ⟨w, mem_closedBall_zero_iff.2 hw⟩) + A G (i, ⟨w, mem_closedBall_zero_iff.2 hw⟩)
        =
        ψ i w * Ω n i w + ∑ m ∈ Finset.range n, a m * (ψ i w * Ω m i w) := by
      refine h2.trans ?_
      simp only [ContinuousMap.add_apply, ContinuousMap.sum_apply, ContinuousMap.smul_apply,
        smul_eq_mul]
      rfl
    rw [hint, ← hgB] at h3
    refine h3.trans ?_
    simp only [Ω', mul_add, Finset.mul_sum]
    congr 1
    exact Finset.sum_congr rfl fun m _ => by ring
  refine C.exists_dbar hχ h1 h0 hψ hψ0 hψ1 (Ω := Ω') ?_ ?_ hgc ?_ heq
  · intro i j w hw hs hj
    simp only [Ω', hΩ n i j w hw hs hj, fun m => hΩ m i j w hw hs hj, add_mul, Finset.sum_mul,
      mul_assoc]
  · intro i w hw
    exact (hΩs n i w hw).add (ContDiffAt.sum fun m _ => contDiffAt_const.mul (hΩs m i w hw))
  · intro i w hw
    rcases le_or_gt ‖w‖ 1 with h4 | h4
    · have := heq i w h4
      rw [hψ0 i w hw, zero_mul, zero_mul, add_zero] at this
      exact this
    · exact hgn i w h4

end DiscCover

end CompactSurface
