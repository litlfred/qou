import Mathlib.AlgebraicGeometry.EllipticCurve.Weierstrass
import Mathlib.Tactic

/-!
# The colour cubic of Bring's surface and its two elliptic curves

`prop:color-elliptic`, the algebraic content, over a general commutative ring where possible:

* **The cubic comes from Bring's equations** (`h3_mem_ideal`): `6 h₃(x₂, x₀, x₁)` lies in the
  ideal of the power sums `p₁, p₂, p₃`, with explicit coefficients; and `F(X, z) = h₃(X, z, 1)`
  (`F_eq_h3`) is the displayed cubic, with `(X − z) F = P(X) − P(z)`, `P(t) = t + t² + t³ + t⁴`
  (`F_difference_quotient`).
* **The colour curve is 50a1** (`h3_to_50a1`, `G50a1_to_h3`, `M_mul_adj`): the integer matrix
  `M` (determinant `25`) carries the 50a1 form to `25 h₃` and `5 M⁻¹` carries `h₃` to `5` times
  the 50a1 form, so the two plane cubics are projectively equivalent wherever `5` is invertible;
  the flex `[−1 : 1 : 0]` of `h₃` goes to `[0 : 5 : 0]` (`flex_to_infinity`). The curve 50a1 has
  `c₄ = 25`, `Δ = −1250 ≠ 0` and `j = −25/2` (`curve50a1_invariants`).
* **Branching** (`disc_F`): the discriminant of `F` in `X` is `−D(z, 1)` with `D` the sextic of
  the statement, and `D(1, 0) = 16`.
* **The fibrewise `j` varies** (`jz_zero`, `jz_two`): `j(E_z) = 128` at `z = 0` and
  `110592/739` at `z = 2`.

No empirical input.
-/

namespace QOU.Brings.ColorEllipticStatement

/-- The complete homogeneous symmetric cubic in three variables. -/
def h3 {R : Type*} [CommRing R] (a b c : R) : R :=
  a ^ 3 + b ^ 3 + c ^ 3 + a ^ 2 * b + a ^ 2 * c + b ^ 2 * a + b ^ 2 * c + c ^ 2 * a + c ^ 2 * b
    + a * b * c

/-- The power sum `p_k = Σ xᵢ^k` on five coordinates. -/
def pSum {R : Type*} [CommRing R] (k : ℕ) (x : Fin 5 → R) : R := ∑ i, x i ^ k

/-- **`h₃(x₂, x₀, x₁)` vanishes on Bring's surface**: it lies in the ideal `(p₁, p₂, p₃)`. -/
theorem h3_mem_ideal {R : Type*} [CommRing R] (x : Fin 5 → R) :
    6 * h3 (x 2) (x 0) (x 1) =
      (x 0 ^ 2 + 2 * x 0 * x 1 + 2 * x 0 * x 2 - x 0 * x 3 - x 0 * x 4 + x 1 ^ 2 + 2 * x 1 * x 2
        - x 1 * x 3 - x 1 * x 4 + x 2 ^ 2 - x 2 * x 3 - x 2 * x 4 - 2 * x 3 ^ 2 + 2 * x 3 * x 4
        - 2 * x 4 ^ 2) * pSum 1 x + 3 * (x 0 + x 1 + x 2) * pSum 2 x + 2 * pSum 3 x := by
  simp only [pSum, Fin.sum_univ_five, h3]; ring

/-- The colour cubic `F(X, z)`. -/
def F {R : Type*} [CommRing R] (X z : R) : R :=
  X ^ 3 + (z + 1) * X ^ 2 + (z ^ 2 + z + 1) * X + (z ^ 3 + z ^ 2 + z + 1)

theorem F_eq_h3 {R : Type*} [CommRing R] (X z : R) : F X z = h3 X z 1 := by
  unfold F h3; ring

theorem F_difference_quotient {R : Type*} [CommRing R] (X z : R) :
    (X - z) * F X z = (X + X ^ 2 + X ^ 3 + X ^ 4) - (z + z ^ 2 + z ^ 3 + z ^ 4) := by
  unfold F; ring

/-- The Weierstrass form of 50a1, `Y²Z + XYZ + YZ² = X³ − XZ² − 2Z³`, as one cubic form. -/
def G50a1 {R : Type*} [CommRing R] (X Y Z : R) : R :=
  Y ^ 2 * Z + X * Y * Z + Y * Z ^ 2 - X ^ 3 + X * Z ^ 2 + 2 * Z ^ 3

/-- `M = ((−1,−1,−3),(−3,2,1),(2,2,1))` carries the 50a1 form to `25 h₃`. -/
theorem h3_to_50a1 {R : Type*} [CommRing R] (a b c : R) :
    G50a1 (-a - b - 3 * c) (-3 * a + 2 * b + c) (2 * a + 2 * b + c) = 25 * h3 a b c := by
  unfold G50a1 h3; ring

/-- `5 M⁻¹ = ((0,−1,1),(1,1,2),(−2,0,−1))` carries `h₃` to `5` times the 50a1 form. -/
theorem G50a1_to_h3 {R : Type*} [CommRing R] (X Y Z : R) :
    h3 (-Y + Z) (X + Y + 2 * Z) (-2 * X - Z) = 5 * G50a1 X Y Z := by
  unfold G50a1 h3; ring

/-- `M · (5 M⁻¹) = 5 I`, coordinate by coordinate. -/
theorem M_mul_adj {R : Type*} [CommRing R] (X Y Z : R) :
    (-(-Y + Z) - (X + Y + 2 * Z) - 3 * (-2 * X - Z) = 5 * X) ∧
    (-3 * (-Y + Z) + 2 * (X + Y + 2 * Z) + (-2 * X - Z) = 5 * Y) ∧
    (2 * (-Y + Z) + 2 * (X + Y + 2 * Z) + (-2 * X - Z) = 5 * Z) := by
  refine ⟨by ring, by ring, by ring⟩

