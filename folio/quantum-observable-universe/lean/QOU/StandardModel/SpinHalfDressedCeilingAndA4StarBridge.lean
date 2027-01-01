import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Spin-1/2 Dressed One-Loop Ceiling, A4* Clifford Sign Anatomy, and Dynamical `-h^2` Bridge

Pure Stage-T2 algebraic formalization over `[CommRing R]` / `[Ring A] [Algebra R A]` and
`[LinearOrder R] [IsStrictOrderedRing R]` for the open spin-1/2 dressed one-loop ceiling
(`qou-afb4`, epic `qou-afb0`) on the `A4*` lattice and its dynamical link to the `-h^2`
loop sign in `1/alpha`.

## Mathematical Results Proved

1. **Pure Ring-First Clifford Projector & `A4*` Rhombus / Length-8 Sign-Flip Anatomy (`§1`):**
   - `cleared_projector_sq`, `cleared_projector_backtrack`, `cleared_corner_sandwich`: lifts
     `SpinorLoopCeiling.projector_sandwich` and `projector_backtrack` to cleared denominators
     `Q_g = 1 + g` over any `[CommRing R] [Ring A] [Algebra R A]`.
   - `cleared_rhombus_collapse`: exact one-line planar 4-step rhombus factorization
     `(1 + g)(1 + h)(1 - g)(1 - h) = -(2 + 2 c) • ((1 + g)(1 - h))`.
   - `cleared_rhombus_sq`, `cleared_rhombus_pow`, `cleared_rhombus_sandwich`: the 4-step
     rhombus word `R_Q` is a scaled idempotent with negative eigenvalue `4 c^2 - 4` whenever
     `-1 < c < 1`:
     `R_Q * R_Q = (4 c^2 - 4) • R_Q` and `R_Q ^ (n + 1) = (4 c^2 - 4) ^ n • R_Q`.
     On `A4*` (`4 c = ±1`), `16 * (4 c^2 - 4) = -60`, proving that single-wound (and all
     odd-wound) rhombi carry negative Clifford trace (`-15/32`, hence positive fermion loop
     weight `w > 0`), whereas even windings starting at length 8 (`R_Q^2`, `+225/2048`) flip
     sign to negative fermion loop weight (`w < 0`).
   - `cleared_w8_figure_eight`: exact sign reversal for the length-8 maximal-positive-trace
     figure-8 walk on `A4*` (`+75/256`):
     `(1 + g)(1 - h)(1 - g)(1 + h)(1 - g)(1 - h) = -(2 - 2 c) • R_Q`.

2. **Pure Ring-First `A4*` Walk-by-Walk Sizes Failure at `q_0` (`§2`):**
   - `a4star_cornerRowSum_tight_bounds` & `a4star_sizes_bound_fails_at_physical_gap`: lifts
     `SpinorLoopCeiling.cornerRowSum_bounds` into any ordered `[CommRing R]` using `8 * s3^2 = 3`,
     `8 * s5^2 = 5`, proving `6611 < 1000 * (1 + 4 * s3 + 4 * s5) < 6613` and `δ_f < 1 + 4 * s3 + 4 * s5`
     for every physical gap `1000 * δ_f ≤ 5166` (including `q_0` where `δ_f ≈ 5.16505`).

3. **Exact `qou-afb4` Signed-Loop Dressed-Ceiling Conditions & Sharp Obstruction (`§3`):**
   - `signed_dressed_difference`: exact Finset identity `X - X_ν = D_pos - D_neg` and
     `X - P = V + D_pos - D_neg` for grouped holonomy-class signed weights `w J = wPos J - wNeg J`
     with damping deficits `1 - ρ J`.
   - `dressed_one_loop_ceiling_of_sector_dominance` & `variance_assisted_dressed_ceiling`:
     exact sufficient conditions (`D_neg < D_pos ⟹ X_ν < X` and `D_neg < V + D_pos ⟹ P < X`).
   - `short_loop_positivity_dominance_ceiling`: splits `S = sShort ∪ sLong` with `wNeg = 0` on
     `sShort` (certified exhaustively in exact integer `Cl(A4*)` arithmetic for all 12,560 closed
     non-backtracking walks of length `L ≤ 7` on `A4*`); proves `D_neg(sLong) < D_pos(sShort)`
     suffices for strict `X_ν < X` and `P < X` regardless of higher positive loops or `V ≥ 0`.
   - `signed_weight_obstruction_without_sector_dominance`: explicit 2-class integer witness
     with `0 < X`, `V = 0`, `P = X_ν`, and `X < X_ν` (`4 X = 4 < 5 = 4 X_ν`), proving that
     determinant positivity, `X > 0`, and `P ≤ X_ν` alone cannot force `X_ν ≤ X` without
     positive-sector damping dominance.

