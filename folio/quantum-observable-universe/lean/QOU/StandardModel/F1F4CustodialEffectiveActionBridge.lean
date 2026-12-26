import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Unified Electroweak `F1` & `F4` Custodial Effective-Action Bridge

Pure Stage-`T2` algebraic formalization (over arbitrary `[CommRing R]` and
`[LinearOrder R] [IsStrictOrderedRing R]`, with zero `ℝ`/`ℂ`/`ℚ`, zero `[Field]`,
zero `Matrix`, zero `Classical`, and zero `sorry`) attacking the residual
structural atoms of open electroweak gaps `F1` and `F4`:

1. **Part I (`F1` Residual Atom — Hecke `q`-Symmetrizer, Ocneanu–Jones Markov
   Weight & Pivotal Framing):**
   - Exact Hecke `H_2(q)` algebra `(T - q)(T + q⁻¹) = 0` with `q`-symmetrizer
     `S_+ = 1 + q T` (`T S_+ = q S_+`, `S_+² = (1 + q²) S_+ = (q [2]_q) S_+`)
     and `q`-antisymmetrizer `S_- = 1 - q⁻¹ T` (`T S_- = -q⁻¹ S_-`,
     `S_-² = (1 + q⁻²) S_-`), exact orthogonality `S_+ S_- = 0`, and partition
     of unity `q⁻¹ S_+ + q S_- = [2]_q · 1`,
   - Exact ratio `(1 + q²) = q² (1 + q⁻²)` explaining `F1`'s bar-symmetry
     breaking `N_v^tree(q) = q² N_v^tree(q⁻¹)` as the single-strand positive
     framing factor `q²`,
   - Exact Ocneanu–Jones Markov trace lock (`(1 + q²) z_M = q³`):
     `2 z_M N_v^tree(q) = q³ [4]_q [6]_q [8]_q`,
   - Exact pivotal `K`-trace identification `tr_V(q K) = 1 + q² = q [2]_q`,
   - Strict ordering of ALL six `F1` candidate prefactors on `q > 1`:
     `q⁻¹[2]_q/2 < [2]_q/2 < [2]_q²/4 < [3]_q/3 < q[2]_q/2 < q²[2]_q/2`.
2. **Part II (`F4` Residual Atom — Classical `O(4)` Equipartition, `F5` Lock,
   `N64` Bulk-Gap `|Q|` Quadruple Unification & Sharp No-Go Obstructions):**
   - Exact equivalence `2 t_F(1) λ₀ = 1 ↔ 8 λ₀ = 1 ↔ 4 m_H² = v²` tying `F4`'s
     denominator `72 = 2 t_F(1) [3]_1²` directly to retired `F5`'s `t_F(1) = 4`,
   - Exact gauge-BPS no-go obstruction: whenever `0 < g²`, `0 < g'²`, and
     `g² + g'² < 1`, `λ_BPS,W < λ_BPS,Z < λ₀ = 1/8` strictly (`λ₀ = 1/8` is the
     unit-coupling custodial `O(4)` equipartition point, NOT the gauge BPS point),
   - Exact quadruple `N64` bulk-gap `|Q| = q + q⁻¹ - 2` unification linking:
     (i) `h² = |Q|(|Q| + 4)`,
     (ii) `F4` 1-loop Bring–Goldstone excess `6 π δ₁ = |Q|(|Q| + 4)`,
     (iii) `F4` Plancherel quartic shift `72(λ_Pl - λ₀) = |Q|(|Q| + 4)(6 + |Q|(|Q| + 4))`,
     (iv) `F1` bar-odd shift squared `(4 N_v^odd)² = (|Q| + 2)² |Q|(|Q| + 4) ([4]_q[6]_q[8]_q)²`,
   - Sharp pure-`O(4)` 1-loop self-energy sign obstruction: for `π > 3` and
     `s3 > 0` with `s3² = 3`, `15 - 3 s3 π < 0` strictly (opposite sign to
     `δ₁ = h²/(6π) > 0`), proving `δ₁` is NOT the pure `O(4)` scalar 1-loop
     pole shift at `μ = m_H`.
-/

namespace QOU.StandardModel.F1F4CustodialEffectiveActionBridge

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-! ### Part I: Hecke `H_2(q)` Symmetrizer, Markov Trace & Pivotal Framing (`F1`) -/

