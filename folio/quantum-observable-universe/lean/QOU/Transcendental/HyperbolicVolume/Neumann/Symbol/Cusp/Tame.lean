import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Cusp.CuspBounds
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Cusp.IntegrableVertex
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FluxFacesCusp
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.TurnLocal
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.Orientation
import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityComp

/-!
# A frame with bounded forms is tame on a straight simplex with an ideal vertex

Archimedean step: T1 isTame_straightPt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Filter Topology
open QOU.Core.CornerSimplex QOU.Core.StraightPoint
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **Tameness at an ideal vertex.** Let the diagonal form of the frame and the derivative of the logarithm be bounded in the hyperbolic metric on
the straight simplex, and let the density be bounded. Then the frame is tame on the simplex, also if the first vertex is ideal. -/
theorem isTame_straightPt {v : Fin 4 → Fin 3 → ℝ} (hv : ∀ j : Fin 3, 0 < v j.succ 2) {β : (Fin 3 → ℝ) → SL2C} {l : (Fin 3 → ℝ) → ℂ} {U : Set (Fin 3 → ℝ)}
    (hU : IsOpen U) (hβ : ∀ i j, ContDiffOn ℝ 2 (fun q => β q i j) U) (hl : ContDiffOn ℝ 2 l U) (hPU : ∀ q ∈ corner ℝ 3 \ {0}, straightPt v q ∈ U)
    {K : ℝ} (h1 : ∀ p ∈ U, ∀ i, ‖diagForm β p i‖ * p 2 ≤ K) (h2 : ∀ p ∈ U, ∀ i, ‖fderiv ℝ l p (Pi.single i 1)‖ * p 2 ≤ K)
    (h3 : ∀ p ∈ U, ‖density β p‖ * p 2 ^ 3 ≤ K) : IsTame (fun q => β (straightPt v q)) fun q => l (straightPt v q) := by
  obtain ⟨m, C, hm, hC, hb⟩ := straightPt_cusp_bounds hv
  let P := straightPt v
  obtain ⟨hVo, hP, -⟩ := contDiffOn_straightPt v
  have hP2 : ContDiffOn ℝ 2 P {q | 0 < rad v q} := hP.of_le (by exact WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤))
  let O : Set (Fin 3 → ℝ) := {q | 0 < rad v q} ∩ P ⁻¹' U
  have hO : IsOpen O := hP.continuousOn.isOpen_inter_preimage hVo hU
  have hS : corner ℝ 3 \ {0} ⊆ O := fun q hq => ⟨(hb q hq).2.1, hPU q hq⟩
  have hβO : ∀ i j, ContDiffOn ℝ 2 (fun q => β (P q) i j) O := fun i j => (hβ i j).comp (hP2.mono fun q hq => hq.1) fun q hq => hq.2
  have hlO : ContDiffOn ℝ 2 (fun q => l (P q)) O := hl.comp (hP2.mono fun q hq => hq.1) fun q hq => hq.2
  have hsum : ∀ q ∈ corner ℝ 3 \ {0}, 0 < ∑ j, q j := fun q hq => by
    refine (Finset.sum_nonneg fun j _ => hq.1.1 j).lt_of_ne fun e => hq.2 (funext fun j => ?_)
    exact (Finset.sum_eq_zero_iff_of_nonneg fun j _ => hq.1.1 j).1 e.symm j (Finset.mem_univ j)
  -- a power of the height
  have hpow : ∀ q ∈ corner ℝ 3 \ {0}, ∀ n : ℕ, (P q 2 ^ n)⁻¹ ≤ (√m ^ n)⁻¹ * (∑ j, q j) ^ (-(n / 2 : ℝ)) := fun q hq n => by
    have hs := hsum q hq
    have e1 : √m * √(∑ j, q j) ≤ P q 2 := by rw [← Real.sqrt_mul hm.le]; exact Real.sqrt_le_sqrt (hb q hq).1
    have e2 : (∑ j, q j) ^ (-(n / 2 : ℝ)) = (√(∑ j, q j) ^ n)⁻¹ := by
      rw [Real.rpow_neg hs.le, Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_mul hs.le]; congr 2; ring
    rw [e2, ← mul_inv, ← mul_pow]
    have := Real.sqrt_pos.2 hm; have := Real.sqrt_pos.2 hs
    exact inv_anti₀ (by positivity) (pow_le_pow_left₀ (by positivity) e1 n)
  -- the pulled back forms
  have hd : ∀ q ∈ corner ℝ 3 \ {0}, HasFDerivAt P (fderiv ℝ P q) q := fun q hq =>
    ((hP2.contDiffAt (hVo.mem_nhds (hb q hq).2.1)).differentiableAt (by norm_num)).hasFDerivAt
  have hβd : ∀ q ∈ corner ℝ 3 \ {0}, ∀ i j, DifferentiableAt ℝ (fun p => β p i j) (P q) := fun q hq i j =>
    ((hβ i j).contDiffAt (hU.mem_nhds (hPU q hq))).differentiableAt (by norm_num)
  have f1 : ∀ q ∈ corner ℝ 3 \ {0}, ∀ k, diagForm (fun q => β (P q)) q k = ∑ i, diagForm β (P q) i * (fderiv ℝ P q (Pi.single k 1) i : ℂ) := fun q hq k => by
    rw [← diagAt_eq_sum, ← diagAt_comp (hd q hq) (hβd q hq)]; rfl
  have f2 : ∀ q ∈ corner ℝ 3 \ {0}, ∀ k, fderiv ℝ (fun q => l (P q)) q (Pi.single k 1) =
      ∑ i, fderiv ℝ l (P q) (Pi.single i 1) * (fderiv ℝ P q (Pi.single k 1) i : ℂ) := fun q hq k => by
    have hld : DifferentiableAt ℝ l (P q) := (hl.contDiffAt (hU.mem_nhds (hPU q hq))).differentiableAt (by norm_num)
    have e : fderiv ℝ (fun q => l (P q)) q = (fderiv ℝ l (P q)).comp (fderiv ℝ P q) := (hld.hasFDerivAt.comp q (hd q hq)).fderiv
    have e3 : fderiv ℝ P q (Pi.single k 1) = ∑ i, fderiv ℝ P q (Pi.single k 1) i • (Pi.single i (1 : ℝ) : Fin 3 → ℝ) := by
      funext j; simp [Finset.sum_apply, Pi.single_apply]
    rw [e, ContinuousLinearMap.comp_apply]
    conv_lhs => rw [e3]
    rw [map_sum]
    exact Finset.sum_congr rfl fun i _ => by rw [map_smul, Complex.real_smul, mul_comm]
  have hbound : ∀ q ∈ corner ℝ 3 \ {0}, ∀ i, ‖logField (fun q => β (P q)) (fun q => l (P q)) q i‖ ≤ 9 * (K * K) * C * (√m ^ 3)⁻¹ * (∑ j, q j) ^ (-(3 / 2) : ℝ) := fun q hq i => by
    have ht : 0 < P q 2 := Real.sqrt_pos.2 (hb q hq).2.1
    have hK : 0 ≤ K := (mul_nonneg (norm_nonneg _) ht.le).trans (h1 _ (hPU q hq) 0)
    have key : ∀ j k, ‖diagForm (fun q => β (P q)) q j * fderiv ℝ (fun q => l (P q)) q (Pi.single k 1) -
        diagForm (fun q => β (P q)) q k * fderiv ℝ (fun q => l (P q)) q (Pi.single j 1)‖ ≤ 9 * (K * K) * C * (P q 2 ^ 3)⁻¹ := fun j k => by
      have e : diagForm (fun q => β (P q)) q j * fderiv ℝ (fun q => l (P q)) q (Pi.single k 1) -
          diagForm (fun q => β (P q)) q k * fderiv ℝ (fun q => l (P q)) q (Pi.single j 1) =
          ∑ x : Fin 3 × Fin 3, diagForm β (P q) x.1 * fderiv ℝ l (P q) (Pi.single x.2 1) *
            ((fderiv ℝ P q (Pi.single j 1) x.1 * fderiv ℝ P q (Pi.single k 1) x.2 - fderiv ℝ P q (Pi.single j 1) x.2 * fderiv ℝ P q (Pi.single k 1) x.1 : ℝ) : ℂ) := by
        rw [f1 q hq, f1 q hq, f2 q hq, f2 q hq, Fintype.sum_prod_type]
        simp only [Fin.sum_univ_three]
        push_cast
        ring
      rw [e]
      refine (norm_sum_le _ _).trans ((Finset.sum_le_card_nsmul _ _ (K * K * C * (P q 2 ^ 3)⁻¹) fun x _ => ?_).trans_eq ?_)
      · have a1 := h1 _ (hPU q hq) x.1
        have a2 := h2 _ (hPU q hq) x.2
        have a3 := (hb q hq).2.2 j k x.1 x.2
        have a4 := mul_le_mul (mul_le_mul a1 a2 (by positivity) hK) a3 (by positivity) (by positivity)
        rw [norm_mul, norm_mul, Complex.norm_real, Real.norm_eq_abs, ← div_eq_mul_inv, le_div_iff₀ (by positivity)]
        refine le_trans (le_of_eq ?_) a4
        ring
      · rw [Finset.card_univ, Fintype.card_prod, Fintype.card_fin, nsmul_eq_mul]; push_cast; ring
    have h4 : ∀ j k, ‖diagForm (fun q => β (P q)) q j * fderiv ℝ (fun q => l (P q)) q (Pi.single k 1) -
        diagForm (fun q => β (P q)) q k * fderiv ℝ (fun q => l (P q)) q (Pi.single j 1)‖ ≤ 9 * (K * K) * C * (√m ^ 3)⁻¹ * (∑ j, q j) ^ (-(3 / 2) : ℝ) := fun j k =>
      (key j k).trans (by
        rw [mul_assoc (9 * (K * K) * C)]
        exact mul_le_mul_of_nonneg_left (by exact_mod_cast hpow q hq 3) (by positivity))
    fin_cases i
    exacts [h4 1 2, h4 2 0, h4 0 1]
  -- continuity
  have hdfc : ∀ i j, ContinuousOn (fderiv ℝ fun q => β (P q) i j) O := fun i j => (hβO i j).continuousOn_fderiv_of_isOpen hO (by norm_num)
  have hlc : ContinuousOn (fderiv ℝ fun q => l (P q)) O := hlO.continuousOn_fderiv_of_isOpen hO (by norm_num)
  have hh : ∀ k, ContinuousOn (fun q => diagForm (fun q => β (P q)) q k) O := fun k => by
    have a : ∀ i j, ContinuousOn (fun q => fderiv ℝ (fun q => β (P q) i j) q (Pi.single k 1)) O := fun i j => (hdfc i j).clm_apply continuousOn_const
    exact ((hβO 1 1).continuousOn.mul (a 0 0)).sub ((hβO 0 1).continuousOn.mul (a 1 0))
  have hL : ∀ i, ContinuousOn (fun q => logField (fun q => β (P q)) (fun q => l (P q)) q i) O := fun i => by
    have b : ∀ k, ContinuousOn (fun q => fderiv ℝ (fun q => l (P q)) q (Pi.single k 1)) O := fun k => hlc.clm_apply continuousOn_const
    fin_cases i
    exacts [((hh 1).mul (b 2)).sub ((hh 2).mul (b 1)), ((hh 2).mul (b 0)).sub ((hh 0).mul (b 2)), ((hh 0).mul (b 1)).sub ((hh 1).mul (b 0))]
  have hC0 : ∀ C' : ℝ, (∀ q ∈ corner ℝ 3 \ {0}, ∀ i, ‖logField (fun q => β (P q)) (fun q => l (P q)) q i‖ ≤ C' * (∑ j, q j) ^ (-(3 / 2) : ℝ)) →
      ∀ q ∈ corner ℝ 3 \ {0}, ∀ i, ‖logField (fun q => β (P q)) (fun q => l (P q)) q i‖ ≤ |C'| * (∑ j, q j) ^ (-(3 / 2) : ℝ) := fun C' h q hq i =>
    (h q hq i).trans (mul_le_mul_of_nonneg_right (le_abs_self _) (Real.rpow_nonneg (hsum q hq).le _))
  have hbd := hC0 _ hbound
  have hface : ∀ (φ : (Fin 2 → ℝ) → Fin 3 → ℝ) (i : Fin 3), Continuous φ → (∀ r ∈ corner ℝ 2 \ {0}, φ r ∈ corner ℝ 3 \ {0} ∧ ∑ j, φ r j = ∑ j, r j) →
      IntegrableOn (fun r => logField (fun q => β (P q)) (fun q => l (P q)) (φ r) i) (corner ℝ 2) := fun φ i hφ h =>
    integrableOn_corner_vertex (a := 3 / 2) ((hL i).comp hφ.continuousOn fun r hr => hS (h r hr).1) (by norm_num) (by norm_num) (abs_nonneg _)
      fun r hr => by have := hbd _ (h r hr).1 i; rwa [(h r hr).2] at this
  have h0 : ∀ r ∈ corner ℝ 2 \ {0}, 0 ≤ r 0 ∧ 0 ≤ r 1 ∧ r 0 + r 1 ≤ 1 ∧ (r 0 = 0 → r 1 = 0 → False) := fun r hr =>
    ⟨hr.1.1 0, hr.1.1 1, by have := hr.1.2; rwa [Fin.sum_univ_two] at this, fun a b => hr.2 (funext fun j => by fin_cases j <;> [exact a; exact b])⟩
  have hvc : ∀ {φ : (Fin 2 → ℝ) → Fin 3 → ℝ}, (∀ j, Continuous fun r => φ r j) → Continuous φ := fun h => continuous_pi h
  refine ⟨⟨_, 1 / 2, by norm_num, by norm_num, fun q hq i => (hbd q hq i).trans_eq (by rw [show (-2 + 1 / 2 : ℝ) = -(3 / 2) by norm_num])⟩, ?_,
    hface _ 0 (hvc fun j => by fin_cases j <;> [exact continuous_const; exact continuous_apply 0; exact continuous_apply 1]) fun r hr => ?_,
    hface _ 1 (hvc fun j => by fin_cases j <;> [exact continuous_apply 0; exact continuous_const; exact continuous_apply 1]) fun r hr => ?_,
    hface _ 2 (hvc fun j => by fin_cases j <;> [exact continuous_apply 0; exact continuous_apply 1; exact continuous_const]) fun r hr => ?_⟩
  · -- the density
    have e : ∀ q ∈ corner ℝ 3 \ {0}, density (fun q => β (P q)) q = ((fderiv ℝ P q).det : ℂ) * density β (P q) := fun q hq =>
      density_of_comp 1 (hd q hq) (hβd q hq) (fun i j => (hβd q hq i j).comp q (hd q hq).differentiableAt) (Eventually.of_forall fun q => (one_mul _).symm)
    refine integrableOn_corner_vertex (a := 2) (C := |QOU.HyperbolicVolume.det4 (hermVec ∘ v)| / 2 * |K| * (√m ^ 4)⁻¹) (fun q hq => ?_) (by norm_num) (by norm_num) (by positivity) fun q hq => ?_
    · exact (continuousAt_density fun i j => (hβO i j).contDiffAt (hO.mem_nhds (hS hq))).continuousWithinAt
    · have ht : 0 < P q 2 := Real.sqrt_pos.2 (hb q hq).2.1
      obtain ⟨L, hL, hdet⟩ := det_straightPt (hb q hq).2.1
      have a1 : |(fderiv ℝ P q).det| * P q 2 = |QOU.HyperbolicVolume.det4 (hermVec ∘ v)| / 2 := by
        have := congrArg abs hdet
        rw [abs_neg, abs_mul, abs_mul, abs_two, abs_of_pos (show 0 < straightPt v q 2 from ht)] at this
        rw [show fderiv ℝ P q = L from hL.fderiv]
        linarith
      have a2 := (h3 _ (hPU q hq)).trans (le_abs_self K)
      rw [e q hq, norm_mul, Complex.norm_real, Real.norm_eq_abs]
      have a3 : |(fderiv ℝ P q).det| * ‖density β (P q)‖ ≤ |QOU.HyperbolicVolume.det4 (hermVec ∘ v)| / 2 * |K| * (P q 2 ^ 4)⁻¹ := by
        rw [← div_eq_mul_inv, le_div_iff₀ (by positivity), ← a1]
        have := mul_le_mul_of_nonneg_left a2 (mul_nonneg (abs_nonneg (fderiv ℝ P q).det) ht.le)
        refine le_trans (le_of_eq ?_) this
        ring
      refine a3.trans ?_
      rw [mul_assoc _ (√m ^ 4)⁻¹]
      refine mul_le_mul_of_nonneg_left ((hpow q hq 4).trans_eq ?_) (by positivity)
      norm_num
  all_goals obtain ⟨a, b, c, d⟩ := h0 r hr
  · refine ⟨⟨⟨fun j => by fin_cases j <;> [exact le_rfl; exact a; exact b], by rw [Fin.sum_univ_three]; show 0 + r 0 + r 1 ≤ 1; linarith⟩, fun e => d (congrFun e 1) (congrFun e 2)⟩, ?_⟩
    rw [Fin.sum_univ_three, Fin.sum_univ_two]; show 0 + r 0 + r 1 = _; ring
  · refine ⟨⟨⟨fun j => by fin_cases j <;> [exact a; exact le_rfl; exact b], by rw [Fin.sum_univ_three]; show r 0 + 0 + r 1 ≤ 1; linarith⟩, fun e => d (congrFun e 0) (congrFun e 2)⟩, ?_⟩
    rw [Fin.sum_univ_three, Fin.sum_univ_two]; show r 0 + 0 + r 1 = _; ring
  · refine ⟨⟨⟨fun j => by fin_cases j <;> [exact a; exact b; exact le_rfl], by rw [Fin.sum_univ_three]; show r 0 + r 1 + 0 ≤ 1; linarith⟩, fun e => d (congrFun e 0) (congrFun e 1)⟩, ?_⟩
    rw [Fin.sum_univ_three, Fin.sum_univ_two]; show r 0 + r 1 + 0 = _; ring

end QOU.HyperbolicVolume.Neumann
