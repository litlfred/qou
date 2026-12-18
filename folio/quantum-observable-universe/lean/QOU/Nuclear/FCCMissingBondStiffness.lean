import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Quadrupole stiffness of the FCC missing-bond surface, large-`A` limit

The offset-averaged number of missing nearest-neighbour bonds of a large drop `Ω` cut from
the FCC lattice is, to leading order in the size, proportional to

  `F(Ω) = Σ_d P(Ω, d)`,

the sum over the six nearest-neighbour axes `d` (the directions `(±1, ±1, 0)` and their
permutations, up to sign) of the area `P(Ω, d)` of the shadow of `Ω` on the plane `d⊥`.
This file proves, ring-first, the second-order behaviour of `F` for two families.

**1. About the ball** (`F` on `r(x) = R (1 + c b² + b P(u·x) + b² E(u·x))`,
`P(t) = 3t² − 1 = 2 P₂(t)`, so `α₂ = 2b`; `E` an optional second-order `ℓ = 2, 4` content).

* `shadow_jet`: the second-order jet of the shadow integrand `(1 + φ)² + ψ²`.
* For any `CircleMean` (a functional with the moment law of the mean of `1, C², C⁴` over a
  great circle, `8 J(a₀, a₂, a₄) = 8a₀ + 4a₂ + 3a₄`): the per-axis coefficients
  `shadow_b0`, `shadow_b1`, `shadow_b2` (the last at fixed volume `5c + 4 = 0`), and the
  `ℓ = 2, 4` contents `shadow_P2_content`, `shadow_P4_content`.
* Six-axis sums (homogeneous in the axis `u = (x, y, z)`, `n = x² + y² + z²`,
  `S = x⁴ + y⁴ + z⁴`, so no normalisation and no fraction): `six_axis_linear` (the first-order
  term vanishes for every axis: the six directions form a 2-design), `six_axis_quadratic`,
  `six_axis_P4`.
* `stiffness_closed_form`: `160 n² Σ_d m₂(d) = 834 n² + 1170 S + e (1260 n² − 2100 S)`, i.e.
  `κ(u) = F''/F = 4/5 + ((39 − 70 e)/64)(S/n² − 3/5)` (`α₂`-derivatives), with `e` the
  `P₄`-content of the shape in units of `b² · 8P₄`. The Bohr–Wheeler (Legendre) family is
  `e = 0`: `κ = 4/5 + (39/64) K₄(u)`; the volume-preserving spheroid is `e = 27/70`:
  `κ = 4/5 + (3/16) K₄(u)` (`spheroid_P4_content`).
* `stiffness_axes`: the three values `167/160`, `473/640`, `51/80` along ⟨100⟩, ⟨110⟩, ⟨111⟩
  (cleared of denominators), and `lebedev26_average`: the Lebedev-26 weighted average is the
  isotropic `4/5` of Bohr–Wheeler.

**2. About the Wulff shape.** The Wulff shape of `h(ν) = Σ_d |d·ν|` is the zonotope
`W = Σ_d [−d, d]` (the truncated octahedron), and `P(TW, d) = 4 Σ_{i<j} |det(g_i, g_j, T⁻¹d)|`
for `det T = 1`. Under the volume-preserving stretch `T_x` along `u` the first-order change of
`T⁻¹ d` is `M d`, `M = n I − 3 u uᵀ` (times `x / n`). The integer sums
`wulff_sphere_value`, `wulff_smooth_part`, `wulff_cusp_*` show: the smooth part of the first
variation is `0` (the Wulff shape is stationary), and the triples with `det(g_i, g_j, d) = 0`
leave a cusp `Σ |det(g_i, g_j, M d)| = 72, 96, 144` against `F(W) ∝ 96`, i.e.
`F(T W)/F(W) = 1 + s(u) |α₂| + O(α₂²)` with `s = 3/8, 1/4, 1/4` along ⟨100⟩, ⟨110⟩, ⟨111⟩.

## What is cited, not proved here

* Matheron: the offset average of the missing-bond count is `n Σ_e vol(Ω ∖ (Ω − e))`, and the
  covariogram slope is the shadow area, `vol(Ω ∖ (Ω − e)) = |e| P(Ω, ê) + O(|e|³/R)`.
