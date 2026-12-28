import QOU.Transcendental.MathlibExt.DiagonalOperator.SelfAdjoint

/-!
# The spectrum of a diagonal operator on `ℓ²`

`IsResolventAt A c R` says that the bounded operator `R` is a two-sided inverse of `c - A`, for an operator `A`
with a domain. The spectrum of `A` is the set of the `c` with no such `R`.

`spectrum_diagOp`: the spectrum of the diagonal operator with real entries `d` is the closure of the set of its
entries.
-/

set_option autoImplicit false

namespace MathlibExt.DiagonalOperator

variable {ι : Type*}

/-- `R` is a bounded two-sided inverse of `c - A`. -/
def IsResolventAt (A : L2 ι →ₗ.[ℂ] L2 ι) (c : ℂ) (R : L2 ι →L[ℂ] L2 ι) : Prop :=
  (∀ v, ∃ h : R v ∈ A.domain, c • R v - A ⟨R v, h⟩ = v) ∧ ∀ v : A.domain, R (c • v.1 - A v) = v.1

/-- The spectrum of an operator with a domain: the `c` at which `c - A` has no bounded two-sided inverse. -/
def spec (A : L2 ι →ₗ.[ℂ] L2 ι) : Set ℂ := {c | ¬ ∃ R, IsResolventAt A c R}

theorem two_pos' : (0 : ℝ) < (2 : ENNReal).toReal := by norm_num

