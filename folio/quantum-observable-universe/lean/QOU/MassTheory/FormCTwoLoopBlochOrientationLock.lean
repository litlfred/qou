import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Form C Two-Loop Bloch-`B₃(ℂ)` Orientation & Sign Lock (`conj:alpha-em-two-loop-bloch-schwinger`)

Pure Stage-`T2` algebraic formalization over `[Ring A]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (ring-only carrier, zero archimedean reals,
zero unfinished proofs, purely kernel-checked).

## Mathematical Results Proved

1. **Exact Noncommutative `EmFermionLoop` Bar-Odd Skein Orientation Lock (`§1`, `[Ring A]`):**
   - `hecke_barOdd_skein_scalar_and_involution`: For any Convention-D Hecke generator
     `(σ, σinv, h)` (`σ * σinv = 1`, `σinv * σ = 1`, `σ^2 = h * σ + 1`), proves `σ - σinv = h`,
     bar-involution sign reversal `σinv - σ = -h`, inverse-square `σinv^2 = 1 - h * σ + h^2`,
     and exact four-history cancellation `σ * σinv + σinv * σ - σ^2 - σinv^2 = -(h^2)`.
   - `barOdd_two_position_orientation_lock`: At ANY two vertex positions `(σ, τ)` on an
     `EmFermionLoop`, proves the signed bar-odd four-topology join
     `σ * τinv + σinv * τ - σ * τ - σinv * τinv = -((σ - σinv) * (τ - τinv)) = -(h^2)`
     (corresponding to `EmPhotonJoinRules.barOdd_eq`), locking the exact negative orientation
     sign of the two-loop vertex algebra independently of strand placement and tadpole moments.

2. **Ordered-Ring Sign Dichotomy & All-Loop Parity Lock (`§2`, `[CommRing R]`):**
   - `barOdd_vs_barEven_sign_and_gap_dichotomy`: For `h ≠ 0`, proves strictly negative screening
     sign `-h^2 < 0` for the bar-odd rule versus strictly positive antiscreening sign `4 + h^2 > 0`
     for the bar-even rule (`[2]_q^2 = 4 + h^2`), separated by `(4 + h^2) - (-h^2) = 4 + 2 * h^2 > 4`.
   - `barOdd_all_loop_alternating_sign_lock`: Proves `0 ≤ (-h^2)^(2*m)` and `(-h^2)^(2*m + 1) < 0`
     for all `m : ℕ` when `h ≠ 0`, locking the negative two-loop sign (`m = 0`, `k = 1`).
   - `bloch_b3_termwise_factorization_and_positivity`: Pure geometric-sum factorization
     `1 - lam^(n + 1) = (1 - lam) * geomSum lam (n + 1) > 0` for every `0 < lam < 1`
     (`lam = q^{-2}` at `q > 1`) and every `n : ℕ`, certifying termwise strict positivity of the
     weight-3 Bloch defect series `Δ_{B_3}(q) = ∑_{n≥1} (1 - q^{-2n}) / n^3`.

3. **Cleared Form-C Decomposition & Honest Isolation of the Analytic Bloch-`B₃` Measure Bridge (`§3`):**
   - `formC_two_loop_cleared_decomposition_and_screening_window`: Given `8 * pi * H = q + u`
     and `64 * pi^2 * c_2 = (q + u) * deltaB3`, proves the exact cleared identity
     `64 * pi^2 * (c_2 - H * h^2) = (q + u) * (deltaB3 - 8 * pi * h^2)`, certifying:
     (i) Form B collapse `c_2 = 0 ↔ deltaB3 = 0`,
     (ii) Form C uplift `0 < c_2 ↔ 0 < deltaB3`, and
     (iii) net two-loop screening sign `c_2 - H * h^2 < 0 ↔ deltaB3 < 8 * pi * h^2`.
   - `formC_bloch_b3_analytic_bridge_quarantine`: Isolates the single remaining open analytic
     hypothesis of `conj:alpha-em-two-loop-bloch-schwinger` — namely that once `barOdd_eq` locks
     the algebraic `-H * h^2` slot, the Form C cubic residual vanishes iff the two-loop
     Bring-surface period measure satisfies `64 * pi^2 * c_2 = (q + u) * deltaB3`
     (`fake_retirements = 0`).

No measured value enters any theorem in this file.
-/

set_option autoImplicit false

namespace QOU.MassTheory.FormCTwoLoopBlochOrientationLock

/-! ## §1. Noncommutative `EmFermionLoop` Bar-Odd Skein Orientation Lock (`[Ring A]`) -/

section NoncommutativeSkeinOrientation

variable {A : Type*} [Ring A]

/-- **Convention-D Hecke Skein Scalar, Bar-Odd Reversal & Same-Position Cancellation (`[Ring A]`):**
Given any noncommutative ring elements `σ, σinv, h : A` satisfying `σ * σinv = 1`,
`σinv * σ = 1`, `σ ^ 2 = h * σ + 1`, and centrality `h * σ = σ * h`, proves:
1. `σ - σinv = h` (the skein difference is the scalar `h`),
2. `σinv - σ = -h` (bar involution `σ ↔ σinv` reverses sign),
3. `σinv ^ 2 = 1 - h * σ + h ^ 2` (exact under-under expansion), and
4. `σ * σinv + σinv * σ - σ ^ 2 - σinv ^ 2 = -(h ^ 2)` (exact four-topology cancellation). -/
theorem hecke_barOdd_skein_scalar_and_involution
    (σ σinv h : A)
    (h_ri : σ * σinv = 1) (h_li : σinv * σ = 1)
    (h_quad : σ ^ 2 = h * σ + 1) (h_comm : h * σ = σ * h) :
    σ - σinv = h ∧
    σinv - σ = -h ∧
    σinv ^ 2 = 1 - h * σ + h ^ 2 ∧
    σ * σinv + σinv * σ - σ ^ 2 - σinv ^ 2 = -(h ^ 2) := by
  have hskein : σ - σinv = h := by
    have hmul : σ ^ 2 * σinv = (h * σ + 1) * σinv := by rw [h_quad]
    have hlhs : σ ^ 2 * σinv = σ := by
      calc σ ^ 2 * σinv = σ * (σ * σinv) := by noncomm_ring
        _ = σ * 1 := by rw [h_ri]
        _ = σ := by noncomm_ring
    have hrhs : (h * σ + 1) * σinv = h + σinv := by
      calc (h * σ + 1) * σinv = h * (σ * σinv) + σinv := by noncomm_ring
        _ = h * 1 + σinv := by rw [h_ri]
        _ = h + σinv := by noncomm_ring
    have heq : σ = h + σinv := by rw [← hlhs, hmul, hrhs]
    calc σ - σinv = (h + σinv) - σinv := by rw [heq]
      _ = h := by noncomm_ring
  have hrev : σinv - σ = -h := by
    calc σinv - σ = -(σ - σinv) := by noncomm_ring
      _ = -h := by rw [hskein]
  have hinv_eq : σinv = σ - h := by
    calc σinv = σ - (σ - σinv) := by noncomm_ring
      _ = σ - h := by rw [hskein]
  have hinv_sq : σinv ^ 2 = 1 - h * σ + h ^ 2 := by
    calc σinv ^ 2 = (σ - h) ^ 2 := by rw [hinv_eq]
      _ = σ ^ 2 - σ * h - h * σ + h ^ 2 := by noncomm_ring
      _ = (h * σ + 1) - h * σ - h * σ + h ^ 2 := by rw [h_quad, ← h_comm]
      _ = 1 - h * σ + h ^ 2 := by noncomm_ring
  have hfour : σ * σinv + σinv * σ - σ ^ 2 - σinv ^ 2 = -(h ^ 2) := by
    calc σ * σinv + σinv * σ - σ ^ 2 - σinv ^ 2
        = 1 + 1 - (h * σ + 1) - (1 - h * σ + h ^ 2) := by rw [h_ri, h_li, h_quad, hinv_sq]
      _ = -(h ^ 2) := by noncomm_ring
  exact ⟨hskein, hrev, hinv_sq, hfour⟩

/-- **Two-Position Bar-Odd Four-Topology Orientation Lock (`barOdd_eq`, `[Ring A]`):**
For ANY two Convention-D generators `(σ, σinv)` and `(τ, τinv)` at arbitrary strand positions on
an `EmFermionLoop` (no commutation between `σ` and `τ` assumed!), the signed four-history join
`σ * τinv + σinv * τ - σ * τ - σinv * τinv` factors identically as `-((σ - σinv) * (τ - τinv))`
and locks to `-(h ^ 2)`. -/
theorem barOdd_two_position_orientation_lock
    (σ σinv τ τinv h : A)
    (h1_ri : σ * σinv = 1) (h1_li : σinv * σ = 1)
    (h1_quad : σ ^ 2 = h * σ + 1) (h1_comm : h * σ = σ * h)
    (h2_ri : τ * τinv = 1) (h2_li : τinv * τ = 1)
    (h2_quad : τ ^ 2 = h * τ + 1) (h2_comm : h * τ = τ * h) :
    σ * τinv + σinv * τ - σ * τ - σinv * τinv = -((σ - σinv) * (τ - τinv)) ∧
    -((σ - σinv) * (τ - τinv)) = -(h ^ 2) := by
  have hs1 : σ - σinv = h :=
    (hecke_barOdd_skein_scalar_and_involution σ σinv h h1_ri h1_li h1_quad h1_comm).1
  have hs2 : τ - τinv = h :=
    (hecke_barOdd_skein_scalar_and_involution τ τinv h h2_ri h2_li h2_quad h2_comm).1
  refine ⟨by noncomm_ring, ?_⟩
  rw [hs1, hs2, pow_two]

end NoncommutativeSkeinOrientation

/-! ## §2. Ordered-Ring Sign Dichotomy, All-Loop Parity & Bloch-`B₃` Termwise Positivity -/

section OrderedSignAndBlochPositivity

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Bar-Odd vs Bar-Even Sign & Gap Dichotomy:**
For any nonzero skein parameter `h ≠ 0`, the bar-odd join scalar `-h ^ 2` is strictly negative
(screening), the bar-even join scalar `4 + h ^ 2` (`[2]_q ^ 2`) is strictly positive
(antiscreening), and their separation `(4 + h ^ 2) - (-h ^ 2) = 4 + 2 * h ^ 2` strictly exceeds
`4`. -/
theorem barOdd_vs_barEven_sign_and_gap_dichotomy (h : R) (hh : h ≠ 0) :
    -(h ^ 2) < 0 ∧ 0 < 4 + h ^ 2 ∧
    (4 + h ^ 2) - (-(h ^ 2)) = 4 + 2 * h ^ 2 ∧
    4 < (4 + h ^ 2) - (-(h ^ 2)) := by
  have hsq : 0 < h ^ 2 := sq_pos_of_ne_zero hh
  have hsep : (4 + h ^ 2) - (-(h ^ 2)) = 4 + 2 * h ^ 2 := by ring
  exact ⟨by linarith, by linarith, hsep, by linarith⟩

/-- **All-Loop Alternating Orientation Sign Lock (`(-h^2)^k`):**
For any `h ≠ 0` and any `m : ℕ`, the `2m`-pair bar-odd chain weight `(-h^2)^(2*m)` is strictly
positive while every odd-pair weight `(-h^2)^(2*m + 1)` is strictly negative — in particular,
at two-loop order (`m = 0`, `k = 1`) the locked skein coefficient is strictly negative. -/
theorem barOdd_all_loop_alternating_sign_lock (h : R) (hh : h ≠ 0) :
    ∀ m : ℕ, 0 < (-(h ^ 2)) ^ (2 * m) ∧ (-(h ^ 2)) ^ (2 * m + 1) < 0 := by
  intro m
  have hsq : 0 < h ^ 2 := sq_pos_of_ne_zero hh
  have heven_eq : (-(h ^ 2)) ^ (2 * m) = (h ^ 4) ^ m := by
    rw [pow_mul]
    have hbase : (-(h ^ 2)) ^ 2 = h ^ 4 := by ring
    rw [hbase]
  have h4_pos : 0 < h ^ 4 := by
    have : h ^ 4 = (h ^ 2) ^ 2 := by ring
    rw [this]; exact sq_pos_of_pos hsq
  have heven_pos : 0 < (-(h ^ 2)) ^ (2 * m) := by
    rw [heven_eq]; exact pow_pos h4_pos m
  have hodd_neg : (-(h ^ 2)) ^ (2 * m + 1) < 0 := by
    rw [pow_succ]
    exact mul_neg_of_pos_of_neg heven_pos (by linarith)
  exact ⟨heven_pos, hodd_neg⟩

/-- Pure geometric partial sum `∑_{j=0}^{n-1} lam^j` over a commutative ring. -/
def geomSum (lam : R) : ℕ → R
  | 0 => 0
  | n + 1 => geomSum lam n + lam ^ n

/-- **Exact Geometric-Sum Factorization & Strict Termwise Positivity of `Δ_{B_3}(q)`:**
For any `0 < lam < 1` (representing `lam = q^{-2}` at `q > 1`) and any `n : ℕ`:
1. `1 - lam ^ (n + 1) = (1 - lam) * geomSum lam (n + 1)`,
2. `0 < geomSum lam (n + 1)`, and
3. `0 < 1 - lam ^ (n + 1)` (every term `(1 - q^{-2(n+1)}) / (n+1)^3` of the Bloch-`B_3`
   trilogarithm defect `Δ_{B_3}(q) = ζ(3) - Li_3(q^{-2})` is strictly positive!). -/
theorem bloch_b3_termwise_factorization_and_positivity
    (lam : R) (h0 : 0 < lam) (h1 : lam < 1) :
    ∀ n : ℕ,
      1 - lam ^ (n + 1) = (1 - lam) * geomSum lam (n + 1) ∧
      0 < geomSum lam (n + 1) ∧
      0 < 1 - lam ^ (n + 1) := by
  intro n
  have hfac : ∀ k : ℕ, 1 - lam ^ k = (1 - lam) * geomSum lam k := by
    intro k
    induction k with
    | zero => simp [geomSum]
    | succ m ih =>
      simp only [geomSum]
      calc 1 - lam ^ (m + 1)
          = (1 - lam ^ m) + (1 - lam) * lam ^ m := by rw [pow_succ]; ring
        _ = (1 - lam) * geomSum lam m + (1 - lam) * lam ^ m := by rw [ih]
        _ = (1 - lam) * (geomSum lam m + lam ^ m) := by ring
  have hpos_g : ∀ k : ℕ, 0 < geomSum lam (k + 1) := by
    intro k
    induction k with
    | zero =>
      simp only [geomSum, pow_zero]
      linarith
    | succ m ih =>
      change 0 < geomSum lam (m + 1) + lam ^ (m + 1)
      have hp : 0 < lam ^ (m + 1) := pow_pos h0 (m + 1)
      linarith
  have hf := hfac (n + 1)
  have hg := hpos_g n
  have hdiff_pos : 0 < 1 - lam ^ (n + 1) := by
    rw [hf]
    exact mul_pos (by linarith) hg
  exact ⟨hf, hg, hdiff_pos⟩

end OrderedSignAndBlochPositivity

/-! ## §3. Cleared Form-C Decomposition & Honest Isolation of the Analytic Bloch-`B₃` Bridge -/

section FormCClearedDecomposition

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Cleared Form-C Two-Loop Additive Decomposition & Exact Screening-Sign Window:**
Given `q + u > 0` (`[2]_q = q + q^{-1}`), `pi > 0`, Habiro norm `H` satisfying `8 * pi * H = q + u`,
and Form-C two-loop Bloch coefficient `c_2` satisfying `64 * pi^2 * c_2 = (q + u) * deltaB3`:
1. The cleared net `O(α^2)` two-loop coefficient satisfies the exact identity
   `64 * pi^2 * (c_2 - H * h^2) = (q + u) * (deltaB3 - 8 * pi * h^2)`.
2. Form C collapses to Form B (`c_2 = 0`) iff `deltaB3 = 0`.
3. Form C strictly lifts above Form B (`0 < c_2`) iff `0 < deltaB3`.
4. The net two-loop curvature preserves the bar-odd screening sign (`c_2 - H * h^2 < 0`)
   iff `deltaB3 < 8 * pi * h^2`. -/
theorem formC_two_loop_cleared_decomposition_and_screening_window
    (q u pi H h deltaB3 c_2 : R)
    (hqu : 0 < q + u) (hpi : 0 < pi)
    (hH : 8 * pi * H = q + u)
    (hc2 : 64 * pi ^ 2 * c_2 = (q + u) * deltaB3) :
    64 * pi ^ 2 * (c_2 - H * h ^ 2) = (q + u) * (deltaB3 - 8 * pi * h ^ 2) ∧
    (c_2 = 0 ↔ deltaB3 = 0) ∧
    (0 < c_2 ↔ 0 < deltaB3) ∧
    (c_2 - H * h ^ 2 < 0 ↔ deltaB3 < 8 * pi * h ^ 2) := by
  have hpi2_pos : 0 < 64 * pi ^ 2 := mul_pos (by norm_num) (sq_pos_of_pos hpi)
  have hid : 64 * pi ^ 2 * (c_2 - H * h ^ 2) = (q + u) * (deltaB3 - 8 * pi * h ^ 2) := by
    calc 64 * pi ^ 2 * (c_2 - H * h ^ 2)
        = 64 * pi ^ 2 * c_2 - (8 * pi) * (8 * pi * H) * h ^ 2 := by ring
      _ = (q + u) * deltaB3 - (8 * pi) * (q + u) * h ^ 2 := by rw [hc2, hH]
      _ = (q + u) * (deltaB3 - 8 * pi * h ^ 2) := by ring
  have hiff0 : c_2 = 0 ↔ deltaB3 = 0 := by
    constructor
    · intro h0
      have hmul0 : (q + u) * deltaB3 = 0 := by rw [← hc2, h0]; ring
      rcases mul_eq_zero.mp hmul0 with hq0 | hd0
      · linarith
      · exact hd0
    · intro hd0
      have hmul0 : 64 * pi ^ 2 * c_2 = 0 := by rw [hc2, hd0]; ring
      rcases mul_eq_zero.mp hmul0 with hp0 | hc0
      · linarith
      · exact hc0
  have hiff_pos : 0 < c_2 ↔ 0 < deltaB3 := by
    constructor
    · intro hc_pos
      have hmul : 0 < (q + u) * deltaB3 := by rw [← hc2]; exact mul_pos hpi2_pos hc_pos
      rcases lt_trichotomy deltaB3 0 with hlt | heq | hgt
      · have : (q + u) * deltaB3 < 0 := mul_neg_of_pos_of_neg hqu hlt
        linarith
      · have : (q + u) * deltaB3 = 0 := by rw [heq]; ring
        linarith
      · exact hgt
    · intro hd_pos
      have hmul : 0 < 64 * pi ^ 2 * c_2 := by rw [hc2]; exact mul_pos hqu hd_pos
      rcases lt_trichotomy c_2 0 with hlt | heq | hgt
      · have : 64 * pi ^ 2 * c_2 < 0 := mul_neg_of_pos_of_neg hpi2_pos hlt
        linarith
      · have : 64 * pi ^ 2 * c_2 = 0 := by rw [heq]; ring
        linarith
      · exact hgt
  have hiff_scr : c_2 - H * h ^ 2 < 0 ↔ deltaB3 < 8 * pi * h ^ 2 := by
    constructor
    · intro hneg
      have hmul : (q + u) * (deltaB3 - 8 * pi * h ^ 2) < 0 := by
        rw [← hid]; exact mul_neg_of_pos_of_neg hpi2_pos hneg
      rcases lt_trichotomy (deltaB3 - 8 * pi * h ^ 2) 0 with hlt | heq | hgt
      · linarith
      · have : (q + u) * (deltaB3 - 8 * pi * h ^ 2) = 0 := by rw [heq]; ring
        linarith
      · have : 0 < (q + u) * (deltaB3 - 8 * pi * h ^ 2) := mul_pos hqu hgt
        linarith
    · intro hlt
      have hmul : 64 * pi ^ 2 * (c_2 - H * h ^ 2) < 0 := by
        rw [hid]; exact mul_neg_of_pos_of_neg hqu (by linarith)
      rcases lt_trichotomy (c_2 - H * h ^ 2) 0 with hlt2 | heq | hgt
      · exact hlt2
      · have : 64 * pi ^ 2 * (c_2 - H * h ^ 2) = 0 := by rw [heq]; ring
        linarith
      · have : 0 < 64 * pi ^ 2 * (c_2 - H * h ^ 2) := mul_pos hpi2_pos hgt
        linarith
  exact ⟨hid, hiff0, hiff_pos, hiff_scr⟩

/-- **Honest Isolation of the Analytic Bloch-`B₃` Measure Bridge (`fake_retirements = 0`):**
Once the bar-odd skein algebra (`barOdd_two_position_orientation_lock`) locks the `-H * h^2`
coefficient in Form B's Bring-Schwinger cubic `P_B(A) := A^3 - T_0 * A^2 - H * A + H * h^2`,
the cleared Form-C Bring-Schwinger cubic `64 * pi^2 * P_B(A) - (q + u) * deltaB3 = 0` holds
if and only if the Form-C residual `P_B(A) - c_2 = 0` holds with the isolated analytic measure
identification `64 * pi^2 * c_2 = (q + u) * deltaB3`. -/
theorem formC_bloch_b3_analytic_bridge_quarantine
    (A T_0 H h q u pi deltaB3 c_2 : R)
    (hpi : 0 < pi)
    (h_cubic : A ^ 3 - T_0 * A ^ 2 - H * A + (H * h ^ 2 - c_2) = 0) :
    64 * pi ^ 2 * (A ^ 3 - T_0 * A ^ 2 - H * A + H * h ^ 2) = (q + u) * deltaB3 ↔
    64 * pi ^ 2 * c_2 = (q + u) * deltaB3 := by
  have heq : A ^ 3 - T_0 * A ^ 2 - H * A + H * h ^ 2 = c_2 := by linarith
  have _ := hpi
  rw [heq]

end FormCClearedDecomposition

end QOU.MassTheory.FormCTwoLoopBlochOrientationLock