4. **Dynamical `-h^2` Loop-Sign Selection & Sublinear Two-Loop Curvature Bridge (`§4`):**
   - `dressed_sector_dominance_forces_neg_two_loop_sign`: chains `qou-afb4`'s sufficient
     dressed-ceiling condition (`D_neg < V + D_pos`) directly into the Form B vs `+h^2`
     sign dichotomy (`A < A_FormA ∧ 0 < c_eff`).
   - `sublinear_curvature_iff_damping_slope_exceeds_half_C0` &
     `sublinear_curvature_with_cubic_correction`: exact unit-invariant threshold
     `C_0^3 < 2 * C_0 * (-C_1) ↔ C_0 < 2 * κ` linking dressed damping slope to sublinear
     two-loop curvature.

No measured value enters any theorem in this file.
-/

set_option autoImplicit false

namespace QOU.StandardModel.SpinHalfDressedCeilingAndA4StarBridge

open Finset

/-! ## §1. Pure Ring-First Clifford Projector & `A4*` Rhombus / Length-8 Sign Anatomy -/

section CliffordRhombus

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- Cleared-denominator projector idempotence: `(1 + g)^2 = 2 • (1 + g)` whenever `g^2 = 1`. -/
theorem cleared_projector_sq (g : A) (hg : g * g = 1) :
    (1 + g) * (1 + g) = (2 : R) • (1 + g) := by
  simp only [mul_add, add_mul, one_mul, mul_one, hg, two_smul]
  abel

/-- Cleared-denominator backtrack annihilation: `(1 + g)(1 - g) = 0` whenever `g^2 = 1`. -/
theorem cleared_projector_backtrack (g : A) (hg : g * g = 1) :
    (1 + g) * (1 - g) = 0 := by
  simp only [mul_sub, add_mul, one_mul, mul_one, hg]
  abel

/-- Helper: anticommutator rearrangement `h * g = (2 * c) • 1 - g * h`. -/
theorem anticomm_swap (g h : A) (c : R) (hac : g * h + h * g = (2 * c) • (1 : A)) :
    h * g = (2 * c) • (1 : A) - g * h := by
  rw [← hac]
  abel

/-- Helper: reflection identity `g * h * g = (2 * c) • g - h`. -/
theorem clifford_reflection (g h : A) (c : R) (hg : g * g = 1)
    (hac : g * h + h * g = (2 * c) • (1 : A)) :
    g * h * g = (2 * c) • g - h := by
  have hswap := anticomm_swap g h c hac
  calc g * h * g = g * (h * g) := by rw [mul_assoc]
    _ = g * ((2 * c) • (1 : A) - g * h) := by rw [hswap]
    _ = (2 * c) • g - h := by
          rw [mul_sub, mul_smul_comm, mul_one, ← mul_assoc, hg, one_mul]

/-- **Pure ring-first corner sandwich** (lifts `SpinorLoopCeiling.projector_sandwich` to any
commutative ring with cleared denominators):
`(1 + g)(1 + h)(1 + g) = (2 + 2 * c) • (1 + g)`. -/
theorem cleared_corner_sandwich (g h : A) (c : R) (hg : g * g = 1)
    (hac : g * h + h * g = (2 * c) • (1 : A)) :
    (1 + g) * (1 + h) * (1 + g) = (2 + 2 * c) • (1 + g) := by
  have e : (1 + g) * (1 + h) * (1 + g)
      = 1 + g + h + g * h + (g + g * g) + (h * g + g * h * g) := by
    simp only [mul_add, add_mul, one_mul, mul_one, mul_assoc]
    abel
  rw [e, hg, anticomm_swap g h c hac, clifford_reflection g h c hg hac]
  simp only [add_smul, smul_add, two_smul]
  abel

/-- Three-step prefix of a planar 4-step rhombus:
`(1 + g)(1 + h)(1 - g) = (1 + g) * (2 • h - (2 * c) • 1)`. -/
theorem cleared_rhombus_prefix (g h : A) (c : R) (hg : g * g = 1)
    (hac : g * h + h * g = (2 * c) • (1 : A)) :
    (1 + g) * (1 + h) * (1 - g) = (1 + g) * ((2 : R) • h - (2 * c) • (1 : A)) := by
  have e : (1 + g) * (1 + h) * (1 - g)
      = (1 + g + h + g * h) - (g + g * g + h * g + g * h * g) := by
    simp only [mul_sub, mul_add, add_mul, one_mul, mul_one, mul_assoc]
    abel
  rw [e, hg, anticomm_swap g h c hac, clifford_reflection g h c hg hac]
  simp only [add_mul, mul_sub, mul_add, one_mul, mul_one, mul_smul_comm, smul_add, two_smul]
  abel

