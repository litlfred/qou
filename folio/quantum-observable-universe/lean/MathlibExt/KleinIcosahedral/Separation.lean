/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.

# The factorisation that separates icosahedral orbits

`separation` factors `face(p)³ vtx(q)⁵ - face(q)³ vtx(p)⁵` into six factors, over any
commutative ring with an element `z` for which `z⁴ + z³ + z² + z + 1 = 0`. Each factor vanishes
when `q` is the image of `p` under some of the sixty icosahedral rotations, so the ratio of
`face³` to `vtx⁵` takes the same value at two points only when they lie in one orbit.

Source: F. Klein, *Lectures on the Icosahedron* (1884), [klein1888].
-/
import MathlibExt.KleinIcosahedral.Forms

namespace KleinIcosahedral

variable {R : Type*} [CommRing R]

/-- `face(p)³ vtx(q)⁵ - face(q)³ vtx(p)⁵` is a product of six factors. The first compares the
dihedral invariants of `p` and `q`; the other five compare those of `T Sᵇ p` and `q`. -/
theorem separation {z : R} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0) (x y X Y : R) :
    face x y ^ 3 * vtx X Y ^ 5 - face X Y ^ 3 * vtx x y ^ 5
      = (dA x y * dB X Y - dB x y * dA X Y)
        * (turned x y (dA X Y) (dB X Y)
          * turned (z * x) y (dA X Y) (dB X Y)
          * turned (z ^ 2 * x) y (dA X Y) (dB X Y)
          * turned (z ^ 3 * x) y (dA X Y) (dB X Y)
          * turned (z ^ 4 * x) y (dA X Y) (dB X Y)) := by
  have h5 : z ^ 5 = 1 := by linear_combination (z - 1) * hz
  have hv : ∀ x y : R, vtx x y ^ 5 = dB x y * (dA x y + 11 * dB x y) ^ 5 := by
    intro x y; unfold vtx dA dB; ring
  have hf : ∀ x y : R, face x y = -(dA x y ^ 2 - 228 * dA x y * dB x y + 496 * dB x y ^ 2) := by
    intro x y; unfold face dA dB; ring
  rw [hv, hv, hf, hf]
  generalize dA X Y = A
  generalize dB X Y = B
  set c0 := (A + 11 * B) * (x ^ 10 - y ^ 10) + (11 * A - 504 * B) * (x ^ 5 * y ^ 5)
  set c1 := 5 * (A - 14 * B) * (y ^ 5 - 3 * x ^ 5)
  set c2 := -5 * (A + 36 * B) * (y ^ 5 + 2 * x ^ 5)
  set c3 := 5 * (A + 36 * B) * (x ^ 5 - 2 * y ^ 5)
  set c4 := 5 * (A - 14 * B) * (x ^ 5 + 3 * y ^ 5)
  have ht : ∀ w : R, w ^ 5 = 1 → turned (w * x) y A B
      = -(c0 + x * y ^ 4 * c1 * w + x ^ 2 * y ^ 3 * c2 * w ^ 2 + x ^ 3 * y ^ 2 * c3 * w ^ 3
        + x ^ 4 * y * c4 * w ^ 4) := by
    intro w hw
    have e1 : (w * x) ^ 5 = x ^ 5 := by rw [mul_pow, hw, one_mul]
    have e2 : (w * x) ^ 10 = x ^ 10 := by
      calc _ = ((w * x) ^ 5) ^ 2 := by ring
        _ = _ := by rw [e1]; ring
    unfold turned
    rw [e1, e2]
    ring
  have t1 := ht z h5
  have t2 := ht (z ^ 2) (by linear_combination (z ^ 5 + 1) * h5)
  have t3 := ht (z ^ 3) (by linear_combination (z ^ 10 + z ^ 5 + 1) * h5)
  have t4 := ht (z ^ 4) (by linear_combination (z ^ 15 + z ^ 10 + z ^ 5 + 1) * h5)
  have t0 := ht 1 (one_pow 5)
  rw [one_mul] at t0
  have r6 : z ^ 6 = z := by linear_combination z * h5
  have r8 : z ^ 8 = z ^ 3 := by linear_combination z ^ 3 * h5
  have r9 : z ^ 9 = z ^ 4 := by linear_combination z ^ 4 * h5
  have r12 : z ^ 12 = z ^ 2 := by linear_combination (z ^ 7 + z ^ 2) * h5
  have r16 : z ^ 16 = z := by linear_combination (z ^ 11 + z ^ 6 + z) * h5
  rw [t0, t1, t2, t3, t4]
  simp only [← pow_mul, Nat.reduceMul, r6, r8, r9, r12, r16, one_pow, mul_one]
  have hn := norm_five hz c0 (x * y ^ 4 * c1) (x ^ 2 * y ^ 3 * c2) (x ^ 3 * y ^ 2 * c3)
    (x ^ 4 * y * c4)
  have neg5 : ∀ a b c d e : R, -a * -b * -c * -d * -e = -(a * b * c * d * e) := by
    intro a b c d e; ring
  rw [neg5, hn]
  simp only [c0, c1, c2, c3, c4, dA, dB]
  ring

end KleinIcosahedral
