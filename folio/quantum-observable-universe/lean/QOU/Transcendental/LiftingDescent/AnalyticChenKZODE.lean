import QOU.LiftingDescent.ChenMultiplicativeIntegralBridge
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.Matrix
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Normed.Operator.Mul
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecificLimits.Basic

set_option autoImplicit false

/-!
# Continuous Picard–Dyson / Grönwall Multiplicative Integral & Analytic `ℝ`/`ℂ` KZ Half-Turn ODE Monodromy

Analytic companion to `QOU.LiftingDescent.ChenMultiplicativeIntegralBridge` (beans `qou-5ufw`,
`qou-dk7p`, `qou-9sj3`, `qou-ywyq`, `qou-ni4b`), isolating all continuous ODE, Banach-algebra, and
`Real.exp` / `Complex.exp` theorems behind the transcendental boundary `QOU/Transcendental/`:

1. **Picard Cauchy Contraction & Discrete Grönwall `O(1/N)` Bound (`§1`):**
   - Grönwall uniqueness (`IsLinearFundSol.eqOn`), Picard contraction (`norm_picardOp_sub_le`),
     and the explicit `O(1/N)` discrete Euler–Riemann ordered-product bound
     `‖U 1 - eulerOrderedProd X N‖ ≤ M² exp(2M) / N` (`eulerOrderedProd_error_bound`) together
     with `N → ∞` convergence (`tendsto_eulerOrderedProd_isFundSol`) in any complete normed
     `ℝ`-algebra `A`.
2. **Continuous KZ Half-Turn ODE Fundamental Solution & KZ–Hecke Trace Agreement (`§2`):**
   - Closed-form fundamental solutions `kzHalfTurnFundReal` (at real hyperbolic `q₀ = exp(η₀)`)
     and `kzHalfTurnFundComplex` (at `q = exp(i π ħ_KZ)`) for any involutive residue matrix
     `S` (`S * S = 1`), the `IsLinearFundSol` ODE proof (`kzHalfTurnFundReal_isFundSol`), the
     Hecke quadratic (`kzLocalMonodromyReal_hecke_quad`), and exact generator trace agreement
     with the division-free Specht matrices of `ChenMultiplicativeIntegralBridge`.

Zero empirical constants (`CODATA`, `AME2020`, `PDG`) enter this file.

## References

- Ref: [yekutieli2015] https://doi.org/10.1142/9537 — non-abelian multiplicative integration.
- Ref: [kohno1987] https://doi.org/10.5802/aif.1114 — monodromy of the KZ connection and Hecke representations.
- Ref: [drinfeld1990] — quasi-Hopf algebras and the KZ associator `Φ_KZ`.
-/

open Matrix Set Filter Topology
open QOU.Torsion.ChenMultiplicativeIntegralBridge

namespace QOU.Transcendental.LiftingDescent.AnalyticChenKZODE

/-! ## §1. Picard Contraction & Discrete Grönwall `O(1/N)` Bound for `N`-Step Ordered Products -/

section PicardAndGronwall

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormOneClass A]

/-- `U` is a fundamental solution of the linear matrix/algebra ODE `U'(t) = X(t) U(t)` on `[0, 1]`
    with `U(0) = 1`. -/
def IsLinearFundSol (X U : ℝ → A) : Prop :=
  U 0 = 1 ∧ ∀ t ∈ Icc (0 : ℝ) 1, HasDerivWithinAt U (X t * U t) (Icc 0 1) t

omit [CompleteSpace A] [NormOneClass A] in
lemma IsLinearFundSol.continuousOn {X U : ℝ → A} (hU : IsLinearFundSol X U) :
    ContinuousOn U (Icc 0 1) :=
  fun t ht => (hU.2 t ht).continuousWithinAt