/-- **Exact 4-step rhombus collapse identity:**
`(1 + g)(1 + h)(1 - g)(1 - h) = (-(2 + 2 * c)) • ((1 + g)(1 - h))`. -/
theorem cleared_rhombus_collapse (g h : A) (c : R) (hg : g * g = 1) (hh : h * h = 1)
    (hac : g * h + h * g = (2 * c) • (1 : A)) :
    (1 + g) * (1 + h) * (1 - g) * (1 - h) = (-(2 + 2 * c)) • ((1 + g) * (1 - h)) := by
  have hright : ((2 : R) • h - (2 * c) • (1 : A)) * (1 - h) = (-(2 + 2 * c)) • (1 - h) := by
    rw [sub_mul, smul_mul_assoc, smul_mul_assoc, one_mul, mul_sub, mul_one, hh]
    simp only [neg_smul, add_smul, two_smul]
    abel
  calc (1 + g) * (1 + h) * (1 - g) * (1 - h)
      = ((1 + g) * ((2 : R) • h - (2 * c) • (1 : A))) * (1 - h) := by
          rw [cleared_rhombus_prefix g h c hg hac]
    _ = (1 + g) * (((2 : R) • h - (2 * c) • (1 : A)) * (1 - h)) := by rw [mul_assoc]
    _ = (1 + g) * ((-(2 + 2 * c)) • (1 - h)) := by rw [hright]
    _ = (-(2 + 2 * c)) • ((1 + g) * (1 - h)) := by rw [mul_smul_comm]

/-- Helper: negated anticommutator for `-h`. -/
private theorem anticomm_neg_right (g h : A) (c : R)
    (hac : g * h + h * g = (2 * c) • (1 : A)) :
    g * (-h) + (-h) * g = (2 * (-c)) • (1 : A) := by
  calc g * (-h) + (-h) * g = -(g * h + h * g) := by
        simp only [mul_neg, neg_mul]; abel
    _ = -((2 * c) • (1 : A)) := by rw [hac]
    _ = (2 * (-c)) • (1 : A) := by rw [mul_neg, neg_smul]

/-- **Rhombus scaled-idempotent law:** letting `R_Q = (1 + g)(1 + h)(1 - g)(1 - h)`,
`R_Q * R_Q = (4 * c^2 - 4) • R_Q`. Whenever `-1 < c < 1`, the scalar eigenvalue `4 * c^2 - 4`
is strictly negative, so doubling a rhombus flips the Clifford trace sign (and thus flips the
fermion loop weight from positive at `L = 4` to negative at `L = 8`). -/
theorem cleared_rhombus_sq (g h : A) (c : R) (hg : g * g = 1) (hh : h * h = 1)
    (hac : g * h + h * g = (2 * c) • (1 : A)) :
    let R_Q := (1 + g) * (1 + h) * (1 - g) * (1 - h)
    R_Q * R_Q = (4 * c ^ 2 - 4) • R_Q := by
  intro R_Q
  have hcol : R_Q = (-(2 + 2 * c)) • ((1 + g) * (1 - h)) :=
    cleared_rhombus_collapse g h c hg hh hac
  have hcs_neg : (1 + g) * (1 - h) * (1 + g) = (2 - 2 * c) • (1 + g) := by
    have h1 := cleared_corner_sandwich g (-h) (-c) hg (anticomm_neg_right g h c hac)
    have hs1 : (1 : A) + -h = 1 - h := by abel
    have hs2 : (2 : R) + 2 * (-c) = 2 - 2 * c := by ring
    rw [hs1, hs2] at h1
    exact h1
  have hpair : ((1 + g) * (1 - h)) * ((1 + g) * (1 - h)) = (2 - 2 * c) • ((1 + g) * (1 - h)) := by
    calc ((1 + g) * (1 - h)) * ((1 + g) * (1 - h))
        = ((1 + g) * (1 - h) * (1 + g)) * (1 - h) := by simp only [mul_assoc]
      _ = ((2 - 2 * c) • (1 + g)) * (1 - h) := by rw [hcs_neg]
      _ = (2 - 2 * c) • ((1 + g) * (1 - h)) := by rw [smul_mul_assoc]
  calc R_Q * R_Q
      = ((-(2 + 2 * c)) • ((1 + g) * (1 - h))) * ((-(2 + 2 * c)) • ((1 + g) * (1 - h))) := by
          rw [hcol]
    _ = ((-(2 + 2 * c)) * (-(2 + 2 * c))) • (((1 + g) * (1 - h)) * ((1 + g) * (1 - h))) := by
          rw [smul_mul_assoc, mul_smul_comm, smul_smul]
    _ = ((-(2 + 2 * c)) * (-(2 + 2 * c)) * (2 - 2 * c)) • ((1 + g) * (1 - h)) := by
          rw [hpair, smul_smul]
    _ = ((4 * c ^ 2 - 4) * (-(2 + 2 * c))) • ((1 + g) * (1 - h)) := by
          congr 1; ring
    _ = (4 * c ^ 2 - 4) • R_Q := by
          rw [hcol, smul_smul]

