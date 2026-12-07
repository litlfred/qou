import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# The closed-link edge share from mirror symmetry (reading TF-G)

Issue qou#12610, PRs 12707 and 12741, audit `docs/audits/2026-12-07-edge-link-closure-share.md`
(follow-up 3). Owner card 2026-12-07 06:44Z ("Do all three"), item "prove the mirror step".

The open-link edge share is `z_D = t² · w`, where `t` is the deformation parameter `q` and
`w = 1/[2]_t` is the inverse quantum dimension (`w · (t + t⁻¹) = 1`). A mirror plane through a
closed (bulk) edge reverses orientation, which acts as the bar involution `t ↦ t⁻¹`. It fixes
`w` and sends a framed share `t^k · w` to `t^(−k) · w`.

What is proved, with no measured value and for any `t > 0`, `t ≠ 1`:
* `framed_share_bar_invariant_iff`: a framed share `t^k · w` is mirror-invariant iff `k = 0`;
* `closed_share_eq_inv_qdim`: so under `ClosedLinkShareIsFramedAndMirrorInvariant`, the closed
  share is exactly `w = 1/[2]_t`, the geometric mean of `z_D` and its mirror image
  (`open_mul_mirror`).

The premise is a **primary conjecture with no instance**: that the closed-link share is a
framed share `t^k · w` (framing times inverse quantum dimension, the form `z_D` already has) and
that it is fixed by the mirror. The arithmetic bar average `(z_D + z̄_D)/2` is mirror-invariant
but is not a framed share, so this class excludes it; the probe could not choose between the
two (2.18 vs 2.11 % weighted). Nothing is wired; a row using this is Conditional.
-/

namespace QOU.Nuclear.ClosedLinkMirrorShare

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Primary conjecture (no instance): the closed-link share `s` is a framed share `t^k · w` and
is fixed by the mirror (bar) involution, which sends `t^k · w` to `t^(−k) · w`. -/
class ClosedLinkShareIsFramedAndMirrorInvariant (s t w : K) : Prop where
  framed : ∃ k : ℤ, s = t ^ k * w ∧ s = t ^ (-k) * w

/-- A framed share is mirror-invariant exactly when it carries no framing. -/
theorem framed_share_bar_invariant_iff {t w : K} (ht0 : 0 < t) (ht1 : t ≠ 1) (hw : w ≠ 0)
    (k : ℤ) : t ^ k * w = t ^ (-k) * w ↔ k = 0 := by
  constructor
  · intro h
    have h1 : t ^ k = t ^ (-k) := mul_right_cancel₀ hw h
    have h2 : k = -k := (zpow_right_inj₀ ht0 ht1).mp h1
    omega
  · rintro rfl
    simp

/-- Under the conjecture, the closed-link share is the inverse quantum dimension `w`. -/
theorem closed_share_eq_inv_qdim {s t w : K} (ht0 : 0 < t) (ht1 : t ≠ 1) (hw : w ≠ 0)
    [h : ClosedLinkShareIsFramedAndMirrorInvariant s t w] : s = w := by
  obtain ⟨k, hk, hk'⟩ := h.framed
  have hk0 : k = 0 := (framed_share_bar_invariant_iff ht0 ht1 hw k).mp (hk.symm.trans hk')
  subst hk0
  simpa using hk

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The open share `z_D = t² w` times its mirror image `t⁻² w` is `w²`: `w` is their geometric
mean. -/
theorem open_mul_mirror {t w : K} (ht : t ≠ 0) : (t ^ (2 : ℤ) * w) * (t ^ (-2 : ℤ) * w) = w ^ 2 := by
  have : t ^ (2 : ℤ) * t ^ (-2 : ℤ) = 1 := by
    rw [← zpow_add₀ ht]; simp
  calc (t ^ (2 : ℤ) * w) * (t ^ (-2 : ℤ) * w) = (t ^ (2 : ℤ) * t ^ (-2 : ℤ)) * w ^ 2 := by ring
    _ = w ^ 2 := by rw [this, one_mul]

/-- The arithmetic bar average is mirror-invariant but differs from `w` whenever `t ≠ 1`
(`t > 0`, `w ≠ 0`): it is not a framed share, so the class above excludes it. -/
theorem arith_mean_ne_inv_qdim {t w : K} (ht0 : 0 < t) (ht1 : t ≠ 1) (hw : w ≠ 0) :
    (t ^ (2 : ℤ) * w + t ^ (-2 : ℤ) * w) / 2 ≠ w := by
  intro h
  set x := t ^ (2 : ℤ) with hx
  have hxpos : 0 < x := zpow_pos ht0 2
  have hinv : t ^ (-2 : ℤ) = x⁻¹ := by rw [hx, zpow_neg]
  rw [hinv] at h
  have h' := h
  field_simp at h'
  have hsq : (x - 1) ^ 2 = 0 := by linear_combination h'
  have hx1 : x = 1 := by
    have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp hsq
    linarith
  have h20 : t ^ (2 : ℤ) = t ^ (0 : ℤ) := by rw [← hx, hx1, zpow_zero]
  have := (zpow_right_inj₀ ht0 ht1).mp h20
  omega

end QOU.Nuclear.ClosedLinkMirrorShare
