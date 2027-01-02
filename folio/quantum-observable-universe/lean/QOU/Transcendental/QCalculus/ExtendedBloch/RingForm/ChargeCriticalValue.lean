import QOU.Transcendental.QCalculus.ExtendedBloch.RingForm.ChargePeak

/-!
# A critical value of the potential is a Rogers value

`ChargePeak` says that the critical points of the potential `V` of a charge form are the solutions of its
equations. `ChargeValue` says that the Rogers value of a point is `V` there. Here both are put together: a
critical point of `V` is a point of the charge form, its class is in the extended Bloch group, and the Rogers
value of the class is the critical value.

Archimedean step: T3 critical_value_eq_rogers

-- Ref: [nahm2007] Nahm, Conformal field theory and torsion elements of the Bloch group, in Frontiers in Number Theory, Physics and Geometry II (2007) 67-132.
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex QOU.Core.ExtendedBlochRing QOU.Core.ChargeForm QOU.MathlibExt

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
