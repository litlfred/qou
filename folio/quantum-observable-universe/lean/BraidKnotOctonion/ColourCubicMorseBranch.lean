import Mathlib.Tactic

/-!
# Every branch point of the colour cubic is a Morse (simple, nondegenerate) branch point

The colour cubic is

  `P(X, z) = X³ + (z+1)X² + (z²+z+1)X + (z³+z²+z+1)`,

with discriminant `Δ(z) = −(16z⁶ + 24z⁵ + 35z⁴ + 50z³ + 35z² + 24z + 16)`. The probe
`colour_cubic_branch_monodromy_probe.py` measures, by analytic continuation, that the monodromy
around each branch point is a transposition of two roots. This file proves the algebraic facts
that make it so, by exact certificates, over every commutative ring of characteristic zero:

* `disc_of_critical` — where two sheets meet (`P = ∂_X P = 0`), `Δ(z) = 0`
  (`Δ = a·P + b·∂_X P`).
* `curve_smooth` — `P`, `∂_X P`, `∂_z P` have no common zero: the affine curve `P = 0` is smooth.
  Certificate: `10 = a·P + b·∂_X P + c·∂_z P`.
* `no_triple_root` — `P`, `∂_X P`, `∂²_X P` have no common zero: no three sheets ever meet.
  Certificate: `20 = a·P + b·∂_X P + c·∂²_X P`.
* `disc_simple_roots` — `Δ` and `Δ′` have no common zero: six distinct branch points.
  Certificate: `8000 = u·Δ + v·Δ′`.
* `morse_branch_point` — at every point of the curve where the projection `(X, z) ↦ z` is
  critical (`P = ∂_X P = 0`), **both** `∂²_X P ≠ 0` and `∂_z P ≠ 0`.

The last is the Morse condition. By the implicit function theorem the curve near such a point is
`z − z₀ = c · (X − a)² + O((X − a)³)` with `c = −∂²_X P / (2 ∂_z P) ≠ 0`: exactly two sheets
meet, quadratically. The local model is `t² = s`, whose monodromy around `s = 0` swaps the two
roots `±√s` and fixes the third sheet. Its algebraic content is proved in
`ColourCubicSquareRootModel` (Puiseux sheets by Hensel's lemma over `R⟦s⟧`; the deck involution
`s ↦ −s` swaps the two sheets through the branch point and fixes the third). What stays cited is
only the archimedean step: that continuing the convergent sheets once around `z₀` acts as
`s ↦ −s`.

So "the shadow of each generator is the transposition of the two colliding sheets" rests on:
these certificates and the algebraic local model (proved), the one archimedean step (classical,
cited), and the identification of the aether connection's shadow with the colour-cubic cover (a
model choice, not proved). The `q = 1` permutation shadow `εP` of `JimboImageTowerPermShadow` is
the corresponding algebraic statement on the Hecke side.

Base ring: `CommRing R` with `CharZero R`; only `10, 20, 8000 ≠ 0` are used.

-- Ref: [arnold1985] V. I. Arnold, S. M. Gusein-Zade, A. N. Varchenko, Singularities of
--      Differentiable Maps, Vol. II (Birkhäuser 1988), Ch. 1 (Picard–Lefschetz formula).
-/

namespace QOU.Brings.ColourCubicMorse

variable {R : Type*} [CommRing R] [CharZero R]

/-- The colour cubic. -/
def P (X z : R) : R := X ^ 3 + (z + 1) * X ^ 2 + (z ^ 2 + z + 1) * X + (z ^ 3 + z ^ 2 + z + 1)

/-- `∂_X P`. -/
def PX (X z : R) : R := 3 * X ^ 2 + 2 * (z + 1) * X + (z ^ 2 + z + 1)

/-- `∂²_X P`. -/
def PXX (X z : R) : R := 6 * X + 2 * (z + 1)

/-- `∂_z P`. -/
def Pz (X z : R) : R := X ^ 2 + (2 * z + 1) * X + (3 * z ^ 2 + 2 * z + 1)

