import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeLog

/-!
# The edge length in the angles at a critical point: `cot_sum_pos`

A step of `EdgeCore.lean`.

Archimedean step: T3 cot_sum_pos
-/

set_option autoImplicit false

open Real

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

/-- The sum of the cotangents, multiplied by the product of the sines, is positive. -/
theorem cot_sum_pos {x y z w x' y' z' w' : ℝ}
    (px : 0 < sin x) (py : 0 < sin y) (pz : 0 < sin z) (pw : 0 < sin w)
    (px' : 0 < sin x') (py' : 0 < sin y') (pz' : 0 < sin z') (pw' : 0 < sin w')
    (h1 : 0 < sin (x + z)) (h2 : 0 < sin (y + w)) (h3 : 0 < sin (x' + z'))
    (h4 : 0 < sin (y' + w'))
    (hcrit : sin x * sin y * (sin x' * sin y') = sin z * sin w * (sin z' * sin w')) :
    0 < sin z' * sin w' * sin (z + w) + sin x' * sin y' * sin (x + y) +
          sin x * sin y * sin (x' + y') + sin z * sin w * sin (z' + w') := by
  have e : sin z' * sin w' * sin (z + w) + sin x' * sin y' * sin (x + y) +
          sin x * sin y * sin (x' + y') + sin z * sin w * sin (z' + w') =
      sin x * sin y * (sin x' * sin y') * (sin (x + z) / (sin x * sin z) +
        sin (y + w) / (sin y * sin w) + sin (x' + z') / (sin x' * sin z') +
          sin (y' + w') / (sin y' * sin w')) := by
    have q : ∀ a b : ℝ, 0 < sin a → 0 < sin b →
        sin (a + b) / (sin a * sin b) = cos a / sin a + cos b / sin b := by
      intro a b ha hb
      rw [sin_add]; field_simp; ring
    rw [q _ _ px pz, q _ _ py pw, q _ _ px' pz', q _ _ py' pw']
    have e1 : sin x' * sin y' * sin (x + y) + sin x * sin y * sin (x' + y') =
        sin x * sin y * (sin x' * sin y') * (cos x / sin x + cos y / sin y + cos x' / sin x' +
          cos y' / sin y') := by
      rw [sin_add, sin_add]; field_simp; ring
    have e2 : sin z' * sin w' * sin (z + w) + sin z * sin w * sin (z' + w') =
        sin z * sin w * (sin z' * sin w') * (cos z / sin z + cos w / sin w + cos z' / sin z' +
          cos w' / sin w') := by
      rw [sin_add, sin_add]; field_simp; ring
    rw [← hcrit] at e2
    linear_combination e1 + e2
  rw [e]
  exact mul_pos (mul_pos (mul_pos px py) (mul_pos px' py')) (add_pos (add_pos (add_pos
    (div_pos h1 (mul_pos px pz)) (div_pos h2 (mul_pos py pw))) (div_pos h3 (mul_pos px' pz')))
      (div_pos h4 (mul_pos py' pw')))

end QOU.HyperbolicVolume.TruncatedTetrahedron
