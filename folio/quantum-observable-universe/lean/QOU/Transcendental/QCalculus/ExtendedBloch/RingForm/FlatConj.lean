import QOU.Transcendental.QCalculus.ExtendedBloch.RingForm.Conj
import QOU.Transcendental.QCalculus.ExtendedBloch.RingForm.DilogConj
import QOU.Transcendental.QCalculus.ExtendedBloch.RogOfSlit

/-!
# The Rogers dilogarithm of a conjugate flattening

Archimedean step: T3 flatRogers_conj
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex QOU.Core.ExtendedBlochRing QOU.MathlibExt ComplexConjugate

/-- **The Rogers dilogarithm of a conjugate flattening.** -/
theorem flatRogers_conj (t : Flat complexLog) :
    flatRogers (conjHom.flat t) = conjCls (flatRogers t) := by
  have hl := isLift_flat t
  have hL : IsLift (conj t.z, conj t.e, -conj t.f) := isLift_flat (conjHom.flat t)
  have h0 : t.z ≠ 0 := hl.1
  have h1 : 1 - t.z ≠ 0 := sub_ne_zero.2 (Ne.symm hl.2.1)
  have e1 : 1 - conj t.z = conj (1 - t.z) := by rw [map_sub, map_one]
  have log_conj' : ∀ {z : ℂ}, z ∈ slitPlane → log (conj z) = conj (log z) := fun {z} hz =>
    log_conj z (mem_slitPlane_iff_arg.1 hz).1
  have conj_cls : ∀ w : ℂ, conjCls (cls w) = cls (conj w) := fun _ => rfl
  have c2 : conj (2 : ℂ) = 2 := conj_ofNat 2
  have c6 : conj (6 : ℂ) = 6 := conj_ofNat 6
  change rog (conj t.z, conj t.e, -conj t.f) = conjCls (rog (t.z, t.e, -t.f))
  by_cases hc : t.z ∈ notCut
  · have hc' : conj t.z ∈ notCut := by
      rw [mem_notCut_iff] at hc ⊢
      simpa using hc
    have hs : 1 - t.z ∈ slitPlane := by
      rw [mem_slitPlane_iff]
      rcases mem_notCut_iff.1 hc with h | h
      · right; simpa using h
      · left; simpa using h
    rw [rog_of_notCut hl hc (exp_log h0),
      rog_of_notCut hL hc' (u := conj (log t.z)) (by rw [exp_conj, exp_log h0]), conj_cls,
      cLiTwoExt_conj_of_notCut hc, e1, log_conj' hs]
    congr 1
    simp only [map_sub, map_add, map_div₀, map_mul, map_neg, map_pow, conj_ofReal, c2, c6]
  · have h2 : t.z.im = 0 ∧ 1 ≤ t.z.re := by
      rw [mem_notCut_iff, not_or, not_not, not_lt] at hc
      exact hc
    have hs : t.z ∈ slitPlane := mem_slitPlane_iff.2 (Or.inl (by linarith [h2.2]))
    have hs' : conj t.z ∈ slitPlane := by rwa [conj_eq_iff_im.2 h2.1]
    have hn : 1 - t.z ∈ notCut := mem_notCut_iff.2 (Or.inr (by simp; linarith [h2.2]))
    rw [rog_of_slit hl hs (exp_log h1),
      rog_of_slit hL hs' (v := conj (log (1 - t.z))) (by rw [exp_conj, exp_log h1, e1]),
      conj_cls, e1, cLiTwoExt_conj_of_notCut hn, log_conj' hs]
    congr 1
    simp only [map_sub, map_add, map_div₀, map_mul, map_neg, c2]

end ExtendedBloch