/-- **All-winding rhombus power law:** for every `n : ℕ`,
`R_Q ^ (n + 1) = (4 * c^2 - 4) ^ n • R_Q`. Odd windings (`n` even) preserve the negative trace
(positive loop weight `w > 0`), while even windings (`n` odd, starting at `L = 8`) reverse sign
to positive trace (negative loop weight `w < 0`). -/
theorem cleared_rhombus_pow (g h : A) (c : R) (hg : g * g = 1) (hh : h * h = 1)
    (hac : g * h + h * g = (2 * c) • (1 : A)) (n : ℕ) :
    let R_Q := (1 + g) * (1 + h) * (1 - g) * (1 - h)
    R_Q ^ (n + 1) = (4 * c ^ 2 - 4) ^ n • R_Q := by
  intro R_Q
  induction n with
  | zero =>
      simp only [Nat.zero_add, pow_one, pow_zero, one_smul]
  | succ k ih =>
      have hsq : R_Q * R_Q = (4 * c ^ 2 - 4) • R_Q :=
        cleared_rhombus_sq g h c hg hh hac
      calc R_Q ^ (k + 1 + 1)
          = R_Q ^ (k + 1) * R_Q := by rw [pow_succ]
        _ = ((4 * c ^ 2 - 4) ^ k • R_Q) * R_Q := by rw [ih]
        _ = (4 * c ^ 2 - 4) ^ k • (R_Q * R_Q) := by rw [smul_mul_assoc]
        _ = (4 * c ^ 2 - 4) ^ k • ((4 * c ^ 2 - 4) • R_Q) := by rw [hsq]
        _ = ((4 * c ^ 2 - 4) ^ k * (4 * c ^ 2 - 4)) • R_Q := by rw [smul_smul]
        _ = (4 * c ^ 2 - 4) ^ (k + 1) • R_Q := by rw [← pow_succ (4 * c ^ 2 - 4) k]

/-- **Rhombus sandwich identity:** `R_Q * (1 + g) = (4 * c^2 - 4) • (1 + g)`. -/
theorem cleared_rhombus_sandwich (g h : A) (c : R) (hg : g * g = 1) (hh : h * h = 1)
    (hac : g * h + h * g = (2 * c) • (1 : A)) :
    (1 + g) * (1 + h) * (1 - g) * (1 - h) * (1 + g) = (4 * c ^ 2 - 4) • (1 + g) := by
  have hcol := cleared_rhombus_collapse g h c hg hh hac
  have hcs_neg : (1 + g) * (1 - h) * (1 + g) = (2 - 2 * c) • (1 + g) := by
    have h1 := cleared_corner_sandwich g (-h) (-c) hg (anticomm_neg_right g h c hac)
    have hs1 : (1 : A) + -h = 1 - h := by abel
    have hs2 : (2 : R) + 2 * (-c) = 2 - 2 * c := by ring
    rw [hs1, hs2] at h1
    exact h1
  calc (1 + g) * (1 + h) * (1 - g) * (1 - h) * (1 + g)
      = ((-(2 + 2 * c)) • ((1 + g) * (1 - h))) * (1 + g) := by rw [hcol]
    _ = (-(2 + 2 * c)) • ((1 + g) * (1 - h) * (1 + g)) := by rw [smul_mul_assoc]
    _ = (-(2 + 2 * c)) • ((2 - 2 * c) • (1 + g)) := by rw [hcs_neg]
    _ = (-(2 + 2 * c) * (2 - 2 * c)) • (1 + g) := by rw [smul_smul]
    _ = (4 * c ^ 2 - 4) • (1 + g) := by congr 1; ring

