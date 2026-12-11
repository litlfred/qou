import Mathlib.Tactic

/-!
# Twist knots as `1/n` fillings of the Whitehead link: the Neumann–Zagier quadratic form

Human statement. The twist knot `K_n` is the `(1, n)` Dehn filling of one cusp of the
Whitehead link `W` (Thurston). The Whitehead cusp has shape `τ = 2 + 2i` (the complete
structure is the regular ideal octahedron, shapes `1 + i` and `(1 + i)/2`). The
Neumann–Zagier quadratic form of a slope `(p, q)` is `Q(p, q) = |p + qτ|² / Im τ`.

This file is pure ℚ/ℤ algebra (no ℝ, no π):

* `nzQ_twist` : for every `n ≠ 0`, with `c = c(n)` the crossing number of `K_n`
  (`2n + 2` for `n > 0`, `2|n| + 1` for `n < 0`),
  `Q(1, n) = ((2c − 3)² + 1) / 4`.
* `gaussNorm_twist` : `(1 + i)·((1 + 2n) + 2n·i) = 1 + (4n + 1)·i` and `|4n + 1| = 2c − 3`,
  so `2·|(1 + 2n) + 2n·i|² = (2c − 3)² + 1`.
* `nzQ_strictMono` : `Q` is strictly increasing in the crossing number, so ordering the
  twist family by `Q` is ordering it by crossing number: `4₁, 5₂, 6₁, 7₂, 8₁, 9₂, 10₁, …`.

The cusp shape `2 + 2i` is the input; `complete_shapes_solve` below checks that the
octahedral shapes solve the Whitehead gluing equations exactly (rectangular form, SnapPy
triangulation `L5a1`), so the complete point is verified, not quoted.

-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds,
--      Topology 24 (1985) 307–332.
-/

set_option autoImplicit false

namespace QOU.Core.TwistFillingQuadratic

/-- Crossing number of the twist knot `K_n` (`n ≠ 0`): `n > 0` gives the even twist knots
`4₁ (n=1), 6₁, 8₁, …`; `n < 0` the odd ones `3₁ (n=−1), 5₂, 7₂, …`. -/
def crossing (n : ℤ) : ℤ := if 0 < n then 2 * n + 2 else 2 * (-n) + 1

/-- Neumann–Zagier quadratic form for the Whitehead cusp shape `τ = 2 + 2i`:
`Q(p, q) = |p + qτ|² / Im τ = ((p + 2q)² + (2q)²) / 2`. -/
def nzQ (p q : ℤ) : ℚ := (((p + 2 * q : ℤ) : ℚ) ^ 2 + ((2 * q : ℤ) : ℚ) ^ 2) / 2

/-- The closed form of `Q` in the crossing number. -/
def qOfCrossing (c : ℤ) : ℚ := (((2 * c - 3 : ℤ) : ℚ) ^ 2 + 1) / 4

/-- Norm identity in `ℤ[i]`: multiplying by `1 + i` (norm 2) sends `(1+2n) + 2n i` to
`1 + (4n+1) i`, and `|4n+1| = 2c − 3`; hence `2((1+2n)² + (2n)²) = (2c−3)² + 1` for `n ≠ 0`. -/
theorem gaussNorm_twist (n : ℤ) (hn : n ≠ 0) :
    2 * ((1 + 2 * n) ^ 2 + (2 * n) ^ 2) = (2 * crossing n - 3) ^ 2 + 1 := by
  unfold crossing
  split_ifs with h
  · ring
  · have : n < 0 := lt_of_le_of_ne (not_lt.mp h) hn
    ring