omit [CompleteSpace A] [NormOneClass A] in
lemma hasDerivWithinAt_Ici_of_Icc_zero_one {f : ℝ → A} {f' : A} {t : ℝ} (ht : t ∈ Ico (0 : ℝ) 1)
    (h : HasDerivWithinAt f f' (Icc 0 1) t) : HasDerivWithinAt f f' (Ici t) t := by
  have hmem : Icc (0 : ℝ) 1 ∈ nhdsWithin t (Ici t) :=
    Filter.mem_of_superset (Icc_mem_nhdsGE ht.2) (Icc_subset_Icc_left ht.1)
  exact (hasDerivWithinAt_inter' hmem).1 (h.mono inter_subset_right)

omit [CompleteSpace A] [NormOneClass A] in
/-- **Grönwall Uniqueness of the Fundamental Solution** on `[0, 1]`. -/
theorem IsLinearFundSol.eqOn {X U₁ U₂ : ℝ → A} (hXc : ContinuousOn X (Icc 0 1))
    (hU₁ : IsLinearFundSol X U₁) (hU₂ : IsLinearFundSol X U₂) :
    EqOn U₁ U₂ (Icc 0 1) := by
  obtain ⟨C, hC⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).exists_bound_of_continuousOn hXc
  have hlip : ∀ t ∈ Ico (0 : ℝ) 1,
      LipschitzOnWith C.toNNReal (fun y : A => X t * y) (univ : Set A) := by
    intro t ht
    refine (LipschitzWith.of_dist_le_mul fun x y => ?_).lipschitzOnWith
    rw [dist_eq_norm, dist_eq_norm, ← mul_sub]
    calc ‖X t * (x - y)‖ ≤ ‖X t‖ * ‖x - y‖ := norm_mul_le _ _
      _ ≤ C.toNNReal * ‖x - y‖ := mul_le_mul_of_nonneg_right
          ((hC t (Ico_subset_Icc_self ht)).trans (Real.le_coe_toNNReal C)) (norm_nonneg _)
  exact ODE_solution_unique_of_mem_Icc_right (v := fun t y => X t * y) (s := fun _ => univ) hlip
    hU₁.continuousOn
    (fun t ht => hasDerivWithinAt_Ici_of_Icc_zero_one ht (hU₁.2 t (Ico_subset_Icc_self ht)))
    (fun _ _ => trivial)
    hU₂.continuousOn
    (fun t ht => hasDerivWithinAt_Ici_of_Icc_zero_one ht (hU₂.2 t (Ico_subset_Icc_self ht)))
    (fun _ _ => trivial)
    (hU₁.1.trans hU₂.1.symm)

/-- **Picard integral operator** `(picardOp X Φ)(t) = 1 + ∫_0^t X(s) Φ(s) ds`. -/
noncomputable def picardOp (X Φ : ℝ → A) (t : ℝ) : A :=
  1 + ∫ s in (0 : ℝ)..t, X s * Φ s

omit [CompleteSpace A] [NormOneClass A] in
/-- **Picard Cauchy contraction bound on `[0, t]`:**
    `‖picardOp X Φ₁ t - picardOp X Φ₂ t‖ ≤ M * t * B` whenever `‖X s‖ ≤ M` and `‖Φ₁ s - Φ₂ s‖ ≤ B`. -/
theorem norm_picardOp_sub_le {X Φ₁ Φ₂ : ℝ → A} {t M B : ℝ}
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) (hM0 : 0 ≤ M)
    (hXc : ContinuousOn X (Icc 0 1))
    (hΦ₁ : ContinuousOn Φ₁ (Icc 0 1)) (hΦ₂ : ContinuousOn Φ₂ (Icc 0 1))
    (hX : ∀ s ∈ Icc (0 : ℝ) 1, ‖X s‖ ≤ M)
    (hΦ : ∀ s ∈ Icc (0 : ℝ) t, ‖Φ₁ s - Φ₂ s‖ ≤ B) :
    ‖picardOp X Φ₁ t - picardOp X Φ₂ t‖ ≤ M * t * B := by
  have hsub : Icc (0 : ℝ) t ⊆ Icc 0 1 := Icc_subset_Icc le_rfl ht1
  have hi1 : IntervalIntegrable (fun s => X s * Φ₁ s) MeasureTheory.volume 0 t :=
    ((hXc.mono hsub).mul (hΦ₁.mono hsub)).intervalIntegrable_of_Icc ht0
  have hi2 : IntervalIntegrable (fun s => X s * Φ₂ s) MeasureTheory.volume 0 t :=
    ((hXc.mono hsub).mul (hΦ₂.mono hsub)).intervalIntegrable_of_Icc ht0
  have heq : picardOp X Φ₁ t - picardOp X Φ₂ t = ∫ s in (0 : ℝ)..t, X s * (Φ₁ s - Φ₂ s) := by
    unfold picardOp
    rw [add_sub_add_left_eq_sub, ← intervalIntegral.integral_sub hi1 hi2]
    congr 1; funext s; rw [mul_sub]
  rw [heq]
  have hbd : ∀ s ∈ uIoc (0 : ℝ) t, ‖X s * (Φ₁ s - Φ₂ s)‖ ≤ M * B := by
    intro s hs
    rw [uIoc_of_le ht0] at hs
    have hst : s ∈ Icc (0 : ℝ) t := ⟨hs.1.le, hs.2⟩
    calc ‖X s * (Φ₁ s - Φ₂ s)‖ ≤ ‖X s‖ * ‖Φ₁ s - Φ₂ s‖ := norm_mul_le _ _
      _ ≤ M * B := mul_le_mul (hX s (hsub hst)) (hΦ s hst) (norm_nonneg _) hM0
  calc ‖∫ s in (0 : ℝ)..t, X s * (Φ₁ s - Φ₂ s)‖
      ≤ (M * B) * |t - 0| := intervalIntegral.norm_integral_le_of_norm_le_const hbd
    _ = M * t * B := by rw [sub_zero, abs_of_nonneg ht0]; ring

/-- Uniform partition point `t_k = k / N` on `[0, 1]`. -/
noncomputable def meshPt (N k : ℕ) : ℝ := (k : ℝ) / (N : ℝ)

/-- Partial `k`-step time-ordered Euler–Riemann product `∏_{j=1}^k (1 + ∫_{t_{j-1}}^{t_j} X(s) ds)`. -/
noncomputable def eulerOrderedStep (X : ℝ → A) (N : ℕ) : ℕ → A
  | 0 => 1
  | k + 1 => (1 + ∫ s in (meshPt N k)..(meshPt N (k + 1)), X s) * eulerOrderedStep X N k

/-- Full `N`-step time-ordered multiplicative integral `∏_{j=1}^N (1 + ∫_{(j-1)/N}^{j/N} X(s) ds)`. -/
noncomputable def eulerOrderedProd (X : ℝ → A) (N : ℕ) : A :=
  eulerOrderedStep X N N

omit [CompleteSpace A] in
/-- Grönwall norm growth bound `‖U(t)‖ ≤ exp(M t)` for a fundamental solution `U' = X U`, `U(0) = 1`. -/
theorem isFundSol_norm_le_exp {X U : ℝ → A} (hU : IsLinearFundSol X U) {M : ℝ}
    (hX : ∀ t ∈ Icc (0 : ℝ) 1, ‖X t‖ ≤ M) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    ‖U t‖ ≤ Real.exp (M * t) := by
  have hbound := norm_le_gronwallBound_of_norm_deriv_right_le
    (f := U) (f' := fun s => X s * U s) (δ := 1) (K := M) (ε := 0) (a := 0) (b := 1)
    hU.continuousOn
    (fun s hs => hasDerivWithinAt_Ici_of_Icc_zero_one hs (hU.2 s (Ico_subset_Icc_self hs)))
    (by rw [hU.1, norm_one])
    (fun s hs => by
      rw [add_zero]
      calc ‖X s * U s‖ ≤ ‖X s‖ * ‖U s‖ := norm_mul_le _ _
        _ ≤ M * ‖U s‖ := mul_le_mul_of_nonneg_right (hX s (Ico_subset_Icc_self hs)) (norm_nonneg _))
    t ht
  simp only [gronwallBound, sub_zero, one_mul] at hbound
  split_ifs at hbound with hM0
  · subst hM0; simpa using hbound
  · simpa using hbound

/-- Local single-step `O(1/N²)` truncation bound for `U' = X U` on `[k/N, (k+1)/N]`. -/
theorem norm_isFundSol_step_truncation_le {X U : ℝ → A} (hXc : ContinuousOn X (Icc 0 1))
    (hU : IsLinearFundSol X U) {M : ℝ} (hM0 : 0 ≤ M) (hX : ∀ t ∈ Icc (0 : ℝ) 1, ‖X t‖ ≤ M)
    {N k : ℕ} (hk : k < N) :
    ‖U (meshPt N (k + 1)) -
        (1 + ∫ s in (meshPt N k)..(meshPt N (k + 1)), X s) * U (meshPt N k)‖ ≤
      M ^ 2 * Real.exp M / (N : ℝ) ^ 2 := by
  have hNpos : (0 : ℝ) < N := Nat.cast_pos.mpr (Nat.zero_lt_of_lt hk)
  set a := meshPt N k
  set b := meshPt N (k + 1)
  have hab_eq : b - a = 1 / (N : ℝ) := by
    simp only [a, b, meshPt]; push_cast; ring
  have hab : a ≤ b := by
    have hba : (0 : ℝ) ≤ b - a := by rw [hab_eq]; positivity
    linarith
  have ha0 : 0 ≤ a := by simp only [a, meshPt]; positivity
  have hb1 : b ≤ 1 := by
    simp only [b, meshPt]
    rw [div_le_one hNpos]
    exact_mod_cast Nat.succ_le_of_lt hk
  have hsub : Icc a b ⊆ Icc (0 : ℝ) 1 := Icc_subset_Icc ha0 hb1
  have hXUc : ContinuousOn (fun s => X s * U s) (Icc a b) :=
    (hXc.mono hsub).mul (hU.continuousOn.mono hsub)
  have hftc : ∫ s in a..b, X s * U s = U b - U a := by
    refine intervalIntegral.integral_eq_sub_of_hasDeriv_right ?_ ?_
      (hXUc.intervalIntegrable_of_Icc (μ := MeasureTheory.volume) hab)
    · rw [uIcc_of_le hab]; exact hU.continuousOn.mono hsub
    · intro x hx
      rw [min_eq_left hab, max_eq_right hab] at hx
      have hx01 : x ∈ Ico (0 : ℝ) 1 := ⟨ha0.trans hx.1.le, hx.2.trans_le hb1⟩
      exact (hasDerivWithinAt_Ici_of_Icc_zero_one hx01 (hU.2 x (Ico_subset_Icc_self hx01))).mono
        Ioi_subset_Ici_self
  let R_Ua : A →L[ℝ] A := (ContinuousLinearMap.mul ℝ A).flip (U a)
  have hR : (∫ s in a..b, X s) * U a = ∫ s in a..b, X s * U a := by
    have := (R_Ua.intervalIntegral_comp_comm
      ((hXc.mono hsub).intervalIntegrable_of_Icc (μ := MeasureTheory.volume) hab)).symm
    simpa [R_Ua] using this
  have hdiff_eq :
      U b - (1 + ∫ s in a..b, X s) * U a = ∫ s in a..b, X s * (U s - U a) := by
    rw [add_mul, one_mul, hR]
    have hsub_eq : U b - (U a + ∫ s in a..b, X s * U a) =
        (∫ s in a..b, X s * U s) - ∫ s in a..b, X s * U a := by
      rw [hftc]; abel
    rw [hsub_eq, ← intervalIntegral.integral_sub
      (hXUc.intervalIntegrable_of_Icc (μ := MeasureTheory.volume) hab)
      (((hXc.mono hsub).mul continuousOn_const).intervalIntegrable_of_Icc
        (μ := MeasureTheory.volume) hab)]
    congr 1; funext s; rw [mul_sub]
  rw [hdiff_eq]
  have hUbound : ∀ s ∈ Icc (0 : ℝ) 1, ‖X s * U s‖ ≤ M * Real.exp M := by
    intro s hs
    calc ‖X s * U s‖ ≤ ‖X s‖ * ‖U s‖ := norm_mul_le _ _
      _ ≤ M * Real.exp (M * s) := mul_le_mul (hX s hs) (isFundSol_norm_le_exp hU hX hs)
          (norm_nonneg _) hM0
      _ ≤ M * Real.exp M := by
          gcongr
          calc M * s ≤ M * 1 := mul_le_mul_of_nonneg_left hs.2 hM0
            _ = M := mul_one M
  have hmvt : ∀ s ∈ Icc a b, ‖U s - U a‖ ≤ M * Real.exp M / (N : ℝ) := by
    intro s hs
    have h1 := Convex.norm_image_sub_le_of_norm_hasDerivWithin_le
      (𝕜 := ℝ) (s := Icc (0 : ℝ) 1) (f := U) (f' := fun r => X r * U r)
      hU.2 hUbound (convex_Icc 0 1) (hsub ⟨le_rfl, hab⟩) (hsub hs)
    rw [Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr hs.1)] at h1
    have hsb : s - a ≤ 1 / (N : ℝ) := by linarith [hs.2, hab_eq]
    calc ‖U s - U a‖ ≤ M * Real.exp M * (s - a) := h1
      _ ≤ M * Real.exp M * (1 / (N : ℝ)) := mul_le_mul_of_nonneg_left hsb (by positivity)
      _ = M * Real.exp M / (N : ℝ) := by ring
  have hint_bound : ∀ s ∈ uIoc a b, ‖X s * (U s - U a)‖ ≤ M ^ 2 * Real.exp M / (N : ℝ) := by
    intro s hs
    rw [uIoc_of_le hab] at hs
    have hsab : s ∈ Icc a b := ⟨hs.1.le, hs.2⟩
    calc ‖X s * (U s - U a)‖ ≤ ‖X s‖ * ‖U s - U a‖ := norm_mul_le _ _
      _ ≤ M * (M * Real.exp M / (N : ℝ)) :=
          mul_le_mul (hX s (hsub hsab)) (hmvt s hsab) (norm_nonneg _) hM0
      _ = M ^ 2 * Real.exp M / (N : ℝ) := by ring
  calc ‖∫ s in a..b, X s * (U s - U a)‖
      ≤ (M ^ 2 * Real.exp M / (N : ℝ)) * |b - a| :=
        intervalIntegral.norm_integral_le_of_norm_le_const hint_bound
    _ = (M ^ 2 * Real.exp M / (N : ℝ)) * (1 / (N : ℝ)) := by
        rw [hab_eq, abs_of_pos (by positivity)]
    _ = M ^ 2 * Real.exp M / (N : ℝ) ^ 2 := by ring

/-- **Explicit Discrete Grönwall `O(1/N)` Error Bound for `N`-Step Ordered Products:**
    for any continuous `X : ℝ → A` on `[0, 1]` with `‖X(t)‖ ≤ M` (`M ≥ 0`) and fundamental
    solution `U` of `U'(t) = X(t) U(t)`, `U(0) = 1`, every `N ≥ 1` satisfies
    `‖U 1 - eulerOrderedProd X N‖ ≤ M² exp(2M) / N`. -/
theorem eulerOrderedProd_error_bound {X U : ℝ → A} (hXc : ContinuousOn X (Icc 0 1))
    (hU : IsLinearFundSol X U) {M : ℝ} (hM0 : 0 ≤ M) (hX : ∀ t ∈ Icc (0 : ℝ) 1, ‖X t‖ ≤ M)
    {N : ℕ} (hN : 1 ≤ N) :
    ‖U 1 - eulerOrderedProd X N‖ ≤ M ^ 2 * Real.exp (2 * M) / (N : ℝ) := by
  have hNpos : (0 : ℝ) < N := Nat.cast_pos.mpr (Nat.lt_of_lt_of_le Nat.zero_lt_one hN)
  set α := Real.exp (M / (N : ℝ))
  set τ := M ^ 2 * Real.exp M / (N : ℝ) ^ 2
  have hα1 : 1 ≤ α := Real.one_le_exp (by positivity)
  have hτ0 : 0 ≤ τ := by positivity
  have hstep_norm : ∀ k < N, ‖(1 : A) + ∫ s in (meshPt N k)..(meshPt N (k + 1)), X s‖ ≤ α := by
    intro k hk
    set a := meshPt N k
    set b := meshPt N (k + 1)
    have hab_eq : b - a = 1 / (N : ℝ) := by simp only [a, b, meshPt]; push_cast; ring
    have hab : a ≤ b := by
      have hba : (0 : ℝ) ≤ b - a := by rw [hab_eq]; positivity
      linarith
    have ha0 : 0 ≤ a := by simp only [a, meshPt]; positivity
    have hb1 : b ≤ 1 := by
      simp only [b, meshPt]; rw [div_le_one hNpos]; exact_mod_cast Nat.succ_le_of_lt hk
    have hsub : Icc a b ⊆ Icc (0 : ℝ) 1 := Icc_subset_Icc ha0 hb1
    have hbd : ∀ s ∈ uIoc a b, ‖X s‖ ≤ M := fun s hs => by
      rw [uIoc_of_le hab] at hs; exact hX s (hsub ⟨hs.1.le, hs.2⟩)
    calc ‖(1 : A) + ∫ s in a..b, X s‖
        ≤ ‖(1 : A)‖ + ‖∫ s in a..b, X s‖ := norm_add_le _ _
      _ ≤ 1 + M * |b - a| := by
          rw [norm_one]
          exact add_le_add_left (intervalIntegral.norm_integral_le_of_norm_le_const hbd) 1
      _ = 1 + M / (N : ℝ) := by rw [hab_eq, abs_of_pos (by positivity)]; ring
      _ ≤ α := by linarith [Real.add_one_le_exp (M / (N : ℝ))]
  have hrec : ∀ k ≤ N, ‖U (meshPt N k) - eulerOrderedStep X N k‖ ≤ (k : ℝ) * α ^ k * τ := by
    intro k
    induction k with
    | zero =>
      intro _
      simp [meshPt, eulerOrderedStep, hU.1]
    | succ k ih =>
      intro hkN
      have hk : k < N := Nat.lt_of_succ_le hkN
      set S := (1 : A) + ∫ s in (meshPt N k)..(meshPt N (k + 1)), X s
      have hsplit : U (meshPt N (k + 1)) - eulerOrderedStep X N (k + 1) =
          (U (meshPt N (k + 1)) - S * U (meshPt N k)) +
            S * (U (meshPt N k) - eulerOrderedStep X N k) := by
        simp only [eulerOrderedStep, S, mul_sub]
        abel
      have hα_pow : 1 ≤ α ^ (k + 1) := one_le_pow₀ hα1
      calc ‖U (meshPt N (k + 1)) - eulerOrderedStep X N (k + 1)‖
          ≤ ‖U (meshPt N (k + 1)) - S * U (meshPt N k)‖ +
              ‖S * (U (meshPt N k) - eulerOrderedStep X N k)‖ := by
            rw [hsplit]; exact norm_add_le _ _
        _ ≤ τ + ‖S‖ * ‖U (meshPt N k) - eulerOrderedStep X N k‖ :=
            add_le_add (norm_isFundSol_step_truncation_le hXc hU hM0 hX hk) (norm_mul_le _ _)
        _ ≤ τ + α * ((k : ℝ) * α ^ k * τ) :=
            add_le_add_left (mul_le_mul (hstep_norm k hk) (ih hk.le) (norm_nonneg _)
              (by positivity)) τ
        _ = 1 * τ + (k : ℝ) * α ^ (k + 1) * τ := by rw [pow_succ']; ring
        _ ≤ α ^ (k + 1) * τ + (k : ℝ) * α ^ (k + 1) * τ :=
            add_le_add_right (mul_le_mul_of_nonneg_right hα_pow hτ0) _
        _ = ((k + 1 : ℕ) : ℝ) * α ^ (k + 1) * τ := by push_cast; ring
  have hN_step := hrec N le_rfl
  have hmN : meshPt N N = 1 := div_self hNpos.ne'
  have hαN : α ^ N = Real.exp M := by
    simp only [α, ← Real.exp_nat_mul]
    congr 1; field_simp
  rw [hmN] at hN_step
  calc ‖U 1 - eulerOrderedProd X N‖
      ≤ (N : ℝ) * α ^ N * τ := hN_step
    _ = (N : ℝ) * Real.exp M * (M ^ 2 * Real.exp M / (N : ℝ) ^ 2) := by rw [hαN]
    _ = M ^ 2 * (Real.exp M * Real.exp M) / (N : ℝ) := by field_simp
    _ = M ^ 2 * Real.exp (2 * M) / (N : ℝ) := by rw [← Real.exp_add, two_mul]

/-- **Convergence of `N`-Step Ordered Products to the Continuous Multiplicative Integral:**
    `eulerOrderedProd X N → U 1` as `N → ∞` for any continuous connection `X : ℝ → A` on `[0, 1]`. -/
theorem tendsto_eulerOrderedProd_isFundSol {X U : ℝ → A} (hXc : ContinuousOn X (Icc 0 1))
    (hU : IsLinearFundSol X U) :
    Tendsto (eulerOrderedProd X) atTop (nhds (U 1)) := by
  obtain ⟨M₀, hM₀⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).exists_bound_of_continuousOn hXc
  set M := max M₀ 0
  have hM0 : 0 ≤ M := le_max_right M₀ 0
  have hX : ∀ t ∈ Icc (0 : ℝ) 1, ‖X t‖ ≤ M := fun t ht => (hM₀ t ht).trans (le_max_left M₀ 0)
  rw [Metric.tendsto_atTop]
  intro ε hε
  set C := M ^ 2 * Real.exp (2 * M)
  obtain ⟨N₀, hN₀⟩ := exists_nat_gt (C / ε)
  refine ⟨max N₀ 1, fun N hN => ?_⟩
  have hN1 : 1 ≤ N := (le_max_right N₀ 1).trans hN
  have hNN₀ : (N₀ : ℝ) ≤ (N : ℝ) := Nat.cast_le.mpr ((le_max_left N₀ 1).trans hN)
  have hNpos : (0 : ℝ) < (N : ℝ) := Nat.cast_pos.mpr (Nat.lt_of_lt_of_le Nat.zero_lt_one hN1)
  rw [dist_comm, dist_eq_norm]
  calc ‖U 1 - eulerOrderedProd X N‖
      ≤ C / (N : ℝ) := eulerOrderedProd_error_bound hXc hU hM0 hX hN1
    _ < ε := by
        rw [div_lt_iff₀ hNpos]
        have hlt : C < (N₀ : ℝ) * ε := (div_lt_iff₀ hε).mp hN₀
        nlinarith

end PicardAndGronwall

/-! ## §2. Continuous KZ Half-Turn ODE Fundamental Solution & Exact KZ–Hecke Trace Agreement -/

section ContinuousKZMonodromy

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- Exact continuous fundamental solution `Φ_S(η, t) = cosh(η t) I + sinh(η t) S` on `[0, 1]`
    for any involutive residue matrix `S` (`S * S = 1`) at real hyperbolic parameter `η₀`. -/
noncomputable def kzHalfTurnFundReal {n : Type*} [Fintype n] [DecidableEq n]
    (S : Matrix n n ℝ) (η₀ t : ℝ) : Matrix n n ℝ :=
  ((Real.exp (η₀ * t) + Real.exp (-(η₀ * t))) / 2) • (1 : Matrix n n ℝ) +
    ((Real.exp (η₀ * t) - Real.exp (-(η₀ * t))) / 2) • S

/-- **Continuous ODE Proof (`IsLinearFundSol`) at Real Hyperbolic `q₀ = exp(η₀)`:**
    `kzHalfTurnFundReal S η₀` solves `Φ'(t) = (η₀ • S) * Φ(t)`, `Φ(0) = I`, on `[0, 1]`. -/
theorem kzHalfTurnFundReal_isFundSol {n : Type*} [Fintype n] [DecidableEq n]
    (S : Matrix n n ℝ) (hS : S * S = 1) (η₀ : ℝ) :
    IsLinearFundSol (fun _ => η₀ • S) (kzHalfTurnFundReal S η₀) := by
  refine ⟨by simp [kzHalfTurnFundReal], fun t _ => ?_⟩
  have hd1 : HasDerivAt (fun s : ℝ => Real.exp (η₀ * s)) (η₀ * Real.exp (η₀ * t)) t := by
    simpa [mul_comm] using ((hasDerivAt_id t).const_mul η₀).exp
  have hd2 : HasDerivAt (fun s : ℝ => Real.exp (-(η₀ * s))) (-(η₀ * Real.exp (-(η₀ * t)))) t := by
    simpa [mul_comm] using ((hasDerivAt_id t).const_mul η₀).neg.exp
  have hc : HasDerivAt (fun s : ℝ => (Real.exp (η₀ * s) + Real.exp (-(η₀ * s))) / 2)
      (η₀ * ((Real.exp (η₀ * t) - Real.exp (-(η₀ * t))) / 2)) t := by
    convert (hd1.add hd2).div_const 2 using 1; ring
  have hs : HasDerivAt (fun s : ℝ => (Real.exp (η₀ * s) - Real.exp (-(η₀ * s))) / 2)
      (η₀ * ((Real.exp (η₀ * t) + Real.exp (-(η₀ * t))) / 2)) t := by
    convert (hd1.sub hd2).div_const 2 using 1; ring
  have htot := ((hc.smul_const (1 : Matrix n n ℝ)).add (hs.smul_const S)).hasDerivWithinAt
    (s := Icc (0 : ℝ) 1)
  refine htot.congr_deriv ?_
  unfold kzHalfTurnFundReal
  rw [Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul, Matrix.mul_one,
      Matrix.smul_mul, Matrix.mul_smul, hS, smul_smul, smul_smul, add_comm]

/-- Local KZ half-turn monodromy `M_KZ(η₀) = S · Φ_S(η₀, 1)` at real hyperbolic `q₀ = exp(η₀)`. -/
noncomputable def kzLocalMonodromyReal {n : Type*} [Fintype n] [DecidableEq n]
    (S : Matrix n n ℝ) (η₀ : ℝ) : Matrix n n ℝ :=
  S * kzHalfTurnFundReal S η₀ 1

/-- **Exact Hecke Quadratic for the Real Hyperbolic KZ Monodromy (`q₀ = exp(η₀)`):**
    `(M_KZ(η₀) - q₀ I)(M_KZ(η₀) + q₀⁻¹ I) = 0`. -/
theorem kzLocalMonodromyReal_hecke_quad {n : Type*} [Fintype n] [DecidableEq n]
    (S : Matrix n n ℝ) (hS : S * S = 1) (η₀ : ℝ) :
    let q₀ := Real.exp η₀
    (kzLocalMonodromyReal S η₀ - q₀ • 1) * (kzLocalMonodromyReal S η₀ + q₀⁻¹ • 1) = 0 := by
  intro q₀
  have hM : kzLocalMonodromyReal S η₀ =
      ((Real.exp η₀ - Real.exp (-η₀)) / 2) • (1 : Matrix n n ℝ) +
        ((Real.exp η₀ + Real.exp (-η₀)) / 2) • S := by
    unfold kzLocalMonodromyReal kzHalfTurnFundReal
    rw [mul_one, Matrix.mul_add, Matrix.mul_smul, Matrix.mul_smul, Matrix.mul_one, hS, add_comm]
  have hqi : q₀⁻¹ = Real.exp (-η₀) := (Real.exp_neg η₀).symm
  rw [hM, hqi]
  have hL : ((Real.exp η₀ - Real.exp (-η₀)) / 2) • (1 : Matrix n n ℝ) +
      ((Real.exp η₀ + Real.exp (-η₀)) / 2) • S - Real.exp η₀ • 1 =
      (-(Real.exp η₀ + Real.exp (-η₀)) / 2) • (1 - S) := by
    ext i j; simp only [Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul]; ring
  have hR : ((Real.exp η₀ - Real.exp (-η₀)) / 2) • (1 : Matrix n n ℝ) +
      ((Real.exp η₀ + Real.exp (-η₀)) / 2) • S + Real.exp (-η₀) • 1 =
      ((Real.exp η₀ + Real.exp (-η₀)) / 2) • (1 + S) := by
    ext i j; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]; ring
  have hdiff : (1 - S) * (1 + S) = 0 := by
    rw [Matrix.sub_mul, Matrix.one_mul, Matrix.mul_add, Matrix.mul_one, hS]
    abel
  rw [hL, hR, Matrix.smul_mul, Matrix.mul_smul, hdiff, smul_zero, smul_zero]

/-- **Exact Real-Hyperbolic KZ–Hecke Monodromy Trace Agreement on `B_3` (`[2,1]`) and `B_4` (`[2,2]`):**
    at `q₀ = exp(η₀)`, the continuous KZ half-turn monodromy trace around every elementary braid
    generator agrees identically with the Hecke representation trace `q₀ - q₀⁻¹`. -/
theorem kzMonodromy_trace_eq_hecke_real (η₀ : ℝ) :
    let q₀ := Real.exp η₀
    Matrix.trace (kzLocalMonodromyReal (kzOmega01 : Matrix (Fin 2) (Fin 2) ℝ) η₀) =
      Matrix.trace (heckeB3_21_T0 q₀ q₀⁻¹) ∧
    Matrix.trace (kzLocalMonodromyReal (kzOmega12 : Matrix (Fin 2) (Fin 2) ℝ) η₀) =
      Matrix.trace (heckeB3_21_T1 q₀ q₀⁻¹) ∧
    Matrix.trace (kzLocalMonodromyReal (kzOmega01 : Matrix (Fin 2) (Fin 2) ℝ) η₀) =
      Matrix.trace (heckeB4_22_T2 q₀ q₀⁻¹) := by
  intro q₀
  have hprops := kzOmega_involutive_traceless_and_4T (R := ℝ)
  have htr : ∀ (S : Matrix (Fin 2) (Fin 2) ℝ), S * S = 1 → Matrix.trace S = 0 →
      Matrix.trace (kzLocalMonodromyReal S η₀) = q₀ - q₀⁻¹ := by
    intro S hS hSt
    unfold kzLocalMonodromyReal kzHalfTurnFundReal
    rw [mul_one, Matrix.mul_add, Matrix.mul_smul, Matrix.mul_smul, Matrix.mul_one, hS,
      Matrix.trace_add, Matrix.trace_smul, Matrix.trace_smul, hSt, Matrix.trace_one,
      Fintype.card_fin, Nat.cast_ofNat, smul_eq_mul, smul_eq_mul, mul_zero, zero_add,
      Real.exp_neg]
    dsimp [q₀]; ring
  rw [htr _ hprops.1 hprops.2.2.2.1, htr _ hprops.2.1 hprops.2.2.2.2.1,
    (heckeB3_21_trace_gen q₀ q₀⁻¹).1, (heckeB3_21_trace_gen q₀ q₀⁻¹).2,
    (heckeB4_22_trace_gen q₀ q₀⁻¹).2.2]
  exact ⟨rfl, rfl, rfl⟩

/-- Complex KZ half-turn fundamental solution `Φ_S(ħ_KZ, t) = cosh(iπħ_KZ t) I + sinh(iπħ_KZ t) S`
    for `q = exp(i π ħ_KZ)`. -/
noncomputable def kzHalfTurnFundComplex {n : Type*} [Fintype n] [DecidableEq n]
    (S : Matrix n n ℂ) (ħKZ : ℂ) (t : ℝ) : Matrix n n ℂ :=
  let θ := Complex.I * Real.pi * ħKZ
  ((Complex.exp (θ * t) + Complex.exp (-(θ * t))) / 2) • (1 : Matrix n n ℂ) +
    ((Complex.exp (θ * t) - Complex.exp (-(θ * t))) / 2) • S

/-- Complex KZ half-turn monodromy `M_KZ(ħ_KZ) = S · Φ_S(ħ_KZ, 1)`. -/
noncomputable def kzLocalMonodromyComplex {n : Type*} [Fintype n] [DecidableEq n]
    (S : Matrix n n ℂ) (ħKZ : ℂ) : Matrix n n ℂ :=
  S * kzHalfTurnFundComplex S ħKZ 1

/-- **Exact Complex KZ–Hecke Monodromy Trace Agreement at `q = exp(i π ħ_KZ)`**
    across all elementary generators of `B_3` (`[2,1]`) and `B_4` (`[2,2]`). -/
theorem kzMonodromy_trace_eq_hecke_complex (ħKZ : ℂ) :
    let q := Complex.exp (Complex.I * Real.pi * ħKZ)
    Matrix.trace (kzLocalMonodromyComplex (kzOmega01 : Matrix (Fin 2) (Fin 2) ℂ) ħKZ) =
      Matrix.trace (heckeB3_21_T0 q q⁻¹) ∧
    Matrix.trace (kzLocalMonodromyComplex (kzOmega12 : Matrix (Fin 2) (Fin 2) ℂ) ħKZ) =
      Matrix.trace (heckeB3_21_T1 q q⁻¹) ∧
    Matrix.trace (kzLocalMonodromyComplex (kzOmega01 : Matrix (Fin 2) (Fin 2) ℂ) ħKZ) =
      Matrix.trace (heckeB4_22_T2 q q⁻¹) := by
  intro q
  have hprops := kzOmega_involutive_traceless_and_4T (R := ℂ)
  have htr : ∀ (S : Matrix (Fin 2) (Fin 2) ℂ), S * S = 1 → Matrix.trace S = 0 →
      Matrix.trace (kzLocalMonodromyComplex S ħKZ) = q - q⁻¹ := by
    intro S hS hSt
    unfold kzLocalMonodromyComplex kzHalfTurnFundComplex
    simp only [Complex.ofReal_one, mul_one]
    rw [Matrix.mul_add, Matrix.mul_smul, Matrix.mul_smul, Matrix.mul_one, hS,
      Matrix.trace_add, Matrix.trace_smul, Matrix.trace_smul, hSt, Matrix.trace_one,
      Fintype.card_fin, Nat.cast_ofNat, smul_eq_mul, smul_eq_mul, mul_zero, zero_add,
      Complex.exp_neg]
    dsimp [q]; ring
  rw [htr _ hprops.1 hprops.2.2.2.1, htr _ hprops.2.1 hprops.2.2.2.2.1,
    (heckeB3_21_trace_gen q q⁻¹).1, (heckeB3_21_trace_gen q q⁻¹).2,
    (heckeB4_22_trace_gen q q⁻¹).2.2]
  exact ⟨rfl, rfl, rfl⟩

end ContinuousKZMonodromy

end QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
