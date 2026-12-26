-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.SectorConst

set_option autoImplicit false

/-!
# A moving sector near one parameter

Let the ends of the segments of a sector move continuously with a parameter `s`, and fix a
parameter `z`. Near `z`, every sign that is not zero at `z` keeps its value: a swap at `z` stays a
swap, two swaps met in one order stay so, the sign of a swap stays. The number of strands outside a
swap where it is met is then the number at `z`, plus the strands that were exactly at the meeting
place at `z` and are outside it now (`ev_rkF`).

## What is a THEOREM here

* `Sec.ltr_of_SW` — the letter of a swap is `(rkF, ov)`.
* `Sec.ev_SW`, `Sec.ev_mt_lt`, `Sec.ev_ov` — near `z`, swaps, their order and signs persist.
* `Sec.ev_rkF` — **the letter near `z`**, from its value at `z` and the strands at the meeting.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace Sec

open Set Filter Topology Finset

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable {m : ℕ}

section letter

variable {A B : Fin (m + 1) → 𝕜 × 𝕜}

lemma pq_self (x : Pr m) : pq A B x x = 0 := by unfold pq; ring

lemma pq_snd (x : Pr m) (r : Fin (m + 1)) (hr : r = x.1 ∨ r = x.2) : pq A B x (r, x.2) = 0 := by
  rcases hr with rfl | rfl
  · exact pq_self x
  · simp [pq, dd]

lemma rkF_lt {x : Pr m} (h : SW A B x) : rkF A B x < m := by
  unfold rkF
  have hsub : (univ.filter fun r => 0 < pq A B x (r, x.2)) ⊆ (univ.erase x.1).erase x.2 := by
    intro r hr
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hr
    simp only [Finset.mem_erase, Finset.mem_univ, and_true]
    refine ⟨fun e => ?_, fun e => ?_⟩
    · rw [pq_snd x r (Or.inr e)] at hr; exact lt_irrefl _ hr
    · rw [pq_snd x r (Or.inl e)] at hr; exact lt_irrefl _ hr
  have := Finset.card_le_card hsub
  rw [card_erase_of_mem (by simp [Ne.symm h.ne]), card_erase_of_mem (Finset.mem_univ _), card_univ,
    Fintype.card_fin] at this
  have : 1 ≤ m := by
    rcases Nat.eq_zero_or_pos m with e | e
    · subst e; exact absurd (Fin.ext (by have := x.1.isLt; have := x.2.isLt; omega)) h.ne
    · exact e
  omega

/-- **The letter of a swap** is its number of outer strands and its sign. -/
lemma ltr_of_SW {x : Pr m} (h : SW A B x) :
    ltr A B x = some (⟨rkF A B x, rkF_lt h⟩, ov A B x) := by
  unfold ltr
  rw [dif_pos (rk_meet h ▸ rkF_lt h)]
  simp only [rk_meet h]