/-- **Length-8 maximal-trace figure-8 sign reversal (`+75/256` on `A4*`):**
The reduced 6-projector cyclic word of the length-8 walk `(+g, +g, -h, -g, +h, +h, -g, -h)`
equals `(-(2 - 2 * c)) • R_Q = (4 - 4 * c^2) • ((1 + g)(1 - h))`. Since `-(2 - 2 * c) < 0`
for all `c < 1`, its trace reverses sign relative to the 4-step rhombus `R_Q`, producing the
maximum positive trace (`+75/256`, hence negative fermion loop weight `w < 0`) among all
101,040 closed non-backtracking walks of length 8 on `A4*`. -/
theorem cleared_w8_figure_eight (g h : A) (c : R) (hg : g * g = 1) (hh : h * h = 1)
    (hac : g * h + h * g = (2 * c) • (1 : A)) :
    (1 + g) * (1 - h) * (1 - g) * (1 + h) * (1 - g) * (1 - h)
      = (-(2 - 2 * c)) • ((1 + g) * (1 + h) * (1 - g) * (1 - h)) := by
  have hh_neg : (-h) * (-h) = 1 := by rw [neg_mul_neg, hh]
  have hcol_neg : (1 + g) * (1 - h) * (1 - g) * (1 + h)
      = (-(2 - 2 * c)) • ((1 + g) * (1 + h)) := by
    have h1 := cleared_rhombus_collapse g (-h) (-c) hg hh_neg (anticomm_neg_right g h c hac)
    have hs1 : (1 : A) + -h = 1 - h := by abel
    have hs2 : (1 : A) - -h = 1 + h := by abel
    have hs3 : -(2 + 2 * (-c) : R) = -(2 - 2 * c) := by ring
    rw [hs1, hs2, hs3] at h1
    exact h1
  calc (1 + g) * (1 - h) * (1 - g) * (1 + h) * (1 - g) * (1 - h)
      = ((-(2 - 2 * c)) • ((1 + g) * (1 + h))) * (1 - g) * (1 - h) := by rw [hcol_neg]
    _ = (-(2 - 2 * c)) • ((1 + g) * (1 + h) * (1 - g) * (1 - h)) := by
          rw [smul_mul_assoc, smul_mul_assoc]

/-- **`A4*` cleared rhombus eigenvalue:** for any distinct `A4*` lattice directions
(`4 * c = -1` or `4 * c = 1`), the cleared rhombus eigenvalue satisfies
`16 * (4 * c^2 - 4) = -60` (corresponding to `-(1 - c^2)/4 = -15/64`). -/
theorem a4star_rhombus_eigenvalue_cleared (c : R) (hc : 4 * c = -1 ∨ 4 * c = 1) :
    16 * (4 * c ^ 2 - 4) = -60 := by
  rcases hc with h | h
  · linear_combination 4 * (4 * c - 1) * h
  · linear_combination 4 * (4 * c + 1) * h

end CliffordRhombus

/-! ## §2. Pure Ring-First `A4*` Walk-by-Walk Sizes Failure at the Physical Gap -/

section CornerRowSumOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Pure ring-first tight bracket on the `A4*` walk-sizes row sum** (lifts
`SpinorLoopCeiling.cornerRowSum_bounds` without square roots or archimedean reals):
for nonnegative `s3, s5 : R` satisfying `8 * s3^2 = 3` and `8 * s5^2 = 5`, the corner row sum
`1 + 4 * s3 + 4 * s5` satisfies `6611 < 1000 * (1 + 4 * s3 + 4 * s5) < 6613`. -/
theorem a4star_cornerRowSum_tight_bounds (s3 s5 : R) (hs3 : 0 ≤ s3) (hs5 : 0 ≤ s5)
    (h3 : 8 * s3 ^ 2 = 3) (h5 : 8 * s5 ^ 2 = 5) :
    6611 < 1000 * (1 + 4 * s3 + 4 * s5) ∧ 1000 * (1 + 4 * s3 + 4 * s5) < 6613 := by
  have hu2 : (1000 * (4 * s3)) ^ 2 = 6000000 := by linear_combination 2000000 * h3
  have hv2 : (1000 * (4 * s5)) ^ 2 = 10000000 := by linear_combination 2000000 * h5
  have hu_lo : 2449 < 1000 * (4 * s3) := by
    have hfact : (1000 * (4 * s3) - 2449) * (1000 * (4 * s3) + 2449) =
        (1000 * (4 * s3)) ^ 2 - 5997601 := by ring
    have hmul : 0 < (1000 * (4 * s3) - 2449) * (1000 * (4 * s3) + 2449) := by linarith
    have hpos : (0 : R) ≤ 1000 * (4 * s3) + 2449 := by linarith
    have hsub := pos_of_mul_pos_left hmul hpos
    linarith
  have hu_hi : 1000 * (4 * s3) < 2450 := by
    have hfact : (2450 - 1000 * (4 * s3)) * (2450 + 1000 * (4 * s3)) =
        6002500 - (1000 * (4 * s3)) ^ 2 := by ring
    have hmul : 0 < (2450 - 1000 * (4 * s3)) * (2450 + 1000 * (4 * s3)) := by linarith
    have hpos : (0 : R) ≤ 2450 + 1000 * (4 * s3) := by linarith
    have hsub := pos_of_mul_pos_left hmul hpos
    linarith
  have hv_lo : 3162 < 1000 * (4 * s5) := by
    have hfact : (1000 * (4 * s5) - 3162) * (1000 * (4 * s5) + 3162) =
        (1000 * (4 * s5)) ^ 2 - 9998244 := by ring
    have hmul : 0 < (1000 * (4 * s5) - 3162) * (1000 * (4 * s5) + 3162) := by linarith
    have hpos : (0 : R) ≤ 1000 * (4 * s5) + 3162 := by linarith
    have hsub := pos_of_mul_pos_left hmul hpos
    linarith
  have hv_hi : 1000 * (4 * s5) < 3163 := by
    have hfact : (3163 - 1000 * (4 * s5)) * (3163 + 1000 * (4 * s5)) =
        10004569 - (1000 * (4 * s5)) ^ 2 := by ring
    have hmul : 0 < (3163 - 1000 * (4 * s5)) * (3163 + 1000 * (4 * s5)) := by linarith
    have hpos : (0 : R) ≤ 3163 + 1000 * (4 * s5) := by linarith
    have hsub := pos_of_mul_pos_left hmul hpos
    linarith
  constructor <;> linarith

