import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeTable.CoshLSqMul
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeTable.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeTable.SplitSinA
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeTable.SplitSinAb
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeTable.SplitSinB

/-!
# The six edge lengths at a critical point: `edge_core'`

A step of `EdgeTable.lean`.

Archimedean step: T3 edge_core'
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real TruncatedChain

/-- `edge_core` with the logarithms expanded. -/
theorem edge_core' {a b : Fin 4 → ℝ} (h : Split a b) (hcrit : Crit a b) {X : Fin 6 → ℝ}
    (hX : Signs X) (i i' k l m m' : Fin 4) (n : Fin 4) (hii : i ≠ i') {v : ℝ}
    (ha : ∑ i, a i = a k + a l + (a i + a i')) (hb : ∑ j, b j = b m + b m' + (b n + b 3))
    (hap : ∏ i, sin (a i) = sin (a k) * sin (a l) * (sin (a i) * sin (a i')))
    (hbp : ∏ j, sin (b j) = sin (b m) * sin (b m') * (sin (b n) * sin (b 3)))
    (hP : a k + a l + (b m + b m') = π + 2 * π * v) (hv : |v| < 1 / 2)
    (hG₁ : gcof X i i =
      1 - (-cos (a k + a l + (b m + b m'))) ^ 2 - (-cos (a i' + a l + (b n + b m'))) ^ 2 -
      (-cos (a i' + a k + (b n + b m))) ^ 2 -
        2 * -cos (a k + a l + (b m + b m')) * -cos (a i' + a l + (b n + b m')) *
          -cos (a i' + a k + (b n + b m)))
    (hG₂ : gcof X i' i' =
      1 - (-cos (a k + a l + (b m + b m'))) ^ 2 - (-cos (a i + a k + (b n + b m'))) ^ 2 -
      (-cos (a i + a l + (b n + b m))) ^ 2 -
        2 * -cos (a k + a l + (b m + b m')) * -cos (a i + a k + (b n + b m')) *
          -cos (a i + a l + (b n + b m)))
    (hC : gcof X i i' = (-cos (a i + a k + (b n + b m')) +
          -cos (a k + a l + (b m + b m')) * -cos (a i + a l + (b n + b m))) *
        (-cos (a i' + a k + (b n + b m)) +
          -cos (a k + a l + (b m + b m')) * -cos (a i' + a l + (b n + b m'))) +
      (1 - (-cos (a k + a l + (b m + b m'))) ^ 2) *
        (-cos (a i + a l + (b n + b m)) * -cos (a i' + a l + (b n + b m')) +
          -cos (a i + a i' + (b m + b m')))) :
    2 * |v| * log (expNeg X i i') =
      v * (ls (a k + b m) + ls (a l + b m') + ls (a k + b m') + ls (a l + b m) +
        2 * (ls (a i) + ls (a i')) -
        (ls (a i + b n) + ls (a i' + b 3) + ls (a i + b 3) + ls (a i' + b n)) -
        2 * (ls (b m) + ls (b m'))) := by
  obtain ⟨hs, hs1, hsc⟩ := expNeg_eq hX hii
  have hsum : a k + a l + (b m + b m') + (a i + a i' + (b n + b 3)) = 2 * π := by
    linarith [h.2.2.2]
  have hcr : sin (a k) * sin (a l) * (sin (a i) * sin (a i')) =
      sin (b m) * sin (b m') * (sin (b n) * sin (b 3)) := by rw [← hap, ← hbp]; exact hcrit
  have key := edge_core hsum (h.sin_a k) (h.sin_a l) (h.sin_b m) (h.sin_b m') (h.sin_a i)
    (h.sin_a i') (h.sin_b n) (h.sin_b 3) (h.sin_ab k m) (h.sin_ab l m') (h.sin_ab k m')
    (h.sin_ab l m) (h.sin_ab i n) (h.sin_ab i' 3) (h.sin_ab i 3) (h.sin_ab i' n) hcr hs hs1 hsc
    hP hv (coshL_sq_mul hX i i') hG₁ hG₂ hC
  rw [← key, log_mul (mul_pos (h.sin_ab k m) (h.sin_ab l m')).ne'
      (mul_pos (h.sin_ab k m') (h.sin_ab l m)).ne', log_mul (h.sin_ab k m).ne' (h.sin_ab l m').ne',
    log_mul (h.sin_ab k m').ne' (h.sin_ab l m).ne', log_mul (h.sin_a i).ne' (h.sin_a i').ne',
    log_mul (mul_pos (h.sin_ab i n) (h.sin_ab i' 3)).ne'
      (mul_pos (h.sin_ab i 3) (h.sin_ab i' n)).ne', log_mul (h.sin_ab i n).ne' (h.sin_ab i' 3).ne',
    log_mul (h.sin_ab i 3).ne' (h.sin_ab i' n).ne', log_mul (h.sin_b m).ne' (h.sin_b m').ne']
  simp only [ls]; ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