* Cauchy's planar area `½ ∮ (h² − h_θ²) dθ` for a support function `h`, and the support function
  of the drop to second order, `h = R (1 + φ + ½ |∇φ|²)`; together they make the shadow area the
  circle mean of `(1 + φ)² + ψ²`, `ψ` the derivative of `φ` normal to the great circle.
* For the Wulff part: the Wulff shape of the support function of a convex body is that body,
  so the Wulff shape of `Σ_d |d·ν|` is the zonotope `Σ_d [−d, d]`; and the shadow of a zonotope
  with generators `g_i` on `v̂⊥` has area `Σ_{i<j} |det(g_i, g_j, v̂)|` ([schneider2014]).
* The one-sided derivative of `|a + b x + O(x²)|` at `0` is `± sign(a) b` if `a ≠ 0` and `|b|` on
  both sides if `a = 0`. (The circle mean `(1/2π) ∮` being a `CircleMean` is proved, in
  `QOU.Transcendental.Nuclear.FCCMissingBondStiffness`.)

-- Ref: [matheron1975] G. Matheron, "Random Sets and Integral Geometry", Wiley (1975), §4.3.
-- Ref: [schneider2014] R. Schneider, "Convex Bodies: The Brunn–Minkowski Theory", 2nd ed.,
--   CUP (2014), §§1.7, 5.3, 10.9 (support functions, mixed areas, projection bodies).
-- Ref: [bohr-wheeler1939] N. Bohr and J. A. Wheeler, Phys. Rev. 56 (1939) 426.
-- Ref: [mackenzie-moore-nicholas1962] J. K. Mackenzie, A. J. W. Moore and J. F. Nicholas,
--   "Bonds broken at atomically flat crystal surfaces", J. Phys. Chem. Solids 23 (1962) 185.
-/

namespace QOU.Nuclear.FCCMissingBondStiffness

variable {R : Type*} [CommRing R]

/-! ## 1. About the ball -/

section Jet

/-- **Shadow integrand jet.** With `b³ = 0`, `φ = c b² + b P + b² E` and `ψ = b Q`,
`(1 + φ)² + ψ² = 1 + 2 b P + b² (2c + 2E + P² + Q²)`. -/
theorem shadow_jet {b : R} (hb : b ^ 3 = 0) (c P E Q : R) :
    (1 + c * b ^ 2 + b * P + b ^ 2 * E) ^ 2 + (b * Q) ^ 2
      = 1 + 2 * b * P + b ^ 2 * (2 * c + 2 * E + P ^ 2 + Q ^ 2) := by
  linear_combination (b * (c + E) ^ 2 + 2 * P * (c + E)) * hb

/-- On the great circle `ν = cos θ · w + sin θ · w'` (`w` the unit vector of `u` in `d⊥`,
`σ = |u − (u·d) d|²`, `γ = (u·d)²`, `C = cos θ`): `P(u·ν) = 3σC² − 1` and the normal derivative
is `Q = 6 (u·ν)(u·d)`, so `Q² = 36 σ γ C²`. The `b²` coefficient with `E = 0` is the even
quartic `(2c + 1) + (36σγ − 6σ) C² + 9σ² C⁴` in `C`. -/
theorem shadow_b2_quartic (c σ γ C : R) :
    2 * c + 2 * 0 + (3 * σ * C ^ 2 - 1) ^ 2 + 36 * σ * γ * C ^ 2
      = (2 * c + 1) + (36 * σ * γ - 6 * σ) * C ^ 2 + 9 * σ ^ 2 * C ^ 4 := by ring

end Jet

/-- A **circle mean** on even quartics in `C = cos θ`: a functional `J (a₀, a₂, a₄)`, standing
for `(1/2π) ∮ (a₀ + a₂ C² + a₄ C⁴) dθ`, with the moment law `8 J = 8a₀ + 4a₂ + 3a₄`
(moments `1, 1/2, 3/8`), cleared of denominators. -/
structure CircleMean (R : Type*) [CommRing R] where
  /-- The mean of `a₀ + a₂ C² + a₄ C⁴` over the circle. -/
  J : R → R → R → R
  /-- The moment law. -/
  law : ∀ a₀ a₂ a₄ : R, 8 * J a₀ a₂ a₄ = 8 * a₀ + 4 * a₂ + 3 * a₄

