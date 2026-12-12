import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Logic.Equiv.Fin.Rotate
import Mathlib.Tactic

set_option autoImplicit false

/-!
# QOU.Core.PLSampleTimes — the sample-time combinatorics of a sampled polygon

Extracted from `QOU.Transcendental.BraidKnotOctonion.PLSampleGeom` (per-theorem transcendental
strangler, issue #13720). Sampling a closed polygon at increasing times
`σ 0 < σ 1 < … < σ m` in `[0, 1)` that start at `0` needs only the order structure of the time
line: a strictly monotone `σ`, `0 ≤ σ 0`, `σ m < 1`, and `0` among the samples. Nothing about
norms, the polygon, or the real numbers is used, so these statements hold over any
`CommRing` with a strict ordered ring structure.

* `snext σ k` — the next sample time, lifted by `1` at the last index.
* `SampleTimes σ` — the order hypotheses (`mono`, `nonneg`, `lt_one`, `zero_mem`).
* `SampleTimes.zero_eq`, `.mem`, `.snext_last`, `.lt_snext`, `.snext_le_one`.
* `snext_of_ne` — away from the last index `snext` is the next sample.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- The time of the next sample, lifted by `1` at the last vertex. -/
def snext {m : ℕ} (σ : Fin (m + 1) → 𝕜) (k : Fin (m + 1)) : 𝕜 :=
  σ (finRotate (m + 1) k) + if k = Fin.last m then 1 else 0

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
lemma snext_of_ne {m : ℕ} {σ : Fin (m + 1) → 𝕜} {k : Fin (m + 1)} (hk : k ≠ Fin.last m) :
    snext σ k = σ (finRotate (m + 1) k) := by
  simp [snext, hk]

/-- **The order hypotheses on sample times.** -/
structure SampleTimes {m : ℕ} (σ : Fin (m + 1) → 𝕜) : Prop where
  mono : StrictMono σ
  nonneg : 0 ≤ σ 0
  lt_one : σ (Fin.last m) < 1
  zero_mem : ∃ k, σ k = 0

namespace SampleTimes

variable {m : ℕ} {σ : Fin (m + 1) → 𝕜} (hS : SampleTimes σ)
include hS

lemma zero_eq : σ 0 = 0 := by
  obtain ⟨k, hk⟩ := hS.zero_mem
  have h1 : σ 0 ≤ σ k := hS.mono.monotone (Fin.zero_le k)
  linarith [hS.nonneg]

omit [IsStrictOrderedRing 𝕜] in
lemma mem (k : Fin (m + 1)) : 0 ≤ σ k ∧ σ k < 1 :=
  ⟨hS.nonneg.trans (hS.mono.monotone (Fin.zero_le k)),
    (hS.mono.monotone (Fin.le_last k)).trans_lt hS.lt_one⟩

lemma snext_last : snext σ (Fin.last m) = 1 := by
  simp [snext, hS.zero_eq]

lemma lt_snext (k : Fin (m + 1)) : σ k < snext σ k := by
  by_cases hk : k = Fin.last m
  · rw [hk, hS.snext_last]; exact hS.lt_one
  · rw [snext_of_ne hk]
    apply hS.mono
    rw [Fin.lt_iff_val_lt_val, coe_finRotate_of_ne_last hk]
    omega

lemma snext_le_one (k : Fin (m + 1)) : snext σ k ≤ 1 := by
  by_cases hk : k = Fin.last m
  · rw [hk, hS.snext_last]
  · rw [snext_of_ne hk]; exact (hS.mem _).2.le

end SampleTimes

end QOU.MathlibExt.PL
