import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.InChartContinuousAt
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.ExistsLocalForm
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TurnsLocally
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.LocalFormRep
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.ZpowLogDeriv
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.InChartEventuallyEq

/-!
# `LiWangRegulatorPeriods`, step 42 of 51: `exists_flatOff_extension`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 exists_flatOff_extension
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric Set
open scoped Manifold ContDiff

variable {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- The section extends over the points of `T` that are not in `S`. -/
theorem exists_flatOff_extension [T2Space M] [IsManifold 𝓘(ℂ) ∞ M] {S T : Set M} (hT : T.Finite) (hST : S ⊆ T)
    {N : ℕ} {l m : M → ℂ} {Φ : M → ℂ → ℂ} (hl : ∀ y ∉ S, DifferentiableAt ℂ (inChart y l) (chartPoint y))
    (hm : ∀ y ∉ S, DifferentiableAt ℂ (inChart y m) (chartPoint y)) (l0 : ∀ y ∉ S, l y ≠ 0) (m0 : ∀ y ∉ S,
        m y ≠ 0)
    (h : FlatOff T N l m Φ) : ∃ Φ', FlatOff S N l m Φ' := by
  obtain ⟨_⟩ : Nonempty (DecidablePred (· ∈ T)) := inferInstance
  obtain ⟨_⟩ : Nonempty (DecidablePred (· ∈ S)) := inferInstance
  have D := fun (p : M) (hp : p ∉ S) => exists_localForm hT hST hl hm l0 m0 h hp
  choose r q P C D using D
  let Φ' : M → ℂ → ℂ := fun y u => if h : y ∈ T ∧ y ∉ S then
    C y h.2 * exp (N * P y h.2 (chartPoint y) / (2 * Real.pi * I)) * l y ^ (N * turns (u - q y h.2
        (chartPoint y))) else Φ y u
  have e1 : ∀ y ∉ T, ∀ u, Φ' y u = Φ y u := fun y hy u => dif_neg fun h => hy h.1
  have qp : ∀ y (hy : y ∉ S), exp (q y hy (chartPoint y)) = m y := fun y hy => by
    rw [(D y hy).eq _ (mem_ball_self (D y hy).pos), inChart_chartPoint]
  refine ⟨Φ', fun y hy u hu => ?_, fun y hy u hu k => ?_, fun y hy q' hq hq' => ?_⟩
  · by_cases hyT : y ∈ T
    · change dite _ _ _ ≠ 0
      rw [dif_pos ⟨hyT, hy⟩]
      exact mul_ne_zero (mul_ne_zero (D y hy).C0 (exp_ne_zero _)) (zpow_ne_zero _ (l0 y hy))
    · rw [e1 y hyT]; exact h.ne y hyT u hu
  · by_cases hyT : y ∈ T
    · change dite _ _ _ = dite _ _ _ * _
      rw [dif_pos ⟨hyT, hy⟩, dif_pos ⟨hyT, hy⟩, mul_assoc (C y hy * _), ← zpow_add₀ (l0 y hy), ← mul_add]
      congr 3
      refine turns_eq ?_
      push_cast
      linear_combination turns_log (m0 y hy) hu (qp y hy)
    · rw [e1 y hyT, e1 y hyT]; exact h.shift y hyT u hu k
  · by_cases hyT : y ∈ T
    · have d := D y hy
      set Q := q y hy with hQ
      have hb := ball_mem_nhds (chartPoint y) d.pos
      set k := turns (q' y - Q (chartPoint y)) with hk
      have hk' : ∀ᶠ w in 𝓝 (chartPoint y), turns (inChart y q' w - Q w) = k := by
        have := turns_locally (m := inChart y m) (inChart_continuousAt hq) (d.dq _ (mem_ball_self d.pos))
          (by filter_upwards [hb] with w hw; exact m0 _ (d.off w hw)) ((tendsto_inChart y).eventually hq')
          (by filter_upwards [hb] with w hw; exact d.eq w hw)
        rwa [inChart_chartPoint] at this
      have he : inChart y (fun x => Φ' x (q' x)) =ᶠ[𝓝 (chartPoint y)] fun w =>
          C y hy * exp (N * P y hy w / (2 * Real.pi * I)) * inChart y l w ^ (N * k) := by
        filter_upwards [hb, hk', (tendsto_inChart y).eventually hq'] with w hw h1 h2
        by_cases h3 : w = chartPoint y
        · subst h3
          rw [inChart_chartPoint, inChart_chartPoint]; change dite _ _ _ = _
          rw [dif_pos ⟨hyT, hy⟩]
        · rw [← h1]
          have := d.rep h m0 hw (Or.inl h3) (u := inChart y q' w) h2
          rw [← this]; exact e1 _ (d.offT w hw h3) _
      have dl := (hl y hy).hasDerivAt
      have d1 := (((d.dP _ (mem_ball_self d.pos)).const_mul (N : ℂ)).div_const
          (2 * Real.pi * I)).cexp.const_mul (C y hy)
      have d2 := d1.mul (zpow_log_deriv dl (by rw [inChart_chartPoint]; exact l0 y hy) (N * k))
      refine (d2.congr_of_eventuallyEq he).congr_deriv ?_
      have e := he.self_of_nhds
      rw [inChart_chartPoint] at e
      rw [e, inChart_chartPoint]
      have hu := turns_log (m0 y hy) hq'.self_of_nhds (qp y hy)
      rw [← hQ, ← hk] at hu
      have hq2 : q' y = Q (chartPoint y) + k * (2 * Real.pi * I) := by linear_combination hu
      rw [hq2]
      have hc := two_pi_I_ne
      beta_reduce; rw [inChart_chartPoint]
      push_cast
      generalize (2 * Real.pi * I : ℂ) = c at hc ⊢
      have hc' := mul_inv_cancel₀ hc
      simp only [div_eq_mul_inv]
      linear_combination -(C y hy * exp (N * P y hy (chartPoint y) * c⁻¹) * l y ^ (N * k) * N * k * deriv
          (inChart y l) (chartPoint y) * (l y)⁻¹) * hc'
    · have hn : Tᶜ ∈ 𝓝 y := hT.isClosed.isOpen_compl.mem_nhds hyT
      have he : (fun x => Φ' x (q' x)) =ᶠ[𝓝 y] fun x => Φ x (q' x) :=
          by filter_upwards [hn] with x hx; exact e1 x hx _
      rw [e1 y hyT]
      exact (h.flat y hyT q' hq hq').congr_of_eventuallyEq (inChart_eventuallyEq he)

end QOU.MassTheory.LiWangRegulatorPeriods
