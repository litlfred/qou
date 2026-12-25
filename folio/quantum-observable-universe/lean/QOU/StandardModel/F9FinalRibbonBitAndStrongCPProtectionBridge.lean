/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `F9` Final Binary Ribbon-Dressing Discrimination `(0,0,1,0)` vs `(1,1,1,0)` & Strong-CP `θ̄_QCD = 0` Skew-Cayley Protection Bridge

Pure Stage-`T2` constructive algebraic formalization over `ℤ`, `[CommRing R]`, and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms,
`0` `[Field]`, `0` `ℝ`/`ℂ`/`ℚ`, `0` `Matrix`, `0` `Classical`, `0` `by_contra`) resolving
two coupled questions on Bring's `H_5(q)` flavor and Strong-CP sector:

1. **Pillar 1 (`F9` Final Binary Bit `(0,0,1,0)` vs `(1,1,1,0)` — Exact Complementarity, Mutual-Exclusion Obstruction & Strict `J`-Sandwich):**
   - Building on `F9F10SkewCayleyAndOctantSymmetryBridge.lean` (`#19196`, which excluded `14/16`
     ribbon-dressing patterns leaving ONLY Branch 0 `(0,0,1,0)` and Branch 1 `(1,1,1,0)`):
     * **Branch 0 `(0,0,1,0)`** (`v` dresses ONLY `a_d`) uniquely preserves up-sector `N32` parity
       (`D_u^{(0)}(v) = D_u^{(0)}(v⁻¹)`, pure `N64` `|Q|`-invariance) AND `F11`/`F16`'s cross-sector
       Georgi–Jarlskog norm lock `c_d = c_{10} a_u² = [3]_q² a_u²`.
     * **Branch 1 `(1,1,1,0)`** (`v` dresses ALL THREE linear-`h` steps `a_u, c_u, a_d`) uniquely
       preserves uniform linear-`h` ribbon framing (`h ↦ v h`) AND the `N32`-even `1–2` ratio
       `c_{10} a_u² = a_d²` (`a_u / a_d = 1 / [3]_q`), while breaking `c_d = c_{10} a_u²` by
       `+(q - 1) c_d > 0` and breaking up-sector `N32` parity by `5 h³ / (4 [2]_q² [3]_q²) > 0`.
     * **Exact Mutual-Exclusion Obstruction:** Over ANY ordered ring with `v > 1`, NO ribbon
       assignment can simultaneously satisfy `c_d = [3]_q² a_u²` AND `a_d² = [3]_q² a_u²`
       (since together they force `(v² - 1) h² = 0`, contradicting `v > 1`), proving honestly why
       this final single bit survives bare `N32`/`F11`/`F16` algebra (`fake_retirements = 0`).
     * **Strict Leading-Jarlskog Sandwich:** For EVERY `v > 1`,
       `q_2⁶ q_3³ (J_lead^{(1)} - J_lead^{(0)}) = 2 h⁴ (2 h + q_2 v)(v - 1)(2 h q_3² v + q_2(v² + v + 1)) > 0`
       and `v · J_lead^{(0)} < J_lead^{(1)} < v³ · J_lead^{(0)}` strictly (`+9.11%` full CKM shift at `q_0`).

2. **Pillar 2 (Strong-CP `θ̄_QCD = 0` — Exact `SU(3)` Skew-Cayley Determinant Protection & Next-Nearest-Neighbor Obstruction):**
   - Over ANY `[CommRing R]` using explicit Gaussian pairs `(re, im)` (zero `ℂ`, zero `Matrix`):
     * For general complex `3 × 3` skew-Hermitian `K(z_12, z_23, z_13)`:
       `det(I - K) = (D_full, +2 P_nnn)` and `det(I + K) = (D_full, -2 P_nnn)`, where
       `D_full = 1 + |z_12|² + |z_23|² + |z_13|² ≥ 1` and `P_nnn = Im(z_12 z_23 z_13*)`.
     * Cleared Cayley determinant phase product:
       `det(I - K) · conj(det(I + K)) = (D_full² - 4 P_nnn², 4 D_full P_nnn)`.
     * **Tridiagonal sufficiency:** Bring's nearest-neighbor condition `z_13 = 0` forces
       `P_nnn = 0`, `det(I - K) = det(I + K) = (D_nn, 0)`, and `det U = +1` identically for ALL four
       quark chiral rotations `U_{u,L}, U_{u,R}, U_{d,L}, U_{d,R}` on BOTH `(0,0,1,0)` and `(1,1,1,0)`.
     * Combined with `N32`-odd Pontryagin density (`2 θ_QCD = 0 ⇒ θ_QCD = 0`) and `F11` Premise B
       positive real diagonal quark masses (`0 < m_u, m_c, m_t, m_d, m_s, m_b`), proves
       `Re(det_cl(M_u M_d)) > 0`, `Im(det_cl(M_u M_d)) = 0`, and `θ_QCD = 0` (exact tree-level
       `θ̄_QCD = 0` without any axion!), whereas any `P_nnn ≠ 0` injects a nonzero CP phase
       `4 D_full P_nnn ≠ 0`.
     * `z_13 = 0` is sufficient, not necessary: the condition is `P_nnn = 0`, and `z_13 ≠ 0` with
       `P_nnn = 0` also gives a real determinant (`skewGen3_flux_zero_with_z13_ne_zero` in
       `QOU.StandardModel.StrongCPTextureAndRadiativeShape`). Here `θ_QCD` is a ring element; for
       the physical angle, `θ ≡ −θ` also allows `π`, which only N34 (`Λ³W ≅ 𝟙`) excludes.

3. **Pillar 3 (Strong-CP Radiative Stability — CDVW Reduced Quark Mass AM–HM Bound & Ellis–Gaillard–Khriplovich Suppression Hierarchy):**
   - Proves for ANY `0 < m_u < m_d` that the CDVW reduced mass `(m_u + m_d) m_* = m_u m_d` satisfies
     `0 < m_* < m_u < m_d` and strict AM–HM bound `4 m_* < m_u + m_d` via `(m_d - m_u)² > 0`.
   - Proves exact cleared ordering of the Ellis–Gaillard 3-loop, Khriplovich 4-loop GIM, and full
     Ellis–Gaillard Yukawa-GIM radiative suppression factors whenever `0 < m_s < m_c < m_b < M_W < m_t`
     and `m_s m_t < M_W²`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.F9FinalRibbonBitAndStrongCPProtectionBridge

/-! ## §0. Constructive Ordered-Ring Helpers & Gaussian-Pair Arithmetic -/

section Helpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma inv_pos_of_gt_one {v vi : R} (hv : v * vi = 1) (hv1 : 1 < v) : 0 < vi := by
  have hvpos : 0 < v := lt_trans zero_lt_one hv1
  rcases le_or_gt vi 0 with hle | hpos
  · have h1 : v * vi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hvpos) hle
    rw [hv] at h1
    exact False.elim (not_lt_of_ge h1 zero_lt_one)
  · exact hpos

private lemma pos_of_mul_pos_left {a x : R} (ha : 0 < a) (hax : 0 < a * x) : 0 < x := by
  rcases le_or_gt x 0 with hle | hpos
  · have h1 : a * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha) hle
    exact False.elim (not_lt_of_ge h1 hax)
  · exact hpos

private lemma pow_pos_of_pos {x : R} (hx : 0 < x) : ∀ n : ℕ, 0 < x ^ n
  | 0 => by simp [zero_lt_one]
  | n + 1 => by
      rw [pow_succ]
      exact mul_pos (pow_pos_of_pos hx n) hx

