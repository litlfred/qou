import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import QOU.Nuclear.ClosedLinkMirrorShare

/-!
# The closed-link share as the trace of the turnback

Follow-up to `QOU/Nuclear/ClosedLinkMirrorShare.lean` (reading TF-G, PR 12776). That file states
the primary conjecture `ClosedLinkShareIsFramedAndMirrorInvariant s t u w` (no instance) and proves
that under it the closed share is `w = 1/[2]`. This file does two things.

1. **The class says no more than its conclusion.** For `t > 0`, `t ≠ 1`, `t · u = 1`, `w ≠ 0`,
   `ClosedLinkShareIsFramedAndMirrorInvariant s t u w ↔ s = w` (`closedLinkShare_iff`). The
   "framed" and "mirror" clauses carry no content beyond `s = w`, so the premise to be derived is
   the value itself.

2. **A derived instance from one identification.** Work in any `K`-algebra `A` with a
   `K`-linear trace `tr`, a crossing `g` and its inverse `g'` related by the skein relation
   `g - g' = (t - u) · 1` (the Hecke relation `(g - t)(g + u) = 0` with `t · u = 1`). The open
   share is the corpus value `tr g = z_D = t² w` with `w (t + u) = 1`, i.e. `z_D = q²/[2]_q`.
   The *turnback* `E = t · 1 - g` (cap over cup: the two strands of the edge joined, the link
   closed) satisfies
   * `turnback_eq_mirror`: `E = u · 1 - g'`, so the mirror (`t ↔ u`, `g ↔ g'`) fixes `E`;
   * `tr_turnback`: `tr E = w = 1/[2]`;
   * `tr_mirror_crossing`: `tr g' = u² w = z̄_D`, the mirror of the open share;
   * `turnback_sq`: `E · E = (t + u) · E` given the quadratic relation, so `E` closes one loop
     of value `[2]`.
   Hence `instance turnback_closedLinkShare`: `tr E` satisfies the class, with framing `a = b = 0`.

So the conjecture reduces to one identification, parallel to the corpus's reading of the open
share as `tr g`: **the closed-link share is the trace of the turnback.** The value `1/[2]`, the
mirror invariance and the geometric-mean form `w² = z_D · z̄_D` then follow. The identification
itself is a reading, not proved here.

No measured value enters. Proved over any commutative ring `K` (ordered where the cancellation
lemma of `ClosedLinkMirrorShare` needs it).
-/

namespace QOU.Nuclear.ClosedLinkTurnbackShare

open QOU.Nuclear.ClosedLinkMirrorShare

section Iff

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The class is equivalent to its conclusion `s = w`. -/
theorem closedLinkShare_iff {s t u w : K} (ht0 : 0 < t) (ht1 : t ≠ 1) (htu : t * u = 1)
    (hw : w ≠ 0) : ClosedLinkShareIsFramedAndMirrorInvariant s t u w ↔ s = w := by
  constructor
  · intro h
    exact closed_share_eq_inv_qdim ht0 ht1 htu hw
  · rintro rfl
    exact ⟨⟨0, 0, by simp, by simp⟩⟩

end Iff

section Turnback

variable {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A]

/-- The turnback (cap over cup) on the two strands of an edge: `E = t · 1 - g`. -/
def turnback (t : K) (g : A) : A := algebraMap K A t - g