/-- The discriminant `Δ = disc_X P`. -/
def Δ (z : R) : R := -(16 * z ^ 6 + 24 * z ^ 5 + 35 * z ^ 4 + 50 * z ^ 3 + 35 * z ^ 2 + 24 * z + 16)

/-- `Δ′`. -/
def Δ' (z : R) : R := -(96 * z ^ 5 + 120 * z ^ 4 + 140 * z ^ 3 + 150 * z ^ 2 + 70 * z + 24)

omit [CharZero R] in
/-- **Critical values are roots of `Δ`**: `Δ = a·P + b·∂_X P`, so wherever two sheets meet,
`Δ(z) = 0`. -/
theorem disc_of_critical (X z : R) (h0 : P X z = 0) (h1 : PX X z = 0) : Δ z = 0 := by
  unfold P at h0; unfold PX at h1; unfold Δ
  linear_combination (12 * X * z ^ 2 + 6 * X * z + 12 * X - 16 * z ^ 3 - 9 * z ^ 2 - 9 * z - 16) * h0 +
    (-4 * X ^ 2 * z ^ 2 - 2 * X ^ 2 * z - 4 * X ^ 2 + 4 * X * z ^ 3 + X * z ^ 2 + X * z + 4 * X +
      z ^ 3 - 2 * z ^ 2 + z) * h1

/-- **The affine curve `P = 0` is smooth.** -/
theorem curve_smooth (X z : R) (h0 : P X z = 0) (h1 : PX X z = 0) (h2 : Pz X z = 0) : False := by
  have h : (10 : R) = 0 := by
    unfold P at h0; unfold PX at h1; unfold Pz at h2
    linear_combination (-9 * X - 12 * z ^ 2 - 15 * z + 7) * h0 +
      (3 * X ^ 2 + 4 * X * z ^ 2 + 5 * X * z - 2 * X + z ^ 2 - 1) * h1 +
      (3 * X * z + 2 * X + 4 * z ^ 3 + 6 * z ^ 2 + z + 4) * h2
  norm_num at h

/-- **No three sheets meet.** -/
theorem no_triple_root (X z : R) (h0 : P X z = 0) (h1 : PX X z = 0) (h2 : PXX X z = 0) :
    False := by
  have h : (20 : R) = 0 := by
    unfold P at h0; unfold PX at h1; unfold PXX at h2
    linear_combination (90 * X + 42 * z + 60) * h0 +
      (-30 * X ^ 2 - 24 * X * z - 30 * X - 18 * z ^ 2 - 48 * z - 10) * h1 +
      (15 * X * z - 5 * X - 12 * z ^ 3 - 6 * z ^ 2 - 7 * z - 15) * h2
  norm_num at h

/-- **Six distinct branch points**: `Δ` has no repeated root. -/
theorem disc_simple_roots (z : R) (h0 : Δ z = 0) (h1 : Δ' z = 0) : False := by
  have h : (8000 : R) = 0 := by
    unfold Δ at h0; unfold Δ' at h1
    linear_combination (9888 * z ^ 4 + 9288 * z ^ 3 - 2092 * z ^ 2 - 2182 * z - 2342) * h0 +
      (-1648 * z ^ 5 - 1960 * z ^ 4 - 725 * z ^ 3 - 1310 * z ^ 2 + 215 * z + 1228) * h1
  norm_num at h

/-- **Every critical point of the projection is a Morse branch point**: where two sheets meet,
the meeting is quadratic (`∂²_X P ≠ 0`) and the curve is smooth (`∂_z P ≠ 0`). -/
theorem morse_branch_point (X z : R) (h0 : P X z = 0) (h1 : PX X z = 0) :
    PXX X z ≠ 0 ∧ Pz X z ≠ 0 :=
  ⟨fun h2 => no_triple_root X z h0 h1 h2, fun h2 => curve_smooth X z h0 h1 h2⟩

end QOU.Brings.ColourCubicMorse
