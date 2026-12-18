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


/-- Times on two non-adjacent sampled edges, in order, differ by an amount in `[γ, 1 - γ]`. -/
lemma time_sep {γ : 𝕜} (hg : ∀ k, γ ≤ snext σ k - σ k) {k l : Fin (m + 1)} (hkl : k < l)
    (h1 : l ≠ finRotate (m + 1) k) (h2 : k ≠ finRotate (m + 1) l) {x y : 𝕜}
    (hx0 : σ k ≤ x) (hx1 : x ≤ snext σ k) (hy0 : σ l ≤ y) (hy1 : y ≤ snext σ l) :
    γ ≤ y - x ∧ y - x ≤ 1 - γ := by
  have hk : k ≠ Fin.last m := fun h => by
    rw [h] at hkl; exact absurd hkl (not_lt.mpr (Fin.le_last _))
  have hk1v : ((finRotate (m + 1) k : Fin (m + 1)) : ℕ) = k + 1 := coe_finRotate_of_ne_last hk
  have hlv : (k : ℕ) < l := hkl
  have hne : (l : ℕ) ≠ k + 1 := fun h => h1 (Fin.ext (by rw [hk1v]; exact h))
  have hk1l : finRotate (m + 1) k < l := by rw [Fin.lt_iff_val_lt_val, hk1v]; omega
  have hk1' : finRotate (m + 1) k ≠ Fin.last m := fun h => by
    rw [h] at hk1l; exact absurd hk1l (not_lt.mpr (Fin.le_last _))
  have hk2v : ((finRotate (m + 1) (finRotate (m + 1) k) : Fin (m + 1)) : ℕ) = k + 2 := by
    rw [coe_finRotate_of_ne_last hk1', hk1v]
  have hg1 := hg (finRotate (m + 1) k)
  rw [snext_of_ne hk1'] at hg1
  have hσ2 : σ (finRotate (m + 1) (finRotate (m + 1) k)) ≤ σ l :=
    hS.mono.monotone (by rw [Fin.le_iff_val_le_val, hk2v]; omega)
  rw [snext_of_ne hk] at hx1
  constructor
  · linarith
  · by_cases hl : l = Fin.last m
    · have hl0 : finRotate (m + 1) l = 0 := by rw [hl]; exact finRotate_last
      have hk0 : (k : ℕ) ≠ 0 := fun h => h2 (by rw [hl0]; exact Fin.ext (by simpa using h))
      have h0 : (0 : Fin (m + 1)) ≠ Fin.last m := fun h => by
        have := congrArg Fin.val h; simp at this; omega
      have hg0 := hg 0
      rw [snext_of_ne h0, hS.zero_eq] at hg0
      have h3 : σ (finRotate (m + 1) 0) ≤ σ k := hS.mono.monotone (by
        rw [Fin.le_iff_val_le_val, coe_finRotate_of_ne_last h0]; simp only [Fin.val_zero]; omega)
      rw [hl, hS.snext_last] at hy1
      linarith
    · have hgl := hg (Fin.last m)
      rw [hS.snext_last] at hgl
      rw [snext_of_ne hl] at hy1
      have h3 : σ (finRotate (m + 1) l) ≤ σ (Fin.last m) := hS.mono.monotone (Fin.le_last _)
      have h4 : σ 0 ≤ σ k := hS.mono.monotone (Fin.zero_le _)
      rw [hS.zero_eq] at h4
      linarith

end SampleTimes

end QOU.MathlibExt.PL
