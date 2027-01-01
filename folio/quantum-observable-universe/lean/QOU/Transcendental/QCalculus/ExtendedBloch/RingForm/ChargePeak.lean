import QOU.Transcendental.QCalculus.ExtendedBloch.RingForm.ChargeValue

/-!
# The critical points of the potential are the equations of the charge form

The potential `V` of `ChargeValue` has the partial derivatives

  `∂V/∂u_k = ∑_j B_kj u_j − ∑_a s_a l_ak (log (1 − z_a) + c_a)`,

so its derivative is zero exactly when the equations of the charge form hold with the second logarithms
`f_a = log (1 − z_a) + c_a`. With `value_eq_potential`, the Rogers value of a point is the critical value:
`critical_value_eq_rogers` says this for a critical point of `V`, with no point of the charge form given.

Archimedean step: T3 potential_critical_iff
Archimedean step: T3 critical_value_eq_rogers

-- Ref: [nahm2007] Nahm, Conformal field theory and torsion elements of the Bloch group, in Frontiers in Number Theory, Physics and Geometry II (2007) 67-132.
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex QOU.Core.ChargeForm QOU.MathlibExt

/-- **The critical points of the potential are the equations.** -/
theorem potential_critical_iff {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] (Q : ChargeForm ι κ)
    (c : ι → ℂ) (u : κ → ℂ) (hc : ∀ a, exp (Q.tileLog u a) ∈ notCut) :
    HasFDerivAt (potential Q c) (0 : (κ → ℂ) →L[ℂ] ℂ) u ↔
      ∀ k, ∑ a, (Q.s a * Q.l a k) • (log (1 - exp (Q.tileLog u a)) + c a) = ∑ j, Q.B k j • u j := by
  let P : κ → (κ → ℂ) →L[ℂ] ℂ := fun k => ContinuousLinearMap.proj k
  let T : ι → (κ → ℂ) →L[ℂ] ℂ := fun a => ∑ k, (Q.l a k : ℂ) • P k
  have hT : ∀ a v, T a v = Q.tileLog v a := fun a v => by
    simp [T, P, ChargeForm.tileLog]
  have hL : ∀ a, HasFDerivAt (fun v => Q.tileLog v a) (T a) u := fun a =>
    (T a).hasFDerivAt.congr_of_eventuallyEq (Filter.Eventually.of_forall fun v => (hT a v).symm)
  have hLi : ∀ a, HasDerivAt (fun w => cLiTwoExt (exp w)) (-log (1 - exp (Q.tileLog u a)))
      (Q.tileLog u a) := fun a => by
    have h := (hasDerivAt_cLiTwoExt' (hc a) (exp_ne_zero _)).comp (Q.tileLog u a) (Complex.hasDerivAt_exp _)
    rwa [neg_mul, div_mul_cancel₀ _ (exp_ne_zero _)] at h
  have hP : ∀ k, HasFDerivAt (fun v : κ → ℂ => v k) (P k) u := fun k => (P k).hasFDerivAt
  have hV := (HasFDerivAt.fun_sum (u := Finset.univ) fun a _ =>
      ((((hLi a).comp_hasFDerivAt u (hL a)).sub ((hL a).const_mul (c a))).sub_const
        ((Real.pi : ℂ) ^ 2 / 6)).const_mul (Q.s a : ℂ)).add
    ((HasFDerivAt.fun_sum (u := Finset.univ) fun k _ => HasFDerivAt.fun_sum (u := Finset.univ) fun j _ =>
      ((hP k).mul (hP j)).const_mul (Q.B k j : ℂ)).mul_const ((2 : ℂ)⁻¹))
  have hV' : HasFDerivAt (potential Q c) (∑ k, (∑ j, (Q.B k j : ℂ) * u j -
      ∑ a, ((Q.s a * Q.l a k : ℤ) : ℂ) * (log (1 - exp (Q.tileLog u a)) + c a)) • P k) u := by
    refine (hV.congr_fderiv ?_).congr_of_eventuallyEq (Filter.Eventually.of_forall fun v => ?_)
    · ext v
      have hs : ∑ k, ∑ j, (Q.B k j : ℂ) * (u k * v j) = ∑ k, ∑ j, (Q.B k j : ℂ) * (u j * v k) := by
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun j _ => by rw [Q.symm]
      have hl : ∑ k, (∑ a, ((Q.s a * Q.l a k : ℤ) : ℂ) * (log (1 - exp (Q.tileLog u a)) + c a)) * v k =
          ∑ a, (Q.s a : ℂ) * ((log (1 - exp (Q.tileLog u a)) + c a) * Q.tileLog v a) := by
        simp only [Finset.sum_mul, ChargeForm.tileLog, Finset.mul_sum, zsmul_eq_mul]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun k _ => by push_cast; ring
      have hq : ∑ k, (∑ j, (Q.B k j : ℂ) * u j) * v k = ∑ k, ∑ j, (Q.B k j : ℂ) * (u j * v k) :=
        Finset.sum_congr rfl fun k _ => by
          rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun j _ => by ring
      have hP' : ∀ k, P k v = v k := fun k => rfl
      have e : ∑ a, (Q.s a : ℂ) * (-log (1 - exp (Q.tileLog u a)) * Q.tileLog v a - c a * Q.tileLog v a) =
          -∑ a, (Q.s a : ℂ) * ((log (1 - exp (Q.tileLog u a)) + c a) * Q.tileLog v a) := by
        rw [← Finset.sum_neg_distrib]; exact Finset.sum_congr rfl fun a _ => by ring
      have e2 : ∑ k, ∑ j, (Q.B k j : ℂ) * (u k * v j + u j * v k) =
          2 * ∑ k, ∑ j, (Q.B k j : ℂ) * (u j * v k) := by
        simp only [mul_add, Finset.sum_add_distrib, hs]
        ring
      have hR : (∑ k, (∑ j, (Q.B k j : ℂ) * u j - ∑ a, ((Q.s a * Q.l a k : ℤ) : ℂ) *
          (log (1 - exp (Q.tileLog u a)) + c a)) • P k) v = ∑ k, ∑ j, (Q.B k j : ℂ) * (u j * v k) -
            ∑ a, (Q.s a : ℂ) * ((log (1 - exp (Q.tileLog u a)) + c a) * Q.tileLog v a) := by
        simp only [sum_apply, smul_apply, hP', smul_eq_mul, sub_mul,
          Finset.sum_sub_distrib]
        rw [hl, hq]
      rw [hR]
      simp only [add_apply, sum_apply, smul_apply,
        sub_apply, hT, hP', smul_eq_mul]
      rw [e, e2]
      ring
    · simp only [potential, div_eq_mul_inv]
      rfl
  have key : HasFDerivAt (potential Q c) (0 : (κ → ℂ) →L[ℂ] ℂ) u ↔ ∀ k, (∑ j, (Q.B k j : ℂ) * u j -
      ∑ a, ((Q.s a * Q.l a k : ℤ) : ℂ) * (log (1 - exp (Q.tileLog u a)) + c a)) = 0 := by
    refine ⟨fun h k => ?_, fun h => ?_⟩
    · have h0 := congrArg (fun F : (κ → ℂ) →L[ℂ] ℂ => F (Pi.single k 1)) (hV'.unique h)
      simpa [P, sum_apply, Pi.single_apply] using h0
    · rwa [Finset.sum_eq_zero fun k _ => by rw [h k]; exact zero_smul ℂ (P k)] at hV'
  rw [key]
  refine forall_congr' fun k => ?_
  simp only [zsmul_eq_mul]
  rw [sub_eq_zero, eq_comm]

/-- **A critical value is a Rogers value.** Let `u` be a critical point of the potential, with no shape on the
cut and `exp (2 c_a) = 1`. Then `u` is a point of the charge form, its class is in the extended Bloch group,
and the Rogers dilogarithm of the class is `V(u)` modulo `π²`. -/
theorem critical_value_eq_rogers {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] (Q : ChargeForm ι κ)
    (c : ι → ℂ) (u : κ → ℂ) (hc : ∀ a, exp (Q.tileLog u a) ∈ notCut) (h2 : ∀ a, exp (2 * c a) = 1)
    (h : HasFDerivAt (potential Q c) (0 : (κ → ℂ) →L[ℂ] ℂ) u) :
    ∃ p : Point complexLog Q, p.u = u ∧ (∀ a, p.z a = exp (Q.tileLog u a)) ∧
      (∀ a, p.f a = log (1 - exp (Q.tileLog u a)) + c a) ∧
      p.extClass ∈ QOU.Core.ExtendedBlochRing.ExtBloch complexLog ∧
      ringRogers p.extClass = cls (potential Q c u) := by
  have hne : ∀ a, 1 - exp (Q.tileLog u a) ≠ 0 := fun a h0 => by
    have h1 := hc a
    rw [← sub_eq_zero.1 h0] at h1
    simp [notCut] at h1
  let p : Point complexLog Q :=
    { u := u
      z := fun a => exp (Q.tileLog u a)
      f := fun a => log (1 - exp (Q.tileLog u a)) + c a
      hz := fun a => isLog_complexLog_iff.2 ⟨exp_ne_zero _, by rw [two_mul, exp_add, sq]⟩
      hf := fun a => isLog_complexLog_iff.2 ⟨hne a, by
        rw [mul_add, exp_add, h2, mul_one, two_mul, exp_add, exp_log (hne a), sq]⟩
      rows := (potential_critical_iff Q c u hc).1 h }
  refine ⟨p, rfl, fun _ => rfl, fun _ => rfl, p.extClass_mem, ?_⟩
  rw [value_eq_potential p hc fun _ => rfl]
  exact congrArg (fun c => cls (potential Q c u)) (funext fun a => add_sub_cancel_left _ _)

end ExtendedBloch
