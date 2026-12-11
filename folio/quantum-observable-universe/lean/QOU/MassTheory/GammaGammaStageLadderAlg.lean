import QOU.MassTheory.GammaGammaNucleonThreshold
import QOU.Core.EuclideanSqrt
import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.GroupTheory.Perm.Cycle.Type

/-!
# The stage ladder in `q`, algebraic part

The assertions of the 2026-11-28 nucleon-threshold audit
(`docs/audits/2026-11-28-nucleon-threshold-and-pair-window.md` §4a/§4b) that need no
angle. They are stated over a commutative ring, an ordered ring with a chosen square
root of each nonnegative element (`QOU.Core.EuclideanSqrt`), or the Hoefsmit block
itself. No measured value appears.

1. **Pure photon.** For a unit `q > 0`, `q − q⁻¹ = 0 ↔ q = 1`; on the Hoefsmit block
   (`q > 1`) the γγ product `V³` is never the vacuum.
2. **Turk's-head components.** The permutation of `V = σ₀σ₁⁻¹` is a 3-cycle; its `k`-th
   power is the identity iff `3 ∣ k` and a single 3-cycle otherwise.
3. **Chebyshev form.** For a 2×2 matrix with `M² = tM − 1` and `tr M = t`,
   `tr M^k = C_k(t)`, the normalised Chebyshev polynomial (`C_k(2 cos θ) = 2 cos kθ`).
   So reading 3 for `V^k` on the Hoefsmit block is `0 ≤ C_k(−1 − h²)`.
4. **Photon algebra.** `1 + φM` is singular for some `φ` iff `t² ≥ 4` (when `det M = 1`);
   for `t = −1 − x`, `x ≥ 0`, that is `x ≥ 1`.
5. **R1 is not Rydberg.** In characteristic zero, no geometric ladder `r^(n−1)` satisfies
   `r^(n−1) n² = 1` for all `n ≥ 1`.
6. **Closed-form edges.** `4₁ = Th(3,2)` is confined iff `h⁴ + 2h² ≥ 1`, i.e. `h² ≥ √2 − 1`;
   the pair edges are `√5 − 2` and `(√19 − 3)/2` (stated with the denominator cleared), and
   `√5 − 2 < √2 − 1 < (√19 − 3)/2 < √3 − 1 < 1`.

The angle form (the onset `kδ = π/6` of a length-`k` knot) stays in
`QOU.Transcendental.MassTheory.GammaGammaStageLadder`, whose one archimedean step is
`C_k(2 cos θ) = 2 cos kθ`.
-/

namespace QOU.Mass.GammaGammaStageLadder

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaVertexOrder
open QOU.Mass.GammaGammaFrobeniusSelection
open QOU.Mass.GammaGammaNucleonThreshold
open Polynomial

/-! ### 1. Pure photon -/

section OrderedRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- For a positive unit, `q − q⁻¹ = 0 ↔ q = 1`. -/
theorem unit_sub_inv_eq_zero_iff (q : Rˣ) (hq : 0 < (q : R)) :
    (q : R) - ((q⁻¹ : Rˣ) : R) = 0 ↔ q = 1 := by
  constructor
  · intro h
    have hu : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    have h2 : (q : R) ^ 2 = 1 := by linear_combination (q : R) * h + hu
    apply Units.ext
    show (q : R) = 1
    nlinarith
  · rintro rfl
    simp

end OrderedRing