lemma ltr_congr {A' B' : Fin (m + 1) → 𝕜 × 𝕜} {x y : Pr m} (h : SW A B x) (h' : SW A' B' y)
    (er : rkF A B x = rkF A' B' y) (eo : ov A B x = ov A' B' y) : ltr A B x = ltr A' B' y := by
  rw [ltr_of_SW h, ltr_of_SW h']
  simp only [er, eo]

end letter

variable [TopologicalSpace 𝕜] [OrderTopology 𝕜]

variable {A B : 𝕜 → Fin (m + 1) → 𝕜 × 𝕜} {z : 𝕜}

section near

/-- A continuous function positive at `z` is positive near `z`. -/
lemma ev_pos {f : 𝕜 → 𝕜} (hf : ContinuousAt f z) (h : 0 < f z) : ∀ᶠ s in 𝓝 z, 0 < f s :=
  hf.eventually (Ioi_mem_nhds h)

lemma ev_neg {f : 𝕜 → 𝕜} (hf : ContinuousAt f z) (h : f z < 0) : ∀ᶠ s in 𝓝 z, f s < 0 :=
  hf.eventually (Iio_mem_nhds h)

/-- A continuous function nonzero at `z` keeps its sign near `z`. -/
lemma ev_sign {f : 𝕜 → 𝕜} (hf : ContinuousAt f z) (h : f z ≠ 0) :
    ∀ᶠ s in 𝓝 z, (0 < f s ↔ 0 < f z) := by
  rcases lt_or_gt_of_ne h with h | h
  · filter_upwards [ev_neg hf h] with s hs
    exact ⟨fun e => absurd e (not_lt.2 hs.le), fun e => absurd e (not_lt.2 h.le)⟩
  · filter_upwards [ev_pos hf h] with s hs
    exact ⟨fun _ => h, fun _ => hs⟩

variable (hA : ∀ p, ContinuousAt (fun s => A s p) z) (hB : ∀ p, ContinuousAt (fun s => B s p) z)
include hA

lemma cAt_dd (x : Pr m) : ContinuousAt (fun s => dd (A s) x) z :=
  ((hA x.1).fst).sub ((hA x.2).fst)

include hB

lemma cAt_pq (x y : Pr m) : ContinuousAt (fun s => pq (A s) (B s) x y) z :=
  ((cAt_dd hA x).mul (cAt_dd hB y)).sub ((cAt_dd hB x).mul (cAt_dd hA y))

lemma cAt_det (x : Pr m) :
    ContinuousAt (fun s => det2 ((A s x.1).1 - (A s x.2).1, (A s x.1).2 - (A s x.2).2)
      ((B s x.1).1 - (B s x.2).1, (B s x.1).2 - (B s x.2).2)) z := by
  unfold det2
  exact (((hA x.1).fst.sub (hA x.2).fst).mul ((hB x.1).snd.sub (hB x.2).snd)).sub
    (((hA x.1).snd.sub (hA x.2).snd).mul ((hB x.1).fst.sub (hB x.2).fst))

lemma cAt_mt (x : Pr m) (h : dd (A z) x - dd (B z) x ≠ 0) :
    ContinuousAt (fun s => mt (A s) (B s) x) z :=
  (cAt_dd hA x).div ((cAt_dd hA x).sub (cAt_dd hB x)) h

/-- **A swap at `z` is a swap near `z`.** -/
lemma ev_SW {x : Pr m} (h : SW (A z) (B z) x) : ∀ᶠ s in 𝓝 z, SW (A s) (B s) x := by
  filter_upwards [ev_pos (cAt_dd hA x) h.1, ev_neg (cAt_dd hB x) h.2] with s h1 h2
  exact ⟨h1, h2⟩

/-- **A pair with nonzero differences at `z` that does not swap at `z` does not swap near `z`.** -/
lemma ev_not_SW {x : Pr m} (h1 : dd (A z) x ≠ 0) (h2 : dd (B z) x ≠ 0)
    (h : ¬ SW (A z) (B z) x) : ∀ᶠ s in 𝓝 z, ¬ SW (A s) (B s) x := by
  filter_upwards [ev_sign (cAt_dd hA x) h1, ev_sign (cAt_dd hB x) h2] with s e1 e2 hs
  refine h ⟨e1.1 hs.1, ?_⟩
  rcases lt_or_gt_of_ne h2 with h' | h'
  · exact h'
  · exact absurd (e2.2 h') (not_lt.2 hs.2.le)

/-- **Two pairs met in one order at `z` are met in that order near `z`.** -/
lemma ev_mt_lt {x y : Pr m} (hx : dd (A z) x - dd (B z) x ≠ 0)
    (hy : dd (A z) y - dd (B z) y ≠ 0) (h : mt (A z) (B z) x < mt (A z) (B z) y) :
    ∀ᶠ s in 𝓝 z, mt (A s) (B s) x < mt (A s) (B s) y := by
  have := ev_pos ((cAt_mt hA hB y hy).sub (cAt_mt hA hB x hx)) (by simpa using h)
  filter_upwards [this] with s hs
  simpa using hs

/-- **The sign of a swap with nonzero height at `z` is its sign near `z`.** -/
lemma ev_ov {x : Pr m}
    (h : det2 ((A z x.1).1 - (A z x.2).1, (A z x.1).2 - (A z x.2).2)
      ((B z x.1).1 - (B z x.2).1, (B z x.1).2 - (B z x.2).2) ≠ 0) :
    ∀ᶠ s in 𝓝 z, ov (A s) (B s) x = ov (A z) (B z) x := by
  filter_upwards [ev_sign (cAt_det hA hB x) h] with s hs
  unfold ov
  simp only [hs]

/-- **The number of strands outside a swap near `z`**: those outside at `z`, and those at the
meeting place at `z` that are outside now. -/
lemma ev_rkF (x : Pr m) : ∀ᶠ s in 𝓝 z, rkF (A s) (B s) x =
    (univ.filter fun r => 0 < pq (A z) (B z) x (r, x.2)).card +
      (univ.filter fun r => pq (A z) (B z) x (r, x.2) = 0 ∧ 0 < pq (A s) (B s) x (r, x.2)).card := by
  have hall : ∀ᶠ s in 𝓝 z, ∀ r : Fin (m + 1), pq (A z) (B z) x (r, x.2) ≠ 0 →
      (0 < pq (A s) (B s) x (r, x.2) ↔ 0 < pq (A z) (B z) x (r, x.2)) := by
    rw [eventually_all]
    intro r
    by_cases hr : pq (A z) (B z) x (r, x.2) = 0
    · exact Eventually.of_forall fun _ h => absurd hr h
    · filter_upwards [ev_sign (cAt_pq hA hB x (r, x.2)) hr] with s hs _
      exact hs
  filter_upwards [hall] with s hs
  unfold rkF
  rw [← card_union_of_disjoint]
  · congr 1; ext r
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_union]
    by_cases hr : pq (A z) (B z) x (r, x.2) = 0
    · simp only [hr, lt_irrefl, true_and, false_or]
    · rw [hs r hr]; simp [hr]
  · rw [disjoint_filter]
    intro r _ h1 h2
    rw [h2.1] at h1; exact lt_irrefl _ h1

end near

end Sec

end QOU.MathlibExt.PL
