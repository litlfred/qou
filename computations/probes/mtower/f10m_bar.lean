import Mathlib.Tactic

/-!
# M_tower front F10m: invariance of the bar-anti-involution fidelity

Probe-side Lean for `computations/probes/mtower/f10m_probe.py` (epic `qou-mfx2`).

* `conj_pair`: in a monoid with an anti-involution `star` (`StarMul`), if `star y * y = 1` and `star z = y`
  (`z = y⁻¹` for a braid word, since `σ* = σ⁻¹`), then `star (y * w * z) * (y * w * z) = y * (star w * w) * z`. So
  `W*W` changes by conjugation and every trace of it is conjugation-invariant.
* `stab_norm`: with `J(W*W)` gaining a factor `d = [k+1]` under stabilisation (a split unknot) and `n ↦ n + 1`, the
  normalisation `d^(2−n)` cancels it: `d^(2 − (n+1)) · (d · A) / B = d^(2 − n) · A / B`.
-/

namespace QOU.MTowerF10m

theorem conj_pair {M : Type*} [Monoid M] [StarMul M] (y z w : M) (hy : star y * y = 1) (hz : star z = y) :
    star (y * w * z) * (y * w * z) = y * (star w * w) * z := by
  simp only [star_mul, hz]
  calc y * (star w * star y) * (y * w * z) = y * star w * (star y * y) * w * z := by noncomm_ring
    _ = y * (star w * w) * z := by rw [hy]; noncomm_ring

theorem stab_norm {d A B : ℝ} (hd : d ≠ 0) (n : ℤ) :
    d ^ (2 - (n + 1)) * (d * A) / B = d ^ (2 - n) * A / B := by
  have : d ^ (2 - (n + 1)) * d = d ^ (2 - n) := by
    rw [← zpow_add_one₀ hd]; congr 1; ring
  rw [← mul_assoc, this]

end QOU.MTowerF10m