/-- For real `q > 0`, `h = q − q⁻¹ = 0 ↔ q = 1`. -/
theorem h_eq_zero_iff {q : ℝ} (hq : 0 < q) : q - q⁻¹ = 0 ↔ q = 1 := by
  have hu := unit_sub_inv_eq_zero_iff (Units.mk0 q hq.ne') hq
  simp only [Units.val_inv_eq_inv_val, Units.val_mk0] at hu
  rw [hu, Units.ext_iff, Units.val_mk0, Units.val_one]

/-- On the Hoefsmit block (`q > 1`), the γγ product `V³` is never the vacuum. -/
theorem hoefsmitVtx_cube_ne_one {q b : ℝ} (hq1 : 1 < q) (hbr : HoefsmitRoot q b)
    (hb : b ≠ 0) : hoefsmitVtx q b ^ 3 ≠ 1 := by
  have hq : 0 < q := by linarith
  obtain ⟨_, hh, ha, ha', hbb, hq21⟩ := hoefsmit_relations hq1 hbr
  intro h3
  have h0 := (vtx_three_eq_one_iff hq hb hh ha ha' hbb hq21).mp h3
  rw [hh, h_eq_zero_iff hq] at h0
  exact hq1.ne' h0

/-! ### 2. Turk's-head components -/

/-- The permutation of `σ₀σ₁⁻¹` on three strands. -/
def vtxPerm : Equiv.Perm (Fin 3) := Equiv.swap 0 1 * Equiv.swap 1 2

theorem vtxPerm_cube : vtxPerm ^ 3 = 1 := by decide

theorem vtxPerm_pow_mod (k : ℕ) : vtxPerm ^ k = vtxPerm ^ (k % 3) := by
  conv_lhs => rw [← Nat.div_add_mod k 3, pow_add, pow_mul, vtxPerm_cube, one_pow, one_mul]

theorem vtxPerm_pow_eq_one_iff (k : ℕ) : vtxPerm ^ k = 1 ↔ 3 ∣ k := by
  rw [vtxPerm_pow_mod, Nat.dvd_iff_mod_eq_zero]
  have : k % 3 < 3 := Nat.mod_lt _ (by norm_num)
  interval_cases (k % 3) <;> decide

/-- Off multiples of 3 the power is one 3-cycle: the closure has one component. -/
theorem vtxPerm_pow_cycleType {k : ℕ} (hk : ¬ 3 ∣ k) :
    (vtxPerm ^ k).cycleType = {3} := by
  rw [vtxPerm_pow_mod]
  rw [Nat.dvd_iff_mod_eq_zero] at hk
  have : k % 3 < 3 := Nat.mod_lt _ (by norm_num)
  interval_cases h : (k % 3)
  · exact absurd rfl hk
  · decide
  · decide

/-! ### 3. Chebyshev form -/

section Ring

variable {R : Type*} [CommRing R]

/-- `tr M^k = C_k(t)` for a 2×2 matrix with `M² = tM − 1` and `tr M = t`. -/
theorem trace_pow_eq_chebyshev (M : Matrix (Fin 2) (Fin 2) R) (t : R)
    (hM : M * M = t • M - 1) (htr : M.trace = t) (k : ℕ) :
    (M ^ k).trace = (Chebyshev.C R k).eval t := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k, ih with
    | 0, _ =>
      rw [pow_zero, Matrix.trace_one, Nat.cast_zero, Chebyshev.C_zero]
      simp
    | 1, _ => simp [htr, Chebyshev.C_one]
    | k + 2, ih =>
      rw [trace_pow_add_two M t hM k, ih (k + 1) (by omega), ih k (by omega)]
      have e : ((k + 2 : ℕ) : ℤ) = (k : ℤ) + 2 := by push_cast; ring
      rw [e, Chebyshev.C_add_two]
      simp only [eval_sub, eval_mul, eval_X]
      push_cast
      ring

/-- `det (1 + φM) = 1 + φ tr M + φ² det M`. -/
theorem det_one_add_smul (M : Matrix (Fin 2) (Fin 2) R) (φ : R) :
    (1 + φ • M).det = 1 + φ * M.trace + φ ^ 2 * M.det := by
  simp [Matrix.det_fin_two, Matrix.trace_fin_two]
  ring

/-- In characteristic zero, no geometric ladder `r^(n−1)` meets the Rydberg ladder:
`r^(n−1) n² = 1` fails for some `n ≥ 1` (already at `n = 2, 3`). -/
theorem geometric_ne_rydberg [CharZero R] : ¬ ∃ r : R, ∀ n : ℕ, 1 ≤ n →
    r ^ (n - 1) * (n : R) ^ 2 = 1 := by
  rintro ⟨r, hr⟩
  have h2 := hr 2 (by norm_num)
  have h3 := hr 3 (by norm_num)
  norm_num at h2 h3
  have h : (16 : R) = 9 := by linear_combination 9 * (4 * r + 1) * h2 - 16 * h3
  norm_num at h

end Ring

/-- Reading 3 for `V^k` on the Hoefsmit block is `0 ≤ C_k(−1 − h²)`. -/
theorem vertexPow_feasible_iff_chebyshev {q b : ℝ} (hq1 : 1 < q) (hbr : HoefsmitRoot q b)
    (y : H3Block → ℝ) (hy : 0 < y .std) (k : ℕ) :
    FrobeniusFeasible (hoefsmitH3 q b) y (vertexPow k) ↔
      0 ≤ (Chebyshev.C ℝ k).eval (-1 - hOf q ^ 2) := by
  have hq : 0 < q := by linarith
  rw [hoefsmitH3_vertexPow_iff hq y k,
    trace_pow_eq_chebyshev _ _ (hoefsmitVtx_sq hq1 hbr) (hoefsmitVtx_trace hq1 hbr) k]
  exact ⟨fun h => h hy, fun h _ => h⟩

/-! ### 4. Photon algebra: singular photons appear at `t² ≥ 4` -/

section Euclidean

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem exists_singular_photon_iff [QOU.Core.EuclideanSqrt R] [Invertible (2 : R)]
    (M : Matrix (Fin 2) (Fin 2) R) (hdet : M.det = 1) :
    (∃ φ : R, (1 + φ • M).det = 0) ↔ 4 ≤ M.trace ^ 2 := by
  simp only [det_one_add_smul, hdet, mul_one]
  constructor
  · rintro ⟨φ, hφ⟩
    nlinarith [sq_nonneg (2 * φ + M.trace)]
  · intro h
    set t := M.trace
    set s := QOU.Core.EuclideanSqrt.sqrt (t ^ 2 - 4)
    refine ⟨(-t + s) * ⅟2, ?_⟩
    have hs : s ^ 2 = t ^ 2 - 4 := QOU.Core.EuclideanSqrt.sq_sqrt (by linarith)
    have h2 : 2 * (⅟2 : R) = 1 := mul_invOf_self 2
    linear_combination (⅟2 : R) ^ 2 * hs - (1 + 2 * ⅟2 + ⅟2 * (s * t - t ^ 2)) * h2

theorem disc_ge_four_iff {x : R} (hx : 0 ≤ x) :
    4 ≤ (-1 - x) ^ 2 ↔ 1 ≤ x := by
  constructor
  · intro h; nlinarith
  · intro h; nlinarith

/-! ### 6. Closed-form edges -/

variable [QOU.Core.EuclideanSqrt R]

local notation "rt" => QOU.Core.EuclideanSqrt.sqrt

theorem sq_add_two_mul_ge_one_iff {x : R} (hx : 0 ≤ x) :
    1 ≤ x ^ 2 + 2 * x ↔ rt (2 : R) - 1 ≤ x := by
  have h2 : rt (2 : R) ^ 2 = 2 := QOU.Core.EuclideanSqrt.sq_sqrt (by norm_num)
  have hs := QOU.Core.EuclideanSqrt.sqrt_nonneg (2 : R)
  constructor
  · intro h; nlinarith [sq_nonneg (x + 1 - rt (2 : R)), sq_nonneg (x + 1 + rt (2 : R))]
  · intro h; nlinarith

theorem sq_add_two_mul_le_two_iff {x : R} (hx : 0 ≤ x) :
    x ^ 2 + 2 * x ≤ 2 ↔ x ≤ rt (3 : R) - 1 := by
  have h3 : rt (3 : R) ^ 2 = 3 := QOU.Core.EuclideanSqrt.sq_sqrt (by norm_num)
  have hs := QOU.Core.EuclideanSqrt.sqrt_nonneg (3 : R)
  constructor
  · intro h; nlinarith [sq_nonneg (x + 1 - rt (3 : R))]
  · intro h; nlinarith

/-! The (5,1) and (4,2) characters of the bonded pair `(3,3,m)` in `H₆` were recovered exactly
as polynomials in `x = h²` (probe `nucleon_pair_edge_exact_probe.py`):
`χ_(5,1)(3,3,2) = −(1+x)²(2x² + 6x − 5)` and `χ_(4,2)(3,3,1) = −(1+x)²(x² + 4x − 1)`.
The lemmas below give the exact edges of those polynomials; the `H₆` characters themselves
are not formalised here. -/

/-- The (5,1) edge `x ≤ (√19 − 3)/2`, with the denominator cleared. -/
theorem pair_two_edge {x : R} (hx : 0 ≤ x) :
    0 ≤ -(1 + x) ^ 2 * (2 * x ^ 2 + 6 * x - 5) ↔ 2 * x + 3 ≤ rt (19 : R) := by
  have h19 : rt (19 : R) ^ 2 = 19 := QOU.Core.EuclideanSqrt.sq_sqrt (by norm_num)
  have hs := QOU.Core.EuclideanSqrt.sqrt_nonneg (19 : R)
  have hp : 0 < (1 + x) ^ 2 := by positivity
  have key : 0 ≤ -(1 + x) ^ 2 * (2 * x ^ 2 + 6 * x - 5) ↔ 2 * x ^ 2 + 6 * x - 5 ≤ 0 := by
    constructor
    · intro h; by_contra hc; push_neg at hc; nlinarith [mul_pos hp hc]
    · intro h; nlinarith [mul_nonpos_iff.mpr (Or.inl ⟨hp.le, h⟩)]
  rw [key]
  constructor
  · intro h; nlinarith [sq_nonneg (2 * x + 3 - rt (19 : R))]
  · intro h; nlinarith

/-- The (4,2) edge `x ≤ √5 − 2`. -/
theorem pair_one_edge {x : R} (hx : 0 ≤ x) :
    0 ≤ -(1 + x) ^ 2 * (x ^ 2 + 4 * x - 1) ↔ x ≤ rt (5 : R) - 2 := by
  have h5 : rt (5 : R) ^ 2 = 5 := QOU.Core.EuclideanSqrt.sq_sqrt (by norm_num)
  have hs := QOU.Core.EuclideanSqrt.sqrt_nonneg (5 : R)
  have hp : 0 < (1 + x) ^ 2 := by positivity
  have key : 0 ≤ -(1 + x) ^ 2 * (x ^ 2 + 4 * x - 1) ↔ x ^ 2 + 4 * x - 1 ≤ 0 := by
    constructor
    · intro h; by_contra hc; push_neg at hc; nlinarith [mul_pos hp hc]
    · intro h; nlinarith [mul_nonpos_iff.mpr (Or.inl ⟨hp.le, h⟩)]
  rw [key]
  constructor
  · intro h; nlinarith [sq_nonneg (x + 2 - rt (5 : R))]
  · intro h; nlinarith

/-- The ordering of the closed-form edges, `√5 − 2 < √2 − 1 < (√19 − 3)/2 < √3 − 1 < 1`,
with the middle denominators cleared. -/
theorem edges_ordered :
    rt (5 : R) - 2 < rt (2 : R) - 1 ∧ 2 * (rt (2 : R) - 1) < rt (19 : R) - 3 ∧
      rt (19 : R) - 3 < 2 * (rt (3 : R) - 1) ∧ rt (3 : R) - 1 < 1 := by
  have h2 : rt (2 : R) ^ 2 = 2 := QOU.Core.EuclideanSqrt.sq_sqrt (by norm_num)
  have h3 : rt (3 : R) ^ 2 = 3 := QOU.Core.EuclideanSqrt.sq_sqrt (by norm_num)
  have h5 : rt (5 : R) ^ 2 = 5 := QOU.Core.EuclideanSqrt.sq_sqrt (by norm_num)
  have h19 : rt (19 : R) ^ 2 = 19 := QOU.Core.EuclideanSqrt.sq_sqrt (by norm_num)
  have s2 := QOU.Core.EuclideanSqrt.sqrt_nonneg (2 : R)
  have s3 := QOU.Core.EuclideanSqrt.sqrt_nonneg (3 : R)
  have s5 := QOU.Core.EuclideanSqrt.sqrt_nonneg (5 : R)
  have s19 := QOU.Core.EuclideanSqrt.sqrt_nonneg (19 : R)
  refine ⟨?_, ?_, ?_, ?_⟩ <;> nlinarith [sq_nonneg (rt (2 : R) - rt (5 : R)),
    sq_nonneg (rt (19 : R) - 2 * rt (2 : R)), sq_nonneg (rt (19 : R) - 2 * rt (3 : R))]

end Euclidean

/-- The figure-eight `4₁ = Th(3,2)` is confined iff `h⁴ + 2h² ≥ 1`, i.e. `h² ≥ √2 − 1`. -/
theorem fourOne_feasible_iff {q b : ℝ} (hq1 : 1 < q) (hbr : HoefsmitRoot q b)
    (y : H3Block → ℝ) (hy : 0 < y .std) :
    FrobeniusFeasible (hoefsmitH3 q b) y (vertexPow 2) ↔
      1 ≤ (hOf q ^ 2) ^ 2 + 2 * hOf q ^ 2 := by
  have hq : 0 < q := by linarith
  obtain ⟨_, t2, _, _, _⟩ := hoefsmitVtx_traces hq1 hbr
  rw [hoefsmitH3_vertexPow_iff hq y 2, t2]
  exact ⟨fun h => by have := h hy; linarith, fun h _ => by linarith⟩

end QOU.Mass.GammaGammaStageLadder
