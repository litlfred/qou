import QOU.StandardModel.TwoPhotonExchange

/-!
# The weight of "nothing happens" belongs to the photon

In `H₃(q)`, with its basis of positive words `1, T₀, T₁, T₀T₁, T₁T₀, T₀T₁T₀`, the coefficient of
`1` is a trace.

* `ce_mul_comm`: the coefficient of `1` in `x y` and in `y x` is the same.
* `ce_conj`: conjugation, by a braid or by any invertible element, does not change it.
* `ce_passage`: for the passage with weights `M` it is `M₀₀ - h M₀₁`.
* `photon_scale`: if a passage is `r` times a conjugate of another, these coefficients differ by
  the factor `r`. So `γ(φ') = r u γ(φ) u⁻¹` forces `r = 1`.

-- Ref: [iwahori1964] https://doi.org/10.15083/00039809
-- Ref: [leitner2026] def:photon-chart, prop:photon-chart-coordinates
-/

set_option autoImplicit false

namespace QOU.StandardModel.PhotonScale

open QOU.TwoPhotonExchange
open QOU.TwoPhotonExchange.H3Elem

variable {R : Type*} [CommRing R] (h : R)

/-- **The coefficient of `1` is a trace on `H₃(q)`.** -/
theorem ce_mul_comm (x y : H3Elem R) : (mul h x y).ce = (mul h y x).ce := by
  dsimp [mul, mulT0, mulT1, add, smul]; ring

/-- **Conjugation does not change the coefficient of `1`.** Here `v` is the inverse of `u`. -/
theorem ce_conj {u v : H3Elem R} (e : mul h v u = one) (x : H3Elem R) :
    (mul h (mul h u x) v).ce = x.ce := by
  rw [ce_mul_comm, ← mul_assoc_h3, e, one_mul_h3]

/-- The passage with weights `M` in `H₃(q)`: `M i j` is the weight of `σ₀ ^ i σ₁ ^ (-j)`. -/
def passage (M : Fin 2 → Fin 2 → R) : H3Elem R :=
  add (smul (M 0 0) one) (add (smul (M 1 0) T0)
    (add (smul (M 0 1) (T1inv h)) (smul (M 1 1) (vertex h))))

theorem ce_passage (M : Fin 2 → Fin 2 → R) : (passage h M).ce = M 0 0 - h * M 0 1 := by
  dsimp [passage, vertex, evalWord, mul, mulT0, mulT1, add, smul, one, T0, T1inv]; ring

/-- **The weight of "nothing happens" belongs to the photon, up to its scale.** If a passage is
`r` times a conjugate of another, the weights `M₀₀ - h M₀₁` differ by the factor `r`. -/
theorem photon_scale {u v : H3Elem R} (huv : mul h v u = one) (r : R) (M N : Fin 2 → Fin 2 → R)
    (e : passage h N = smul r (mul h (mul h u (passage h M)) v)) :
    N 0 0 - h * N 0 1 = r * (M 0 0 - h * M 0 1) := by
  rw [← ce_passage, ← ce_passage, e, ← ce_conj h huv (passage h M)]
  rfl

end QOU.StandardModel.PhotonScale