/-- The mirror fixes the turnback: with the skein relation `g - g' = (t - u) · 1`,
`t · 1 - g = u · 1 - g'`. -/
theorem turnback_eq_mirror {t u : K} {g g' : A}
    (hskein : g - g' = algebraMap K A (t - u)) : turnback t g = turnback u g' := by
  unfold turnback
  rw [map_sub] at hskein
  have : g = g' + (algebraMap K A t - algebraMap K A u) := by
    rw [← hskein]; abel
  rw [this]; abel

/-- The trace of the turnback is the inverse quantum dimension. -/
theorem tr_turnback {t u w : K} {g : A} (tr : A →ₗ[K] K) (h1 : tr 1 = 1)
    (hg : tr g = t ^ 2 * w) (htu : t * u = 1) (hw : w * (t + u) = 1) :
    tr (turnback t g) = w := by
  unfold turnback
  rw [map_sub, Algebra.algebraMap_eq_smul_one, map_smul, h1, hg, smul_eq_mul, mul_one]
  linear_combination (-t) * hw + w * htu

/-- The trace of the inverse crossing is the mirror of the open share, `u² w = z̄_D`. -/
theorem tr_mirror_crossing {t u w : K} {g g' : A} (tr : A →ₗ[K] K) (h1 : tr 1 = 1)
    (hg : tr g = t ^ 2 * w) (hw : w * (t + u) = 1)
    (hskein : g - g' = algebraMap K A (t - u)) : tr g' = u ^ 2 * w := by
  have hg' : g' = g - algebraMap K A (t - u) := by rw [← hskein]; abel
  rw [hg', map_sub, Algebra.algebraMap_eq_smul_one, map_smul, h1, hg, smul_eq_mul, mul_one]
  linear_combination (t - u) * hw

/-- With the Hecke quadratic relation `g² = (t - u) g + 1`, the turnback closes one loop of
value `t + u = [2]`: `E² = (t + u) E`. -/
theorem turnback_sq {t u : K} {g : A} (htu : t * u = 1)
    (hquad : g * g = algebraMap K A (t - u) * g + 1) :
    turnback t g * turnback t g = algebraMap K A (t + u) * turnback t g := by
  unfold turnback
  have hc : ∀ (c : K) (x : A), algebraMap K A c * x = x * algebraMap K A c :=
    fun c x => Algebra.commutes c x
  have h1 : algebraMap K A t * algebraMap K A t = algebraMap K A (t * t) := (map_mul _ _ _).symm
  have h2 : algebraMap K A (t + u) * algebraMap K A t = algebraMap K A ((t + u) * t) :=
    (map_mul _ _ _).symm
  have h3 : (1 : A) = algebraMap K A (t * u) := by rw [htu, map_one]
  calc (algebraMap K A t - g) * (algebraMap K A t - g)
      = algebraMap K A t * algebraMap K A t - algebraMap K A t * g - g * algebraMap K A t
          + g * g := by noncomm_ring
    _ = algebraMap K A (t * t) - algebraMap K A t * g - algebraMap K A t * g
          + (algebraMap K A (t - u) * g + algebraMap K A (t * u)) := by
          rw [h1, ← hc t g, hquad, ← h3]
    _ = algebraMap K A ((t + u) * t) - algebraMap K A (t + u) * g := by
          simp only [map_mul, map_sub, map_add]
          rw [add_mul (algebraMap K A t) (algebraMap K A u) (algebraMap K A t), hc u (algebraMap K A t)]
          noncomm_ring
    _ = algebraMap K A (t + u) * (algebraMap K A t - g) := by
          rw [← h2]; noncomm_ring

/-- **Derived instance.** If the closed-link share is the trace of the turnback, it satisfies
`ClosedLinkShareIsFramedAndMirrorInvariant` with framing `a = b = 0`. -/
theorem turnback_closedLinkShare {t u w : K} {g : A} (tr : A →ₗ[K] K) (h1 : tr 1 = 1)
    (hg : tr g = t ^ 2 * w) (htu : t * u = 1) (hw : w * (t + u) = 1) :
    ClosedLinkShareIsFramedAndMirrorInvariant (tr (turnback t g)) t u w :=
  ⟨⟨0, 0, by rw [tr_turnback tr h1 hg htu hw]; simp,
          by rw [tr_turnback tr h1 hg htu hw]; simp⟩⟩

/-- The open share is the framing minus the closed share: `tr g = t - tr E`. -/
theorem open_eq_framing_sub_closed {t : K} {g : A} (tr : A →ₗ[K] K) (h1 : tr 1 = 1) :
    tr g = t - tr (turnback t g) := by
  unfold turnback
  rw [map_sub, Algebra.algebraMap_eq_smul_one, map_smul, h1, smul_eq_mul, mul_one]; ring

end Turnback

end QOU.Nuclear.ClosedLinkTurnbackShare