/-- An entrywise bound is a bound in `ℓ²`. -/
theorem norm_le_of_entries {C : ℝ} (hC : 0 ≤ C) {w v : L2 ι} (h : ∀ i, ‖w i‖ ≤ C * ‖v i‖) : ‖w‖ ≤ C * ‖v‖ := by
  have e : ‖((C : ℂ) • v : L2 ι)‖ = C * ‖v‖ := by rw [norm_smul, Complex.norm_real, Real.norm_of_nonneg hC]
  rw [← e]
  refine lp.norm_le_of_forall_sum_le two_pos' (norm_nonneg _) fun s => ?_
  refine le_trans (Finset.sum_le_sum fun i _ => ?_) (lp.sum_rpow_le_norm_rpow two_pos' _ s)
  refine Real.rpow_le_rpow (norm_nonneg _) ?_ two_pos'.le
  rw [lp.coeFn_smul, Pi.smul_apply, norm_smul, Complex.norm_real, Real.norm_of_nonneg hC]
  exact h i

theorem memℓp_of_entries {C : ℝ} (hC : 0 ≤ C) {f : ι → ℂ} {v : L2 ι} (h : ∀ i, ‖f i‖ ≤ C * ‖v i‖) : Memℓp f 2 := by
  refine memℓp_gen (Summable.of_nonneg_of_le (fun i => Real.rpow_nonneg (norm_nonneg _) _) (fun i => ?_)
    ((lp.memℓp ((C : ℂ) • v : L2 ι)).summable two_pos'))
  refine Real.rpow_le_rpow (norm_nonneg _) ?_ two_pos'.le
  rw [lp.coeFn_smul, Pi.smul_apply, norm_smul, Complex.norm_real, Real.norm_of_nonneg hC]
  exact h i

/-- The bounded diagonal operator with entries `m`. -/
noncomputable def bddDiag (m : ι → ℂ) (C : ℝ) (hC : 0 ≤ C) (h : ∀ i, ‖m i‖ ≤ C) : L2 ι →L[ℂ] L2 ι :=
  LinearMap.mkContinuous
    { toFun := fun v => ⟨fun i => m i * v i, memℓp_of_entries hC (v := v) fun i => by
        rw [norm_mul]; exact mul_le_mul_of_nonneg_right (h i) (norm_nonneg _)⟩
      map_add' := fun v w => by ext i; exact mul_add _ _ _
      map_smul' := fun c v => by ext i; exact mul_left_comm _ _ _ } C
    fun v => norm_le_of_entries hC fun i => by
      show ‖m i * v i‖ ≤ _
      rw [norm_mul]; exact mul_le_mul_of_nonneg_right (h i) (norm_nonneg _)

theorem bddDiag_apply (m : ι → ℂ) (C : ℝ) (hC : 0 ≤ C) (h : ∀ i, ‖m i‖ ≤ C) (v : L2 ι) (i : ι) :
    bddDiag m C hC h v i = m i * v i := rfl

/-- The entries of a resolvent. -/
theorem IsResolventAt.entry {d : ι → ℝ} {c : ℂ} {R : L2 ι →L[ℂ] L2 ι} (hR : IsResolventAt (diagOp d) c R)
    (v : L2 ι) (i : ι) : (c - d i) * R v i = v i := by
  obtain ⟨h, e⟩ := hR.1 v
  have := congrArg (fun w : L2 ι => w i) e
  refine Eq.trans ?_ this
  show _ = c * R v i - (d i : ℂ) * R v i
  ring

theorem IsResolventAt.sub_ne_zero [DecidableEq ι] {d : ι → ℝ} {c : ℂ} {R : L2 ι →L[ℂ] L2 ι}
    (hR : IsResolventAt (diagOp d) c R) (i : ι) : c - d i ≠ 0 := fun h0 => by
  have := hR.entry (lp.single 2 i 1) i
  rw [h0, zero_mul, lp.single_apply_self] at this
  exact zero_ne_one this

/-- **The spectrum of a real diagonal operator is the closure of the set of its entries.** -/
theorem spectrum_diagOp [DecidableEq ι] (d : ι → ℝ) : spec (diagOp d) = closure (Set.range fun i => (d i : ℂ)) := by
  ext c
  refine ⟨fun hc => ?_, fun hc => ?_⟩
  · by_contra hn
    apply hc
    rw [Metric.mem_closure_iff] at hn
    push_neg at hn
    obtain ⟨δ, hδ, h⟩ := hn
    have hb : ∀ i, δ ≤ ‖c - d i‖ := fun i => by
      have := h _ ⟨i, rfl⟩
      rwa [dist_eq_norm] at this
    have hne : ∀ i, c - d i ≠ 0 := fun i h0 => by
      have := hb i
      rw [h0, norm_zero] at this
      exact absurd this (not_le.mpr hδ)
    have hm : ∀ i, ‖(c - d i)⁻¹‖ ≤ δ⁻¹ := fun i => by rw [norm_inv]; exact inv_anti₀ hδ (hb i)
    refine ⟨bddDiag (fun i => (c - d i)⁻¹) δ⁻¹ (inv_nonneg.mpr hδ.le) hm, fun v => ⟨?_, ?_⟩, fun v => ?_⟩
    · refine memℓp_of_entries (C := ‖c‖ * δ⁻¹ + 1) (v := v) (by positivity) fun i => ?_
      rw [bddDiag_apply]
      have e : (d i : ℂ) * ((c - d i)⁻¹ * v i) = (c * (c - d i)⁻¹ - 1) * v i := by
        have := mul_inv_cancel₀ (hne i)
        linear_combination (-(v i)) * this
      rw [e, norm_mul]
      refine mul_le_mul_of_nonneg_right ((norm_sub_le _ _).trans ?_) (norm_nonneg _)
      rw [norm_mul, norm_one]
      exact add_le_add_right (mul_le_mul_of_nonneg_left (hm i) (norm_nonneg _)) 1
    · ext i
      show c * ((c - d i)⁻¹ * v i) - (d i : ℂ) * ((c - d i)⁻¹ * v i) = v i
      linear_combination (v i) * mul_inv_cancel₀ (hne i)
    · ext i
      show (c - d i)⁻¹ * (c * v.1 i - (d i : ℂ) * v.1 i) = v.1 i
      linear_combination (v.1 i) * mul_inv_cancel₀ (hne i)
  · rintro ⟨R, hR⟩
    rw [Metric.mem_closure_iff] at hc
    have hp : 0 < ‖R‖ + 1 := by positivity
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hc _ (inv_pos.mpr hp)
    rw [dist_eq_norm] at hi
    have h1 : ‖R (lp.single 2 i 1)‖ ≤ ‖R‖ := by
      have := R.le_opNorm (lp.single 2 i 1)
      rwa [lp.norm_single (by norm_num), norm_one, mul_one] at this
    have h2 := (lp.norm_apply_le_norm (by norm_num) (R (lp.single 2 i 1)) i).trans h1
    have h3 := congrArg norm (hR.entry (lp.single 2 i 1) i)
    rw [lp.single_apply_self, norm_one, norm_mul] at h3
    have h4 : ‖c - d i‖ * ‖R (lp.single 2 i 1) i‖ ≤ (‖R‖ + 1)⁻¹ * ‖R‖ :=
      mul_le_mul hi.le h2 (norm_nonneg _) (inv_nonneg.mpr hp.le)
    rw [h3] at h4
    have h5 : (‖R‖ + 1)⁻¹ * ‖R‖ < (‖R‖ + 1)⁻¹ * (‖R‖ + 1) :=
      mul_lt_mul_of_pos_left (lt_add_one _) (inv_pos.mpr hp)
    rw [inv_mul_cancel₀ hp.ne'] at h5
    exact absurd h4 (not_le.mpr h5)

end MathlibExt.DiagonalOperator