namespace CircleMean

variable (M : CircleMean R)

/-- The ball: the shadow is a disc, `8 J(1) = 8`. -/
theorem shadow_b0 : 8 * M.J 1 0 0 = 8 := by
  linear_combination M.law 1 0 0

/-- **First order.** `8 J(2P) = 24σ − 16`, which is `8 − 24γ = −16 P₂(u·d)` when `σ + γ = 1`. -/
theorem shadow_b1 (σ γ : R) (hσ : σ + γ = 1) : 8 * M.J (-2) (6 * σ) 0 = 8 - 24 * γ := by
  linear_combination M.law (-2) (6 * σ) 0 + 24 * hσ

/-- **Second order, per axis, at fixed volume.** With `5c + 4 = 0` and `σ + γ = 1`,
`40 J(b²-coefficient) = −3 (195 γ² − 190 γ + 3)`. -/
theorem shadow_b2 (c σ γ : R) (hc : 5 * c + 4 = 0) (hσ : σ + γ = 1) :
    40 * M.J (2 * c + 1) (36 * σ * γ - 6 * σ) (9 * σ ^ 2) = -3 * (195 * γ ^ 2 - 190 * γ + 3) := by
  linear_combination 5 * M.law (2 * c + 1) (36 * σ * γ - 6 * σ) (9 * σ ^ 2) + 16 * hc
    + 15 * (39 * γ + 9 * σ + 1) * hσ

/-- **Second-order `ℓ = 2` content.** A term `b² e₂ P` adds `2 e₂ P` to the `b²` coefficient;
its mean is `e₂ (8 − 24 γ) / 8` per axis, the first-order profile again. -/
theorem shadow_P2_content (e₂ σ γ : R) (hσ : σ + γ = 1) :
    8 * M.J (-2 * e₂) (6 * e₂ * σ) 0 = e₂ * (8 - 24 * γ) := by
  linear_combination M.law (-2 * e₂) (6 * e₂ * σ) 0 + 24 * e₂ * hσ

/-- **Second-order `ℓ = 4` content.** A term `b² e · 8P₄(u·x)`, `8P₄(t) = 35t⁴ − 30t² + 3`, adds
`2e(35σ²C⁴ − 30σC² + 3)` to the `b²` coefficient; `40 J = 30 e (35 γ² − 30 γ + 3)`, that is
`240 e P₄(u·d)`: the Funk–Hecke factor `P₄(0) = 3/8` at work. -/
theorem shadow_P4_content (e σ γ : R) (hσ : σ + γ = 1) :
    40 * M.J (6 * e) (-60 * e * σ) (70 * e * σ ^ 2)
      = 30 * e * (35 * γ ^ 2 - 30 * γ + 3) := by
  linear_combination 5 * M.law (6 * e) (-60 * e * σ) (70 * e * σ ^ 2)
    - 150 * e * (7 * γ - 7 * σ + 1) * hσ

end CircleMean

/-! ### Six-axis sums

The six nearest-neighbour axes of FCC, up to sign, are `(1, ±1, 0)`, `(1, 0, ±1)`, `(0, 1, ±1)`
(each `√2` long). For the axis `u = (x, y, z)` with `n = |u|²`, `2n (u·d̂)² = w_d` where
`w_d = (x ± y)²`, `(x ± z)²`, `(y ± z)²`. Everything below is homogeneous, so `u` need not be a
unit vector and no fraction appears. -/

section SixAxis

/-- `w_d = (u·(√2 d̂))²` for the six axes. -/
def w (x y z : R) : Fin 6 → R
  | 0 => (x + y) ^ 2
  | 1 => (x - y) ^ 2
  | 2 => (x + z) ^ 2
  | 3 => (x - z) ^ 2
  | 4 => (y + z) ^ 2
  | 5 => (y - z) ^ 2