/-- The flex `[−1 : 1 : 0]` lies on `h₃ = 0` and goes to `[0 : 5 : 0] = [0 : 1 : 0]`. -/
theorem flex_to_infinity {R : Type*} [CommRing R] :
    h3 (-1 : R) 1 0 = 0 ∧ ((-(-1) - 1 - 3 * 0 : R) = 0 ∧ (-3 * (-1) + 2 * 1 + 0 : R) = 5 ∧
      (2 * (-1) + 2 * 1 + 0 : R) = 0) := by
  refine ⟨by unfold h3; ring, by ring, by ring, by ring⟩

/-- The curve 50a1, `[a₁, a₂, a₃, a₄, a₆] = [1, 0, 1, −1, −2]`. -/
def curve50a1 : WeierstrassCurve ℚ := ⟨1, 0, 1, -1, -2⟩

/-- **50a1 is non-singular, with `j = −25/2`.** -/
theorem curve50a1_invariants :
    curve50a1.c₄ = 25 ∧ curve50a1.Δ = -1250 ∧ curve50a1.c₄ ^ 3 / curve50a1.Δ = -25 / 2 := by
  have hc : curve50a1.c₄ = 25 := by
    simp [curve50a1, WeierstrassCurve.c₄, WeierstrassCurve.b₂, WeierstrassCurve.b₄]; norm_num
  have hd : curve50a1.Δ = -1250 := by
    simp [curve50a1, WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
      WeierstrassCurve.b₆, WeierstrassCurve.b₈]; norm_num
  refine ⟨hc, hd, ?_⟩
  rw [hc, hd]; norm_num

/-- The binary sextic `D(z, w)`. -/
def D {R : Type*} [CommRing R] (z w : R) : R :=
  16 * z ^ 6 + 24 * z ^ 5 * w + 35 * z ^ 4 * w ^ 2 + 50 * z ^ 3 * w ^ 3 + 35 * z ^ 2 * w ^ 4
    + 24 * z * w ^ 5 + 16 * w ^ 6

/-- The discriminant of the monic cubic `X³ + bX² + cX + d`. -/
def disc3 {R : Type*} [CommRing R] (b c d : R) : R :=
  b ^ 2 * c ^ 2 - 4 * c ^ 3 - 4 * b ^ 3 * d - 27 * d ^ 2 + 18 * b * c * d

/-- **The branch locus**: the discriminant of `F(·, z)` is `−D(z, 1)`, and `D(1, 0) = 16`. -/
theorem disc_F {R : Type*} [CommRing R] (z : R) :
    disc3 (z + 1) (z ^ 2 + z + 1) (z ^ 3 + z ^ 2 + z + 1) = -D z 1 ∧ D (1 : R) 0 = 16 := by
  unfold disc3 D; constructor <;> ring

/-- `j(E_z)` from the depressed cubic `X³ + aX + b`: `1728 · 4a³ / (4a³ + 27b²)`. -/
def jz (z : ℚ) : ℚ :=
  let b := z + 1
  let c := z ^ 2 + z + 1
  let d := z ^ 3 + z ^ 2 + z + 1
  let a := c - b ^ 2 / 3
  let b' := d - b * c / 3 + 2 * b ^ 3 / 27
  1728 * (4 * a ^ 3) / (4 * a ^ 3 + 27 * b' ^ 2)

theorem jz_zero : jz 0 = 128 := by unfold jz; norm_num
theorem jz_two : jz 2 = 110592 / 739 := by unfold jz; norm_num

/-- **`prop:color-elliptic`, the algebraic content.** -/
theorem color_elliptic_statement :
    (∀ {K : Type} [Field K] [CharZero K] (x : Fin 5 → K), pSum 1 x = 0 → pSum 2 x = 0 → pSum 3 x = 0 → h3 (x 2) (x 0) (x 1) = 0)
    ∧ (∀ {R : Type} [CommRing R] (X z : R), F X z = h3 X z 1)
    ∧ (∀ {R : Type} [CommRing R] (a b c : R), G50a1 (-a - b - 3 * c) (-3 * a + 2 * b + c) (2 * a + 2 * b + c) = 25 * h3 a b c)
    ∧ (∀ {R : Type} [CommRing R] (X Y Z : R), h3 (-Y + Z) (X + Y + 2 * Z) (-2 * X - Z) = 5 * G50a1 X Y Z)
    ∧ (curve50a1.c₄ = 25 ∧ curve50a1.Δ = -1250 ∧ curve50a1.c₄ ^ 3 / curve50a1.Δ = -25 / 2)
    ∧ (∀ {R : Type} [CommRing R] (z : R),
        disc3 (z + 1) (z ^ 2 + z + 1) (z ^ 3 + z ^ 2 + z + 1) = -D z 1 ∧ D (1 : R) 0 = 16)
    ∧ (jz 0 = 128 ∧ jz 2 = 110592 / 739) := by
  refine ⟨?_, F_eq_h3, h3_to_50a1, G50a1_to_h3, curve50a1_invariants, disc_F, jz_zero, jz_two⟩
  intro K _ _ x h1 h2 h3'
  have h := h3_mem_ideal x
  rw [h1, h2, h3'] at h
  have : (6 : K) * h3 (x 2) (x 0) (x 1) = 0 := by simpa using h
  rcases mul_eq_zero.mp this with h6 | h6
  · norm_num at h6
  · exact h6

end QOU.Brings.ColorEllipticStatement