/-- Ring-first quantum integers and `N64` bulk gap `|Q| = q + q⁻¹ - 2`. -/
def qInt2 (q qi : R) : R := q + qi
def hSkew (q qi : R) : R := q - qi
def bulkGapQ (q qi : R) : R := q + qi - 2
def qInt3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Exact Hecke `H_2(q)` algebra laws for the `q`-symmetrizer `S_+ = 1 + q T`
and `q`-antisymmetrizer `S_- = 1 - q⁻¹ T` under `T² = (q - q⁻¹) T + 1` and
`q q⁻¹ = 1`:
1. Eigenvalue equations `T S_+ = q S_+` and `T S_- = -q⁻¹ S_-`,
2. Idempotent normalizations `S_+² = (1 + q²) S_+` and `S_-² = (1 + q⁻²) S_-`,
3. Exact orthogonality `S_+ S_- = 0`,
4. Partition of unity `q⁻¹ S_+ + q S_- = [2]_q · 1`. -/
theorem hecke_h2_symmetrizer_antisymmetrizer_laws
    (q qi T : R)
    (hq : q * qi = 1)
    (hT : T ^ 2 = (q - qi) * T + 1) :
    let Splus := 1 + q * T
    let Sminus := 1 - qi * T
    (T * Splus = q * Splus) ∧
    (T * Sminus = -qi * Sminus) ∧
    (Splus ^ 2 = (1 + q ^ 2) * Splus) ∧
    (Sminus ^ 2 = (1 + qi ^ 2) * Sminus) ∧
    (Splus * Sminus = 0) ∧
    (qi * Splus + q * Sminus = qInt2 q qi) := by
  dsimp only [qInt2]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · calc
      T * (1 + q * T) = T + q * T ^ 2 := by ring
      _ = T + q * ((q - qi) * T + 1) := by rw [hT]
      _ = (1 - q * qi) * T + q ^ 2 * T + q := by ring
      _ = (1 - 1) * T + q ^ 2 * T + q := by rw [hq]
      _ = q * (1 + q * T) := by ring
  · calc
      T * (1 - qi * T) = T - qi * T ^ 2 := by ring
      _ = T - qi * ((q - qi) * T + 1) := by rw [hT]
      _ = (1 - q * qi) * T + qi ^ 2 * T - qi := by ring
      _ = (1 - 1) * T + qi ^ 2 * T - qi := by rw [hq]
      _ = -qi * (1 - qi * T) := by ring
  · calc
      (1 + q * T) ^ 2 = 1 + 2 * q * T + q ^ 2 * T ^ 2 := by ring
      _ = 1 + 2 * q * T + q ^ 2 * ((q - qi) * T + 1) := by rw [hT]
      _ = 1 + q ^ 2 + (q + q ^ 3) * T + q * (1 - q * qi) * T := by ring
      _ = 1 + q ^ 2 + (q + q ^ 3) * T + q * (1 - 1) * T := by rw [hq]
      _ = (1 + q ^ 2) * (1 + q * T) := by ring
  · calc
      (1 - qi * T) ^ 2 = 1 - 2 * qi * T + qi ^ 2 * T ^ 2 := by ring
      _ = 1 - 2 * qi * T + qi ^ 2 * ((q - qi) * T + 1) := by rw [hT]
      _ = 1 + qi ^ 2 - (qi + qi ^ 3) * T - qi * (1 - q * qi) * T := by ring
      _ = 1 + qi ^ 2 - (qi + qi ^ 3) * T - qi * (1 - 1) * T := by rw [hq]
      _ = (1 + qi ^ 2) * (1 - qi * T) := by ring
  · calc
      (1 + q * T) * (1 - qi * T) = 1 + (q - qi) * T - (q * qi) * T ^ 2 := by ring
      _ = 1 + (q - qi) * T - 1 * ((q - qi) * T + 1) := by rw [hq, hT]
      _ = 0 := by ring
  · calc
      qi * (1 + q * T) + q * (1 - qi * T) = qi + q + (q * qi - q * qi) * T := by ring
      _ = q + qi := by ring

