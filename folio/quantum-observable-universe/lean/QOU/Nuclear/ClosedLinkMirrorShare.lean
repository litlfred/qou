import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# The closed-link edge share from mirror symmetry (reading TF-G)

Issue qou#12610, PRs 12707 and 12741, audit `docs/audits/2026-12-07-edge-link-closure-share.md`
(follow-up 3) and `docs/audits/2026-12-07-octahedral-cells-extensive-term.md` (round 3).
Owner card 2026-12-07 06:44Z ("Do all three"), item "prove the mirror step".

Write `t` for the deformation parameter `q` and `u` for its inverse (`t · u = 1`), and `w` for
the inverse quantum dimension `1/[2]` (the open-link share is `z_D = t² · w`). A mirror plane
through a closed (bulk) edge reverses orientation, which acts as the bar involution `t ↔ u`; it
fixes `w` and sends a framed share `t^a · u^b · w` to `t^b · u^a · w`.

Proved, with no measured value, over an ordered commutative ring, for `t > 0`, `t ≠ 1`, `w ≠ 0`:
* `framed_share_bar_invariant_iff`: a framed share is mirror-invariant iff `a = b`, i.e. it
  carries no net framing; it then equals `w` (`framed_share_eq_of_balanced`);
* `closed_share_eq_inv_qdim`: under `ClosedLinkShareIsFramedAndMirrorInvariant` the closed share
  is exactly `w = 1/[2]`, the geometric mean of `z_D` and its mirror image (`open_mul_mirror`);
* `arith_mean_ne_inv_qdim`: the arithmetic bar average is mirror-invariant but `z_D + z̄_D ≠ 2w`,
  so it is not a framed share and the class excludes it.

The premise is a **primary conjecture with no instance**: that the closed-link share is a framed
share and is fixed by the mirror. Nothing is wired; a row using it is Conditional.
-/

namespace QOU.Nuclear.ClosedLinkMirrorShare

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Primary conjecture (no instance): the closed-link share `s` is a framed share
`t^a · u^b · w` and equals its mirror image `t^b · u^a · w`. -/
class ClosedLinkShareIsFramedAndMirrorInvariant (s t u w : K) : Prop where
  framed : ∃ a b : ℕ, s = t ^ a * u ^ b * w ∧ s = t ^ b * u ^ a * w

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- A balanced framed share carries no framing. -/
theorem framed_share_eq_of_balanced {t u w : K} (htu : t * u = 1) (a : ℕ) :
    t ^ a * u ^ a * w = w := by
  rw [← mul_pow, htu, one_pow, one_mul]

/-- A framed share is mirror-invariant exactly when it is balanced. -/
theorem framed_share_bar_invariant_iff {t u w : K} (ht0 : 0 < t) (ht1 : t ≠ 1) (htu : t * u = 1)
    (hw : w ≠ 0) (a b : ℕ) : t ^ a * u ^ b * w = t ^ b * u ^ a * w ↔ a = b := by
  constructor
  · intro h
    have h1 : t ^ a * u ^ b = t ^ b * u ^ a := mul_right_cancel₀ hw h
    -- multiply by t^(a+b) and use t·u = 1
    have h2 : t ^ (a + a) = t ^ (b + b) := by
      have e1 : t ^ (a + b) * (t ^ a * u ^ b) = t ^ (a + a) := by
        calc t ^ (a + b) * (t ^ a * u ^ b) = t ^ (a + a) * (t * u) ^ b := by ring
          _ = t ^ (a + a) := by rw [htu, one_pow, mul_one]
      have e2 : t ^ (a + b) * (t ^ b * u ^ a) = t ^ (b + b) := by
        calc t ^ (a + b) * (t ^ b * u ^ a) = t ^ (b + b) * (t * u) ^ a := by ring
          _ = t ^ (b + b) := by rw [htu, one_pow, mul_one]
      rw [← e1, ← e2, h1]
    have := (pow_right_inj₀ ht0 ht1).mp h2
    omega
  · rintro rfl; rfl

/-- Under the conjecture, the closed-link share is the inverse quantum dimension `w`. -/
theorem closed_share_eq_inv_qdim {s t u w : K} (ht0 : 0 < t) (ht1 : t ≠ 1) (htu : t * u = 1)
    (hw : w ≠ 0) [h : ClosedLinkShareIsFramedAndMirrorInvariant s t u w] : s = w := by
  obtain ⟨a, b, hab, hba⟩ := h.framed
  have := (framed_share_bar_invariant_iff ht0 ht1 htu hw a b).mp (hab.symm.trans hba)
  subst this
  rw [hab, framed_share_eq_of_balanced htu]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The open share `z_D = t² w` times its mirror image `u² w` is `w²`: `w` is their geometric
mean. -/
theorem open_mul_mirror {t u w : K} (htu : t * u = 1) : (t ^ 2 * w) * (u ^ 2 * w) = w ^ 2 := by
  calc (t ^ 2 * w) * (u ^ 2 * w) = (t * u) ^ 2 * w ^ 2 := by ring
    _ = w ^ 2 := by rw [htu, one_pow, one_mul]

/-- The arithmetic bar average is mirror-invariant but `z_D + z̄_D ≠ 2 w` whenever `t ≠ 1`:
it is not a framed share, so the class above excludes it. -/
theorem arith_mean_ne_inv_qdim {t u w : K} (ht0 : 0 < t) (ht1 : t ≠ 1) (htu : t * u = 1)
    (hw : w ≠ 0) : t ^ 2 * w + u ^ 2 * w ≠ 2 * w := by
  intro h
  have hs : t ^ 2 + u ^ 2 = 2 := mul_right_cancel₀ hw (by linear_combination h)
  -- multiply by t²: t⁴ + 1 = 2 t², so (t² − 1)² = 0
  have hsq : (t ^ 2 - 1) ^ 2 = 0 := by linear_combination t ^ 2 * hs - (t * u + 1) * htu
  have ht2 : t ^ 2 = 1 ^ 2 := by
    have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp hsq
    rw [one_pow]; linarith
  have := (pow_left_inj₀ ht0.le zero_le_one (by norm_num : (2 : ℕ) ≠ 0)).mp ht2
  exact ht1 this

end QOU.Nuclear.ClosedLinkMirrorShare
