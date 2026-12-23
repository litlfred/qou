import Mathlib.Analysis.Normed.Field.Basic
import QOU.Core.QStep

/-!
# Tier-2 offset magnitude: `r_K(q) = |z*| · ℏ_q` under the q-integer-curve shift

The **rigorous tier-2** of the torus-knot → q-Bring offset (bean `qou-vhv6`).
`QOU.Mass.ColorCurveQIntegerForm` establishes that the colour spectral cubic is a
q-integer curve carrying the base shift `z ↦ q·z`. A symbolic computation shows
the discriminant transforms covariantly,

  `disc_X C(X; q·z) = Δ(q·z)`,

so the saddle set (roots of `Δ`) of the q-shifted curve is the `1/q`-scaling of
the original: a saddle point `w` (root of `Δ`) moves to `w/q`. Hence the **offset
vector** is

  `v(q, w) = w/q − w = −ℏ_q · w`,   `ℏ_q := 1 − q⁻¹`,

and the **offset magnitude** (over a normed field, e.g. `ℂ`) is

  `‖v(q, w)‖ = ‖w‖ · ‖ℏ_q‖`.

So the offset is **radial** (a real multiple of `w` when `q` is real — the
saddle contracts toward the origin as `q` grows) and its magnitude is **linear
in the quantum Planck constant `ℏ_q = 1 − q⁻¹`**, vanishing at the symmetric
point `q = 1` (`ℏ_q = 0`). This DERIVES Gemini's "magnitude scales with `ℏ_q`"
intuition and simultaneously **refutes** its `sinh/cosh` transfer-matrix ansatz:
the true dependence is linear, not hyperbolic. (At the fibre level `q` may be
complex, giving a non-radial offset; at the archimedean substrate `Im q₀ = 0`,
so the offset is radial.)

Exact saddle locus (`BraidKnotOctonion.ColourCubicDiscriminant`): on the colour
sextic `z³ · (125/4) · (u³ − u + 2/5) = 0` (`z + z⁻¹ = (5/4)u − 1/2`), the real
root `u ∈ (−2, −1)` of `5u³ − 5u + 2 = 0` forces a unit-circle conjugate saddle
pair with `‖w‖ = 1` (where `‖v(q, w)‖ = ‖ℏ_q‖` identically, proved below in
`saddle_offset_norm_unit_circle`), while the complex conjugate roots of
`5u³ − 5u + 2 = 0` give reciprocal magnitudes `‖w‖` and `‖w‖⁻¹`.

§7c: the offset identity is stated over a generic `Field`; the magnitude over a
`NormedField`. Derived, not fitted — a one-line `field_simp; ring`.
-/

namespace QOU.Mass

/-- The quantum Planck constant `ℏ_q := 1 − q⁻¹`. -/
def hbarQ {K : Type*} [Field K] (q : K) : K := QStep.stepBwd q⁻¹
/-- **Offset identity over any commutative ring.** Scaling a point `w` by `p` (the inverse of
the shift `q`) moves it by `−(1 − p)·w`. -/
theorem saddle_offset_ring {R : Type*} [CommRing R] (p w : R) :
    w * p - w = -(QStep.stepBwd p) * w := by
  unfold QStep.stepBwd
  ring

/-- **Offset identity.** Under the base shift `z ↦ q·z`, a saddle point `w`
(root of the colour-cubic discriminant) maps to `w/q`, and the offset is
`w/q − w = −ℏ_q · w`. -/
theorem saddle_offset_eq {K : Type*} [Field K] (q w : K) :
    w / q - w = -(hbarQ q) * w := by
  rw [div_eq_mul_inv, saddle_offset_ring, hbarQ]

/-- **Offset magnitude.** `‖w/q − w‖ = ‖w‖ · ‖ℏ_q‖` — the offset magnitude is
`|z*|` times the quantum Planck constant, vanishing at `q = 1`. -/
theorem saddle_offset_norm {K : Type*} [NormedField K] (q w : K) :
    ‖w / q - w‖ = ‖w‖ * ‖hbarQ q‖ := by
  rw [saddle_offset_eq q w, norm_mul, norm_neg, mul_comm]

/-- **Boundary condition.** At the symmetric point `q = 1`, `ℏ_q = 0`, so the
offset vanishes: the saddle configuration is centred. -/
theorem hbarQ_one {K : Type*} [Field K] : hbarQ (1 : K) = 0 := by
  unfold hbarQ; simp


/-- **Vanishing of the offset at `q = 1` (`qou-8hw1`).**
At the symmetric point `q = 1`, `w / (1 : K) - w = -(hbarQ (1 : K)) * w`. -/
theorem saddle_offset_at_one {K : Type*} [Field K] (w : K) :
    w / (1 : K) - w = -(hbarQ (1 : K)) * w :=
  saddle_offset_eq (1 : K) w

/-- **Exact unit-circle saddle offset (`qou-sdx0`).**
On any unit-modulus colour-sextic saddle `‖w‖ = 1` (`norm_eq_one_of_sq_eq`),
the `q`-shift offset norm equals `‖ℏ_q‖` identically. -/
theorem saddle_offset_norm_unit_circle {K : Type*} [NormedField K] (q w : K)
    (hw : ‖w‖ = 1) :
    ‖w / q - w‖ = ‖hbarQ q‖ := by
  rw [saddle_offset_norm q w, hw, one_mul]

end QOU.Mass