/-- **Naive walk-by-walk sizes ceiling fails at the physical `q_0` gap on `A4*`:**
both the gap-closure value `5` and every physical diagonal `δ_f` with `1000 * δ_f ≤ 5166`
(including `δ_f(q_0) ≈ 5.16505`) lie strictly below `1 + 4 * s3 + 4 * s5`. -/
theorem a4star_sizes_bound_fails_at_physical_gap (s3 s5 δf : R) (hs3 : 0 ≤ s3) (hs5 : 0 ≤ s5)
    (h3 : 8 * s3 ^ 2 = 3) (h5 : 8 * s5 ^ 2 = 5) (hδ : 1000 * δf ≤ 5166) :
    5 < 1 + 4 * s3 + 4 * s5 ∧ δf < 1 + 4 * s3 + 4 * s5 := by
  have hlo := (a4star_cornerRowSum_tight_bounds s3 s5 hs3 hs5 h3 h5).1
  constructor <;> linarith

end CornerRowSumOrdered

/-! ## §3. Exact `qou-afb4` Signed-Loop Dressed-Ceiling Conditions & Sharp Obstruction -/

section SignedDressedCeiling

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **Exact signed-loop dressed difference identity:** splitting each grouped holonomy-class
weight `w J = wPos J - wNeg J` and writing the damping deficit `δ J = 1 - ρ J`,
`X - X_ν = D_pos - D_neg`. -/
theorem signed_dressed_difference {ι : Type*} (S : Finset ι) (wPos wNeg β ρ : ι → R) :
    (∑ J ∈ S, (wPos J - wNeg J) * β J ^ 2) -
    (∑ J ∈ S, (wPos J - wNeg J) * β J ^ 2 * ρ J) =
    (∑ J ∈ S, wPos J * β J ^ 2 * (1 - ρ J)) -
    (∑ J ∈ S, wNeg J * β J ^ 2 * (1 - ρ J)) := by
  rw [← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun J _ => ?_
  ring

/-- **Dressed one-loop ceiling from positive-sector damping dominance (`qou-afb4`):**
if the positive-weight damping loss dominates the negative-weight damping loss
(`D_neg ≤ D_pos`), then `X_ν ≤ X`, and hence `P = X_ν - V ≤ X` whenever `0 ≤ V`. -/
theorem dressed_one_loop_ceiling_of_sector_dominance {ι : Type*} (S : Finset ι)
    (wPos wNeg β ρ : ι → R) (V : R) (hV : 0 ≤ V)
    (hdom : (∑ J ∈ S, wNeg J * β J ^ 2 * (1 - ρ J)) ≤
            (∑ J ∈ S, wPos J * β J ^ 2 * (1 - ρ J))) :
    let X := ∑ J ∈ S, (wPos J - wNeg J) * β J ^ 2
    let Xν := ∑ J ∈ S, (wPos J - wNeg J) * β J ^ 2 * ρ J
    Xν ≤ X ∧ Xν - V ≤ X := by
  intro X Xν
  have hdiff := signed_dressed_difference S wPos wNeg β ρ
  constructor <;> linarith

/-- **Variance-assisted strict dressed ceiling:** even if `X_ν` slightly exceeds `X`, the
physical response `P = X_ν - V` lies strictly below one loop (`P < X`) whenever
`D_neg < V + D_pos`. -/
theorem variance_assisted_dressed_ceiling {ι : Type*} (S : Finset ι)
    (wPos wNeg β ρ : ι → R) (V : R)
    (hdom : (∑ J ∈ S, wNeg J * β J ^ 2 * (1 - ρ J)) <
            V + (∑ J ∈ S, wPos J * β J ^ 2 * (1 - ρ J))) :
    (∑ J ∈ S, (wPos J - wNeg J) * β J ^ 2 * ρ J) - V <
    (∑ J ∈ S, (wPos J - wNeg J) * β J ^ 2) := by
  have hdiff := signed_dressed_difference S wPos wNeg β ρ
  linarith

/-- **Short-loop positivity dominance ceiling (`A4*` `L ≤ 7` vs `L ≥ 8` split):**
Given disjoint holonomy sectors `sShort` and `sLong` where every short-loop class has zero
negative weight (`∀ J ∈ sShort, wNeg J = 0` — certified exhaustively in exact integer
`Cl(A4*)` arithmetic for all 12,560 closed non-backtracking walks of length `L ≤ 7`), if the
long-loop positive sector has `wPos J ≥ 0` and `ρ J ≤ 1` and the short-loop positive damping
loss strictly exceeds the long-loop negative damping loss, then `X_ν < X` and `P < X`
strictly — regardless of the size of higher positive loops or `V ≥ 0`. -/
theorem short_loop_positivity_dominance_ceiling {ι : Type*} [DecidableEq ι]
    (sShort sLong : Finset ι) (hdisj : Disjoint sShort sLong)
    (wPos wNeg β ρ : ι → R) (V : R) (hV : 0 ≤ V)
    (hwNegShort : ∀ J ∈ sShort, wNeg J = 0)
    (hwPosLong : ∀ J ∈ sLong, 0 ≤ wPos J)
    (hρLong : ∀ J ∈ sLong, ρ J ≤ 1)
    (hdom : (∑ J ∈ sLong, wNeg J * β J ^ 2 * (1 - ρ J)) <
            (∑ J ∈ sShort, wPos J * β J ^ 2 * (1 - ρ J))) :
    let X := ∑ J ∈ sShort ∪ sLong, (wPos J - wNeg J) * β J ^ 2
    let Xν := ∑ J ∈ sShort ∪ sLong, (wPos J - wNeg J) * β J ^ 2 * ρ J
    Xν < X ∧ Xν - V < X := by
  intro X Xν
  have hdiff := signed_dressed_difference (sShort ∪ sLong) wPos wNeg β ρ
  have hpos_union :
      (∑ J ∈ sShort ∪ sLong, wPos J * β J ^ 2 * (1 - ρ J)) =
      (∑ J ∈ sShort, wPos J * β J ^ 2 * (1 - ρ J)) +
      (∑ J ∈ sLong, wPos J * β J ^ 2 * (1 - ρ J)) :=
    Finset.sum_union hdisj
  have hneg_union :
      (∑ J ∈ sShort ∪ sLong, wNeg J * β J ^ 2 * (1 - ρ J)) =
      (∑ J ∈ sShort, wNeg J * β J ^ 2 * (1 - ρ J)) +
      (∑ J ∈ sLong, wNeg J * β J ^ 2 * (1 - ρ J)) :=
    Finset.sum_union hdisj
  have hneg_short : (∑ J ∈ sShort, wNeg J * β J ^ 2 * (1 - ρ J)) = 0 :=
    Finset.sum_eq_zero fun J hJ => by rw [hwNegShort J hJ]; ring
  have hpos_long_nonneg : 0 ≤ (∑ J ∈ sLong, wPos J * β J ^ 2 * (1 - ρ J)) :=
    Finset.sum_nonneg fun J hJ =>
      mul_nonneg (mul_nonneg (hwPosLong J hJ) (sq_nonneg (β J))) (sub_nonneg.2 (hρLong J hJ))
  constructor <;> linarith

/-- **Sharp signed-weight obstruction (why `|det M(A)| ≤ det M(0)` + `P ≤ X_ν` + `X > 0`
alone cannot imply `X_ν ≤ X`):**
There exist two holonomy classes with `w_1 = +2`, `w_2 = -1`, `β_1 = β_2 = 1`, zero variance
`V = 0`, and cleared cosine averages `4 ρ_1 = 3`, `4 ρ_2 = 1` (both in `[0, 1]`) such that
the one-loop response is strictly positive (`4 X = 4 > 0`) and `P = X_ν`, yet the dressed
one-loop value strictly EXCEEDS the undressed one-loop value (`4 X = 4 < 5 = 4 X_ν`).
Thus positive-sector damping dominance is genuinely necessary for `qou-afb4`. -/
theorem signed_weight_obstruction_without_sector_dominance :
    ∃ (w1 w2 ρ1_4 ρ2_4 : R),
      0 < w1 ∧ w2 < 0 ∧
      0 ≤ ρ1_4 ∧ ρ1_4 ≤ 4 ∧
      0 ≤ ρ2_4 ∧ ρ2_4 ≤ 4 ∧
      0 < 4 * (w1 + w2) ∧
      4 * (w1 + w2) < w1 * ρ1_4 + w2 * ρ2_4 := by
  refine ⟨2, -1, 3, 1, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num

end SignedDressedCeiling

/-! ## §4. Dynamical `-h^2` Loop-Sign Selection & Sublinear Two-Loop Curvature Bridge -/

section DynamicalSignAndCurvature

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Complete dynamical `-h^2` loop-sign derivation conditional on `qou-afb4` sector dominance:**
If the effective polarization `P_eff = X_ν - V` satisfies the variance-assisted signed-loop
sector-dominance condition `D_neg < V + D_pos`, then `P_eff < X` strictly; consequently, for
`A_FormA = B + α * X` and `A = B + α * P_eff` with `0 < α` and `A_FormA - A = c_eff * α^2`,
we obtain BOTH `A < A_FormA` AND `0 < c_eff`, dynamically ruling out the `+h^2` sign (`c_eff < 0`)
and selecting the `-h^2` loop sign (`c_eff > 0`). -/
theorem dressed_sector_dominance_forces_neg_two_loop_sign {ι : Type*} (S : Finset ι)
    (wPos wNeg β ρ : ι → R) (V B α c_eff : R) (hα : 0 < α)
    (hdom : (∑ J ∈ S, wNeg J * β J ^ 2 * (1 - ρ J)) <
            V + (∑ J ∈ S, wPos J * β J ^ 2 * (1 - ρ J)))
    (hceff : (B + α * (∑ J ∈ S, (wPos J - wNeg J) * β J ^ 2)) -
             (B + α * ((∑ J ∈ S, (wPos J - wNeg J) * β J ^ 2 * ρ J) - V)) = c_eff * α ^ 2) :
    let X := ∑ J ∈ S, (wPos J - wNeg J) * β J ^ 2
    let P_eff := (∑ J ∈ S, (wPos J - wNeg J) * β J ^ 2 * ρ J) - V
    P_eff < X ∧ B + α * P_eff < B + α * X ∧ 0 < c_eff := by
  intro X P_eff
  have hP : P_eff < X := variance_assisted_dressed_ceiling S wPos wNeg β ρ V hdom
  have hA : B + α * P_eff < B + α * X := by
    have hmul : α * P_eff < α * X := mul_lt_mul_of_pos_left hP hα
    linarith
  have hc : 0 < c_eff := by
    have hpos : 0 < c_eff * α ^ 2 := by linarith
    have hα2 : (0 : R) ≤ α ^ 2 := sq_nonneg α
    exact pos_of_mul_pos_left hpos hα2
  exact ⟨hP, hA, hc⟩

/-- **Exact unit-invariant sublinear two-loop curvature threshold:**
for one-loop screening `C_0 > 0` and relative dressed damping slope `κ` (so `-C_1 = κ * C_0`),
the sublinear curvature condition `C_0^3 < 2 * C_0 * (-C_1)` holds if and only if
`C_0 < 2 * κ`. For Form B (`C_0 = H_q`, `κ = h^2`), this reduces to `H_q < 2 * h^2`;
for the `A4*` spin-1/2 dressed response (`κ_α = 4π κ_P`), `2 * κ_α / C_0 ≈ 12.3 > 1`. -/
theorem sublinear_curvature_iff_damping_slope_exceeds_half_C0 (C0 C1 κ : R)
    (hC0 : 0 < C0) (hC1 : -C1 = κ * C0) :
    C0 ^ 3 < 2 * C0 * (-C1) ↔ C0 < 2 * κ := by
  rw [hC1]
  have hC0sq : 0 < C0 ^ 2 := by rw [sq]; exact mul_pos hC0 hC0
  have hfact : (2 * κ - C0) * C0 ^ 2 = 2 * C0 * (κ * C0) - C0 ^ 3 := by ring
  constructor
  · intro h
    have hmul : 0 < (2 * κ - C0) * C0 ^ 2 := by linarith
    have hsub := pos_of_mul_pos_left hmul hC0sq.le
    linarith
  · intro h
    have hmul : 0 < (2 * κ - C0) * C0 ^ 2 := mul_pos (by linarith) hC0sq
    linarith

/-- **Sublinear two-loop curvature with arbitrary cubic term `C_2`:**
for `C_0 > 0` and `-C_1 = κ * C_0`, the full threshold `C_0^3 + C_2 < 2 * C_0 * (-C_1)` holds
whenever `C_2 < (2 * κ - C_0) * C_0^2`. -/
theorem sublinear_curvature_with_cubic_correction (C0 C1 C2 κ : R)
    (hC1 : -C1 = κ * C0) (hC2 : C2 < (2 * κ - C0) * C0 ^ 2) :
    C0 ^ 3 + C2 < 2 * C0 * (-C1) := by
  rw [hC1]
  have hfact : (2 * κ - C0) * C0 ^ 2 = 2 * C0 * (κ * C0) - C0 ^ 3 := by ring
  linarith

end DynamicalSignAndCurvature

end QOU.StandardModel.SpinHalfDressedCeilingAndA4StarBridge
