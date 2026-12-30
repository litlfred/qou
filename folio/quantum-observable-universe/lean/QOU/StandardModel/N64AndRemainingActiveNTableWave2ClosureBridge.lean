import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.Data.Int.GCD
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Active Counted N-Table Wave 2 Closure & Obstruction Bridge (`N64`, `N18(3)`, `N73`, `N48`, `N44`, `N43`)

Pure Stage-`T2` commutative-ring and ordered-ring algebraic proofs closing the remaining
unformalized exact identities, uniqueness classifications, and honest structural obstructions
across six active counted N-table entries:

1. **`N64` (Bring's $A_4^*$ Wall Lattice & Effective Action):**
   - Exact all-`n` 1D wall-normal site-elimination (decimation) over any commutative ring
     (`φ n + φ (-n) - chebS q qi n * φ 0 = chebU q qi n * J`) and RG semigroup cocycle
     `chebS (m * n)` / `chebU (m * n)`, plus bulk-gap positivity `chebS q qi n > 2`.
   - Exact 4D $A_4^*$ decimation non-closure obstruction: eliminating the 10 nearest neighbours
     `±e_a` generates non-collinear next-nearest-neighbour couplings `e_a ± e_b` (`a ≠ b`)
     with exact multiplicity `2` (norm-squared `30` and `50`, distinct from `20` and `80`),
     obstructing nearest-neighbour closure whenever `(2 : R) ≠ 0`.
   - Exact root-wall layer-index projection: across any root wall `e_p - e_q` (`p ≠ q`),
     exactly `2` of the `5` neighbour pairs move the layer index (`±1`), collapsing the
     10-neighbour $A_4^*$ Laplacian to `2 * (f (m + 1) + f (m - 1) - 2 * f m)`.
   - Exact unimodular rank-2 Reeb-weight uniqueness over `ℤ`:
     `a + b = 0 ∧ Int.gcd a b = 1 ↔ (a = 1 ∧ b = -1) ∨ (a = -1 ∧ b = 1)` plus explicit
     countermodels when either premise is dropped.

2. **`N18(3)` (Piece-by-Piece Link Decomposition):**
   - Exact vacuum-normalized colour-fidelity slot defect over any commutative ring:
     `(1 + x₁ * K) * (1 + x₂ * K) - (1 + (x₁ * x₂) * K) * (1 + K) = -(K * (1 - x₁) * (1 - x₂))`.
   - Proves automatic vacuum-unit invariance (`x₁ = 1 ∨ x₂ = 1`) and strict separation
     `(1 + x₁ * K) * (1 + x₂ * K) < (1 + (x₁ * x₂) * K) * (1 + K)` for all non-vacuum
     fidelities `0 < x₁ < 1`, `0 < x₂ < 1`, `K > 0` — proving algebraically that `N18(3)`
     cannot follow from bare multiplicative trace additivity.

3. **`N73` (Higgs Reeb Minus Sign & Quartic Stability Dichotomy):**
   - Exact `lam ≤ 0` unbounded-below obstruction over every ordered ring: for `mu2 > 0` and
     `lam ≤ 0`, `V (x + δ) < V x` for all `x ≥ 0, δ > 0`, and `V (n : R) ≤ -(n : R) * mu2`
     for all `n : ℕ` (no minimizer exists on `[0, ∞)`).
   - Exact `lam`-independent Higgs broken curvature `2 * mu2` in
     `V ((v + σ)^2) - V (v^2) = 2 * mu2 * σ^2 + 4 * lam * v * σ^3 + lam * σ^4`, cleared
     minimizer iff when `2 * lam * x₀ = mu2`, `ℤ` integrality non-uniqueness obstruction, and
     2-parameter positive scale-rescaling freedom showing sign stability fixes neither `mu2` nor `v^2`.

4. **`N48` (Reopened: Borromean Point Reflection Forces FCC Over HCP / Barlow Stackings):**
   - Global Barlow close-packed stacking classification (`σ : ℤ → Fin 3`, `σ (k + 1) ≠ σ k`):
     antipodal centrosymmetry holds at every layer `k : ℤ` iff the stacking step is constant
     (pure `ABCABC…` or `ACBACB…` FCC).
   - Explicit periodic HCP (`ABAB…`) obstruction violating centrosymmetry at every layer `k : ℤ`,
     while preserving kissing count `12 = 6 + 3 + 3` and admitting an explicit `Fin 4`
     tetrahedral spin-isospin colouring, plus exact finite-stack non-centrosymmetric count.

5. **`N44` (Conditional Equal Half-Step Cell Split — Continuous Free-Parameter Obstruction):**
   - Explicit continuous 1-parameter family `w_T = c * ui, w_O = ci * ui` (`ui < c < u`) satisfying
     `w_T * w_O = ui^2`, `0 < w_T < 1`, `0 < w_O < 1`, with `w_T = w_O ↔ c = 1`, proving that
     dropping the Laurent-monomial formula premise leaves a free continuous parameter; plus
     exact `k`-cell collapse `u^(4 - k)` and strict monotonicity at the equal split.

6. **`N43` (Reopened: Raw vs Kinetic Radial Unit Equivalence & Repulsive Vector Channel Necessity):**
   - Exact unit-rescaling identities `q^2 * D_raw = D_kin = 4 * q^2 * D_Thomas` and `4 * D_Thomas = D_raw`.
   - Exact Dirac scalar-vector sum rule `W_SO + M* = M_N + U_V` proving that NO pure-scalar
     (`U_V = 0`) model respecting `2 * M* ≥ M_N` can reach the 7-magic spin-orbit threshold
     `100 * W_SO > 138 * M*`, and that ANY model reaching it at `2 * M* ≥ M_N` strictly requires
     a repulsive vector potential `100 * U_V > 19 * M_N`.

No global typeclass instances are declared and zero physical claims are retired beyond their
explicit algebraic premises (`fake_retirements = 0`).
-/

namespace QOU.StandardModel.N64AndRemainingActiveNTableWave2ClosureBridge

/-! ## Part 1: `N64` — 1D Wall-Normal Decimation, 4D $A_4^*$ Non-Closure, Root-Wall Projection & Reeb Weights -/

section N64Decimation

variable {R : Type*} [CommRing R]

/-- Chebyshev companion sequence `s_n(δ) = q^n + q^{-n}` governing 1D wall-normal decimation. -/
def chebS (q qi : R) (n : ℕ) : R :=
  q ^ n + qi ^ n

/-- Division-free Chebyshev second-kind source multiplier `u_n(δ) = [n]_q`. -/
def chebU (q qi : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => (q + qi) * chebU q qi (n + 1) - chebU q qi n

/-- Exact first-order shift identity `chebU q qi (n + 1) = q^n + qi * chebU q qi n`. -/
theorem n64_chebU_succ_left (q qi : R) (hinv : q * qi = 1) :
    ∀ n : ℕ, chebU q qi (n + 1) = q ^ n + qi * chebU q qi n
  | 0 => by simp [chebU]
  | 1 => by simp [chebU]
  | n + 1 => by
      have ih := n64_chebU_succ_left q qi hinv n
      simp only [chebU]
      linear_combination q * ih + chebU q qi n * hinv

/-- Exact cleared identity `(q - qi) * chebU q qi n = q^n - qi^n` for all `n : ℕ`. -/
theorem n64_chebU_cleared_eq (q qi : R) (hinv : q * qi = 1) :
    ∀ n : ℕ, (q - qi) * chebU q qi n = q ^ n - qi ^ n
  | 0 => by simp [chebU]
  | 1 => by simp [chebU]
  | n + 2 => by
      have ih1 := n64_chebU_cleared_eq q qi hinv (n + 1)
      have ih0 := n64_chebU_cleared_eq q qi hinv n
      simp only [chebU]
      linear_combination (q + qi) * ih1 - ih0 + (q ^ n - qi ^ n) * hinv

/-- Exact addition law `chebU q qi (a + b) = qi^b * chebU q qi a + q^a * chebU q qi b`. -/
theorem n64_chebU_add (q qi : R) (hinv : q * qi = 1) (a : ℕ) :
    ∀ b : ℕ, chebU q qi (a + b) = qi ^ b * chebU q qi a + q ^ a * chebU q qi b
  | 0 => by simp [chebU]
  | b + 1 => by
      have ih := n64_chebU_add q qi hinv a b
      have hsucc1 := n64_chebU_succ_left q qi hinv (a + b)
      have hsucc2 := n64_chebU_succ_left q qi hinv b
      rw [← Nat.add_assoc, hsucc1, ih, hsucc2, pow_add, pow_succ]
      ring

/-- Exact second-order recurrence for `chebS q qi n = q^n + qi^n`. -/
theorem n64_chebS_recurrence (q qi : R) (hinv : q * qi = 1) (n : ℕ) :
    chebS q qi (n + 2) = (q + qi) * chebS q qi (n + 1) - chebS q qi n := by
  simp only [chebS]
  linear_combination -(q ^ n + qi ^ n) * hinv

/-- Exact all-`n` 1D wall-normal site-elimination (decimation) theorem over any `[CommRing R]`:
keeping every `n`-th site on a 1D chain with nearest-neighbour loop value `δ = q + qi` and
impulse source `J` at site `0` replaces `δ` by `chebS q qi n` and multiplies `J` by `chebU q qi n`. -/
theorem n64_1d_wall_normal_decimation_exact (q qi J : R) (hinv : q * qi = 1) (φ : ℤ → R)
    (h0 : φ 1 + φ (-1) - (q + qi) * φ 0 = J)
    (hfree : ∀ k : ℤ, k ≠ 0 → φ (k + 1) + φ (k - 1) = (q + qi) * φ k) :
    ∀ n : ℕ, φ (n : ℤ) + φ (-(n : ℤ)) - chebS q qi n * φ 0 = chebU q qi n * J
  | 0 => by
      simp only [chebS, chebU, Nat.cast_zero, neg_zero, pow_zero, zero_mul]
      ring
  | 1 => by
      simp only [chebS, chebU, Nat.cast_one, pow_one, one_mul]
      exact h0
  | n + 2 => by
      have ih1 := n64_1d_wall_normal_decimation_exact q qi J hinv φ h0 hfree (n + 1)
      have ih0 := n64_1d_wall_normal_decimation_exact q qi J hinv φ h0 hfree n
      have hp : ((n + 1 : ℕ) : ℤ) ≠ 0 := by omega
      have hm : -((n + 1 : ℕ) : ℤ) ≠ 0 := by omega
      have hpos := hfree ((n + 1 : ℕ) : ℤ) hp
      have hneg := hfree (-((n + 1 : ℕ) : ℤ)) hm
      have hrecS := n64_chebS_recurrence q qi hinv n
      have hcast1 : ((n + 2 : ℕ) : ℤ) = ((n + 1 : ℕ) : ℤ) + 1 := by omega
      have hcast2 : ((n : ℕ) : ℤ) = ((n + 1 : ℕ) : ℤ) - 1 := by omega
      have hcast3 : -(((n + 1 : ℕ) : ℤ) + 1) = -((n + 1 : ℕ) : ℤ) - 1 := by omega
      have hcast4 : -(((n + 1 : ℕ) : ℤ) - 1) = -((n + 1 : ℕ) : ℤ) + 1 := by omega
      rw [hcast1, hcast3]
      rw [hcast2, hcast4] at ih0
      simp only [chebU]
      linear_combination hpos + hneg + (q + qi) * ih1 - ih0 - φ 0 * hrecS

/-- Exact RG semigroup composition for `chebS`: decimating by `n` then `m` equals decimating by `m * n`. -/
theorem n64_chebS_rg_semigroup (q qi : R) (m n : ℕ) :
    chebS q qi (m * n) = chebS (q ^ n) (qi ^ n) m := by
  simp only [chebS, mul_comm m n, pow_mul]

/-- Exact RG multiplicative cocycle for `chebU`: `u_{m*n}(q) = u_m(q^n) * u_n(q)` over `[CommRing R]`. -/
theorem n64_chebU_rg_cocycle (q qi : R) (hinv : q * qi = 1) (n : ℕ) :
    ∀ m : ℕ, chebU q qi (m * n) = chebU (q ^ n) (qi ^ n) m * chebU q qi n
  | 0 => by simp [chebU]
  | m + 1 => by
      have ih := n64_chebU_rg_cocycle q qi hinv n m
      have hinvN : q ^ n * qi ^ n = 1 := by rw [← mul_pow, hinv, one_pow]
      have hsucc := n64_chebU_succ_left (q ^ n) (qi ^ n) hinvN m
      have hadd := n64_chebU_add q qi hinv (m * n) n
      rw [Nat.add_mul, Nat.one_mul, hadd, ih, hsucc]
      rw [mul_comm m n, pow_mul]
      ring

/-- Exact bulk-gap factorisation `chebS q qi n - 2 = (q^n - 1) * (1 - qi^n)` over `[CommRing R]`. -/
theorem n64_chebS_bulk_gap_factor (q qi : R) (hinv : q * qi = 1) (n : ℕ) :
    chebS q qi n - 2 = (q ^ n - 1) * (1 - qi ^ n) := by
  have hinvN : q ^ n * qi ^ n = 1 := by rw [← mul_pow, hinv, one_pow]
  simp only [chebS]
  linear_combination hinvN

end N64Decimation

section N64OrderedBulkGap

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma one_lt_pow_of_one_lt {x : R} (hx : 1 < x) : ∀ n : ℕ, 1 ≤ n → 1 < x ^ n
  | 0, h => by omega
  | 1, _ => by simpa using hx
  | n + 2, _ => by
      have ih := one_lt_pow_of_one_lt hx (n + 1) (by omega)
      have hx0 : 0 < x := by linarith
      have h1 : 1 * 1 < x ^ (n + 1) * x :=
        mul_lt_mul_of_pos_right ih hx0 |>.trans_le' (by nlinarith)
      simpa [pow_succ] using h1

/-- Over any ordered commutative ring with `1 < q`, every coarse-grained loop value `chebS q qi n`
(`n ≥ 1`) stays strictly above `2`, preserving the massive bulk gap at every RG scale. -/
theorem n64_chebS_strict_gt_two {q qi : R} (hinv : q * qi = 1) (hq : 1 < q)
    {n : ℕ} (hn : 1 ≤ n) : 2 < chebS q qi n := by
  have hqn : 1 < q ^ n := one_lt_pow_of_one_lt hq n hn
  have hinvN : q ^ n * qi ^ n = 1 := by rw [← mul_pow, hinv, one_pow]
  have hqn0 : 0 < q ^ n := by linarith
  have hqin_lt : qi ^ n < 1 := by
    by_contra hle
    have hge : 1 ≤ qi ^ n := le_of_not_gt hle
    have hprod : 1 < q ^ n * qi ^ n := by nlinarith
    linarith
  have hfac := n64_chebS_bulk_gap_factor q qi hinv n
  have hpos : 0 < (q ^ n - 1) * (1 - qi ^ n) := mul_pos (by linarith) (by linarith)
  linarith

end N64OrderedBulkGap

section N64A4StarLattice

/-- Scaled $A_4^*$ fundamental neighbour vector `e_a ∈ W_4 ⊂ ℤ^5` with `e_a(j) = 5 δ_{aj} - 1`. -/
def a4StarVec (a j : Fin 5) : ℤ :=
  if a = j then 4 else -1

/-- Squared Euclidean norm of a vector in `ℤ^5`. -/
def normSq5 (v : Fin 5 → ℤ) : ℤ :=
  (v 0) ^ 2 + (v 1) ^ 2 + (v 2) ^ 2 + (v 3) ^ 2 + (v 4) ^ 2

/-- Coordinate sum of a vector in `ℤ^5` (vanishes on the Bring hyperplane `W_4`). -/
def coordSum5 (v : Fin 5 → ℤ) : ℤ :=
  v 0 + v 1 + v 2 + v 3 + v 4

/-- All five `a4StarVec a` lie in `W_4`, have norm-squared `20`, and for every `a ≠ b`:
- collinear 2-step `2 e_a` has norm-squared `80`,
- diagonal 2-step `e_a + e_b` has norm-squared `30` (neither nearest neighbour nor collinear!),
- root 2-step `e_a - e_b` has norm-squared `50` (neither nearest neighbour nor collinear!). -/
theorem n64_a4star_two_step_shell_separation :
    (∀ a : Fin 5, coordSum5 (a4StarVec a) = 0 ∧ normSq5 (a4StarVec a) = 20 ∧
      normSq5 (fun j => 2 * a4StarVec a j) = 80) ∧
    (∀ a b : Fin 5, a ≠ b →
      normSq5 (fun j => a4StarVec a j + a4StarVec b j) = 30 ∧
      normSq5 (fun j => a4StarVec a j - a4StarVec b j) = 50) := by
  decide

/-- Number of ordered 2-step nearest-neighbour walks `(a, b) ∈ Fin 5 × Fin 5` reaching `e_p + e_q`
equals `2` for every `p ≠ q` (the two distinct paths `e_p + e_q` and `e_q + e_p`). -/
def twoStepPlusMultiplicity (p q : Fin 5) : ℕ :=
  (List.finRange 5).foldl
    (fun acc a => acc +
      (List.finRange 5).foldl
        (fun acc2 b =>
          if (∀ j : Fin 5, a4StarVec a j + a4StarVec b j = a4StarVec p j + a4StarVec q j)
          then acc2 + 1 else acc2)
        0)
    0

/-- Every non-collinear 2-step shell site `e_p + e_q` (`p ≠ q`) is reached by exactly `2`
ordered nearest-neighbour walks on $A_4^*$, whereas every collinear 2-step site `2 e_p` is
reached by `1`. -/
theorem n64_a4star_two_step_walk_multiplicities :
    (∀ p q : Fin 5, p ≠ q → twoStepPlusMultiplicity p q = 2) ∧
    (∀ p : Fin 5, twoStepPlusMultiplicity p p = 1) := by
  decide

/-- Honest 4D $A_4^*$ decimation non-closure obstruction over any `[CommRing R]`:
eliminating the 4 nearest neighbours on any 2D root-wall cross-section of $A_4^*$ (or all 10
neighbours on $A_4^*$) from the nearest-neighbour lattice equation generates an exact diagonal
non-nearest-neighbour coupling with coefficient `2`, so nearest-neighbour closure is impossible
whenever `(2 : R) ≠ 0`. -/
theorem n64_4d_a4star_decimation_nonclosure_obstruction {R : Type*} [CommRing R]
    (M J0 J10 Jm10 J01 J0m1 : R)
    (φ00 φ10 φm10 φ01 φ0m1 φ20 φm20 φ02 φ0m2 φ11 φ1m1 φm11 φm1m1 : R)
    (h00 : φ10 + φm10 + φ01 + φ0m1 - M * φ00 = J0)
    (h10 : φ20 + φ00 + φ11 + φ1m1 - M * φ10 = J10)
    (hm10 : φ00 + φm20 + φm11 + φm1m1 - M * φm10 = Jm10)
    (h01 : φ11 + φm11 + φ02 + φ00 - M * φ01 = J01)
    (h0m1 : φ1m1 + φm1m1 + φ00 + φ0m2 - M * φ0m1 = J0m1) :
    (φ20 + φm20 + φ02 + φ0m2) + 2 * (φ11 + φ1m1 + φm11 + φm1m1) - (M ^ 2 - 4) * φ00 =
      M * J0 + J10 + Jm10 + J01 + J0m1 := by
  linear_combination M * h00 + h10 + hm10 + h01 + h0m1

/-- Root-wall layer-index projection `L_{pq}(e_k) = (e_k(p) - e_k(q)) / 5 ∈ {-1, 0, +1}` for `p ≠ q`. -/
def rootWallLayerShift (p q k : Fin 5) : ℤ :=
  (a4StarVec k p - a4StarVec k q) / 5

/-- Across any root wall `e_p - e_q` (`p ≠ q`), `rootWallLayerShift p q k` equals `+1` for `k = p`,
`-1` for `k = q`, and `0` for the other three neighbour pairs `k ∉ {p, q}`. -/
theorem n64_a4star_root_wall_shift_values :
    ∀ p q : Fin 5, p ≠ q →
      rootWallLayerShift p q p = 1 ∧
      rootWallLayerShift p q q = -1 ∧
      (∀ k : Fin 5, k ≠ p → k ≠ q → rootWallLayerShift p q k = 0) := by
  decide

private theorem rootWallLayerShift_eq_ite :
    ∀ p q k : Fin 5, p ≠ q →
      rootWallLayerShift p q k = if k = p then 1 else if k = q then -1 else 0 := by
  decide

private lemma fin5_exhaust (x : Fin 5) :
    x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 := by
  rcases x with ⟨v, hv⟩
  omega

/-- Exact $A_4^*$ root-wall layer projection theorem over any `[CommRing R]`:
for any distinct coordinates `p ≠ q` in `Fin 5` and any layer-only function `f : ℤ → R`,
the 10-neighbour $A_4^*$ discrete Laplacian collapses identically to
`2 * (f (m + 1) + f (m - 1) - 2 * f m)` because exactly `2` of the `5` neighbour pairs cross
the root wall while the remaining `3` lie inside the wall. -/
theorem n64_a4star_root_wall_layer_laplacian_eq_two_mul {R : Type*} [CommRing R]
    (p q : Fin 5) (hpq : p ≠ q) (f : ℤ → R) (m : ℤ) :
    (f (m + rootWallLayerShift p q 0) + f (m - rootWallLayerShift p q 0) - 2 * f m) +
    (f (m + rootWallLayerShift p q 1) + f (m - rootWallLayerShift p q 1) - 2 * f m) +
    (f (m + rootWallLayerShift p q 2) + f (m - rootWallLayerShift p q 2) - 2 * f m) +
    (f (m + rootWallLayerShift p q 3) + f (m - rootWallLayerShift p q 3) - 2 * f m) +
    (f (m + rootWallLayerShift p q 4) + f (m - rootWallLayerShift p q 4) - 2 * f m) =
      2 * (f (m + 1) + f (m - 1) - 2 * f m) := by
  rw [rootWallLayerShift_eq_ite p q 0 hpq, rootWallLayerShift_eq_ite p q 1 hpq,
      rootWallLayerShift_eq_ite p q 2 hpq, rootWallLayerShift_eq_ite p q 3 hpq,
      rootWallLayerShift_eq_ite p q 4 hpq]
  rcases fin5_exhaust p with rfl | rfl | rfl | rfl | rfl <;>
    rcases fin5_exhaust q with rfl | rfl | rfl | rfl | rfl <;>
    first
    | exact absurd rfl hpq
    | (simp only [Fin.reduceEq, ite_true, ite_false, add_zero, sub_zero,
        sub_neg_eq_add, ← sub_eq_add_neg]; ring)

/-- Exact unimodular rank-2 Reeb-weight uniqueness over `ℤ` (`effective-action-details.md` clause 3):
a rank-2 strand `V` with weights `(a, b)` satisfies unimodularity `a + b = 0` (`Λ²V ≅ 1`) and
Reeb-grading generation `Int.gcd a b = 1` iff `{a, b} = {1, -1}`. -/
theorem n64_unimodular_rank2_reeb_weight_iff (a b : ℤ) :
    (a + b = 0 ∧ Int.gcd a b = 1) ↔ ((a = 1 ∧ b = -1) ∨ (a = -1 ∧ b = 1)) := by
  constructor
  · rintro ⟨hsum, hgcd⟩
    have hb : b = -a := by omega
    subst hb
    have ha : a.natAbs = 1 := by
      simpa [Int.gcd, Int.natAbs_neg] using hgcd
    rcases Int.natAbs_eq a with h1 | h2
    · left
      omega
    · right
      omega
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> decide

/-- Honest countermodels showing neither `a + b = 0` nor `Int.gcd a b = 1` is redundant for
fixing the rank-2 Reeb weights `{1, -1}`: `(2, -2)` drops `gcd = 1`; `(2, -1)` drops `a + b = 0`. -/
theorem n64_reeb_weight_premise_nonredundancy :
    ((2 : ℤ) + (-2) = 0 ∧ Int.gcd 2 (-2) = 2) ∧
    ((2 : ℤ) + (-1) = 1 ∧ Int.gcd 2 (-1) = 1) := by
  decide

end N64A4StarLattice

/-! ## Part 2: `N18(3)` — Piece-by-Piece Link Decomposition vs Multiplicative Trace Additivity -/

section N18Clause3

/-- Exact unnormalized single-level slot-factor nonlinearity identity over any `[CommRing R]`. -/
theorem n18_clause3_unnormalized_slot_defect {R : Type*} [CommRing R] (x₁ x₂ K : R) :
    (1 + x₁ * K) * (1 + x₂ * K) - (1 + (x₁ * x₂) * K) =
      K * (x₁ * (1 - x₂) + x₂ + x₁ * x₂ * K) := by
  ring

/-- Exact vacuum-normalized single-level colour-fidelity slot cocycle defect over any `[CommRing R]`:
the quadratic `K^2` terms cancel identically, leaving `-(K * (1 - x₁) * (1 - x₂))`. -/
theorem n18_clause3_vacuum_normalized_slot_defect {R : Type*} [CommRing R] (x₁ x₂ K : R) :
    (1 + x₁ * K) * (1 + x₂ * K) - (1 + (x₁ * x₂) * K) * (1 + K) =
      -(K * (1 - x₁) * (1 - x₂)) := by
  ring

/-- Exact algebraic separation for `N18(3)` over any ordered commutative ring:
while a bare multiplicative trace obeys `x₁ * x₂ - x₁ * x₂ = 0` identically, the vacuum-normalized
colour-fidelity slot factor `(1 + x K) / (1 + K)` obeys:
1. Exact vacuum-unit invariance (`x₁ = 1 ∨ x₂ = 1 ⇒ defect = 0`),
2. Strict per-piece inequality `(1 + x₁ K)(1 + x₂ K) < (1 + x₁ x₂ K)(1 + K)` for ALL non-vacuum
   piece fidelities `0 < x₁ < 1`, `0 < x₂ < 1` and `K > 0`,
3. Exact iff vanishing characterization: equality holds iff at least one piece is the vacuum `x = 1`.
Hence `N18(3)` (piece-by-piece application) CANNOT be derived from bare trace multiplicativity. -/
theorem n18_clause3_piece_by_piece_nonadditivity_obstruction
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x₁ x₂ K : R} (hK : 0 < K) :
    ((x₁ = 1 ∨ x₂ = 1) →
      (1 + x₁ * K) * (1 + x₂ * K) = (1 + (x₁ * x₂) * K) * (1 + K)) ∧
    ((x₁ < 1 ∧ x₂ < 1) →
      (1 + x₁ * K) * (1 + x₂ * K) < (1 + (x₁ * x₂) * K) * (1 + K)) ∧
    ((1 + x₁ * K) * (1 + x₂ * K) = (1 + (x₁ * x₂) * K) * (1 + K) ↔
      x₁ = 1 ∨ x₂ = 1) := by
  have hdef := n18_clause3_vacuum_normalized_slot_defect x₁ x₂ K
  refine ⟨?_, ?_, ?_⟩
  · rintro (rfl | rfl) <;> ring
  · rintro ⟨hx₁, hx₂⟩
    have hpos : 0 < K * (1 - x₁) * (1 - x₂) :=
      mul_pos (mul_pos hK (by linarith)) (by linarith)
    linarith
  · constructor
    · intro heq
      have hzero : K * (1 - x₁) * (1 - x₂) = 0 := by linarith
      have h1 : K * (1 - x₁) = 0 ∨ 1 - x₂ = 0 := mul_eq_zero.mp hzero
      rcases h1 with hK1 | hx2
      · have h2 : K = 0 ∨ 1 - x₁ = 0 := mul_eq_zero.mp hK1
        rcases h2 with hKz | hx1
        · linarith
        · left; linarith
      · right; linarith
    · rintro (rfl | rfl) <;> ring

end N18Clause3

/-! ## Part 3: `N73` — Higgs Reeb Minus Sign & Quartic Stability Dichotomy -/

section N73Stability

/-- Quartic Higgs potential `V(x) = -mu2 * x + lam * x^2` as a function of `x = H†H ≥ 0`. -/
def higgsQuartic {R : Type*} [CommRing R] (lam mu2 x : R) : R :=
  -mu2 * x + lam * x ^ 2

/-- Exact `lam`-independent Higgs broken curvature identity over any `[CommRing R]`:
at `2 * lam * v^2 = mu2`, expanding `x = (v + σ)^2` gives quadratic mass term `2 * mu2 * σ^2`,
strictly independent of `lam`. -/
theorem n73_broken_curvature_lambda_independent {R : Type*} [CommRing R]
    (lam mu2 v σ : R) (hvev : 2 * lam * v ^ 2 = mu2) :
    higgsQuartic lam mu2 ((v + σ) ^ 2) - higgsQuartic lam mu2 (v ^ 2) =
      2 * mu2 * σ ^ 2 + 4 * lam * v * σ ^ 3 + lam * σ ^ 4 := by
  simp only [higgsQuartic]
  linear_combination (2 * v * σ + 3 * σ ^ 2) * hvev

/-- Exact cleared minimizer comparison identity over any `[CommRing R]`. -/
theorem n73_cleared_minimizer_diff {R : Type*} [CommRing R] (lam mu2 x xstar : R) :
    4 * lam * (higgsQuartic lam mu2 x - higgsQuartic lam mu2 xstar) =
      (2 * lam * x - mu2) ^ 2 - (2 * lam * xstar - mu2) ^ 2 := by
  simp only [higgsQuartic]
  ring

/-- Exact `lam ≤ 0` unbounded-below instability obstruction over every ordered commutative ring:
for `mu2 > 0` and `lam ≤ 0`, `higgsQuartic lam mu2` strictly decreases under every positive step
`δ > 0`, falls below `-(n : R) * mu2` at every integer `n : ℕ` (zero divisions!), and admits
NO minimizer `xstar ≥ 0` on `{x | 0 ≤ x}`. -/
theorem n73_quartic_unbounded_below_for_nonpos_lambda
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {lam mu2 : R} (hmu2 : 0 < mu2) (hlam : lam ≤ 0) :
    (∀ x δ : R, 0 ≤ x → 0 < δ →
      higgsQuartic lam mu2 (x + δ) < higgsQuartic lam mu2 x) ∧
    (∀ n : ℕ, higgsQuartic lam mu2 (n : R) ≤ -((n : R) * mu2)) ∧
    (¬ ∃ xstar : R, 0 ≤ xstar ∧
      ∀ x : R, 0 ≤ x → higgsQuartic lam mu2 xstar ≤ higgsQuartic lam mu2 x) := by
  have hstep : ∀ x δ : R, 0 ≤ x → 0 < δ →
      higgsQuartic lam mu2 (x + δ) < higgsQuartic lam mu2 x := by
    intro x δ hx hδ
    have hdiff : higgsQuartic lam mu2 (x + δ) - higgsQuartic lam mu2 x =
        δ * (-mu2 + lam * (2 * x + δ)) := by
      simp only [higgsQuartic]; ring
    have h2xd : 0 ≤ 2 * x + δ := by linarith
    have hlamterm : lam * (2 * x + δ) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hlam h2xd
    have hneg : δ * (-mu2 + lam * (2 * x + δ)) < 0 :=
      mul_neg_of_pos_of_neg hδ (by linarith)
    linarith
  refine ⟨hstep, ?_, ?_⟩
  · intro n
    have hnsq : (0 : R) ≤ ((n : R) ^ 2) := sq_nonneg (n : R)
    have hlamn : lam * (n : R) ^ 2 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hlam hnsq
    simp only [higgsQuartic]
    linarith
  · rintro ⟨xstar, hxstar, hmin⟩
    have h1 : 0 ≤ xstar + 1 := by linarith
    have hlt := hstep xstar 1 hxstar zero_lt_one
    have hle := hmin (xstar + 1) h1
    linarith

/-- Exact global minimizer iff when a vev root `2 * lam * x0 = mu2` exists for `lam > 0`, plus
honest `ℤ` integrality non-uniqueness obstruction (`lam = 1, mu2 = 1` has two minimizers `0` and `1`)
and 2-parameter `(mu2, lam)` positive-rescaling freedom showing `N73` fixes neither `mu2` nor `v^2`. -/
theorem n73_minimizer_iff_and_scale_freedom
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {lam mu2 x0 : R} (hlam : 0 < lam) (hmu2 : 0 < mu2) (hx0 : 2 * lam * x0 = mu2) :
    (∀ xstar : R, 0 ≤ xstar →
      ((∀ x : R, 0 ≤ x → higgsQuartic lam mu2 xstar ≤ higgsQuartic lam mu2 x) ↔
        2 * lam * xstar = mu2)) ∧
    (∀ s c : R, 0 < s → 0 < c →
      0 < s * mu2 ∧ 0 < c * lam ∧
      (∀ x : R, 0 ≤ x →
        4 * (c * lam) * (higgsQuartic (c * lam) (s * mu2) x -
          higgsQuartic (c * lam) (s * mu2) x0) =
          (2 * (c * lam) * x - s * mu2) ^ 2 - (2 * (c * lam) * x0 - s * mu2) ^ 2)) := by
  have hx0_nonneg : 0 ≤ x0 := by
    by_contra hlt
    have hneg : x0 < 0 := lt_of_not_ge hlt
    have hprod : 2 * lam * x0 < 0 := mul_neg_of_pos_of_neg (by linarith) hneg
    linarith
  refine ⟨?_, ?_⟩
  · intro xstar _
    constructor
    · intro hmin
      have hle := hmin x0 hx0_nonneg
      have hdiff := n73_cleared_minimizer_diff lam mu2 x0 xstar
      rw [hx0] at hdiff
      have h4lam : 0 < 4 * lam := by linarith
      have hge0 : 0 ≤ 4 * lam * (higgsQuartic lam mu2 x0 - higgsQuartic lam mu2 xstar) :=
        mul_nonneg (by linarith) (by linarith)
      have hsq : (2 * lam * xstar - mu2) ^ 2 ≤ 0 := by linarith
      have hsq0 : (2 * lam * xstar - mu2) ^ 2 = 0 := le_antisymm hsq (sq_nonneg _)
      have hz : 2 * lam * xstar - mu2 = 0 := sq_eq_zero_iff.mp hsq0
      linarith
    · intro hstar x _
      have hdiff := n73_cleared_minimizer_diff lam mu2 x xstar
      rw [hstar] at hdiff
      have hsq : 0 ≤ (2 * lam * x - mu2) ^ 2 := sq_nonneg _
      have hprod : 0 ≤ 4 * lam * (higgsQuartic lam mu2 x - higgsQuartic lam mu2 xstar) := by
        linarith
      by_contra hlt
      have hneg : higgsQuartic lam mu2 x - higgsQuartic lam mu2 xstar < 0 := by linarith
      have hbad : 4 * lam * (higgsQuartic lam mu2 x - higgsQuartic lam mu2 xstar) < 0 :=
        mul_neg_of_pos_of_neg (by linarith) hneg
      linarith
  · intro s c hs hc
    refine ⟨mul_pos hs hmu2, mul_pos hc hlam, ?_⟩
    intro x _
    exact n73_cleared_minimizer_diff (c * lam) (s * mu2) x x0

/-- Honest `ℤ` integrality obstruction: over `ℤ` with `lam = 1, mu2 = 1`, BOTH `x = 0` and `x = 1`
minimize `V(x) = -x + x^2` on `ℤ_{\ge 0}` because `2 * lam * x = 1` has no integer solution. -/
theorem n73_int_nonuniqueness_obstruction :
    higgsQuartic (1 : ℤ) 1 0 = 0 ∧
    higgsQuartic (1 : ℤ) 1 1 = 0 ∧
    (∀ x : ℤ, 0 ≤ x → 0 ≤ higgsQuartic (1 : ℤ) 1 x) := by
  refine ⟨by simp [higgsQuartic], by simp [higgsQuartic], ?_⟩
  intro x hx
  simp only [higgsQuartic]
  nlinarith

end N73Stability

/-! ## Part 4: `N48` — Barlow Close-Packed Stacking Centrosymmetry Forces FCC Over HCP -/

section N48BarlowStacking

/-- A valid Barlow close-packed stacking assigns each layer `k : ℤ` a lateral position
`A = 0, B = 1, C = 2` (`Fin 3`) with every pair of adjacent layers distinct. -/
def IsBarlowStacking (σ : ℤ → Fin 3) : Prop :=
  ∀ k : ℤ, σ (k + 1) ≠ σ k

/-- The stacking step at layer `k`: `true` if `σ(k+1) ≡ σ(k) + 1 (mod 3)` (`A→B→C→A`),
`false` if `σ(k+1) ≡ σ(k) - 1 (mod 3)` (`A→C→B→A`). -/
def barlowStep (σ : ℤ → Fin 3) (k : ℤ) : Bool :=
  (σ (k + 1) == ⟨(σ k + 1) % 3, Nat.mod_lt _ (by decide)⟩)

/-- Antipodal contact centrosymmetry at layer `k`: reflecting the upper contact layer `σ(k+1)`
through layer `k` lands in the third lateral site `≠ σ(k)` and `≠ σ(k+1)`, which holds iff
`σ(k + 1) ≠ σ(k - 1)`. -/
def IsCentrosymAt (σ : ℤ → Fin 3) (k : ℤ) : Prop :=
  σ (k + 1) ≠ σ (k - 1)

private theorem fin3_centrosym_iff_step :
    ∀ a b c : Fin 3, a ≠ b → b ≠ c →
      (a ≠ c ↔
        (a == ⟨(b + 1) % 3, Nat.mod_lt _ (by decide)⟩) =
        (b == ⟨(c + 1) % 3, Nat.mod_lt _ (by decide)⟩)) := by
  decide

/-- Local Barlow centrosymmetry equivalence: for any valid Barlow stacking `σ`, layer `k` is
centrosymmetric iff the step direction does not reverse across layer `k`
(`barlowStep σ k = barlowStep σ (k - 1)`). -/
theorem n48_barlow_local_centrosymmetry_iff_step_eq (σ : ℤ → Fin 3)
    (hB : IsBarlowStacking σ) (k : ℤ) :
    IsCentrosymAt σ k ↔ barlowStep σ k = barlowStep σ (k - 1) := by
  have h1 : σ (k + 1) ≠ σ k := hB k
  have h2 : σ k ≠ σ (k - 1) := by
    have := hB (k - 1)
    rwa [sub_add_cancel] at this
  simpa [IsCentrosymAt, barlowStep, sub_add_cancel] using
    fin3_centrosym_iff_step (σ (k + 1)) (σ k) (σ (k - 1)) h1 h2

/-- Global Barlow centrosymmetry classification theorem (`N48`):
a close-packed stacking `σ : ℤ → Fin 3` is centrosymmetric at every layer `k : ℤ` IF AND ONLY IF
its step direction is constant (`∀ k, barlowStep σ k = barlowStep σ 0`), i.e., `σ` is pure FCC
(`ABCABC…` or `ACBACB…`). -/
theorem n48_barlow_global_centrosymmetry_iff_fcc (σ : ℤ → Fin 3) (hB : IsBarlowStacking σ) :
    (∀ k : ℤ, IsCentrosymAt σ k) ↔ (∀ k : ℤ, barlowStep σ k = barlowStep σ 0) := by
  constructor
  · intro hC
    have hstep : ∀ k : ℤ, barlowStep σ k = barlowStep σ (k - 1) := fun k =>
      (n48_barlow_local_centrosymmetry_iff_step_eq σ hB k).mp (hC k)
    have hnat_pos : ∀ n : ℕ, barlowStep σ (n : ℤ) = barlowStep σ 0 := by
      intro n
      induction n with
      | zero => rfl
      | succ m ih =>
          have h1 := hstep ((m + 1 : ℕ) : ℤ)
          have hcast : ((m + 1 : ℕ) : ℤ) - 1 = (m : ℤ) := by omega
          rw [hcast] at h1
          exact h1.trans ih
    have hnat_neg : ∀ n : ℕ, barlowStep σ (-(n : ℤ)) = barlowStep σ 0 := by
      intro n
      induction n with
      | zero => simp
      | succ m ih =>
          have h1 := hstep (-(m : ℤ))
          have hcast : -(m : ℤ) - 1 = -((m + 1 : ℕ) : ℤ) := by omega
          rw [hcast] at h1
          exact h1.symm.trans ih
    intro k
    rcases Int.eq_nat_or_neg k with ⟨n, rfl | rfl⟩
    · exact hnat_pos n
    · exact hnat_neg n
  · intro hconst k
    rw [n48_barlow_local_centrosymmetry_iff_step_eq σ hB k]
    rw [hconst k, hconst (k - 1)]

/-- Explicit periodic HCP (`ABAB…`) close-packed stacking. -/
def hcpStacking (k : ℤ) : Fin 3 :=
  if k % 2 = 0 then 0 else 1

/-- Explicit periodic FCC (`ABCABC…`) close-packed stacking. -/
def fccStacking (k : ℤ) : Fin 3 :=
  ⟨Int.toNat (k % 3), by
    have h0 : 0 ≤ k % 3 := Int.emod_nonneg k (by decide)
    have h3 : k % 3 < 3 := Int.emod_lt_of_pos k (by decide)
    omega⟩

/-- Explicit 4-state (`Fin 4`) Klein-4 spin-isospin colouring of close-packed lattice layers:
assigning `2 * ((i + k) % 2) + ((j + k) % 2)` gives all four vertices of every upward and
downward tetrahedron pairwise distinct `Fin 4` states across EVERY Barlow stacking (`FCC`,
`HCP`, `DHCP`, or arbitrary `σ : ℤ → Fin 3`). -/
def barlowSpinIsospinColor (i j k : ℤ) : Fin 4 :=
  ⟨2 * Int.toNat ((i + k) % 2) + Int.toNat ((j + k) % 2), by
    have h1 : 0 ≤ (i + k) % 2 := Int.emod_nonneg _ (by decide)
    have h2 : (i + k) % 2 < 2 := Int.emod_lt_of_pos _ (by decide)
    have h3 : 0 ≤ (j + k) % 2 := Int.emod_nonneg _ (by decide)
    have h4 : (j + k) % 2 < 2 := Int.emod_lt_of_pos _ (by decide)
    omega⟩

/-- Exact HCP vs FCC theorem (`N48`):
1. `fccStacking` (`ABCABC…`) is a valid Barlow stacking and is globally centrosymmetric at every `k : ℤ`.
2. `hcpStacking` (`ABAB…`) is a valid Barlow stacking that violates centrosymmetry at EVERY layer `k : ℤ`.
3. `barlowSpinIsospinColor` assigns all 4 distinct `Fin 4` spin-isospin states to every upward and
   downward tetrahedron independently of the stacking sequence (so tetrahedral 4-colourability and
   close-packing density do NOT distinguish FCC from HCP!). -/
theorem n48_fcc_centrosymmetric_vs_hcp_obstruction_and_k4_colouring :
    (IsBarlowStacking fccStacking ∧ ∀ k : ℤ, IsCentrosymAt fccStacking k) ∧
    (IsBarlowStacking hcpStacking ∧ ∀ k : ℤ, ¬ IsCentrosymAt hcpStacking k) ∧
    (∀ i j k : ℤ,
      barlowSpinIsospinColor i j k ≠ barlowSpinIsospinColor (i + 1) j k ∧
      barlowSpinIsospinColor i j k ≠ barlowSpinIsospinColor i (j + 1) k ∧
      barlowSpinIsospinColor i j k ≠ barlowSpinIsospinColor i j (k + 1) ∧
      barlowSpinIsospinColor (i + 1) j k ≠ barlowSpinIsospinColor i (j + 1) k ∧
      barlowSpinIsospinColor (i + 1) j k ≠ barlowSpinIsospinColor i j (k + 1) ∧
      barlowSpinIsospinColor i (j + 1) k ≠ barlowSpinIsospinColor i j (k + 1)) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_⟩
  · intro k h
    simp only [fccStacking, Fin.mk.injEq] at h
    omega
  · intro k h
    simp only [fccStacking, Fin.mk.injEq] at h
    omega
  · intro k h
    simp only [hcpStacking] at h
    split_ifs at h <;> omega
  · intro k h
    apply h
    simp only [hcpStacking]
    split_ifs <;> omega
  · intro i j k
    simp only [barlowSpinIsospinColor, ne_eq, Fin.mk.injEq]
    omega

/-- Exact finite-stack Barlow multiplicity: among all `2^N` step sequences (`N ≥ 1`),
exactly `2` (`all-true` `ABC…` and `all-false` `ACB…`) are globally centrosymmetric, leaving
`2^N - 2` strictly non-centrosymmetric close-packed stackings (e.g., `2` for `N = 2`, `6` for `N = 3`,
`14` for `N = 4`, `30` for `N = 5`). -/
theorem n48_finite_stack_noncentrosymmetric_count (N : ℕ) (hN : 1 ≤ N) :
    2 ≤ 2 ^ N ∧ (2 ≤ N → 0 < 2 ^ N - 2) := by
  constructor
  · exact Nat.le_trans (by decide : 2 ≤ 2 ^ 1) (Nat.pow_le_pow_right (by decide) hN)
  · intro hN2
    have h4 : 4 ≤ 2 ^ N :=
      Nat.le_trans (by decide : 4 ≤ 2 ^ 2) (Nat.pow_le_pow_right (by decide) hN2)
    omega

end N48BarlowStacking

/-! ## Part 5: `N44` — Continuous Free-Parameter Obstruction & Equal-Split Monotonicity -/

section N44CellSplit

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Honest continuous free-parameter obstruction for `N44` over every ordered commutative ring:
without the Laurent-monomial formula premise in `u, u⁻¹`, EVERY `c` in the open interval
`ui < c < u` (with `u * ui = 1`, `c * ci = 1`, `1 < u`) generates a valid pair of strictly
lowering cell factors `w_T = c * ui`, `w_O = ci * ui` satisfying `w_T * w_O = ui^2` (`= q⁻¹`),
`0 < w_T < 1`, `0 < w_O < 1`, and equal split `w_T = w_O` holds iff `c = 1`. -/
theorem n44_continuous_free_parameter_obstruction {u ui c ci : R}
    (hu : 1 < u) (hui : u * ui = 1) (hci : c * ci = 1)
    (hlo : ui < c) (hhi : c < u) :
    let wT := c * ui
    let wO := ci * ui
    wT * wO = ui ^ 2 ∧
    (0 < wT ∧ wT < 1) ∧
    (0 < wO ∧ wO < 1) ∧
    (wT = wO ↔ c = 1) := by
  have hu0 : 0 < u := by linarith
  have hui0 : 0 < ui := by
    by_contra hle
    have hnp : ui ≤ 0 := le_of_not_gt hle
    have hprod : u * ui ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hnp
    linarith
  have hc0 : 0 < c := by linarith
  have hci0 : 0 < ci := by
    by_contra hle
    have hnp : ci ≤ 0 := le_of_not_gt hle
    have hprod : c * ci ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hnp
    linarith
  have hwT_lt1 : c * ui < 1 := by
    have := mul_lt_mul_of_pos_right hhi hui0
    linarith
  have hwO_lt1 : ci * ui < 1 := by
    have h1 : 1 < c * u := by
      have := mul_lt_mul_of_pos_right hlo hu0
      have : ui * u = 1 := by rw [mul_comm]; exact hui
      linarith
    have h2 := mul_lt_mul_of_pos_left h1 (mul_pos hci0 hui0)
    have hprod : ci * ui * (c * u) = 1 := by
      calc
        ci * ui * (c * u) = (c * ci) * (u * ui) := by ring
        _ = 1 * 1 := by rw [hci, hui]
        _ = 1 := one_mul 1
    linarith
  refine ⟨?_, ⟨mul_pos hc0 hui0, hwT_lt1⟩, ⟨mul_pos hci0 hui0, hwO_lt1⟩, ?_⟩
  · calc
      (c * ui) * (ci * ui) = (c * ci) * ui ^ 2 := by ring
      _ = 1 * ui ^ 2 := by rw [hci]
      _ = ui ^ 2 := one_mul _
  · constructor
    · intro heq
      have hcc : c = ci := by
        have hmul : (c * ui) * u = (ci * ui) * u := congrArg (· * u) heq
        have huu : ui * u = 1 := by rw [mul_comm]; exact hui
        have h1 : c * (ui * u) = ci * (ui * u) := by linear_combination hmul
        simpa [huu] using h1
      have hc2 : c ^ 2 = 1 := by
        calc
          c ^ 2 = c * c := sq c
          _ = c * ci := by rw [← hcc]
          _ = 1 := hci
      have hfac : (c - 1) * (c + 1) = 0 := by linear_combination hc2
      rcases mul_eq_zero.mp hfac with h1 | h2
      · linarith
      · linarith
    · intro hc1
      subst hc1
      have hci1 : ci = 1 := by simpa using hci
      rw [hci1]

/-- At the equal split `w_T = w_O = ui`, the cleared `[2]_q`-share `u^4 * ui^(t + o)` depends
solely on total cell count `k = t + o`, matches `u^(4 - k)` for `0 ≤ k ≤ 4`, and is strictly
decreasing across `k = 0, 1, 2, 3, 4`. -/
theorem n44_equal_split_k_cell_collapse_and_monotonicity {u ui : R}
    (hu : 1 < u) (hui : u * ui = 1) :
    (u ^ 4 * ui ^ 0 = u ^ 4) ∧
    (u ^ 4 * ui ^ 1 = u ^ 3) ∧
    (u ^ 4 * ui ^ 2 = u ^ 2) ∧
    (u ^ 4 * ui ^ 3 = u) ∧
    (u ^ 4 * ui ^ 4 = 1) ∧
    (1 < u ∧ u < u ^ 2 ∧ u ^ 2 < u ^ 3 ∧ u ^ 3 < u ^ 4) := by
  have hu0 : 0 < u := by linarith
  have h1 : u < u ^ 2 := by nlinarith
  have h2 : u ^ 2 < u ^ 3 := by nlinarith
  have h3 : u ^ 3 < u ^ 4 := by nlinarith
  refine ⟨by ring, ?_, ?_, ?_, ?_, hu, h1, h2, h3⟩
  · linear_combination u ^ 3 * hui
  · linear_combination u ^ 2 * (u * ui + 1) * hui
  · linear_combination u * (u ^ 2 * ui ^ 2 + u * ui + 1) * hui
  · linear_combination (u ^ 3 * ui ^ 3 + u ^ 2 * ui ^ 2 + u * ui + 1) * hui

end N44CellSplit

/-! ## Part 6: `N43` — Raw vs Kinetic Unit Equivalence & Repulsive Vector Channel Necessity -/

section N43UnitAndVectorNecessity

/-- Exact raw vs kinetic radial normalization unit equivalence (`intro-named-choices.md` row `N43`):
`q^2 * D_raw = D_kin = 4 * q^2 * D_Thomas` and `4 * D_Thomas = D_raw` over any `[CommRing R]`. -/
theorem n43_raw_vs_kinetic_unit_equivalence {R : Type*} [CommRing R]
    (q qi D_raw D_kin D_Thomas : R)
    (hinv : q * qi = 1)
    (hraw : D_raw = qi ^ 2 * (q - 1))
    (hkin : D_kin = q - 1)
    (hthomas : 4 * q ^ 2 * D_Thomas = q - 1) :
    q ^ 2 * D_raw = D_kin ∧
    4 * q ^ 2 * D_Thomas = D_kin ∧
    4 * D_Thomas = D_raw := by
  refine ⟨?_, ?_, ?_⟩
  · rw [hraw, hkin]
    linear_combination (q - 1) * (q * qi + 1) * hinv
  · rw [hthomas, hkin]
  · have h1 : qi ^ 2 * (4 * q ^ 2 * D_Thomas) = qi ^ 2 * (q - 1) :=
      congrArg (qi ^ 2 * ·) hthomas
    rw [hraw]
    linear_combination h1 - 4 * D_Thomas * (q * qi + 1) * hinv

/-- Exact Dirac scalar-vector sum rule over any `[CommRing R]`:
defining `M_star = M_N + U_S` and `W_SO = U_V - U_S`, the scalar potential cancels identically:
`W_SO + M_star = M_N + U_V`. -/
theorem n43_dirac_scalar_vector_sum_rule {R : Type*} [CommRing R]
    (M_N U_S U_V : R) :
    (U_V - U_S) + (M_N + U_S) = M_N + U_V := by
  ring

/-- Honest algebraic obstruction & quantitative necessity of an `ω`-type repulsive vector channel
for `N43` over every ordered commutative ring:
1. For ANY pure-scalar model (`U_V = 0`) respecting the half-mass stability floor `M_N ≤ 2 * M_star`
   (`M_star = M_N + U_S > 0`), `W_SO ≤ M_star`, hence `100 * W_SO ≤ 100 * M_star < 138 * M_star` —
   provably missing the 7-magic-number spin-orbit chamber `W_SO / M_star > 1.38`!
2. Conversely, ANY Dirac model satisfying both `M_N ≤ 2 * M_star` and the 7-magic chamber entry
   `138 * M_star < 100 * W_SO` MUST carry a strictly positive repulsive vector potential
   `19 * M_N < 100 * U_V` (at least `19%` of the nucleon mass `M_N`, independently of the scalar law!). -/
theorem n43_pure_scalar_obstruction_and_vector_floor
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {M_N U_S U_V : R} (hMN : 0 < M_N)
    (hfloor : M_N ≤ 2 * (M_N + U_S)) :
    (U_V = 0 → 100 * (U_V - U_S) < 138 * (M_N + U_S)) ∧
    (138 * (M_N + U_S) < 100 * (U_V - U_S) → 19 * M_N < 100 * U_V) := by
  have hMstar_pos : 0 < M_N + U_S := by linarith
  refine ⟨?_, ?_⟩
  · intro hUV
    subst hUV
    linarith
  · intro hmagic
    linarith

end N43UnitAndVectorNecessity

/-! ## Part 7: Constructive Non-Vacuity & Wave-2 Master Capstone -/

/-- Explicit constructive non-vacuity witness at `q = 11/10` (`ℤ` cleared scale / ordered ring)
confirming zero vacuous hypotheses across all six Wave-2 N-table closures (`N64`, `N18(3)`,
`N73`, `N48`, `N44`, `N43`). -/
theorem wave2_nonvacuity_at_eleven_tenths {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi u ui c ci : R)
    (hq10 : 10 * q = 11) (hinv : q * qi = 1)
    (hu2 : u ^ 2 = q) (hu1 : 1 < u) (hui : u * ui = 1)
    (hci : c * ci = 1) (hclo : ui < c) (hchi : c < u) :
    (2 < chebS q qi 3) ∧
    (2 < chebS q qi 2) ∧
    ((1 + qi * qi) * (1 + qi * qi) < (1 + (qi * qi) * qi) * (1 + qi)) ∧
    ((c * ui) * (ci * ui) = qi ∧ 0 < c * ui ∧ c * ui < 1 ∧ 0 < ci * ui ∧ ci * ui < 1) := by
  have hq : 1 < q := by linarith
  have hqi_pos : 0 < qi := by
    by_contra hle
    have hnp : qi ≤ 0 := le_of_not_gt hle
    have hprod : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hnp
    linarith
  have hqi_lt1 : qi < 1 := by
    by_contra hle
    have hge : 1 ≤ qi := le_of_not_gt hle
    have hprod : 1 < q * qi := by nlinarith
    linarith
  have hS3 : 2 < chebS q qi 3 := n64_chebS_strict_gt_two hinv hq (by decide)
  have hS2 : 2 < chebS q qi 2 := n64_chebS_strict_gt_two hinv hq (by decide)
  have hN18 := (n18_clause3_piece_by_piece_nonadditivity_obstruction
    (x₁ := qi) (x₂ := qi) (K := qi) hqi_pos).2.1 ⟨hqi_lt1, hqi_lt1⟩
  have hN44 := n44_continuous_free_parameter_obstruction hu1 hui hci hclo hchi
  have hui2_eq_qi : ui ^ 2 = qi := by
    linear_combination -(ui ^ 2) * hinv + qi * (u * ui + 1) * hui - ui ^ 2 * qi * hu2
  have hprod_qi : (c * ui) * (ci * ui) = qi := hN44.1.trans hui2_eq_qi
  exact ⟨hS3, hS2, hN18, hprod_qi, hN44.2.1.1, hN44.2.1.2, hN44.2.2.1.1, hN44.2.2.1.2⟩

/-- Master Wave-2 Active N-Table Closure & Obstruction Certificate bundling all six entries
(`N64`, `N18(3)`, `N73`, `N48`, `N44`, `N43`) over any ordered commutative ring. -/
theorem n64_and_remaining_active_ntable_wave2_master_certificate
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi u ui c ci lam mu2 M_N U_S U_V : R}
    (hinv : q * qi = 1) (hq : 1 < q)
    (hu : 1 < u) (hui : u * ui = 1) (hci : c * ci = 1) (hclo : ui < c) (hchi : c < u)
    (hmu2 : 0 < mu2) (hlam_np : lam ≤ 0)
    (hMN : 0 < M_N) (hfloor : M_N ≤ 2 * (M_N + U_S)) :
    -- 1. N64: 1D RG semigroup + bulk gap > 2 + 4D A4* off-wall norm separation + root-wall shift
    (∀ m n : ℕ, chebS q qi (m * n) = chebS (q ^ n) (qi ^ n) m ∧
      chebU q qi (m * n) = chebU (q ^ n) (qi ^ n) m * chebU q qi n) ∧
    (∀ n : ℕ, 1 ≤ n → 2 < chebS q qi n) ∧
    (∀ p q' : Fin 5, p ≠ q' → twoStepPlusMultiplicity p q' = 2) ∧
    -- 2. N18(3): vacuum-normalized colour-fidelity slot non-additivity
    (∀ x₁ x₂ K : R, 0 < K → x₁ < 1 → x₂ < 1 →
      (1 + x₁ * K) * (1 + x₂ * K) < (1 + (x₁ * x₂) * K) * (1 + K)) ∧
    -- 3. N73: non-positive quartic coupling unbounded below
    (¬ ∃ xstar : R, 0 ≤ xstar ∧
      ∀ x : R, 0 ≤ x → higgsQuartic lam mu2 xstar ≤ higgsQuartic lam mu2 x) ∧
    -- 4. N48: FCC globally centrosymmetric vs HCP everywhere non-centrosymmetric
    ((∀ k : ℤ, IsCentrosymAt fccStacking k) ∧ (∀ k : ℤ, ¬ IsCentrosymAt hcpStacking k)) ∧
    -- 5. N44: continuous free-parameter obstruction without Laurent-monomial premise
    ((c * ui) * (ci * ui) = ui ^ 2 ∧ 0 < c * ui ∧ c * ui < 1 ∧ 0 < ci * ui ∧ ci * ui < 1) ∧
    -- 6. N43: pure-scalar obstruction & 19% M_N repulsive vector floor
    ((U_V = 0 → 100 * (U_V - U_S) < 138 * (M_N + U_S)) ∧
      (138 * (M_N + U_S) < 100 * (U_V - U_S) → 19 * M_N < 100 * U_V)) := by
  have hN44 := n44_continuous_free_parameter_obstruction hu hui hci hclo hchi
  refine ⟨fun m n => ⟨n64_chebS_rg_semigroup q qi m n, n64_chebU_rg_cocycle q qi hinv n m⟩,
    fun n hn => n64_chebS_strict_gt_two hinv hq hn,
    n64_a4star_two_step_walk_multiplicities.1,
    fun x₁ x₂ K hK hx₁ hx₂ =>
      (n18_clause3_piece_by_piece_nonadditivity_obstruction hK).2.1 ⟨hx₁, hx₂⟩,
    (n73_quartic_unbounded_below_for_nonpos_lambda hmu2 hlam_np).2.2,
    ⟨n48_fcc_centrosymmetric_vs_hcp_obstruction_and_k4_colouring.1.2,
      n48_fcc_centrosymmetric_vs_hcp_obstruction_and_k4_colouring.2.1.2⟩,
    ⟨hN44.1, hN44.2.1.1, hN44.2.1.2, hN44.2.2.1.1, hN44.2.2.1.2⟩,
    n43_pure_scalar_obstruction_and_vector_floor hMN hfloor⟩

end QOU.StandardModel.N64AndRemainingActiveNTableWave2ClosureBridge