/-- Sum over the six axes, written out. -/
def sum6 (f : Fin 6 → R) : R := f 0 + f 1 + f 2 + f 3 + f 4 + f 5

/-- **First order vanishes for every axis**: `Σ_d (8n − 12 w_d) = 0` (homogeneous form of
`Σ_d (8 − 24 γ_d) = 0`). The six axes form a spherical 2-design. -/
theorem six_axis_linear (x y z : R) :
    sum6 (fun i => 8 * (x ^ 2 + y ^ 2 + z ^ 2) - 12 * w x y z i) = 0 := by
  simp only [sum6, w]; ring

/-- **Second order, Legendre family**: with `4n²` times the per-axis value
`−3(195γ² − 190γ + 3)` written in `w = 2nγ`,
`Σ_d (−585 w_d² + 1140 n w_d − 36 n²) = 834 n² + 1170 S`. -/
theorem six_axis_quadratic (x y z : R) :
    sum6 (fun i => -585 * w x y z i ^ 2 + 1140 * (x ^ 2 + y ^ 2 + z ^ 2) * w x y z i
        - 36 * (x ^ 2 + y ^ 2 + z ^ 2) ^ 2)
      = 834 * (x ^ 2 + y ^ 2 + z ^ 2) ^ 2 + 1170 * (x ^ 4 + y ^ 4 + z ^ 4) := by
  simp only [sum6, w]; ring

/-- **Second order, `P₄` content**: `Σ_d (35 w_d² − 60 n w_d + 12 n²) = 42 n² − 70 S`, which
is `−70 (S − (3/5) n²)`: only the cubic harmonic `K₄` survives. -/
theorem six_axis_P4 (x y z : R) :
    sum6 (fun i => 35 * w x y z i ^ 2 - 60 * (x ^ 2 + y ^ 2 + z ^ 2) * w x y z i
        + 12 * (x ^ 2 + y ^ 2 + z ^ 2) ^ 2)
      = 42 * (x ^ 2 + y ^ 2 + z ^ 2) ^ 2 - 70 * (x ^ 4 + y ^ 4 + z ^ 4) := by
  simp only [sum6, w]; ring

end SixAxis

/-! ### The closed form -/