/-- `Q(1, n) = ((2c − 3)² + 1)/4` with `c` the crossing number of `K_n`. -/
theorem nzQ_twist (n : ℤ) (hn : n ≠ 0) : nzQ 1 n = qOfCrossing (crossing n) := by
  have h := gaussNorm_twist n hn
  unfold nzQ qOfCrossing
  have h' : (2 : ℚ) * (((1 + 2 * n : ℤ) : ℚ) ^ 2 + ((2 * n : ℤ) : ℚ) ^ 2)
      = ((2 * crossing n - 3 : ℤ) : ℚ) ^ 2 + 1 := by exact_mod_cast h
  rw [← h']
  push_cast
  ring

/-- `qOfCrossing` is strictly increasing on crossing numbers `c ≥ 2`. -/
theorem qOfCrossing_strictMono {c d : ℤ} (hc : 2 ≤ c) (hcd : c < d) :
    qOfCrossing c < qOfCrossing d := by
  unfold qOfCrossing
  have h1 : (0 : ℤ) < 2 * c - 3 := by omega
  have h2 : 2 * c - 3 < 2 * d - 3 := by omega
  have : (2 * c - 3) ^ 2 < (2 * d - 3) ^ 2 := by nlinarith
  have : (((2 * c - 3 : ℤ) : ℚ)) ^ 2 < ((2 * d - 3 : ℤ) : ℚ) ^ 2 := by exact_mod_cast this
  linarith

/-- Ordering the twist family by the Neumann–Zagier form is ordering by crossing number. -/
theorem nzQ_strictMono {n m : ℤ} (hn : n ≠ 0) (hm : m ≠ 0)
    (hc : 2 ≤ crossing n) (hlt : crossing n < crossing m) : nzQ 1 n < nzQ 1 m := by
  rw [nzQ_twist n hn, nzQ_twist m hm]
  exact qOfCrossing_strictMono hc hlt

/-- The crossing number is injective on `n ≠ 0` (even for `n > 0`, odd for `n < 0`), so the
`Q`-order is a strict total order on the twist family. -/
theorem crossing_injective {n m : ℤ}
    (h : crossing n = crossing m) : n = m := by
  unfold crossing at h
  split_ifs at h <;> omega

/-- Small table, checked by computation: `Q` at `4₁, 5₂, 6₁, 7₂, 8₁` is
`13/2, 25/2, 41/2, 61/2, 85/2`. -/
theorem nzQ_table :
    nzQ 1 1 = 13 / 2 ∧ nzQ 1 (-2) = 25 / 2 ∧ nzQ 1 2 = 41 / 2 ∧
    nzQ 1 (-3) = 61 / 2 ∧ nzQ 1 3 = 85 / 2 := by
  unfold nzQ; norm_num

/-- The Whitehead complete (octahedral) shapes `z₁ = z₄ = 1 + i`, `z₂ = z₃ = (1 + i)/2`
solve the eight rectangular gluing equations `∏ zⱼ^{aⱼ} (1 − zⱼ)^{bⱼ} = 1` of the SnapPy
triangulation `L5a1` (four edge equations, two cusps × meridian/longitude). Exact check in
`ℂ` (Gaussian rationals); no decimals. -/
theorem complete_shapes_solve :
    let z₁ : ℂ := 1 + Complex.I
    let z₂ : ℂ := (1 + Complex.I) / 2
    let z₃ : ℂ := (1 + Complex.I) / 2
    let z₄ : ℂ := 1 + Complex.I
    -- edges
    z₁ * z₄ * (1 - z₂) * (1 - z₃) = 1 ∧
    (1 - z₂) * (1 - z₃) = z₂ * z₃ * (1 - z₁) * (1 - z₄) ∧
    z₁ * z₄ * (1 - z₂) * (1 - z₃) = 1 ∧
    z₂ * z₃ * (1 - z₁) * (1 - z₄) = (1 - z₂) * (1 - z₃) ∧
    -- cusp 0 (complete)
    z₄ * (1 - z₂) * (1 - z₃) = z₃ * (1 - z₄) ∧
    z₄ ^ 2 * (1 - z₂) ^ 2 = z₁ ^ 2 * z₃ ^ 2 * (1 - z₄) ^ 2 ∧
    -- cusp 1 (complete: the cusp being filled)
    z₄ * (1 - z₃) = 1 ∧
    z₂ * (1 - z₃) * (1 - z₄) = z₃ * (1 - z₁) * (1 - z₂) := by
  intro z₁ z₂ z₃ z₄
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    · simp only [z₁, z₂, z₃, z₄]
      apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im, pow_two] <;> norm_num

end QOU.Core.TwistFillingQuadratic