private lemma inv_lt_one_of_gt_one {v vi : R} (hv : v * vi = 1) (hv1 : 1 < v) : vi < 1 := by
  have hvpos : 0 < v := lt_trans zero_lt_one hv1
  have hmul : v * (1 - vi) = v - 1 := by
    calc v * (1 - vi) = v - v * vi := by ring
      _ = v - 1 := by rw [hv]
  have hsub : 0 < 1 - vi := pos_of_mul_pos_left hvpos (by rw [hmul]; linarith)
  linarith

end Helpers

/-- Gaussian-pair product `(a, b) * (c, d) = (ac - bd, ad + bc)` over `[CommRing R]`. -/
def gmul {R : Type*} [CommRing R] (z w : R × R) : R × R :=
  (z.1 * w.1 - z.2 * w.2, z.1 * w.2 + z.2 * w.1)

/-- Gaussian-pair conjugation `(a, b)* = (a, -b)`. -/
def gconj {R : Type*} [CommRing R] (z : R × R) : R × R :=
  (z.1, -z.2)

/-- Exact `3 × 3` determinant of `I_3 - K(z_12, z_23, z_13)` for general skew-Hermitian `K`
(`K_01 = z_12 = (a1, a2)`, `K_12 = z_23 = (c1, c2)`, `K_02 = z_13 = (b1, b2)`, `K† = -K`). -/
def det3ImK {R : Type*} [CommRing R] (a1 a2 c1 c2 b1 b2 : R) : R × R :=
  -- Row 0 of (I - K): (1,0), (-a1,-a2), (-b1,-b2)
  -- Row 1 of (I - K): (a1,-a2), (1,0), (-c1,-c2)
  -- Row 2 of (I - K): (b1,-b2), (c1,-c2), (1,0)
  let m00 : R × R := (1, 0)
  let m01 : R × R := (-a1, -a2)
  let m02 : R × R := (-b1, -b2)
  let m10 : R × R := (a1, -a2)
  let m11 : R × R := (1, 0)
  let m12 : R × R := (-c1, -c2)
  let m20 : R × R := (b1, -b2)
  let m21 : R × R := (c1, -c2)
  let m22 : R × R := (1, 0)
  let t1 := gmul m00 (let p := gmul m11 m22; let q := gmul m12 m21; (p.1 - q.1, p.2 - q.2))
  let t2 := gmul m01 (let p := gmul m10 m22; let q := gmul m12 m20; (p.1 - q.1, p.2 - q.2))
  let t3 := gmul m02 (let p := gmul m10 m21; let q := gmul m11 m20; (p.1 - q.1, p.2 - q.2))
  (t1.1 - t2.1 + t3.1, t1.2 - t2.2 + t3.2)

/-- Exact `3 × 3` determinant of `I_3 + K(z_12, z_23, z_13)` (obtained by `K ↦ -K`). -/
def det3IpK {R : Type*} [CommRing R] (a1 a2 c1 c2 b1 b2 : R) : R × R :=
  det3ImK (-a1) (-a2) (-c1) (-c2) (-b1) (-b2)

/-- Next-nearest-neighbor CP-leakage plaquette `P_nnn = Im(z_12 * z_23 * z_13*)`. -/
def nnnPlaquette {R : Type*} [CommRing R] (a1 a2 c1 c2 b1 b2 : R) : R :=
  a1 * b1 * c2 - a1 * b2 * c1 + a2 * b1 * c1 + a2 * b2 * c2

/-! ## §1. Pillar 1 — `F9` Final Binary Bit `(0,0,1,0)` vs `(1,1,1,0)` Complementarity & `J`-Sandwich -/

section Pillar1F9FinalBinaryBit

/-- **Theorem 1 (`F9` Final Binary Bit Duality & Mutual-Exclusion Obstruction):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `v * vi = 1`, `1 < v`,
`h = v² - vi²`, `q2 = v² + vi²`, `q3 = v⁴ + 1 + vi⁴`, Branch 0 `(0,0,1,0)` steps
`q2 * q3 * au0 = h`, `2 * cu0 = au0`, `q2 * ad = v * h`, `q2² * cd = h²`, and Branch 1
`(1,1,1,0)` steps `au1 = v * au0`, `cu1 = v * cu0`:
1. **Branch 0 `(0,0,1,0)` Uniquely Preserves:**
   - `F11` cross-sector Georgi–Jarlskog lock `q2² * (cd - q3² * au0²) = 0` (`c_d = c_{10} a_u²`),
   - Up-sector `N32` invariance: `4 * q2² * q3² * (au0² + cu0²)` equals `5 * h²` (pure `N64` `|Q|`-even!).
2. **Branch 1 `(1,1,1,0)` Uniquely Preserves & Quantitatively Shifts:**
   - `N32`-even `1–2` ratio `q2² * (ad² - q3² * au1²) = 0` (`a_d² = c_{10} a_u²`) and
     `q2² * (ad² - 4 * q3² * cu1²) = 0`,
   - Breaks `c_d = c_{10} a_u²` by strict positive defect `q2² * (q3² * au1² - cd) = (v² - 1) * h² > 0`,
   - Breaks up-sector `N32` parity (`v ↔ vi`): `4 * q2² * q3² * ((au1² + cu1²) - (vi² * au0² + vi² * cu0²)) = 5 * h³ > 0`.
3. **Exact Mutual-Exclusion Obstruction:** For EVERY `v > 1`, NO single `au : R` can satisfy
   BOTH `cd = q3² * au²` (Branch 0) AND `ad² = q3² * au²` (Branch 1) simultaneously! -/