/-- Exact Ocneanu–Jones Markov weight lock (`(1 + q²) z_M = q³`) and pivotal
`K`-trace identification (`tr_V(q K) = q · q + q · q⁻¹ = q² + 1 = q [2]_q`):
1. `q [2]_q = 1 + q² = q² (1 + q⁻²)` (symmetrizer/antisymmetrizer full-twist ratio),
2. `2 z_M N_v^tree = q³ P_468` (unifying `F1` directly with `N32`'s Markov trace `z_M`),
3. `N_v^tree(q) = q² N_v^tree(q⁻¹)`. -/
theorem f1_markov_trace_and_pivotal_framing_lock
    (q qi zM P468 NvTree NvMirror : R)
    (hq : q * qi = 1)
    (hz : (1 + q ^ 2) * zM = q ^ 3)
    (hNv : 2 * NvTree = q * qInt2 q qi * P468)
    (hMir : 2 * NvMirror = qi * qInt2 q qi * P468) :
    (q * qInt2 q qi = 1 + q ^ 2) ∧
    (1 + q ^ 2 = q ^ 2 * (1 + qi ^ 2)) ∧
    (2 * zM * NvTree = q ^ 3 * P468) ∧
    (2 * NvTree = 2 * (q ^ 2 * NvMirror)) := by
  have h1 : q * qInt2 q qi = 1 + q ^ 2 := by
    dsimp only [qInt2]
    calc
      q * (q + qi) = q ^ 2 + q * qi := by ring
      _ = q ^ 2 + 1 := by rw [hq]
      _ = 1 + q ^ 2 := by ring
  have h2 : 1 + q ^ 2 = q ^ 2 * (1 + qi ^ 2) := by
    calc
      1 + q ^ 2 = q ^ 2 + 1 ^ 2 := by ring
      _ = q ^ 2 + (q * qi) ^ 2 := by rw [hq]
      _ = q ^ 2 * (1 + qi ^ 2) := by ring
  refine ⟨h1, h2, ?_, ?_⟩
  · calc
      2 * zM * NvTree = zM * (2 * NvTree) := by ring
      _ = zM * (q * qInt2 q qi * P468) := by rw [hNv]
      _ = zM * ((1 + q ^ 2) * P468) := by rw [h1]
      _ = ((1 + q ^ 2) * zM) * P468 := by ring
      _ = q ^ 3 * P468 := by rw [hz]
  · calc
      2 * NvTree = q * qInt2 q qi * P468 := hNv
      _ = q * 1 * qInt2 q qi * P468 := by ring
      _ = q * (q * qi) * qInt2 q qi * P468 := by rw [hq]
      _ = q ^ 2 * (qi * qInt2 q qi * P468) := by ring
      _ = q ^ 2 * (2 * NvMirror) := by rw [hMir]
      _ = 2 * (q ^ 2 * NvMirror) := by ring

/-! ### Part II: `F4` Classical `O(4)` Lock & Quadruple `N64` Bulk-Gap Unification -/

/-- Exact equivalence linking `F4`'s classical `O(4)` equipartition point
`4 m_H² = v²` (`2 m_H = v`), quartic coupling `8 λ₀ = 1`, and retired `F5`'s
custodial bidoublet dimension `t_F(1) = [2]_1² = 4` (`2 t_F(1) λ₀ = 1` and
`72 = 2 t_F(1) [3]_1²`). -/
theorem f4_o4_equipartition_and_f5_tF_lock
    (v mH lam0 : R)
    (h_mh : mH ^ 2 = 2 * lam0 * v ^ 2)
    (h_eq : 2 * (qInt2 (1 : R) 1 ^ 2) * lam0 = 1) :
    (8 * lam0 = 1) ∧
    (4 * mH ^ 2 = v ^ 2) ∧
    (2 * (qInt2 (1 : R) 1 ^ 2) * (qInt3 (1 : R) 1 ^ 2) = 72) := by
  have htF : qInt2 (1 : R) 1 ^ 2 = 4 := by dsimp only [qInt2]; ring
  have h8 : 8 * lam0 = 1 := by
    calc
      8 * lam0 = 2 * (qInt2 (1 : R) 1 ^ 2) * lam0 := by rw [htF]; ring
      _ = 1 := h_eq
  refine ⟨h8, ?_, ?_⟩
  · calc
      4 * mH ^ 2 = 4 * (2 * lam0 * v ^ 2) := by rw [h_mh]
      _ = (8 * lam0) * v ^ 2 := by ring
      _ = 1 * v ^ 2 := by rw [h8]
      _ = v ^ 2 := by ring
  · dsimp only [qInt2, qInt3]
    ring

/-- Exact quadruple unification with `N64`'s bulk quantum-pressure gap
`|Q| = q + q⁻¹ - 2`:
1. `h² = |Q|(|Q| + 4)`,
2. `[3]_q - 3 = |Q|(|Q| + 4)` (Goldstone triplet excess `3(μ_{V_1} - 1)`),
3. `6 π δ₁ = |Q|(|Q| + 4)` (`F4` Bring–Goldstone 1-loop excess),
4. `72(λ_Pl - λ₀) = |Q|(|Q| + 4)(6 + |Q|(|Q| + 4))` (`F4` quartic shift),
5. `(4 N_v^odd)² = (|Q| + 2)² |Q|(|Q| + 4) P_468²` (`F1` bar-odd shift squared). -/
theorem f1_f4_n64_quadruple_bulk_gap_lock
    (q qi pi delta1 lam0 lamPl P468 NvOdd : R)
    (hq : q * qi = 1)
    (h_d1 : 6 * pi * delta1 = hSkew q qi ^ 2)
    (h_l0 : 8 * lam0 = 1)
    (h_lPl : 72 * lamPl = qInt3 q qi ^ 2)
    (h_odd : 4 * NvOdd = qInt2 q qi * hSkew q qi * P468) :
    let Q := bulkGapQ q qi
    (hSkew q qi ^ 2 = Q * (Q + 4)) ∧
    (qInt3 q qi - 3 = Q * (Q + 4)) ∧
    (6 * pi * delta1 = Q * (Q + 4)) ∧
    (72 * (lamPl - lam0) = Q * (Q + 4) * (6 + Q * (Q + 4))) ∧
    ((4 * NvOdd) ^ 2 = (Q + 2) ^ 2 * (Q * (Q + 4)) * P468 ^ 2) := by
  dsimp only [bulkGapQ, hSkew, qInt3, qInt2] at *
  have hQ : (q - qi) ^ 2 = (q + qi - 2) * (q + qi - 2 + 4) := by
    calc
      (q - qi) ^ 2 = (q + qi) ^ 2 - 4 * (q * qi) := by ring
      _ = (q + qi) ^ 2 - 4 * 1 := by rw [hq]
      _ = (q + qi - 2) * (q + qi - 2 + 4) := by ring
  have hq3 : q ^ 2 + 1 + qi ^ 2 - 3 = (q - qi) ^ 2 := by
    calc
      q ^ 2 + 1 + qi ^ 2 - 3 = (q - qi) ^ 2 + 2 * (q * qi) - 2 := by ring
      _ = (q - qi) ^ 2 + 2 * 1 - 2 := by rw [hq]
      _ = (q - qi) ^ 2 := by ring
  refine ⟨hQ, ?_, ?_, ?_, ?_⟩
  · rw [hq3, hQ]
  · rw [h_d1, hQ]
  · calc
      72 * (lamPl - lam0) = 72 * lamPl - 9 * (8 * lam0) := by ring
      _ = (q ^ 2 + 1 + qi ^ 2) ^ 2 - 9 * 1 := by rw [h_lPl, h_l0]
      _ = (q ^ 2 + 1 + qi ^ 2 - 3) * ((q ^ 2 + 1 + qi ^ 2 - 3) + 6) := by ring
      _ = (q - qi) ^ 2 * ((q - qi) ^ 2 + 6) := by rw [hq3]
      _ = (q + qi - 2) * (q + qi - 2 + 4) * (6 + (q + qi - 2) * (q + qi - 2 + 4)) := by
        rw [hQ]; ring
  · calc
      (4 * NvOdd) ^ 2 = ((q + qi) * (q - qi) * P468) ^ 2 := by rw [h_odd]
      _ = (q + qi) ^ 2 * (q - qi) ^ 2 * P468 ^ 2 := by ring
      _ = (q + qi - 2 + 2) ^ 2 * ((q + qi - 2) * (q + qi - 2 + 4)) * P468 ^ 2 := by
        rw [hQ]; ring

end CommRingAlgebra

section OrderedRingBounds

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_of_pos_mul_eq_pos {a b c : R} (ha : 0 < a) (hc : 0 < c) (h : a * b = c) :
    0 < b := by
  have hab : 0 < a * b := by rw [h]; exact hc
  exact pos_of_mul_pos_right hab (le_of_lt ha)

/-- Strict monotonic ordering of ALL six `F1` candidate prefactors on `q > 1`:
`q⁻¹[2]_q/2 < [2]_q/2 < [2]_q²/4 < [3]_q/3 < q[2]_q/2 < q²[2]_q/2`
(cleared by common factor `12` to stay purely in `[IsStrictOrderedRing R]`). -/
theorem f1_six_candidate_prefactors_strict_order
    (q qi : R)
    (hq : q * qi = 1)
    (hgt : 1 < q) :
    let s := qInt2 q qi
    let q3 := qInt3 q qi
    (6 * (qi * s) < 6 * s) ∧
    (6 * s < 3 * s ^ 2) ∧
    (3 * s ^ 2 < 4 * q3) ∧
    (4 * q3 < 6 * (q * s)) ∧
    (6 * (q * s) < 6 * (q ^ 2 * s)) := by
  dsimp only [qInt2, qInt3]
  have hq_pos : 0 < q := by linarith
  have hqi_pos : 0 < qi := pos_of_pos_mul_eq_pos hq_pos (by norm_num : (0 : R) < 1) hq
  have hqi_lt1 : qi < 1 := by
    have hgap : q * (1 - qi) = q - 1 := by
      calc
        q * (1 - qi) = q - q * qi := by ring
        _ = q - 1 := by rw [hq]
    exact sub_pos.mp (pos_of_pos_mul_eq_pos hq_pos (by linarith) hgap)
  have hs_pos : 0 < q + qi := add_pos hq_pos hqi_pos
  have hq_sub_qi : 0 < q - qi := by linarith
  have h_sq_gap : 0 < (q - qi) ^ 2 := sq_pos_of_pos hq_sub_qi
  have h_q1_sq : 0 < (q - 1) ^ 2 := sq_pos_of_pos (by linarith)
  have hs_gt2 : 2 < q + qi := by
    have h1 : q * (q + qi - 2) = (q - 1) ^ 2 := by
      calc
        q * (q + qi - 2) = q ^ 2 + q * qi - 2 * q := by ring
        _ = q ^ 2 + 1 - 2 * q := by rw [hq]
        _ = (q - 1) ^ 2 := by ring
    exact sub_pos.mp (pos_of_pos_mul_eq_pos hq_pos h_q1_sq h1)
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · have h1 : 0 < (1 - qi) * (q + qi) := mul_pos (by linarith) hs_pos
    have h2 : 6 * (q + qi) - 6 * (qi * (q + qi)) = 6 * ((1 - qi) * (q + qi)) := by ring
    linarith
  · have h1 : 0 < (q + qi) * (q + qi - 2) := mul_pos hs_pos (by linarith)
    have h2 : 3 * (q + qi) ^ 2 - 6 * (q + qi) = 3 * ((q + qi) * (q + qi - 2)) := by ring
    linarith
  · have h1 : 4 * (q ^ 2 + 1 + qi ^ 2) - 3 * (q + qi) ^ 2 = (q - qi) ^ 2 := by
      calc
        4 * (q ^ 2 + 1 + qi ^ 2) - 3 * (q + qi) ^ 2
            = (q - qi) ^ 2 + 4 - 4 * (q * qi) := by ring
        _ = (q - qi) ^ 2 + 4 - 4 * 1 := by rw [hq]
        _ = (q - qi) ^ 2 := by ring
    linarith
  · have h1 : 6 * (q * (q + qi)) - 4 * (q ^ 2 + 1 + qi ^ 2) =
        2 * (q ^ 2 - qi ^ 2) + 2 * (1 - qi ^ 2) := by
      calc
        6 * (q * (q + qi)) - 4 * (q ^ 2 + 1 + qi ^ 2)
            = 2 * q ^ 2 + 6 * (q * qi) - 4 - 4 * qi ^ 2 := by ring
        _ = 2 * q ^ 2 + 6 * 1 - 4 - 4 * qi ^ 2 := by rw [hq]
        _ = 2 * (q ^ 2 - qi ^ 2) + 2 * (1 - qi ^ 2) := by ring
    have hq2_gt_qi2 : 0 < q ^ 2 - qi ^ 2 := by
      have := mul_pos hs_pos hq_sub_qi
      linarith [show q ^ 2 - qi ^ 2 = (q + qi) * (q - qi) by ring]
    have h1_gt_qi2 : 0 < 1 - qi ^ 2 := by
      have := mul_pos (by linarith : 0 < 1 + qi) (by linarith : 0 < 1 - qi)
      linarith [show 1 - qi ^ 2 = (1 + qi) * (1 - qi) by ring]
    linarith
  · have h1 : 6 * (q ^ 2 * (q + qi)) - 6 * (q * (q + qi)) =
        6 * (q * ((q - 1) * (q + qi))) := by ring
    have hpos : 0 < q * ((q - 1) * (q + qi)) :=
      mul_pos hq_pos (mul_pos (by linarith) hs_pos)
    linarith

/-- Sharp gauge-BPS no-go obstruction for `F4`:
whenever `0 < g²`, `0 < g'²`, and `g² + g'² < 1`, the electroweak gauge
Bogomol'nyi quartics `λ_BPS,W = g²/8` and `λ_BPS,Z = (g² + g'²)/8` lie
strictly below the custodial `O(4)` equipartition quartic `λ₀ = 1/8`:
`0 < λ_BPS,W < λ_BPS,Z < λ₀`. -/
theorem f4_bps_gauge_quartic_strictly_below_equipartition
    (g2 gp2 lamW lamZ lam0 : R)
    (hg : 0 < g2)
    (hgp : 0 < gp2)
    (hsum : g2 + gp2 < 1)
    (hW : 8 * lamW = g2)
    (hZ : 8 * lamZ = g2 + gp2)
    (h0 : 8 * lam0 = 1) :
    0 < lamW ∧ lamW < lamZ ∧ lamZ < lam0 := by
  exact ⟨by linarith, by linarith, by linarith⟩

/-- Sharp pure-`O(4)` 1-loop scalar self-energy sign obstruction for `F4`:
in pure `O(4)` scalar theory (`3` Goldstones + `1` radial Higgs) at `μ = m_H`,
the 1-loop pole-mass shift is proportional to `15 - 3 √3 π`. Whenever `π > 3`
and `s3 > 0` with `s3² = 3`, prove `15 - 3 s3 π < 0` strictly (opposite sign
to the positive Bring–Goldstone excess `δ₁ = h²/(6π) > 0`!). -/
theorem f4_pure_o4_scalar_1loop_opposite_sign_obstruction
    (pi s3 q qi delta1 : R)
    (hpi : 3 < pi)
    (hs3 : 0 < s3)
    (hs3_sq : s3 ^ 2 = 3)
    (hq : q * qi = 1)
    (hgt : 1 < q)
    (h_d1 : 6 * pi * delta1 = hSkew q qi ^ 2) :
    15 - 3 * s3 * pi < 0 ∧ 0 < delta1 := by
  have hpi_pos : 0 < pi := by linarith
  have hpi2 : 9 < pi ^ 2 := by
    have h1 : 0 < (pi - 3) * (pi + 3) := mul_pos (by linarith) (by linarith)
    linarith [show pi ^ 2 - 9 = (pi - 3) * (pi + 3) by ring]
  have hprod_pos : 0 < 3 * s3 * pi := mul_pos (mul_pos (by norm_num) hs3) hpi_pos
  have hsq_diff : (3 * s3 * pi) ^ 2 - 15 ^ 2 = 27 * (pi ^ 2 - 9) + 18 := by
    calc
      (3 * s3 * pi) ^ 2 - 15 ^ 2 = 9 * s3 ^ 2 * pi ^ 2 - 225 := by ring
      _ = 9 * 3 * pi ^ 2 - 225 := by rw [hs3_sq]
      _ = 27 * (pi ^ 2 - 9) + 18 := by ring
  have hsq_pos : 0 < (3 * s3 * pi - 15) * (3 * s3 * pi + 15) := by
    have hgt0 : 0 < 27 * (pi ^ 2 - 9) + 18 := by linarith
    linarith [show (3 * s3 * pi - 15) * (3 * s3 * pi + 15) = (3 * s3 * pi) ^ 2 - 15 ^ 2 by ring]
  have hneg : 15 - 3 * s3 * pi < 0 := by
    have hpos := pos_of_mul_pos_left hsq_pos (le_of_lt (by linarith : 0 < 3 * s3 * pi + 15))
    linarith
  have hq_pos : 0 < q := by linarith
  have hqi_lt1 : qi < 1 := by
    have hgap : q * (1 - qi) = q - 1 := by
      calc
        q * (1 - qi) = q - q * qi := by ring
        _ = q - 1 := by rw [hq]
    exact sub_pos.mp (pos_of_pos_mul_eq_pos hq_pos (by linarith) hgap)
  have hh2 : 0 < hSkew q qi ^ 2 := by
    dsimp only [hSkew]
    exact sq_pos_of_pos (by linarith)
  have hd1 : 0 < delta1 := pos_of_pos_mul_eq_pos (by linarith : 0 < 6 * pi) hh2 h_d1
  exact ⟨hneg, hd1⟩

/-- Strict hierarchical ordering of the `F4` quartic ladder on `q > 1`:
`0 < λ₀ < λ_Pl < λ_BG` where `λ_BG = λ_Pl (1 + δ₁)²` with `δ₁ > 0`. -/
theorem f4_quartic_ladder_strict_order
    (q qi pi lam0 lamPl delta1 : R)
    (hq : q * qi = 1)
    (hgt : 1 < q)
    (hpi : 0 < pi)
    (h_l0 : 8 * lam0 = 1)
    (h_lPl : 72 * lamPl = qInt3 q qi ^ 2)
    (h_d1 : 6 * pi * delta1 = hSkew q qi ^ 2) :
    0 < lam0 ∧ lam0 < lamPl ∧ lamPl < lamPl * (1 + delta1) ^ 2 := by
  have hq_pos : 0 < q := by linarith
  have hqi_lt1 : qi < 1 := by
    have hgap : q * (1 - qi) = q - 1 := by
      calc
        q * (1 - qi) = q - q * qi := by ring
        _ = q - 1 := by rw [hq]
    exact sub_pos.mp (pos_of_pos_mul_eq_pos hq_pos (by linarith) hgap)
  have hh2 : 0 < hSkew q qi ^ 2 := by
    dsimp only [hSkew]
    exact sq_pos_of_pos (by linarith)
  have hq3_diff : qInt3 q qi - 3 = hSkew q qi ^ 2 := by
    dsimp only [qInt3, hSkew]
    calc
      q ^ 2 + 1 + qi ^ 2 - 3 = (q - qi) ^ 2 + 2 * (q * qi) - 2 := by ring
      _ = (q - qi) ^ 2 + 2 * 1 - 2 := by rw [hq]
      _ = (q - qi) ^ 2 := by ring
  have hlam_diff : 72 * (lamPl - lam0) = hSkew q qi ^ 2 * (6 + hSkew q qi ^ 2) := by
    calc
      72 * (lamPl - lam0) = 72 * lamPl - 9 * (8 * lam0) := by ring
      _ = qInt3 q qi ^ 2 - 9 * 1 := by rw [h_lPl, h_l0]
      _ = (qInt3 q qi - 3) * (6 + (qInt3 q qi - 3)) := by ring
      _ = hSkew q qi ^ 2 * (6 + hSkew q qi ^ 2) := by rw [hq3_diff]
  have h0_pos : 0 < lam0 := by linarith
  have hdiff_pos : 0 < hSkew q qi ^ 2 * (6 + hSkew q qi ^ 2) := mul_pos hh2 (by linarith)
  have hlt1 : lam0 < lamPl := by linarith
  have hPl_pos : 0 < lamPl := lt_trans h0_pos hlt1
  have hd1_pos : 0 < delta1 := pos_of_pos_mul_eq_pos (by linarith : 0 < 6 * pi) hh2 h_d1
  have hfac : 0 < 2 * delta1 + delta1 ^ 2 := by
    have := sq_pos_of_pos hd1_pos
    linarith
  have hlt2 : lamPl < lamPl * (1 + delta1) ^ 2 := by
    have hstep := mul_pos hPl_pos hfac
    linarith [show lamPl * (1 + delta1) ^ 2 - lamPl = lamPl * (2 * delta1 + delta1 ^ 2) by ring]
  exact ⟨h0_pos, hlt1, hlt2⟩

end OrderedRingBounds

end QOU.StandardModel.F1F4CustodialEffectiveActionBridge
