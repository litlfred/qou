import QOU.Transcendental.MassTheory.BlochRigidity.Instance.BlochDInv
import QOU.Transcendental.QCalculus.ExtendedBloch.DilogReflect

/-!
# The imaginary part of the Rogers dilogarithm

Archimedean step: T3 im_rog
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex ExtendedBloch QOU.MathlibExt QOU.Archimedean.FiveTermProof

/-- The imaginary part of a number modulo `π²`. -/
noncomputable def imCls : CModPiSq →+ ℝ :=
  QuotientAddGroup.lift _ Complex.imAddGroupHom fun x hx => by
    obtain ⟨k, rfl⟩ := AddSubgroup.mem_zmultiples_iff.1 hx
    show ((k • (Real.pi : ℂ) ^ 2 : ℂ)).im = 0
    rw [zsmul_eq_mul, show (k : ℂ) * (Real.pi : ℂ) ^ 2 = ((k * Real.pi ^ 2 : ℝ) : ℂ) by push_cast; ring, ofReal_im]

theorem imCls_cls (w : ℂ) : imCls (cls w) = w.im := rfl

/-- The alternating form `Re u · Im v − Im u · Re v`. -/
noncomputable def reIm : ℂ →+ ℂ →+ ℝ :=
  AddMonoidHom.mk' (fun u => AddMonoidHom.mk' (fun v => u.re * v.im - u.im * v.re) fun v w => by simp only [add_re, add_im]; ring) fun u u' => by
    ext v
    show (u + u').re * v.im - (u + u').im * v.re = (u.re * v.im - u.im * v.re) + (u'.re * v.im - u'.im * v.re)
    simp only [add_re, add_im]; ring

theorem reIm_apply (u v : ℂ) : reIm u v = u.re * v.im - u.im * v.re := rfl

/-- **The imaginary part of the Rogers dilogarithm** is the Bloch–Wigner function, and a term that is an alternating form in the two logarithms
`a = log z + pπi` and `b = -log (1 - z) + qπi`. -/
theorem im_rog {z a b : ℂ} (h : IsLift (z, a, b)) : imCls (rog (z, a, b)) = blochD z + 1 / 2 * reIm a b := by
  obtain ⟨h0, h1, ⟨p, hp⟩, q, hq⟩ := h
  simp only at h0 h1 hp hq
  have ha : a.re = Real.log ‖z‖ ∧ a.im = arg z + p * Real.pi := by
    rw [hp]; constructor <;> simp [log_re, log_im]
  have hb : b.re = -Real.log ‖1 - z‖ ∧ b.im = -arg (1 - z) + q * Real.pi := by
    rw [hq]; constructor <;> simp [log_re, log_im]
  rw [reIm_apply, ha.1, ha.2, hb.1, hb.2]
  have half : ∀ w : ℂ, (w / 2).im = w.im / 2 := fun w => by
    rw [show w / 2 = ((1 / 2 : ℝ) : ℂ) * w by push_cast; ring, im_ofReal_mul]; ring
  have hpi : ((Real.pi : ℂ) ^ 2 / 6).im = 0 := by
    rw [show (Real.pi : ℂ) ^ 2 / 6 = ((Real.pi ^ 2 / 6 : ℝ) : ℂ) by push_cast; ring, ofReal_im]
  unfold rog
  by_cases hc : z ∈ notCut
  · rw [if_pos hc, imCls_cls]
    have hD : blochD z = (cLiTwoExt z).im + Real.log ‖z‖ * arg (1 - z) := by
      unfold blochD
      rw [if_neg]
      · rfl
      · rintro ⟨h2, h3⟩
        rcases mem_notCut_iff.1 hc with h4 | h4
        · exact h4 h2
        · linarith
    rw [hD, sub_im, add_im, half, hpi]
    simp only [add_im, mul_im, ha.1, ha.2, hb.1, hb.2, log_re, log_im]
    ring
  · rw [if_neg hc, imCls_cls]
    have h2 : z.im = 0 ∧ 1 ≤ z.re := by
      constructor
      · by_contra h3; exact hc (mem_notCut_iff.2 (.inl h3))
      · by_contra h3; exact hc (mem_notCut_iff.2 (.inr (not_le.1 h3)))
    have hz : z = (z.re : ℂ) := Complex.ext rfl h2.1
    have h3 : 1 < z.re := lt_of_le_of_ne h2.2 fun e => h1 (by rw [hz, ← e, ofReal_one])
    have hz1 : 1 - z = ((1 - z.re : ℝ) : ℂ) := by rw [ofReal_sub, ofReal_one, ← hz]
    have hD : blochD z = 0 := by rw [hz, blochD_ofReal]
    have hl : (cLiTwoExt (1 - z)).im = 0 := by rw [hz1]; exact im_cLiTwoExt_ofReal (by linarith)
    have e1 : arg z = 0 := by rw [hz]; exact arg_ofReal_of_nonneg (by linarith)
    have e2 : arg (1 - z) = Real.pi := by rw [hz1]; exact arg_ofReal_of_neg (by linarith)
    rw [hD, add_im, neg_im, hl, half]
    simp only [add_im, sub_im, mul_im, ha.1, ha.2, hb.1, hb.2, log_re, log_im, e1, e2]
    ring

end QOU.HyperbolicVolume.Neumann