theorem f9_final_binary_bit_duality_and_mutual_exclusion {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (v vi au0 cu0 ad cd au1 cu1 : R) (hv : v * vi = 1) (hv1 : 1 < v)
    (hau0 : (v ^ 2 + vi ^ 2) * (v ^ 4 + 1 + vi ^ 4) * au0 = v ^ 2 - vi ^ 2)
    (hcu0 : 2 * cu0 = au0)
    (had : (v ^ 2 + vi ^ 2) * ad = v * (v ^ 2 - vi ^ 2))
    (hcd : (v ^ 2 + vi ^ 2) ^ 2 * cd = (v ^ 2 - vi ^ 2) ^ 2)
    (hau1 : au1 = v * au0) (hcu1 : cu1 = v * cu0) :
    let h := v ^ 2 - vi ^ 2
    let q2 := v ^ 2 + vi ^ 2
    let q3 := v ^ 4 + 1 + vi ^ 4
    -- 1. Branch 0 invariants
    (q2 ^ 2 * (cd - q3 ^ 2 * au0 ^ 2) = 0 ∧
     4 * q2 ^ 2 * q3 ^ 2 * (au0 ^ 2 + cu0 ^ 2) = 5 * h ^ 2) ∧
    -- 2. Branch 1 invariants and strict positive defects vs Branch 0
    (q2 ^ 2 * (ad ^ 2 - q3 ^ 2 * au1 ^ 2) = 0 ∧
     q2 ^ 2 * (ad ^ 2 - 4 * q3 ^ 2 * cu1 ^ 2) = 0 ∧
     q2 ^ 2 * (q3 ^ 2 * au1 ^ 2 - cd) = (v ^ 2 - 1) * h ^ 2 ∧
     0 < q2 ^ 2 * (q3 ^ 2 * au1 ^ 2 - cd) ∧
     4 * q2 ^ 2 * q3 ^ 2 * ((au1 ^ 2 + cu1 ^ 2) - (vi ^ 2 * au0 ^ 2 + vi ^ 2 * cu0 ^ 2)) = 5 * h ^ 3 ∧
     0 < 4 * q2 ^ 2 * q3 ^ 2 * ((au1 ^ 2 + cu1 ^ 2) - (vi ^ 2 * au0 ^ 2 + vi ^ 2 * cu0 ^ 2))) ∧
    -- 3. Exact mutual-exclusion obstruction: no single au satisfies both locks for any v > 1
    (∀ au : R, ¬ (cd = q3 ^ 2 * au ^ 2 ∧ ad ^ 2 = q3 ^ 2 * au ^ 2)) := by
  intro h q2 q3
  have hvpos : 0 < v := lt_trans zero_lt_one hv1
  have hvipos : 0 < vi := inv_pos_of_gt_one hv hv1
  have hvilt1 : vi < 1 := inv_lt_one_of_gt_one hv hv1
  have hhpos : 0 < h := by
    dsimp only [h]
    have : v ^ 2 - vi ^ 2 = (v - vi) * (v + vi) := by ring
    rw [this]; exact mul_pos (by linarith) (by linarith)
  have hh2pos : 0 < h ^ 2 := pow_pos_of_pos hhpos 2
  have hh3pos : 0 < h ^ 3 := pow_pos_of_pos hhpos 3
  have hv2gt1 : 1 < v ^ 2 := by
    have : v ^ 2 - 1 = (v - 1) * (v + 1) := by ring
    have hpos : 0 < v ^ 2 - 1 := by rw [this]; exact mul_pos (by linarith) (by linarith)
    linarith
  -- Branch 0 checks
  have hb0_cd : q2 ^ 2 * (cd - q3 ^ 2 * au0 ^ 2) = 0 := by
    calc q2 ^ 2 * (cd - q3 ^ 2 * au0 ^ 2) = q2 ^ 2 * cd - (q2 * q3 * au0) ^ 2 := by ring
      _ = h ^ 2 - h ^ 2 := by rw [hcd, hau0]
      _ = 0 := by ring
  have hb0_Du : 4 * q2 ^ 2 * q3 ^ 2 * (au0 ^ 2 + cu0 ^ 2) = 5 * h ^ 2 := by
    calc 4 * q2 ^ 2 * q3 ^ 2 * (au0 ^ 2 + cu0 ^ 2)
        = 4 * (q2 * q3 * au0) ^ 2 + (q2 * q3 * (2 * cu0)) ^ 2 := by ring
      _ = 4 * (q2 * q3 * au0) ^ 2 + (q2 * q3 * au0) ^ 2 := by rw [hcu0]
      _ = 4 * h ^ 2 + h ^ 2 := by rw [hau0]
      _ = 5 * h ^ 2 := by ring
  -- Branch 1 checks
  have hb1_ad : q2 ^ 2 * (ad ^ 2 - q3 ^ 2 * au1 ^ 2) = 0 := by
    rw [hau1]
    calc q2 ^ 2 * (ad ^ 2 - q3 ^ 2 * (v * au0) ^ 2)
        = (q2 * ad) ^ 2 - v ^ 2 * (q2 * q3 * au0) ^ 2 := by ring
      _ = (v * h) ^ 2 - v ^ 2 * h ^ 2 := by rw [had, hau0]
      _ = 0 := by ring
  have hb1_cu : q2 ^ 2 * (ad ^ 2 - 4 * q3 ^ 2 * cu1 ^ 2) = 0 := by
    rw [hcu1]
    calc q2 ^ 2 * (ad ^ 2 - 4 * q3 ^ 2 * (v * cu0) ^ 2)
        = (q2 * ad) ^ 2 - v ^ 2 * (q2 * q3 * (2 * cu0)) ^ 2 := by ring
      _ = (v * h) ^ 2 - v ^ 2 * (q2 * q3 * au0) ^ 2 := by rw [had, hcu0]
      _ = (v * h) ^ 2 - v ^ 2 * h ^ 2 := by rw [hau0]
      _ = 0 := by ring
  have hb1_def : q2 ^ 2 * (q3 ^ 2 * au1 ^ 2 - cd) = (v ^ 2 - 1) * h ^ 2 := by
    rw [hau1]
    calc q2 ^ 2 * (q3 ^ 2 * (v * au0) ^ 2 - cd)
        = v ^ 2 * (q2 * q3 * au0) ^ 2 - q2 ^ 2 * cd := by ring
      _ = v ^ 2 * h ^ 2 - h ^ 2 := by rw [hau0, hcd]
      _ = (v ^ 2 - 1) * h ^ 2 := by ring
  have hb1_def_pos : 0 < q2 ^ 2 * (q3 ^ 2 * au1 ^ 2 - cd) := by
    rw [hb1_def]; exact mul_pos (by linarith) hh2pos
  have hb1_n32 : 4 * q2 ^ 2 * q3 ^ 2 * ((au1 ^ 2 + cu1 ^ 2) - (vi ^ 2 * au0 ^ 2 + vi ^ 2 * cu0 ^ 2)) =
      5 * h ^ 3 := by
    rw [hau1, hcu1]
    calc 4 * q2 ^ 2 * q3 ^ 2 * ((v * au0) ^ 2 + (v * cu0) ^ 2 - (vi ^ 2 * au0 ^ 2 + vi ^ 2 * cu0 ^ 2))
        = (v ^ 2 - vi ^ 2) * (4 * q2 ^ 2 * q3 ^ 2 * (au0 ^ 2 + cu0 ^ 2)) := by ring
      _ = h * (5 * h ^ 2) := by rw [hb0_Du]
      _ = 5 * h ^ 3 := by ring
  have hb1_n32_pos : 0 < 4 * q2 ^ 2 * q3 ^ 2 * ((au1 ^ 2 + cu1 ^ 2) - (vi ^ 2 * au0 ^ 2 + vi ^ 2 * cu0 ^ 2)) := by
    rw [hb1_n32]; linarith
  -- Mutual-exclusion obstruction
  have hmutex : ∀ au : R, ¬ (cd = q3 ^ 2 * au ^ 2 ∧ ad ^ 2 = q3 ^ 2 * au ^ 2) := by
    intro au ⟨h1, h2⟩
    have heq : ad ^ 2 = cd := by rw [h2, ← h1]
    have hzero : q2 ^ 2 * (ad ^ 2 - cd) = 0 := by rw [heq]; ring
    have hval : q2 ^ 2 * (ad ^ 2 - cd) = (v ^ 2 - 1) * h ^ 2 := by
      calc q2 ^ 2 * (ad ^ 2 - cd) = (q2 * ad) ^ 2 - q2 ^ 2 * cd := by ring
        _ = (v * h) ^ 2 - h ^ 2 := by rw [had, hcd]
        _ = (v ^ 2 - 1) * h ^ 2 := by ring
    have hpos : 0 < (v ^ 2 - 1) * h ^ 2 := mul_pos (by linarith) hh2pos
    linarith
  exact ⟨⟨hb0_cd, hb0_Du⟩, ⟨hb1_ad, hb1_cu, hb1_def, hb1_def_pos, hb1_n32, hb1_n32_pos⟩, hmutex⟩

/-- **Theorem 2 (`F9` Strict Leading-Jarlskog Separation & Two-Sided `v`-Sandwich Between Branch 1 and Branch 0):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `v * vi = 1`, `1 < v`,
Branch 0 `(au0, cu0, ad, cd)` and Branch 1 `(v * au0, v * cu0, ad, cd)`:
1. Exact cleared difference:
   `q2⁶ q3³ (J_lead1 - J_lead0) = 2 h⁴ (2 h + q2 v) (v - 1) (2 h q3² v + q2 (v² + v + 1))`.
2. Strict two-sided `v`-sandwich for EVERY `v > 1`:
   `0 < J_lead0 < v * J_lead0 < J_lead1 < v³ * J_lead0`! -/
theorem f9_branch1_vs_branch0_jarlskog_strict_sandwich {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (v vi au0 cu0 ad cd : R) (hv : v * vi = 1) (hv1 : 1 < v)
    (hau0 : (v ^ 2 + vi ^ 2) * (v ^ 4 + 1 + vi ^ 4) * au0 = v ^ 2 - vi ^ 2)
    (hcu0 : 2 * cu0 = au0)
    (had : (v ^ 2 + vi ^ 2) * ad = v * (v ^ 2 - vi ^ 2))
    (hcd : (v ^ 2 + vi ^ 2) ^ 2 * cd = (v ^ 2 - vi ^ 2) ^ 2) :
    let h := v ^ 2 - vi ^ 2
    let q2 := v ^ 2 + vi ^ 2
    let q3 := v ^ 4 + 1 + vi ^ 4
    let J0 := 8 * (ad * cd + au0 * cu0) * (au0 * cd + ad * cu0)
    let J1 := 8 * (ad * cd + (v * au0) * (v * cu0)) * ((v * au0) * cd + ad * (v * cu0))
    (q2 ^ 6 * q3 ^ 3 * (J1 - J0) =
      2 * h ^ 4 * (2 * h + q2 * v) * (v - 1) * (2 * h * q3 ^ 2 * v + q2 * (v ^ 2 + v + 1))) ∧
    (0 < J0 ∧ v * J0 < J1 ∧ J1 < v ^ 3 * J0) := by
  intro h q2 q3 J0 J1
  have hvpos : 0 < v := lt_trans zero_lt_one hv1
  have hvipos : 0 < vi := inv_pos_of_gt_one hv hv1
  have hvilt1 : vi < 1 := inv_lt_one_of_gt_one hv hv1
  have hv2pos : 0 < v ^ 2 := pow_pos_of_pos hvpos 2
  have hvi2pos : 0 < vi ^ 2 := pow_pos_of_pos hvipos 2
  have hq2pos : 0 < q2 := by dsimp only [q2]; linarith
  have hq3pos : 0 < q3 := by
    dsimp only [q3]
    have h4a : 0 < v ^ 4 := pow_pos_of_pos hvpos 4
    have h4b : 0 < vi ^ 4 := pow_pos_of_pos hvipos 4
    linarith
  have hhpos : 0 < h := by
    dsimp only [h]
    have : v ^ 2 - vi ^ 2 = (v - vi) * (v + vi) := by ring
    rw [this]; exact mul_pos (by linarith) (by linarith)
  have hh4pos : 0 < h ^ 4 := pow_pos_of_pos hhpos 4
  have hq3sq : 0 < q3 ^ 2 := pow_pos_of_pos hq3pos 2
  have hden_pos : 0 < q2 ^ 6 * q3 ^ 3 :=
    mul_pos (pow_pos_of_pos hq2pos 6) (pow_pos_of_pos hq3pos 3)
  -- Cleared factor identities
  have hf1_0 : 2 * q2 ^ 3 * q3 ^ 2 * (ad * cd + au0 * cu0) = h ^ 2 * (2 * v * q3 ^ 2 * h + q2) := by
    calc 2 * q2 ^ 3 * q3 ^ 2 * (ad * cd + au0 * cu0)
        = 2 * q3 ^ 2 * (q2 * ad) * (q2 ^ 2 * cd) + q2 * (q2 * q3 * au0) * (q2 * q3 * (2 * cu0)) := by ring
      _ = 2 * q3 ^ 2 * (v * h) * h ^ 2 + q2 * h * h := by rw [hcu0, had, hcd, hau0]
      _ = h ^ 2 * (2 * v * q3 ^ 2 * h + q2) := by ring
  have hf1_1 : 2 * q2 ^ 3 * q3 ^ 2 * (ad * cd + (v * au0) * (v * cu0)) =
      h ^ 2 * (2 * v * q3 ^ 2 * h + v ^ 2 * q2) := by
    calc 2 * q2 ^ 3 * q3 ^ 2 * (ad * cd + (v * au0) * (v * cu0))
        = 2 * q3 ^ 2 * (q2 * ad) * (q2 ^ 2 * cd) +
          v ^ 2 * q2 * (q2 * q3 * au0) * (q2 * q3 * (2 * cu0)) := by ring
      _ = 2 * q3 ^ 2 * (v * h) * h ^ 2 + v ^ 2 * q2 * h * h := by rw [hcu0, had, hcd, hau0]
      _ = h ^ 2 * (2 * v * q3 ^ 2 * h + v ^ 2 * q2) := by ring
  have hf2_0 : 2 * q2 ^ 3 * q3 * (au0 * cd + ad * cu0) = h ^ 2 * (2 * h + q2 * v) := by
    calc 2 * q2 ^ 3 * q3 * (au0 * cd + ad * cu0)
        = 2 * (q2 * q3 * au0) * (q2 ^ 2 * cd) + q2 * (q2 * ad) * (q2 * q3 * (2 * cu0)) := by ring
      _ = 2 * h * h ^ 2 + q2 * (v * h) * h := by rw [hcu0, hau0, hcd, had]
      _ = h ^ 2 * (2 * h + q2 * v) := by ring
  have hJ0_clr : q2 ^ 6 * q3 ^ 3 * J0 = 2 * h ^ 4 * (2 * v * q3 ^ 2 * h + q2) * (2 * h + q2 * v) := by
    dsimp only [J0]
    calc q2 ^ 6 * q3 ^ 3 * (8 * (ad * cd + au0 * cu0) * (au0 * cd + ad * cu0))
        = 2 * (2 * q2 ^ 3 * q3 ^ 2 * (ad * cd + au0 * cu0)) *
          (2 * q2 ^ 3 * q3 * (au0 * cd + ad * cu0)) := by ring
      _ = 2 * (h ^ 2 * (2 * v * q3 ^ 2 * h + q2)) * (h ^ 2 * (2 * h + q2 * v)) := by rw [hf1_0, hf2_0]
      _ = 2 * h ^ 4 * (2 * v * q3 ^ 2 * h + q2) * (2 * h + q2 * v) := by ring
  have hJ1_clr : q2 ^ 6 * q3 ^ 3 * J1 =
      2 * v * h ^ 4 * (2 * v * q3 ^ 2 * h + v ^ 2 * q2) * (2 * h + q2 * v) := by
    dsimp only [J1]
    calc q2 ^ 6 * q3 ^ 3 * (8 * (ad * cd + (v * au0) * (v * cu0)) * ((v * au0) * cd + ad * (v * cu0)))
        = 2 * v * (2 * q2 ^ 3 * q3 ^ 2 * (ad * cd + (v * au0) * (v * cu0))) *
          (2 * q2 ^ 3 * q3 * (au0 * cd + ad * cu0)) := by ring
      _ = 2 * v * (h ^ 2 * (2 * v * q3 ^ 2 * h + v ^ 2 * q2)) * (h ^ 2 * (2 * h + q2 * v)) := by
          rw [hf1_1, hf2_0]
      _ = 2 * v * h ^ 4 * (2 * v * q3 ^ 2 * h + v ^ 2 * q2) * (2 * h + q2 * v) := by ring
  have hdiff : q2 ^ 6 * q3 ^ 3 * (J1 - J0) =
      2 * h ^ 4 * (2 * h + q2 * v) * (v - 1) * (2 * h * q3 ^ 2 * v + q2 * (v ^ 2 + v + 1)) := by
    calc q2 ^ 6 * q3 ^ 3 * (J1 - J0) = q2 ^ 6 * q3 ^ 3 * J1 - q2 ^ 6 * q3 ^ 3 * J0 := by ring
      _ = 2 * v * h ^ 4 * (2 * v * q3 ^ 2 * h + v ^ 2 * q2) * (2 * h + q2 * v) -
          2 * h ^ 4 * (2 * v * q3 ^ 2 * h + q2) * (2 * h + q2 * v) := by rw [hJ1_clr, hJ0_clr]
      _ = 2 * h ^ 4 * (2 * h + q2 * v) * (v - 1) * (2 * h * q3 ^ 2 * v + q2 * (v ^ 2 + v + 1)) := by ring
  have hfac_pos : 0 < 2 * h + q2 * v := by
    have : 0 < q2 * v := mul_pos hq2pos hvpos
    linarith
  have hJ0_pos : 0 < J0 := by
    apply pos_of_mul_pos_left hden_pos
    rw [hJ0_clr]
    have ht : 0 < 2 * v * q3 ^ 2 * h := mul_pos (mul_pos (by linarith) hq3sq) hhpos
    exact mul_pos (mul_pos (by linarith) (by linarith)) hfac_pos
  have hv2_sub1 : 0 < v ^ 2 - 1 := by
    have : v ^ 2 - 1 = (v - 1) * (v + 1) := by ring
    rw [this]; exact mul_pos (by linarith) (by linarith)
  have hlb : v * J0 < J1 := by
    have hmul : q2 ^ 6 * q3 ^ 3 * (J1 - v * J0) =
        2 * v * h ^ 4 * (2 * h + q2 * v) * q2 * (v ^ 2 - 1) := by
      calc q2 ^ 6 * q3 ^ 3 * (J1 - v * J0)
          = q2 ^ 6 * q3 ^ 3 * J1 - v * (q2 ^ 6 * q3 ^ 3 * J0) := by ring
        _ = 2 * v * h ^ 4 * (2 * v * q3 ^ 2 * h + v ^ 2 * q2) * (2 * h + q2 * v) -
            v * (2 * h ^ 4 * (2 * v * q3 ^ 2 * h + q2) * (2 * h + q2 * v)) := by rw [hJ1_clr, hJ0_clr]
        _ = 2 * v * h ^ 4 * (2 * h + q2 * v) * q2 * (v ^ 2 - 1) := by ring
    have hpos : 0 < q2 ^ 6 * q3 ^ 3 * (J1 - v * J0) := by
      rw [hmul]
      exact mul_pos (mul_pos (mul_pos (mul_pos (by linarith) hh4pos) hfac_pos) hq2pos) hv2_sub1
    exact sub_pos.mp (pos_of_mul_pos_left hden_pos hpos)
  have hub : J1 < v ^ 3 * J0 := by
    have hmul : q2 ^ 6 * q3 ^ 3 * (v ^ 3 * J0 - J1) =
        4 * v ^ 2 * h ^ 5 * q3 ^ 2 * (2 * h + q2 * v) * (v ^ 2 - 1) := by
      calc q2 ^ 6 * q3 ^ 3 * (v ^ 3 * J0 - J1)
          = v ^ 3 * (q2 ^ 6 * q3 ^ 3 * J0) - q2 ^ 6 * q3 ^ 3 * J1 := by ring
        _ = v ^ 3 * (2 * h ^ 4 * (2 * v * q3 ^ 2 * h + q2) * (2 * h + q2 * v)) -
            2 * v * h ^ 4 * (2 * v * q3 ^ 2 * h + v ^ 2 * q2) * (2 * h + q2 * v) := by rw [hJ0_clr, hJ1_clr]
        _ = 4 * v ^ 2 * h ^ 5 * q3 ^ 2 * (2 * h + q2 * v) * (v ^ 2 - 1) := by ring
    have hh5pos : 0 < h ^ 5 := pow_pos_of_pos hhpos 5
    have hpos : 0 < q2 ^ 6 * q3 ^ 3 * (v ^ 3 * J0 - J1) := by
      rw [hmul]
      exact mul_pos (mul_pos (mul_pos (mul_pos (show 0 < 4 * v ^ 2 by linarith) hh5pos) hq3sq) hfac_pos)
        hv2_sub1
    exact sub_pos.mp (pos_of_mul_pos_left hden_pos hpos)
  exact ⟨hdiff, hJ0_pos, hlb, hub⟩

end Pillar1F9FinalBinaryBit

/-! ## §2. Pillar 2 — Strong-CP `θ̄_QCD = 0` Skew-Cayley Determinant Protection & NNN Obstruction -/

section Pillar2StrongCPProtection

/-- **Theorem 3 (General `3 × 3` Skew-Hermitian Cayley Determinant & Next-Nearest-Neighbor CP-Leakage Law):**
Over ANY `[CommRing R]`, for arbitrary complex skew-Hermitian `K(z_12, z_23, z_13)`:
1. `det(I_3 - K) = (D_full, +2 * P_nnn)` and `det(I_3 + K) = (D_full, -2 * P_nnn)`, where
   `D_full = 1 + a1² + a2² + c1² + c2² + b1² + b2²` and `P_nnn = Im(z_12 z_23 z_13*)`.
2. The cleared Cayley determinant phase product equals
   `gmul (det(I - K)) (gconj (det(I + K))) = (D_full² - 4 * P_nnn², 4 * D_full * P_nnn)`.
3. Under Bring's nearest-neighbor tridiagonal condition (`z_13 = (0, 0)`), `P_nnn = 0`, so
   `det(I - K) = det(I + K) = (D_nn, 0)` (zero imaginary part!) and
   `gmul (det(I - K)) (gconj (det(I + K))) = (D_nn², 0)`, certifying exact `det U = +1`! -/
theorem strong_cp_cayley_det_general_and_nnn_obstruction {R : Type*} [CommRing R]
    (a1 a2 c1 c2 b1 b2 : R) :
    let D_full := 1 + a1 ^ 2 + a2 ^ 2 + c1 ^ 2 + c2 ^ 2 + b1 ^ 2 + b2 ^ 2
    let D_nn := 1 + a1 ^ 2 + a2 ^ 2 + c1 ^ 2 + c2 ^ 2
    let P_nnn := nnnPlaquette a1 a2 c1 c2 b1 b2
    (det3ImK a1 a2 c1 c2 b1 b2 = (D_full, 2 * P_nnn)) ∧
    (det3IpK a1 a2 c1 c2 b1 b2 = (D_full, -(2 * P_nnn))) ∧
    (gmul (det3ImK a1 a2 c1 c2 b1 b2) (gconj (det3IpK a1 a2 c1 c2 b1 b2)) =
      (D_full ^ 2 - 4 * P_nnn ^ 2, 4 * D_full * P_nnn)) ∧
    (det3ImK a1 a2 c1 c2 0 0 = (D_nn, 0) ∧
     det3IpK a1 a2 c1 c2 0 0 = (D_nn, 0) ∧
     gmul (det3ImK a1 a2 c1 c2 0 0) (gconj (det3IpK a1 a2 c1 c2 0 0)) = (D_nn ^ 2, 0)) := by
  intro D_full D_nn P_nnn
  have him : det3ImK a1 a2 c1 c2 b1 b2 = (D_full, 2 * P_nnn) := by
    unfold det3ImK gmul; dsimp only [D_full, P_nnn, nnnPlaquette]
    ext <;> ring
  have hip : det3IpK a1 a2 c1 c2 b1 b2 = (D_full, -(2 * P_nnn)) := by
    unfold det3IpK det3ImK gmul; dsimp only [D_full, P_nnn, nnnPlaquette]
    ext <;> ring
  have hprod : gmul (det3ImK a1 a2 c1 c2 b1 b2) (gconj (det3IpK a1 a2 c1 c2 b1 b2)) =
      (D_full ^ 2 - 4 * P_nnn ^ 2, 4 * D_full * P_nnn) := by
    rw [him, hip]; unfold gmul gconj; ext <;> ring
  have hnn_im : det3ImK a1 a2 c1 c2 0 0 = (D_nn, 0) := by
    unfold det3ImK gmul; dsimp only [D_nn]; ext <;> ring
  have hnn_ip : det3IpK a1 a2 c1 c2 0 0 = (D_nn, 0) := by
    unfold det3IpK det3ImK gmul; dsimp only [D_nn]; ext <;> ring
  have hnn_prod : gmul (det3ImK a1 a2 c1 c2 0 0) (gconj (det3IpK a1 a2 c1 c2 0 0)) = (D_nn ^ 2, 0) := by
    rw [hnn_im, hnn_ip]; unfold gmul gconj; ext <;> ring
  exact ⟨him, hip, hprod, hnn_im, hnn_ip, hnn_prod⟩

/-- **Theorem 4 (Exact Tree-Level Strong-CP `θ̄_QCD = 0` Without an Axion + Converse NNN Sensitivity):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. **`N32`-Odd Bare Vacuum Protection:** Any `N32`-odd vacuum angle (`θ_QCD = -θ_QCD`) vanishes
   identically: `θ_QCD = 0`.
2. **Exact Yukawa Phase Vanishing (`arg det(M_u M_d) = 0`):** For ANY four nearest-neighbor
   skew-Cayley quark chiral rotations (`U_{uL}, U_{uR}, U_{dL}, U_{dR}` with `z_13 = 0`) and ANY
   six strictly positive `F11` Premise B quark masses `0 < m_u, m_c, m_t, m_d, m_s, m_b`, the
   cleared product determinant
   `det_cl(M_u M_d) = det(N_{uL}) · (m_u m_c m_t) · det(N_{uR}†) · det(N_{dL}) · (m_d m_s m_b) · det(N_{dR}†)`
   has **strictly positive real part** and **identically zero imaginary part** (`arg det(M_u M_d) = 0`),
   forcing `θ̄_tree = θ_QCD + arg det(M_u M_d) = 0` on BOTH `(0,0,1,0)` and `(1,1,1,0)`!
3. **Strict Converse (NNN CP-Leakage):** Whenever `P_nnn = Im(z_12 z_23 z_13*) ≠ 0`,
   `Im(det(I - K) · conj(det(I + K))) = 4 * D_full * P_nnn ≠ 0` (since `1 ≤ D_full`). -/
theorem strong_cp_tree_vanishing_n32_and_skew_cayley_quark_mass {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (theta_qcd mu mc mt md ms mb
      auL1 auL2 cuL1 cuL2 auR1 auR2 cuR1 cuR2
      adL1 adL2 cdL1 cdL2 adR1 adR2 cdR1 cdR2
      a1 a2 c1 c2 b1 b2 : R)
    (hodd : theta_qcd = -theta_qcd)
    (hmu : 0 < mu) (hmc : 0 < mc) (hmt : 0 < mt)
    (hmd : 0 < md) (hms : 0 < ms) (hmb : 0 < mb) :
    let dUL := gmul (det3ImK auL1 auL2 cuL1 cuL2 0 0) (gconj (det3IpK auL1 auL2 cuL1 cuL2 0 0))
    let dUR := gconj (gmul (det3ImK auR1 auR2 cuR1 cuR2 0 0) (gconj (det3IpK auR1 auR2 cuR1 cuR2 0 0)))
    let dDL := gmul (det3ImK adL1 adL2 cdL1 cdL2 0 0) (gconj (det3IpK adL1 adL2 cdL1 cdL2 0 0))
    let dDR := gconj (gmul (det3ImK adR1 adR2 cdR1 cdR2 0 0) (gconj (det3IpK adR1 adR2 cdR1 cdR2 0 0)))
    let det_Mu := gmul (gmul dUL (mu * mc * mt, 0)) dUR
    let det_Md := gmul (gmul dDL (md * ms * mb, 0)) dDR
    let det_MuMd := gmul det_Mu det_Md
    (theta_qcd = 0) ∧
    (0 < det_MuMd.1 ∧ det_MuMd.2 = 0) ∧
    (nnnPlaquette a1 a2 c1 c2 b1 b2 ≠ 0 →
      (gmul (det3ImK a1 a2 c1 c2 b1 b2) (gconj (det3IpK a1 a2 c1 c2 b1 b2))).2 ≠ 0) := by
  intro dUL dUR dDL dDR det_Mu det_Md det_MuMd
  have htheta : theta_qcd = 0 := by linarith
  have hUL := (strong_cp_cayley_det_general_and_nnn_obstruction auL1 auL2 cuL1 cuL2 0 0).2.2.2.2.2
  have hUR := (strong_cp_cayley_det_general_and_nnn_obstruction auR1 auR2 cuR1 cuR2 0 0).2.2.2.2.2
  have hDL := (strong_cp_cayley_det_general_and_nnn_obstruction adL1 adL2 cdL1 cdL2 0 0).2.2.2.2.2
  have hDR := (strong_cp_cayley_det_general_and_nnn_obstruction adR1 adR2 cdR1 cdR2 0 0).2.2.2.2.2
  set DuL := 1 + auL1 ^ 2 + auL2 ^ 2 + cuL1 ^ 2 + cuL2 ^ 2
  set DuR := 1 + auR1 ^ 2 + auR2 ^ 2 + cuR1 ^ 2 + cuR2 ^ 2
  set DdL := 1 + adL1 ^ 2 + adL2 ^ 2 + cdL1 ^ 2 + cdL2 ^ 2
  set DdR := 1 + adR1 ^ 2 + adR2 ^ 2 + cdR1 ^ 2 + cdR2 ^ 2
  have hDuL : 0 < DuL ^ 2 := pow_pos_of_pos (by
    dsimp only [DuL]; nlinarith [sq_nonneg auL1, sq_nonneg auL2, sq_nonneg cuL1, sq_nonneg cuL2]) 2
  have hDuR : 0 < DuR ^ 2 := pow_pos_of_pos (by
    dsimp only [DuR]; nlinarith [sq_nonneg auR1, sq_nonneg auR2, sq_nonneg cuR1, sq_nonneg cuR2]) 2
  have hDdL : 0 < DdL ^ 2 := pow_pos_of_pos (by
    dsimp only [DdL]; nlinarith [sq_nonneg adL1, sq_nonneg adL2, sq_nonneg cdL1, sq_nonneg cdL2]) 2
  have hDdR : 0 < DdR ^ 2 := pow_pos_of_pos (by
    dsimp only [DdR]; nlinarith [sq_nonneg adR1, sq_nonneg adR2, sq_nonneg cdR1, sq_nonneg cdR2]) 2
  have hgconj0 : ∀ x : R, gconj (x, 0) = (x, 0) := fun x => by unfold gconj; ext <;> ring
  have hgmul0 : ∀ x y : R, gmul (x, 0) (y, 0) = (x * y, 0) := fun x y => by unfold gmul; ext <;> ring
  have hdet_eq : det_MuMd =
      (DuL ^ 2 * (mu * mc * mt) * DuR ^ 2 * (DdL ^ 2 * (md * ms * mb) * DdR ^ 2), 0) := by
    dsimp only [det_MuMd, det_Mu, det_Md, dUL, dUR, dDL, dDR]
    rw [hUL, hUR, hDL, hDR]
    simp only [hgconj0, hgmul0]
  have hre_pos : 0 < det_MuMd.1 := by
    rw [hdet_eq]
    have hmu3 : 0 < mu * mc * mt := mul_pos (mul_pos hmu hmc) hmt
    have hmd3 : 0 < md * ms * mb := mul_pos (mul_pos hmd hms) hmb
    exact mul_pos (mul_pos (mul_pos hDuL hmu3) hDuR) (mul_pos (mul_pos hDdL hmd3) hDdR)
  have him_zero : det_MuMd.2 = 0 := by rw [hdet_eq]
  refine ⟨htheta, ⟨hre_pos, him_zero⟩, ?_⟩
  intro hp_ne
  have hgen := (strong_cp_cayley_det_general_and_nnn_obstruction a1 a2 c1 c2 b1 b2).2.2.1
  rw [hgen]
  dsimp only
  have hDfull : 0 < 1 + a1 ^ 2 + a2 ^ 2 + c1 ^ 2 + c2 ^ 2 + b1 ^ 2 + b2 ^ 2 := by
    nlinarith [sq_nonneg a1, sq_nonneg a2, sq_nonneg c1, sq_nonneg c2, sq_nonneg b1, sq_nonneg b2]
  have h4D : 0 < 4 * (1 + a1 ^ 2 + a2 ^ 2 + c1 ^ 2 + c2 ^ 2 + b1 ^ 2 + b2 ^ 2) := by linarith
  intro hzero
  rcases lt_trichotomy (nnnPlaquette a1 a2 c1 c2 b1 b2) 0 with hlt | heq | hgt
  · have := mul_neg_of_pos_of_neg h4D hlt; linarith
  · exact hp_ne heq
  · have := mul_pos h4D hgt; linarith

end Pillar2StrongCPProtection

/-! ## §3. Pillar 3 — Strong-CP Radiative Stability: CDVW Reduced Mass & Ellis–Gaillard–Khriplovich Envelope -/

section Pillar3StrongCPRadiativeEnvelope

/-- **Theorem 5 (CDVW Reduced Quark Mass Strict AM–HM Bound & Ellis–Gaillard–Khriplovich Suppression Ordering):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. For any `0 < m_u < m_d` and cleared CDVW reduced mass `(m_u + m_d) * m_star = m_u * m_d`:
   - `0 < m_star < m_u < m_d`,
   - Exact strict AM–HM defect `(m_u + m_d) * (m_u + m_d - 4 * m_star) = (m_d - m_u)² > 0`,
     hence `4 * m_star < m_u + m_d` strictly!
2. For any `0 < m_s < m_c < m_b < M_W < m_t` with `m_s * m_t < M_W²` (holds at `q_0` by `> 400×`):
   - Exact cleared suppression hierarchy of the three Strong-CP radiative scales
     `(m_c² m_s² m_b² / M_W⁶) < (m_c² m_s² / M_W⁴) < (m_c² / m_t²)`:
     `m_c² * m_s² * m_b² < m_c² * m_s² * M_W²` AND `m_c² * m_s² * m_t² < m_c² * M_W⁴`! -/
theorem strong_cp_cdvw_reduced_mass_and_radiative_hierarchy {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (mu md ms mc mb MW mt m_star : R)
    (hmu : 0 < mu) (hmud : mu < md)
    (hmstar : (mu + md) * m_star = mu * md)
    (hms : 0 < ms) (hmsc : ms < mc) (hmcb : mc < mb) (hmbW : mb < MW) (hMWt : MW < mt)
    (hprod : ms * mt < MW ^ 2) :
    (0 < m_star ∧ m_star < mu ∧ 4 * m_star < mu + md) ∧
    ((mu + md) * (mu + md - 4 * m_star) = (md - mu) ^ 2) ∧
    (mc ^ 2 * ms ^ 2 * mb ^ 2 < mc ^ 2 * ms ^ 2 * MW ^ 2 ∧
     mc ^ 2 * ms ^ 2 * mt ^ 2 < mc ^ 2 * MW ^ 4) := by
  have hsum_pos : 0 < mu + md := by linarith
  have hmd_pos : 0 < md := lt_trans hmu hmud
  have hmstar_pos : 0 < m_star := pos_of_mul_pos_left hsum_pos (by rw [hmstar]; exact mul_pos hmu hmd_pos)
  have hmstar_lt_mu : m_star < mu := by
    have hmul : (mu + md) * (mu - m_star) = mu ^ 2 := by
      calc (mu + md) * (mu - m_star) = mu ^ 2 + mu * md - (mu + md) * m_star := by ring
        _ = mu ^ 2 + mu * md - mu * md := by rw [hmstar]
        _ = mu ^ 2 := by ring
    exact sub_pos.mp (pos_of_mul_pos_left hsum_pos (by rw [hmul]; exact pow_pos_of_pos hmu 2))
  have hamhm_id : (mu + md) * (mu + md - 4 * m_star) = (md - mu) ^ 2 := by
    calc (mu + md) * (mu + md - 4 * m_star)
        = (mu + md) ^ 2 - 4 * ((mu + md) * m_star) := by ring
      _ = (mu + md) ^ 2 - 4 * (mu * md) := by rw [hmstar]
      _ = (md - mu) ^ 2 := by ring
  have hamhm_lt : 4 * m_star < mu + md := by
    have hdiff_pos : 0 < (md - mu) ^ 2 := pow_pos_of_pos (by linarith) 2
    exact sub_pos.mp (pos_of_mul_pos_left hsum_pos (by rw [hamhm_id]; exact hdiff_pos))
  have hmc_pos : 0 < mc := lt_trans hms hmsc
  have hmb_pos : 0 < mb := lt_trans hmc_pos hmcb
  have hMW_pos : 0 < MW := lt_trans hmb_pos hmbW
  have hmt_pos : 0 < mt := lt_trans hMW_pos hMWt
  have hmc2 : 0 < mc ^ 2 := pow_pos_of_pos hmc_pos 2
  have hms2 : 0 < ms ^ 2 := pow_pos_of_pos hms 2
  have hmb2_lt : mb ^ 2 < MW ^ 2 := by
    have : MW ^ 2 - mb ^ 2 = (MW - mb) * (MW + mb) := by ring
    have hpos : 0 < MW ^ 2 - mb ^ 2 := by rw [this]; exact mul_pos (by linarith) (by linarith)
    linarith
  have h1 : mc ^ 2 * ms ^ 2 * mb ^ 2 < mc ^ 2 * ms ^ 2 * MW ^ 2 :=
    mul_lt_mul_of_pos_left hmb2_lt (mul_pos hmc2 hms2)
  have h2_inner : ms ^ 2 * mt ^ 2 < MW ^ 4 := by
    have hp_pos : 0 < ms * mt := mul_pos hms hmt_pos
    have hMW2_pos : 0 < MW ^ 2 := pow_pos_of_pos hMW_pos 2
    have hdiff : MW ^ 4 - ms ^ 2 * mt ^ 2 = (MW ^ 2 - ms * mt) * (MW ^ 2 + ms * mt) := by ring
    have hpos : 0 < MW ^ 4 - ms ^ 2 * mt ^ 2 := by rw [hdiff]; exact mul_pos (by linarith) (by linarith)
    linarith
  have h2 : mc ^ 2 * ms ^ 2 * mt ^ 2 < mc ^ 2 * MW ^ 4 := by
    have := mul_lt_mul_of_pos_left h2_inner hmc2
    have e1 : mc ^ 2 * (ms ^ 2 * mt ^ 2) = mc ^ 2 * ms ^ 2 * mt ^ 2 := by ring
    linarith
  exact ⟨⟨hmstar_pos, hmstar_lt_mu, hamhm_lt⟩, hamhm_id, h1, h2⟩

end Pillar3StrongCPRadiativeEnvelope

/-! ## §4. Capstone Master Certificate & Concrete `ℤ` Non-Vacuity Witness -/

/-- **Theorem 6 (Master `F9` Final Binary Bit & Strong-CP Protection Certificate):**
Unifies `F9` `(0,0,1,0)` vs `(1,1,1,0)` mutual-exclusion duality, the strict `v < J1/J0 < v^3`
Jarlskog sandwich, exact axion-free tree-level Strong-CP vanishing (`θ_QCD = 0` & `arg det(M_u M_d) = 0`),
and CDVW / Ellis–Gaillard–Khriplovich radiative suppression into one Stage-`T2` theorem. -/
theorem f9_final_bit_and_strong_cp_master {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (v vi au0 cu0 ad cd theta_qcd mu mc mt md ms mb MW m_star : R)
    (hv : v * vi = 1) (hv1 : 1 < v)
    (hau0 : (v ^ 2 + vi ^ 2) * (v ^ 4 + 1 + vi ^ 4) * au0 = v ^ 2 - vi ^ 2)
    (hcu0 : 2 * cu0 = au0)
    (had : (v ^ 2 + vi ^ 2) * ad = v * (v ^ 2 - vi ^ 2))
    (hcd : (v ^ 2 + vi ^ 2) ^ 2 * cd = (v ^ 2 - vi ^ 2) ^ 2)
    (hodd : theta_qcd = -theta_qcd)
    (hmu : 0 < mu) (hmud : mu < md) (hmstar : (mu + md) * m_star = mu * md)
    (hms : 0 < ms) (hmsc : ms < mc) (hmcb : mc < mb) (hmbW : mb < MW) (hMWt : MW < mt)
    (hprod : ms * mt < MW ^ 2) :
    let q3 := v ^ 4 + 1 + vi ^ 4
    let J0 := 8 * (ad * cd + au0 * cu0) * (au0 * cd + ad * cu0)
    let J1 := 8 * (ad * cd + (v * au0) * (v * cu0)) * ((v * au0) * cd + ad * (v * cu0))
    -- 1. F9 final bit mutual-exclusion & strict Jarlskog sandwich
    ((∀ au : R, ¬ (cd = q3 ^ 2 * au ^ 2 ∧ ad ^ 2 = q3 ^ 2 * au ^ 2)) ∧
     v * J0 < J1 ∧ J1 < v ^ 3 * J0) ∧
    -- 2. Strong-CP tree-level theta_bar = 0 on both branches (with zero axion)
    (theta_qcd = 0 ∧
     (gmul (det3ImK 0 au0 0 (-cu0) 0 0) (gconj (det3IpK 0 au0 0 (-cu0) 0 0))).2 = 0 ∧
     (gmul (det3ImK 0 (v * au0) 0 (-(v * cu0)) 0 0)
       (gconj (det3IpK 0 (v * au0) 0 (-(v * cu0)) 0 0))).2 = 0) ∧
    -- 3. CDVW AM-HM bound & radiative suppression hierarchy
    (4 * m_star < mu + md ∧ mc ^ 2 * ms ^ 2 * mt ^ 2 < mc ^ 2 * MW ^ 4) := by
  have p1 := f9_final_binary_bit_duality_and_mutual_exclusion v vi au0 cu0 ad cd (v * au0) (v * cu0)
    hv hv1 hau0 hcu0 had hcd rfl rfl
  have p2 := f9_branch1_vs_branch0_jarlskog_strict_sandwich v vi au0 cu0 ad cd
    hv hv1 hau0 hcu0 had hcd
  have hmd : 0 < md := lt_trans hmu hmud
  have hmc : 0 < mc := lt_trans hms hmsc
  have hmb : 0 < mb := lt_trans hmc hmcb
  have hMW : 0 < MW := lt_trans hmb hmbW
  have hmt : 0 < mt := lt_trans hMW hMWt
  have p3 := strong_cp_tree_vanishing_n32_and_skew_cayley_quark_mass theta_qcd mu mc mt md ms mb
    0 au0 0 (-cu0) 0 0 0 0 ad 0 cd 0 0 0 0 0 0 0 0 0 0 0
    hodd hmu hmc hmt hmd hms hmb
  have hdet0 := (strong_cp_cayley_det_general_and_nnn_obstruction 0 au0 0 (-cu0) 0 0).2.2.2.2.2
  have hdet1 := (strong_cp_cayley_det_general_and_nnn_obstruction 0 (v * au0) 0 (-(v * cu0)) 0 0).2.2.2.2.2
  have p4 := strong_cp_cdvw_reduced_mass_and_radiative_hierarchy mu md ms mc mb MW mt m_star
    hmu hmud hmstar hms hmsc hmcb hmbW hMWt hprod
  refine ⟨⟨p1.2.2, p2.2.2.1, p2.2.2.2⟩, ⟨p3.1, ?_, ?_⟩, ⟨p4.1.2.2, p4.2.2.2⟩⟩
  · rw [hdet0]
  · rw [hdet1]

/-- **Theorem 7 (Concrete `ℤ` Non-Vacuity Witness):**
Verifies concrete integer evaluations of `det3ImK`, `det3IpK`, tridiagonal `Im = 0`, and
next-nearest-neighbor CP leakage `P_nnn ≠ 0` over `ℤ` (`0` axioms, pure `norm_num`). -/
theorem f9_strong_cp_concrete_int_nonvacuity :
    det3ImK (1 : Int) 2 3 4 0 0 = (31, 0) ∧
    det3IpK (1 : Int) 2 3 4 0 0 = (31, 0) ∧
    det3ImK (1 : Int) 2 3 4 1 0 = (32, 20) ∧
    det3IpK (1 : Int) 2 3 4 1 0 = (32, -20) ∧
    nnnPlaquette (1 : Int) 2 3 4 1 0 = 10 := by
  unfold det3IpK det3ImK gmul nnnPlaquette
  norm_num

end QOU.StandardModel.F9FinalRibbonBitAndStrongCPProtectionBridge
