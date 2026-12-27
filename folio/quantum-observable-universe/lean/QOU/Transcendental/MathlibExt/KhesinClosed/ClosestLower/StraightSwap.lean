import QOU.Transcendental.MathlibExt.KhesinClosed.PairGrowth

/-!
# Two almost straight curves near a closest pair of points: `Straight.swap`

One step towards `closest_lower`; see `ClosestLower.lean`.

Archimedean step: T2 Straight.swap
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A scalar product comparable to the norm, and two vectors of almost the same length. -/
structure Straight (Q : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (c K d : ℝ) (p q : E) : Prop where
  symm : Q p q = Q q p
  lower : ∀ x, c * ‖x‖ ^ 2 ≤ Q x x
  upper : ∀ x, Q x x ≤ K * ‖x‖ ^ 2
  fst : c ≤ Q p p
  snd : c ≤ Q q q
  diff : |Q p p - Q q q| ≤ K * d
  angle : 0 ≤ Q p q

lemma Straight.swap {Q : E →ₗ[ℝ] E →ₗ[ℝ] ℝ} {c K d : ℝ} {p q : E} (h : Straight Q c K d p q) :
    Straight Q c K d q p :=
  ⟨h.symm.symm, h.lower, h.upper, h.snd, h.fst, by rw [abs_sub_comm]; exact h.diff,
    by rw [← h.symm]; exact h.angle⟩

end MathlibExt.KhesinClosed