/-- **Closed-form stiffness about the ball.** Let `m₂ d` be the per-axis `b²` coefficient of the
shadow area (in units of the ball's), for the shape with `P₄` content `e`. If, for each axis,
`40 m₂ = −3(195γ² − 190γ + 3) + 30 e (35γ² − 30γ + 3)` (`shadow_b2`, `shadow_P4_content`) and
`2n γ_d = w_d`, then

  `160 n² Σ_d m₂ d = 834 n² + 1170 S + e (1260 n² − 2100 S)`.

Since `F = F₀ (1 + b² Σ m₂ / 6)` and `α₂ = 2b`, `κ = F''/F₀ = Σ m₂ / 12`, so
`1920 n² κ = 834 n² + 1170 S + e (1260 n² − 2100 S)`:
`κ(u) = 4/5 + ((39 − 70 e)/64)(S/n² − 3/5)`. -/
theorem stiffness_closed_form (x y z e : R) (m₂ γ : Fin 6 → R)
    (hm : ∀ i, 40 * m₂ i = -3 * (195 * γ i ^ 2 - 190 * γ i + 3)
      + 30 * e * (35 * γ i ^ 2 - 30 * γ i + 3))
    (hγ : ∀ i, 2 * (x ^ 2 + y ^ 2 + z ^ 2) * γ i = w x y z i) :
    160 * (x ^ 2 + y ^ 2 + z ^ 2) ^ 2 * sum6 m₂
      = 834 * (x ^ 2 + y ^ 2 + z ^ 2) ^ 2 + 1170 * (x ^ 4 + y ^ 4 + z ^ 4)
        + e * (1260 * (x ^ 2 + y ^ 2 + z ^ 2) ^ 2 - 2100 * (x ^ 4 + y ^ 4 + z ^ 4)) := by
  set n := x ^ 2 + y ^ 2 + z ^ 2 with hn
  have key : ∀ i, 160 * n ^ 2 * m₂ i
      = -585 * w x y z i ^ 2 + 1140 * n * w x y z i - 36 * n ^ 2
        + 30 * e * (35 * w x y z i ^ 2 - 60 * n * w x y z i + 12 * n ^ 2) := by
    intro i
    have h1 := hm i
    have h2 := hγ i
    linear_combination 4 * n ^ 2 * h1
      + ((-585 + 1050 * e) * (2 * n * γ i + w x y z i) + (1140 - 1800 * e) * n) * h2
  have q := six_axis_quadratic (R := R) x y z
  have p := six_axis_P4 (R := R) x y z
  simp only [sum6] at q p ⊢
  rw [← hn] at q p
  linear_combination key 0 + key 1 + key 2 + key 3 + key 4 + key 5 + q + 30 * e * p

/-- **The spheroid's `P₄` content.** The volume-preserving spheroid with semi-axes `e^{α}`,
`e^{−α/2}` has radius `1 + α P₂ + α² ((3/2) P₂² − (1 + 3μ²)/4) + O(α³)`, whose `P₄` part is
`(27/35) α² P₄`: in this file's units (`α = 2b`, `b² · e · 8P₄`) that is `e = 27/70`, and
`1170 − 2100 e = 360`, so `κ = 4/5 + (3/16) K₄`. Checked here: `P₂² = (18/35) P₄ + (2/7) P₂ + 1/5`,
cleared by `280` with `2P₂ = 3μ² − 1` and `8P₄ = 35μ⁴ − 30μ² + 3`. -/
theorem spheroid_P4_content (μ : R) :
    70 * (3 * μ ^ 2 - 1) ^ 2
      = 18 * (35 * μ ^ 4 - 30 * μ ^ 2 + 3) + 40 * (3 * μ ^ 2 - 1) + 56 := by ring

/-- The spheroid's coefficient, cleared by `70`: `70 · 1170 − 2100 · 27 = 70 · 360`. -/
theorem spheroid_coefficient : (70 * 1170 - 2100 * 27 : R) = 70 * 360 := by norm_num

/-- **The three axes**, from `stiffness_closed_form` with `e = 0`:
⟨100⟩ `n = 1, S = 1`: `1920 κ = 2004` (`167/160`); ⟨110⟩ `n = 2, S = 2`: `1920·4 κ = 5676`
(`473/640`); ⟨111⟩ `n = 3, S = 3`: `1920·9 κ = 11016` (`51/80`). -/
theorem stiffness_axes :
    (834 * 1 + 1170 * 1 : ℤ) = 2004 ∧ (834 * 4 + 1170 * 2 : ℤ) = 5676
      ∧ (834 * 9 + 1170 * 3 : ℤ) = 11016
      ∧ (2004 * 160 : ℤ) = 1920 * 167 ∧ (5676 * 640 : ℤ) = 7680 * 473
      ∧ (11016 * 80 : ℤ) = 17280 * 51 := by
  norm_num

/-- **Orientation average = Bohr–Wheeler.** The Lebedev-26 rule (weights `1/21`, `4/105`,
`9/280` on the 6, 12, 8 points of type ⟨100⟩, ⟨110⟩, ⟨111⟩, cleared by `840`: `240`, `384`,
`216` per class) is exact to degree 7, and averages `1920 κ` to `1536 = 1920 · 4/5`:
`240 · 2004 + 384 · 1419 + 216 · 1224 = 840 · 1536`. -/
theorem lebedev26_average : (240 * 2004 + 384 * 1419 + 216 * 1224 : ℤ) = 840 * 1536 := by
  norm_num

/-- **The average is family-free.** The `P₄`-content term `e (1260 n² − 2100 S)` of
`stiffness_closed_form`, divided by `n²` and averaged by Lebedev-26, vanishes for every `e`
(cleared by `36`: the three classes have `(n, S) = (1, 1), (2, 2), (3, 3)`). So the orientation-
averaged stiffness is `4/5` for every shape family, not only for Bohr–Wheeler's. -/
theorem lebedev26_average_P4_free (e : R) :
    240 * (e * (1260 * 1 - 2100 * 1)) * 36 + 384 * (e * (1260 * 4 - 2100 * 2)) * 9
      + 216 * (e * (1260 * 9 - 2100 * 3)) * 4 = 0 := by
  ring

/-! ## 2. About the Wulff shape

Integer data: generators `g` (the six axes, scaled by `√2`), the stretch derivative
`M_u v = n v − 3 (u·v) u`, and `det(g_i, g_j, ·)`. -/

section Wulff

set_option maxRecDepth 100000

/-- The six axes, scaled to integer vectors. -/
def g : Fin 6 → ℤ × ℤ × ℤ
  | 0 => (1, 1, 0)
  | 1 => (1, -1, 0)
  | 2 => (1, 0, 1)
  | 3 => (1, 0, -1)
  | 4 => (0, 1, 1)
  | 5 => (0, 1, -1)

/-- `det(a, b, c)`. -/
def det3 (a b c : ℤ × ℤ × ℤ) : ℤ :=
  a.1 * (b.2.1 * c.2.2 - b.2.2 * c.2.1) - a.2.1 * (b.1 * c.2.2 - b.2.2 * c.1)
    + a.2.2 * (b.1 * c.2.1 - b.2.1 * c.1)

/-- `M_u v = |u|² v − 3 (u·v) u`, the first-order change of `T⁻¹ v` under the stretch. -/
def stretch (u v : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ :=
  let n := u.1 * u.1 + u.2.1 * u.2.1 + u.2.2 * u.2.2
  let s := u.1 * v.1 + u.2.1 * v.2.1 + u.2.2 * v.2.2
  (n * v.1 - 3 * s * u.1, n * v.2.1 - 3 * s * u.2.1, n * v.2.2 - 3 * s * u.2.2)

/-- Sum over the axes `d` and the pairs `i < j`. -/
def tripleSum (f : ℤ → ℤ → ℤ) (u : ℤ × ℤ × ℤ) : ℤ :=
  ((List.finRange 6).flatMap fun d => (List.finRange 6).flatMap fun i =>
    (List.finRange 6).filterMap fun j =>
      if i < j then some (f (det3 (g i) (g j) (g d)) (det3 (g i) (g j) (stretch u (g d))))
      else none).sum

/-- The Wulff shape's own value: `Σ |det(g_i, g_j, g_d)| = 96` (any axis). -/
theorem wulff_sphere_value : tripleSum (fun d₀ _ => |d₀|) (0, 0, 1) = 96 := by decide

/-- **Stationarity of the Wulff shape.** On the triples where `det(g_i, g_j, g_d) ≠ 0`, the
first-order change sums to zero, for each of the three axes. -/
theorem wulff_smooth_part :
    tripleSum (fun d₀ d₁ => if d₀ = 0 then 0 else Int.sign d₀ * d₁) (0, 0, 1) = 0
      ∧ tripleSum (fun d₀ d₁ => if d₀ = 0 then 0 else Int.sign d₀ * d₁) (1, 1, 0) = 0
      ∧ tripleSum (fun d₀ d₁ => if d₀ = 0 then 0 else Int.sign d₀ * d₁) (1, 1, 1) = 0 := by
  decide

/-- **The cusp.** On the triples where `det(g_i, g_j, g_d) = 0`, the first-order change
contributes `|·|`: `72`, `96`, `144` along ⟨100⟩, ⟨110⟩, ⟨111⟩. With `n = 1, 2, 3`, `F = 4·96`
and `α₂ = 2x`, the one-sided slopes of `F(T W)/F(W)` in `|α₂|` are `72/(2·1·96) = 3/8`,
`96/(2·2·96) = 1/4`, `144/(2·3·96) = 1/4`. -/
theorem wulff_cusp :
    tripleSum (fun d₀ d₁ => if d₀ = 0 then |d₁| else 0) (0, 0, 1) = 72
      ∧ tripleSum (fun d₀ d₁ => if d₀ = 0 then |d₁| else 0) (1, 1, 0) = 96
      ∧ tripleSum (fun d₀ d₁ => if d₀ = 0 then |d₁| else 0) (1, 1, 1) = 144 := by
  decide

end Wulff

end QOU.Nuclear.FCCMissingBondStiffness
