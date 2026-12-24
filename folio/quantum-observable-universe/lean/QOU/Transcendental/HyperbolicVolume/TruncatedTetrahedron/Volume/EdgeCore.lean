import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeLog

/-!
# The edge length in the angles at a critical point

Eight angles with sum `2π` are split into two groups of four, so that each sum of an angle of the
first group and one of the second is less than `π`, and the products of the sines over the two
groups are equal. Then the length of an edge is a logarithm of sines of these angles and of their
sums.

Archimedean step: T3 edge_core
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

/-- **The edge length at a critical point, in the eight angles.** -/
theorem edge_core {x y z w x' y' z' w' : ℝ}
    (hsum : x + y + (z + w) + (x' + y' + (z' + w')) = 2 * π)
    (px : 0 < sin x) (py : 0 < sin y) (pz : 0 < sin z) (pw : 0 < sin w)
    (px' : 0 < sin x') (py' : 0 < sin y') (pz' : 0 < sin z') (pw' : 0 < sin w')
    (h1 : 0 < sin (x + z)) (h2 : 0 < sin (y + w)) (h3 : 0 < sin (x + w)) (h4 : 0 < sin (y + z))
    (h1' : 0 < sin (x' + z')) (h2' : 0 < sin (y' + w')) (h3' : 0 < sin (x' + w'))
    (h4' : 0 < sin (y' + z'))
    (hcrit : sin x * sin y * (sin x' * sin y') = sin z * sin w * (sin z' * sin w'))
    {s c v G₁ G₂ C : ℝ} (hs : 0 < s) (hs1 : s ≤ 1) (hsc : s ^ 2 + 1 = 2 * s * c)
    (hP : x + y + (z + w) = π + 2 * π * v) (hv : |v| < 1 / 2) (hc : c ^ 2 * (G₁ * G₂) = C ^ 2)
    (hG₁ : G₁ = 1 - (-cos (x + y + (z + w))) ^ 2 - (-cos (y' + y + (z' + w))) ^ 2 -
      (-cos (y' + x + (z' + z))) ^ 2 -
        2 * -cos (x + y + (z + w)) * -cos (y' + y + (z' + w)) * -cos (y' + x + (z' + z)))
    (hG₂ : G₂ = 1 - (-cos (x + y + (z + w))) ^ 2 - (-cos (x' + x + (z' + w))) ^ 2 -
      (-cos (x' + y + (z' + z))) ^ 2 -
        2 * -cos (x + y + (z + w)) * -cos (x' + x + (z' + w)) * -cos (x' + y + (z' + z)))
    (hC : C = (-cos (x' + x + (z' + w)) +
          -cos (x + y + (z + w)) * -cos (x' + y + (z' + z))) *
        (-cos (y' + x + (z' + z)) + -cos (x + y + (z + w)) * -cos (y' + y + (z' + w))) +
      (1 - (-cos (x + y + (z + w))) ^ 2) *
        (-cos (x' + y + (z' + z)) * -cos (y' + y + (z' + w)) + -cos (x' + y' + (z + w)))) :
    v * (log (sin (x + z) * sin (y + w) * (sin (x + w) * sin (y + z))) +
        2 * log (sin x' * sin y') -
        log (sin (x' + z') * sin (y' + w') * (sin (x' + w') * sin (y' + z'))) -
        2 * log (sin z * sin w)) = 2 * |v| * log s := by
  obtain ⟨i1, i2⟩ := edge_identity hsum hcrit
  have hZ := cot_sum_pos px py pz pw px' py' pz' pw' h1 h2 h1' h2' hcrit
  rw [cofactor_angles hsum] at hC
  have e1 : G₁ = -(4 * (sin (x' + w') * sin (y' + z') * (sin (x + z) * sin (y + w)))) := by
    have := diagonal_angles ((x + y + (z + w)) / 2) ((y' + y + (z' + w)) / 2)
      ((y' + x + (z' + z)) / 2)
    rw [mul_div_cancel₀ _ (two_ne_zero' ℝ), mul_div_cancel₀ _ (two_ne_zero' ℝ),
      mul_div_cancel₀ _ (two_ne_zero' ℝ),
      show (x + y + (z + w)) / 2 + (y' + y + (z' + w)) / 2 + (y' + x + (z' + z)) / 2 =
        2 * π - (x' + w') by linarith, sin_two_pi_sub,
      show (y' + y + (z' + w)) / 2 + (y' + x + (z' + z)) / 2 - (x + y + (z + w)) / 2 = y' + z' by
        ring,
      show (x + y + (z + w)) / 2 + (y' + x + (z' + z)) / 2 - (y' + y + (z' + w)) / 2 = x + z by
        ring,
      show (x + y + (z + w)) / 2 + (y' + y + (z' + w)) / 2 - (y' + x + (z' + z)) / 2 = y + w by
        ring] at this
    rw [hG₁, this]; ring
  have e2 : G₂ = -(4 * (sin (y' + w') * sin (x' + z') * (sin (x + w) * sin (y + z)))) := by
    have := diagonal_angles ((x + y + (z + w)) / 2) ((x' + x + (z' + w)) / 2)
      ((x' + y + (z' + z)) / 2)
    rw [mul_div_cancel₀ _ (two_ne_zero' ℝ), mul_div_cancel₀ _ (two_ne_zero' ℝ),
      mul_div_cancel₀ _ (two_ne_zero' ℝ),
      show (x + y + (z + w)) / 2 + (x' + x + (z' + w)) / 2 + (x' + y + (z' + z)) / 2 =
        2 * π - (y' + w') by linarith, sin_two_pi_sub,
      show (x' + x + (z' + w)) / 2 + (x' + y + (z' + z)) / 2 - (x + y + (z + w)) / 2 = x' + z' by
        ring,
      show (x + y + (z + w)) / 2 + (x' + y + (z' + z)) / 2 - (x' + x + (z' + w)) / 2 = y + z by
        ring,
      show (x + y + (z + w)) / 2 + (x' + x + (z' + w)) / 2 - (x' + y + (z' + z)) / 2 = x + w by
        ring] at this
    rw [hG₂, this]; ring
  rw [← hC] at i1
  have hN := mul_pos (mul_pos h1 h2) (mul_pos h3 h4)
  have hM := mul_pos (mul_pos h1' h2') (mul_pos h3' h4')
  have hZ' := mul_pos (mul_pos (mul_pos px' py') (mul_pos pz pw)) hZ
  have hcc : c ^ 2 * (16 * ((sin (x + z) * sin (y + w) * (sin (x + w) * sin (y + z))) *
      (sin (x' + z') * sin (y' + w') * (sin (x' + w') * sin (y' + z'))))) = C ^ 2 := by
    rw [← hc, e1, e2]; ring
  exact edge_log hN hM (mul_pos px' py') (mul_pos pz pw) hZ' i1 i2 hcc hs hs1 hsc rfl hP hv

end QOU.HyperbolicVolume.TruncatedTetrahedron
