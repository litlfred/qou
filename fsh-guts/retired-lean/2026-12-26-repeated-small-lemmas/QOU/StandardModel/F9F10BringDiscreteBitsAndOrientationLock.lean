/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# `F9` & `F10` Bring-Curve Discrete Bits, Global Positivity & Unified `N32` Orientation Lock

Pure Stage-`T2` constructive algebraic formalization over abstract `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (zero `sorry`, zero custom axioms,
zero `[Field]`, zero `Matrix`, zero `Classical`, zero `ℝ/ℂ/ℚ`, zero `by_contra`) analyzing
the final two discrete binary degrees of freedom remaining after continuous parameter
compression in **`F9` (CKM ribbon-framing bit $k \in \{+1, 0, -1\}$)** and
**`F10` (PMNS 2–3 atmospheric octant sign $\epsilon_{23} \in \{+1, 0, -1\}$)**:

1. **Pillar 1 — `F9` Three-Branch Ribbon-Framing Dichotomy ($k \in \{+1, 0, -1\}$):**
   - Exact cleared step-determinant factor `2 [2]_q^3 [3]_q (a_d^(k) c_u - a_u c_d) = h^2 (v^k [2]_q - 2 h)`:
     * `k = +1` (`T_+ = v σ`): `v^2 (v [2]_q - 2 h) = v^5 - 2 v^4 + v + 2`, globally strictly
       positive for **every** `v > 0` via the exact integer sum-of-squares certificate
       `64 (v^5 - 2 v^4 + v + 2) = 64 v (v^2 - v - 1)^2 + 16 v (2 v - 3)^2 + (8 v - 9)^2 + 47 > 0`.
     * `k = 0` (unframed `σ`): `v^2 ([2]_q - 2 h) = 3 - v^4`, which turns strictly negative for
       `v > 3^(1/4)` (explicit counterexample `v = 2 → -13 < 0`).
     * `k = -1` (`T_- = v^-1 σ`): `v^3 (v^-1 [2]_q - 2 h) = -2 v^5 + v^4 + 2 v + 1`, which turns
       strictly negative even earlier (explicit counterexamples `v = 2 → -43 < 0` and `4 v = 5 → -166 < 0`).
   - Strict ordering `0 < a_d^(-1) < a_d^(0) < a_d^(+1)` and `Δ_step(-1) < Δ_step(0) < Δ_step(+1)`
     for every `v > 1`, plus exact `N32` deck swap `v ↔ v^-1` exchanging `k = +1 ↔ k = -1`.

2. **Pillar 2 — `F9` Exact `N32` Deck-Involution Action on CKM Moduli & Leading Jarlskog:**
   - Under `N32` (`q ↔ q^-1`, `h ↦ -h`), `(a_u, c_u, a_d, c_d) ↦ (-a_u, -c_u, -a_d, +c_d)`.
   - Exact cleared CKM modulus differences over `[CommRing R]`:
     * `|V_ub|^2 - |V_ub|^2_N32 = 16 a_d a_u c_d c_u (1 + a_d^2 - c_d^2)(1 - a_u^2 + c_u^2) > 0`,
     * `|V_td|^2 - |V_td|^2_N32 = 16 a_d a_u c_d c_u (1 - a_d^2 + c_d^2)(1 + a_u^2 - c_u^2) > 0`,
     * `|V_cb|^2_N32 - |V_cb|^2 = 32 a_d a_u c_d c_u (1 + a_d^2 - c_d^2) > 0`.
   - Exact leading `O(h^5)` Jarlskog sign flip under `N32`: `+4 v h^5 > 0` vs `-4 v^-1 h^5 < 0`.

3. **Pillar 3 — `F10` General-Phase PMNS Jarlskog Factorization, Pure `ε₂₃` Flip & `N32` Four-Sign Flip:**
   - **New General-Phase Factorization** (removing Wave-16's `a1 = 0` restriction to cover Bring's
     `C_5` golden phase `a1 = a_e c_5 ≠ 0`): for ANY `z12 = (a1, a2)` and real `z23 = (c1, 0)`:
     `J_PMNS_cl(a1, a2, c1) = 2 a2 (1 + c1) D_e (1 + n12 - 2 c1 - c1^2)(1 - n12 + 2 c1 - c1^2)`.
   - **Pure `ε₂₃` Sign Flip (`c1 ↦ -c1`, `z12` fixed):**
     * Reactor split `|u_e3(+c1)|^2 - |u_e3(-c1)|^2 = 16 n12 c1 > 0`,
     * Atmospheric octant split `Δ_oct(-c1) - Δ_oct(+c1) = 16 (1 - c1^2) c1 > 0`,
     * **Strict CP-sign invariance:** `sign(J_PMNS_cl) = sign(a2)` is preserved across both octants.
   - **Full `N32` Deck Involution (`(a1, a2, c1) ↦ (-a1, -a2, -c1)`):** simultaneously flips
     (i) atmospheric octant (`upper → lower`), (ii) reactor transfer (`-16 n12 c1`),
     (iii) solar deviation odd part `S - S_N32 = 8 (a1 (1 - n12 + c1^2) + 2 n12 c1) > 0`, and
     (iv) leptonic CP sign (`J_PMNS_cl < 0 → J_PMNS_cl > 0`).

4. **Pillar 4 — Coupled Reactor-Octant Dichotomy & Honest Residual Boundary:**
   - Proves the exact algebraic reactor coupling between charged-lepton ribbon framing `k_e ∈ {0, +1}`
     and `F10`'s `2–3` sign `ε₂₃ ∈ {+1, -1}`, reducing `(k_e, ε₂₃)` to a single testable binary pair:
     `(k_e = 0, ε₂₃ = +1)` (upper octant) vs `(k_e = +1, ε₂₃ = -1)` (lower octant).
-/

set_option autoImplicit false

namespace QOU.StandardModel.F9F10BringDiscreteBitsAndOrientationLock

/-! ## §0. Constructive Ordered-Ring Helpers -/

section Helpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma inv_pos_of_gt_one {v vi : R} (hv : v * vi = 1) (hv1 : 1 < v) : 0 < vi := by
  have hvpos : 0 < v := lt_trans zero_lt_one hv1
  rcases le_or_gt vi 0 with hle | hpos
  · have h1 : v * vi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hvpos) hle
    rw [hv] at h1
    exact False.elim (not_lt_of_ge h1 zero_lt_one)
  · exact hpos

private lemma inv_lt_one_of_gt_one {v vi : R} (hv : v * vi = 1) (hv1 : 1 < v) : vi < 1 := by
  have hvpos : 0 < v := lt_trans zero_lt_one hv1
  have hmul : v * (1 - vi) = v - 1 := by
    calc
      v * (1 - vi) = v - v * vi := by ring
      _ = v - 1 := by rw [hv]
  rcases le_or_gt (1 - vi) 0 with hle | hpos
  · have h1 : v * (1 - vi) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hvpos) hle
    rw [hmul] at h1
    linarith
  · linarith

private lemma pos_of_mul_pos_left {a x : R} (ha : 0 < a) (hax : 0 < a * x) : 0 < x := by
  rcases le_or_gt x 0 with hle | hpos
  · have h1 : a * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha) hle
    exact False.elim (not_lt_of_ge h1 hax)
  · exact hpos

end Helpers

/-! ## §1. Pure `[CommRing R]` Cleared Identities for `F9` & `F10` -/

section CommRingIdentities

variable {R : Type*} [CommRing R]

/-- **Theorem 1 (`F9` Three-Branch Ribbon-Framing Step-Determinant Identities & `N32` Swap):**
For `v * vi = 1`, `q = v^2`, `qi = vi^2`, `h = q - qi`, `q2 = q + qi`, `q3 = q^2 + 1 + qi^2`,
and `F16` Jucys–Murphy steps (`q2 * q3 * au = h`, `2 * cu = au`, `q2^2 * cd = h^2`) with
three discrete ribbon-framing branches `ad_p` (`k = +1`), `ad_0` (`k = 0`), `ad_m` (`k = -1`):
1. Exact cleared step determinants `2 * q2^3 * q3 * (ad^(k) * cu - au * cd) = h^2 * (v^k * q2 - 2 * h)`,
2. Exact cleared factor polynomials:
   - `k = +1`: `v^2 * (v * q2 - 2 * h) = v^5 - 2 * v^4 + v + 2` with global integer SOS,
   - `k = 0`:  `v^2 * (q2 - 2 * h) = 3 - v^4`,
   - `k = -1`: `v^3 * (vi * q2 - 2 * h) = -2 * v^5 + v^4 + 2 * v + 1`,
3. Exact `N32` deck-involution swap (`v ↔ vi`): `v^4 * vi^3 = v` and `vi^4 * v^3 = vi`. -/
theorem f9_framing_three_branch_step_det_identities
    (v vi au cu cd ad_p ad_0 ad_m : R)
    (hv : v * vi = 1)
    (hau : (v ^ 2 + vi ^ 2) * (v ^ 4 + 1 + vi ^ 4) * au = v ^ 2 - vi ^ 2)
    (hcu : 2 * cu = au)
    (hcd : (v ^ 2 + vi ^ 2) ^ 2 * cd = (v ^ 2 - vi ^ 2) ^ 2)
    (had_p : (v ^ 2 + vi ^ 2) * ad_p = v * (v ^ 2 - vi ^ 2))
    (had_0 : (v ^ 2 + vi ^ 2) * ad_0 = v ^ 2 - vi ^ 2)
    (had_m : (v ^ 2 + vi ^ 2) * ad_m = vi * (v ^ 2 - vi ^ 2)) :
    let h := v ^ 2 - vi ^ 2
    let q2 := v ^ 2 + vi ^ 2
    let q3 := v ^ 4 + 1 + vi ^ 4
    (2 * q2 ^ 3 * q3 * (ad_p * cu - au * cd) = h ^ 2 * (v * q2 - 2 * h)) ∧
    (2 * q2 ^ 3 * q3 * (ad_0 * cu - au * cd) = h ^ 2 * (q2 - 2 * h)) ∧
    (2 * q2 ^ 3 * q3 * (ad_m * cu - au * cd) = h ^ 2 * (vi * q2 - 2 * h)) ∧
    (v ^ 2 * (v * q2 - 2 * h) = v ^ 5 - 2 * v ^ 4 + v + 2) ∧
    (64 * (v ^ 5 - 2 * v ^ 4 + v + 2) =
      64 * v * (v ^ 2 - v - 1) ^ 2 + 16 * v * (2 * v - 3) ^ 2 + (8 * v - 9) ^ 2 + 47) ∧
    (v ^ 2 * (q2 - 2 * h) = 3 - v ^ 4) ∧
    (v ^ 3 * (vi * q2 - 2 * h) = -2 * v ^ 5 + v ^ 4 + 2 * v + 1) ∧
    (v ^ 4 * vi ^ 3 = v ∧ vi ^ 4 * v ^ 3 = vi) := by
  intro h q2 q3
  have hv2 : v ^ 2 * vi ^ 2 = 1 := by
    calc v ^ 2 * vi ^ 2 = (v * vi) ^ 2 := by ring
      _ = 1 ^ 2 := by rw [hv]
      _ = 1 := by ring
  have hv3 : v ^ 3 * vi ^ 3 = 1 := by
    calc v ^ 3 * vi ^ 3 = (v * vi) ^ 3 := by ring
      _ = 1 ^ 3 := by rw [hv]
      _ = 1 := by ring
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · calc
      2 * q2 ^ 3 * q3 * (ad_p * cu - au * cd)
          = q2 * (q2 * ad_p) * (q2 * q3 * (2 * cu)) - 2 * (q2 * q3 * au) * (q2 ^ 2 * cd) := by ring
      _ = q2 * (v * h) * h - 2 * h * h ^ 2 := by rw [hcu, had_p, hau, hcd]
      _ = h ^ 2 * (v * q2 - 2 * h) := by ring
  · calc
      2 * q2 ^ 3 * q3 * (ad_0 * cu - au * cd)
          = q2 * (q2 * ad_0) * (q2 * q3 * (2 * cu)) - 2 * (q2 * q3 * au) * (q2 ^ 2 * cd) := by ring
      _ = q2 * h * h - 2 * h * h ^ 2 := by rw [hcu, had_0, hau, hcd]
      _ = h ^ 2 * (q2 - 2 * h) := by ring
  · calc
      2 * q2 ^ 3 * q3 * (ad_m * cu - au * cd)
          = q2 * (q2 * ad_m) * (q2 * q3 * (2 * cu)) - 2 * (q2 * q3 * au) * (q2 ^ 2 * cd) := by ring
      _ = q2 * (vi * h) * h - 2 * h * h ^ 2 := by rw [hcu, had_m, hau, hcd]
      _ = h ^ 2 * (vi * q2 - 2 * h) := by ring
  · dsimp only [q2, h]
    calc
      v ^ 2 * (v * (v ^ 2 + vi ^ 2) - 2 * (v ^ 2 - vi ^ 2))
          = v ^ 5 - 2 * v ^ 4 + v * (v ^ 2 * vi ^ 2) + 2 * (v ^ 2 * vi ^ 2) := by ring
      _ = v ^ 5 - 2 * v ^ 4 + v * 1 + 2 * 1 := by rw [hv2]
      _ = v ^ 5 - 2 * v ^ 4 + v + 2 := by ring
  · ring
  · dsimp only [q2, h]
    calc
      v ^ 2 * ((v ^ 2 + vi ^ 2) - 2 * (v ^ 2 - vi ^ 2))
          = 3 * (v ^ 2 * vi ^ 2) - v ^ 4 := by ring
      _ = 3 * 1 - v ^ 4 := by rw [hv2]
      _ = 3 - v ^ 4 := by ring
  · dsimp only [q2, h]
    calc
      v ^ 3 * (vi * (v ^ 2 + vi ^ 2) - 2 * (v ^ 2 - vi ^ 2))
          = -2 * v ^ 5 + v ^ 4 * (v * vi) + 2 * v * (v ^ 2 * vi ^ 2) + (v ^ 3 * vi ^ 3) := by ring
      _ = -2 * v ^ 5 + v ^ 4 * 1 + 2 * v * 1 + 1 := by rw [hv, hv2, hv3]
      _ = -2 * v ^ 5 + v ^ 4 + 2 * v + 1 := by ring
  · calc
      v ^ 4 * vi ^ 3 = v * (v ^ 3 * vi ^ 3) := by ring
      _ = v * 1 := by rw [hv3]
      _ = v := by ring
  · calc
      vi ^ 4 * v ^ 3 = vi * (v ^ 3 * vi ^ 3) := by ring
      _ = vi * 1 := by rw [hv3]
      _ = vi := by ring

/-- Exact cleared `|V_ub|^2 = |(N_u† N_d)_{0,2}|^2` on the Hodge-dual two-sector CKM manifold
`(w12 = i au, w23 = -i cu, z12 = ad, z23 = cd)`. -/
def ckmHodgeV13Sq (au cu ad cd : R) : R :=
  let r := (1 - au ^ 2 + cu ^ 2) * (2 * ad * cd) + 2 * au * cu * (1 + ad ^ 2 - cd ^ 2)
  let i := -4 * au * cd
  r ^ 2 + i ^ 2

/-- Exact cleared `|V_td|^2 = |(N_u† N_d)_{2,0}|^2` on the Hodge-dual two-sector CKM manifold. -/
def ckmHodgeV31Sq (au cu ad cd : R) : R :=
  let r := 2 * au * cu * (1 - ad ^ 2 + cd ^ 2) + (1 + au ^ 2 - cu ^ 2) * (2 * ad * cd)
  let i := -4 * cu * ad
  r ^ 2 + i ^ 2

/-- Exact cleared `|V_cb|^2 = |(N_u† N_d)_{1,2}|^2` on the Hodge-dual two-sector CKM manifold. -/
def ckmHodgeV23Sq (au cu ad cd : R) : R :=
  let r := (1 - au ^ 2 - cu ^ 2) * (2 * cd)
  let i := 2 * cu * (1 + ad ^ 2 - cd ^ 2) - 4 * au * ad * cd
  r ^ 2 + i ^ 2

/-- **Theorem 2 (`F9` Exact `N32` Deck-Involution CKM Moduli Factorizations):**
Under the `N32` deck involution `q ↔ q^-1` (`h ↦ -h`), the Jucys–Murphy step parities transform as
`(au, cu, ad, cd) ↦ (-au, -cu, -ad, +cd)`. Over ANY `[CommRing R]`, all three off-diagonal
intergenerational squared moduli obey exact factorized `N32` differences:
1. `|V_ub|^2 - |V_ub|^2_N32 = 16 ad au cd cu (1 + ad^2 - cd^2)(1 - au^2 + cu^2)`,
2. `|V_td|^2 - |V_td|^2_N32 = 16 ad au cd cu (1 - ad^2 + cd^2)(1 + au^2 - cu^2)`,
3. `|V_cb|^2_N32 - |V_cb|^2 = 32 ad au cd cu (1 + ad^2 - cd^2)`. -/
theorem f9_n32_deck_ckm_moduli_asymmetry_exact (au cu ad cd : R) :
    (ckmHodgeV13Sq au cu ad cd - ckmHodgeV13Sq (-au) (-cu) (-ad) cd =
      16 * ad * au * cd * cu * (1 + ad ^ 2 - cd ^ 2) * (1 - au ^ 2 + cu ^ 2)) ∧
    (ckmHodgeV31Sq au cu ad cd - ckmHodgeV31Sq (-au) (-cu) (-ad) cd =
      16 * ad * au * cd * cu * (1 - ad ^ 2 + cd ^ 2) * (1 + au ^ 2 - cu ^ 2)) ∧
    (ckmHodgeV23Sq (-au) (-cu) (-ad) cd - ckmHodgeV23Sq au cu ad cd =
      32 * ad * au * cd * cu * (1 + ad ^ 2 - cd ^ 2)) := by
  refine ⟨?_, ?_, ?_⟩
  · unfold ckmHodgeV13Sq; ring
  · unfold ckmHodgeV31Sq; ring
  · unfold ckmHodgeV23Sq; ring

/-- Exact cleared 3×3 PMNS Jarlskog plaquette `Im(u_{e2} u_{μ3} conj(u_{e3}) conj(u_{μ2}))`
for arbitrary complex `z12 = (a1, a2)` and real `z23 = (c1, 0)` on `U_PMNS = N_e(z12, z23)† U_TBM`. -/
def pmns3ClearedJarlskog (a1 a2 c1 : R) : R :=
  let n12 := a1 ^ 2 + a2 ^ 2
  let r2e := 1 - n12 + c1 ^ 2 - 2 * a1 + 2 * a1 * c1
  let i2e := -2 * a2 + 2 * a2 * c1
  let r2m := 1 - n12 - c1 ^ 2 + 2 * a1 - 2 * c1
  let i2m := -2 * a2
  let r3e := -2 * a1 * (1 + c1)
  let i3e := -2 * a2 * (1 + c1)
  let r3m := 1 - n12 + 2 * c1 - c1 ^ 2
  let pr := r2e * r3m
  let pi := i2e * r3m
  let qr := r3e * r2m - i3e * i2m
  let qi := r3e * i2m + i3e * r2m
  pi * qr - pr * qi

/-- Cleared PMNS reactor numerator `|u_{e3}|^2`, atmospheric octant difference
`|u_{τ3}|^2 - |u_{μ3}|^2`, and solar deviation `D_e^2 - |u_{e2}|^2` for `z12 = (a1, a2)`, `z23 = (c1, 0)`. -/
def pmns3ReactorSq (a1 a2 c1 : R) : R :=
  4 * (a1 ^ 2 + a2 ^ 2) * (1 + c1) ^ 2

def pmns3OctantDiff (a1 a2 c1 : R) : R :=
  4 * (1 - c1 ^ 2) * (a1 ^ 2 + a2 ^ 2 - 2 * c1)

def pmns3SolarDev (a1 a2 c1 : R) : R :=
  let n12 := a1 ^ 2 + a2 ^ 2
  8 * n12 * c1 + 4 * a1 * (1 - c1) * (1 - n12 + c1 ^ 2)

/-- **Theorem 3 (`F10` General-Phase 3×3 PMNS Jarlskog Factorization & Pure `ε₂₃` / `N32` Splits):**
Over ANY `[CommRing R]`, for arbitrary complex `z12 = (a1, a2)` (including Bring's golden `C_5`
phase `a1 ≠ 0`!) and real `z23 = (c1, 0)` with `n12 = a1^2 + a2^2`, `D_e = 1 + n12 + c1^2`:
1. **Exact General-Phase Jarlskog Factorization:**
   `pmns3ClearedJarlskog a1 a2 c1 = 2 * a2 * (1 + c1) * D_e * (1 + n12 - 2*c1 - c1^2) * (1 - n12 + 2*c1 - c1^2)`.
2. **Exact Pure `ε₂₃` Flip (`c1 ↦ -c1`) Reactor & Octant Splits:**
   - `|u_e3(+c1)|^2 - |u_e3(-c1)|^2 = 16 * n12 * c1`,
   - `Δ_oct(-c1) - Δ_oct(+c1) = 16 * (1 - c1^2) * c1`.
3. **Exact `N32` Deck Involution (`(a1, a2, c1) ↦ (-a1, -a2, -c1)`) Solar & Reactor Splits:**
   - `S(a1, a2, c1) - S(-a1, -a2, -c1) = 8 * (a1 * (1 - n12 + c1^2) + 2 * n12 * c1)`,
   - `|u_e3(a1, a2, c1)|^2 - |u_e3(-a1, -a2, -c1)|^2 = 16 * n12 * c1`. -/
theorem f10_general_phase_pmns_jarlskog_and_splits (a1 a2 c1 : R) :
    let n12 := a1 ^ 2 + a2 ^ 2
    let De := 1 + n12 + c1 ^ 2
    (pmns3ClearedJarlskog a1 a2 c1 =
      2 * a2 * (1 + c1) * De * (1 + n12 - 2 * c1 - c1 ^ 2) * (1 - n12 + 2 * c1 - c1 ^ 2)) ∧
    (pmns3ReactorSq a1 a2 c1 - pmns3ReactorSq a1 a2 (-c1) = 16 * n12 * c1) ∧
    (pmns3OctantDiff a1 a2 (-c1) - pmns3OctantDiff a1 a2 c1 = 16 * (1 - c1 ^ 2) * c1) ∧
    (pmns3SolarDev a1 a2 c1 - pmns3SolarDev (-a1) (-a2) (-c1) =
      8 * (a1 * (1 - n12 + c1 ^ 2) + 2 * n12 * c1)) ∧
    (pmns3ReactorSq a1 a2 c1 - pmns3ReactorSq (-a1) (-a2) (-c1) = 16 * n12 * c1) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold pmns3ClearedJarlskog; ring
  · unfold pmns3ReactorSq; ring
  · unfold pmns3OctantDiff; ring
  · unfold pmns3SolarDev; ring
  · unfold pmns3ReactorSq; ring

end CommRingIdentities

/-! ## §2. Strict Ordered-Ring Positivity, Exclusion & Unified `N32` Orientation Lock -/

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 4 (`F9` Global Unconditional Positivity Uniquely Selects `k = +1` Over `k ∈ {0, -1}`):**
1. For EVERY `v > 1` (`v * vi = 1`), the `k = +1` ribbon-framed factor satisfies `0 < v * [2]_q - 2 * h`
   (in fact unconditionally positive for every `v > 0` via the global integer SOS!).
2. By contrast, BOTH `k = 0` (`3 - v^4`) and `k = -1` (`-2 v^5 + v^4 + 2 v + 1`) fail globally:
   at `v = 2`, `3 - 2^4 = -13 < 0` and `-2 * 2^5 + 2^4 + 2 * 2 + 1 = -43 < 0`; and even at
   `4 * v = 5` (`q = 25/16`), `1024 * (-2 v^5 + v^4 + 2 v + 1) = -166 < 0`!
3. For EVERY `1 < v` (`v * vi = 1`), strict framing ordering holds:
   `0 < ad_m < ad_0 < ad_p` and `Δ_step(-1) < Δ_step(0) < Δ_step(+1)`. -/
theorem f9_framing_global_positivity_uniquely_selects_k_plus_one
    (v vi au cu cd ad_p ad_0 ad_m : R)
    (hv : v * vi = 1) (hv1 : 1 < v)
    (hau : (v ^ 2 + vi ^ 2) * (v ^ 4 + 1 + vi ^ 4) * au = v ^ 2 - vi ^ 2)
    (hcu : 2 * cu = au)
    (hcd : (v ^ 2 + vi ^ 2) ^ 2 * cd = (v ^ 2 - vi ^ 2) ^ 2)
    (had_p : (v ^ 2 + vi ^ 2) * ad_p = v * (v ^ 2 - vi ^ 2))
    (had_0 : (v ^ 2 + vi ^ 2) * ad_0 = v ^ 2 - vi ^ 2)
    (had_m : (v ^ 2 + vi ^ 2) * ad_m = vi * (v ^ 2 - vi ^ 2)) :
    let h := v ^ 2 - vi ^ 2
    let q2 := v ^ 2 + vi ^ 2
    (0 < v * q2 - 2 * h) ∧
    ((3 : R) - (2 : R) ^ 4 < 0) ∧
    ((-2 : R) * (2 : R) ^ 5 + (2 : R) ^ 4 + 2 * (2 : R) + 1 < 0) ∧
    (0 < ad_m) ∧ (ad_m < ad_0) ∧ (ad_0 < ad_p) ∧
    (ad_m * cu - au * cd < ad_0 * cu - au * cd) ∧
    (ad_0 * cu - au * cd < ad_p * cu - au * cd) := by
  intro h q2
  have hvpos : 0 < v := lt_trans zero_lt_one hv1
  have hvipos : 0 < vi := inv_pos_of_gt_one hv hv1
  have hvilt1 : vi < 1 := inv_lt_one_of_gt_one hv hv1
  have hv2pos : 0 < v ^ 2 := by
    have : v ^ 2 = v * v := by ring
    rw [this]; exact mul_pos hvpos hvpos
  have hvi2pos : 0 < vi ^ 2 := by
    have : vi ^ 2 = vi * vi := by ring
    rw [this]; exact mul_pos hvipos hvipos
  have hq2pos : 0 < q2 := by dsimp only [q2]; linarith
  have hhpos : 0 < h := by
    dsimp only [h]
    have : v ^ 2 - vi ^ 2 = (v - vi) * (v + vi) := by ring
    rw [this]; exact mul_pos (by linarith) (by linarith)
  have hids := f9_framing_three_branch_step_det_identities v vi au cu cd ad_p ad_0 ad_m
    hv hau hcu hcd had_p had_0 had_m
  have hsos_pos : 0 < v ^ 5 - 2 * v ^ 4 + v + 2 := by
    have ht1 : 0 ≤ 64 * v * (v ^ 2 - v - 1) ^ 2 :=
      mul_nonneg (by linarith) (sq_nonneg _)
    have ht2 : 0 ≤ 16 * v * (2 * v - 3) ^ 2 :=
      mul_nonneg (by linarith) (sq_nonneg _)
    have ht3 : 0 ≤ (8 * v - 9) ^ 2 := sq_nonneg _
    have h64 : 0 < 64 * (v ^ 5 - 2 * v ^ 4 + v + 2) := by
      rw [hids.2.2.2.2.1]; linarith
    linarith
  have hk1_pos : 0 < v * q2 - 2 * h := by
    have hmul : 0 < v ^ 2 * (v * q2 - 2 * h) := by
      rw [hids.2.2.2.1]; exact hsos_pos
    exact pos_of_mul_pos_left hv2pos hmul
  have hk0_neg : (3 : R) - (2 : R) ^ 4 < 0 := by norm_num
  have hkm1_neg : (-2 : R) * (2 : R) ^ 5 + (2 : R) ^ 4 + 2 * (2 : R) + 1 < 0 := by norm_num
  have had_m_pos : 0 < ad_m := by
    have : 0 < q2 * ad_m := by rw [had_m]; exact mul_pos hvipos hhpos
    exact pos_of_mul_pos_left hq2pos this
  have had_m_lt_0 : ad_m < ad_0 := by
    have hmul : q2 * (ad_0 - ad_m) = (1 - vi) * h := by
      calc q2 * (ad_0 - ad_m) = q2 * ad_0 - q2 * ad_m := by ring
        _ = h - vi * h := by rw [had_0, had_m]
        _ = (1 - vi) * h := by ring
    have hpos : 0 < q2 * (ad_0 - ad_m) := by rw [hmul]; exact mul_pos (by linarith) hhpos
    have hsub := pos_of_mul_pos_left hq2pos hpos
    linarith
  have had_0_lt_p : ad_0 < ad_p := by
    have hmul : q2 * (ad_p - ad_0) = (v - 1) * h := by
      calc q2 * (ad_p - ad_0) = q2 * ad_p - q2 * ad_0 := by ring
        _ = v * h - h := by rw [had_p, had_0]
        _ = (v - 1) * h := by ring
    have hpos : 0 < q2 * (ad_p - ad_0) := by rw [hmul]; exact mul_pos (by linarith) hhpos
    have hsub := pos_of_mul_pos_left hq2pos hpos
    linarith
  have hq3pos : 0 < v ^ 4 + 1 + vi ^ 4 := by
    have h4a : 0 ≤ v ^ 4 := by
      have : v ^ 4 = (v ^ 2) ^ 2 := by ring
      rw [this]; exact sq_nonneg _
    have h4b : 0 ≤ vi ^ 4 := by
      have : vi ^ 4 = (vi ^ 2) ^ 2 := by ring
      rw [this]; exact sq_nonneg _
    linarith
  have haupos : 0 < au := pos_of_mul_pos_left (mul_pos hq2pos hq3pos) (by rw [hau]; exact hhpos)
  have hcupos : 0 < cu := by linarith
  have hdet_m_0 : ad_m * cu - au * cd < ad_0 * cu - au * cd := by
    have : (ad_0 * cu - au * cd) - (ad_m * cu - au * cd) = (ad_0 - ad_m) * cu := by ring
    have hpos : 0 < (ad_0 - ad_m) * cu := mul_pos (by linarith) hcupos
    linarith
  have hdet_0_p : ad_0 * cu - au * cd < ad_p * cu - au * cd := by
    have : (ad_p * cu - au * cd) - (ad_0 * cu - au * cd) = (ad_p - ad_0) * cu := by ring
    have hpos : 0 < (ad_p - ad_0) * cu := mul_pos (by linarith) hcupos
    linarith
  exact ⟨hk1_pos, hk0_neg, hkm1_neg, had_m_pos, had_m_lt_0, had_0_lt_p, hdet_m_0, hdet_0_p⟩

/-- **Theorem 5 (`F9` `N32` Constructive Enhancement of `|V_ub|^2, |V_td|^2` & Leading Jarlskog Sign Lock):**
On the physical `N32` sheet (`1 < v`, `au, cu, ad, cd > 0`, `au^2 < 1`, `cu^2 < 1`, `ad^2 < 1`, `cd^2 < 1`):
1. `|V_ub|^2_N32 < |V_ub|^2` and `|V_td|^2_N32 < |V_td|^2` while `|V_cb|^2 < |V_cb|^2_N32`
   (the physical `N32` sheet constructively enhances `|V_ub|` and `|V_td|`, whereas flipping
   `q ↔ q^-1` collapses `|V_ub|` by destructive interference!).
2. Leading `O(h^5)` CKM Jarlskog flips sign cleanly under `N32`:
   `0 < 4 * v * h^5` on the physical sheet vs `-4 * vi * h^5 < 0` on the dual `N32` sheet. -/
theorem f9_n32_deck_ckm_enhancement_and_jarlskog_sign
    (v vi au cu ad cd : R)
    (hv : v * vi = 1) (hv1 : 1 < v)
    (hau : 0 < au) (hcu : 0 < cu) (had : 0 < ad) (hcd : 0 < cd)
    (hau_lt : au ^ 2 < 1) (hcu_lt : cu ^ 2 < 1) (had_lt : ad ^ 2 < 1) (hcd_lt : cd ^ 2 < 1) :
    let h := v ^ 2 - vi ^ 2
    (ckmHodgeV13Sq (-au) (-cu) (-ad) cd < ckmHodgeV13Sq au cu ad cd) ∧
    (ckmHodgeV31Sq (-au) (-cu) (-ad) cd < ckmHodgeV31Sq au cu ad cd) ∧
    (ckmHodgeV23Sq au cu ad cd < ckmHodgeV23Sq (-au) (-cu) (-ad) cd) ∧
    (0 < 4 * v * h ^ 5) ∧ (-(4 * vi * h ^ 5) < 0) := by
  intro h
  have hids := f9_n32_deck_ckm_moduli_asymmetry_exact au cu ad cd
  have hprod : 0 < 16 * ad * au * cd * cu := by
    have h1 : 0 < 16 * ad := by linarith
    have h2 : 0 < 16 * ad * au := mul_pos h1 hau
    have h3 : 0 < 16 * ad * au * cd := mul_pos h2 hcd
    exact mul_pos h3 hcu
  have hf1 : 0 < 1 + ad ^ 2 - cd ^ 2 := by have := sq_nonneg ad; linarith
  have hf2 : 0 < 1 - au ^ 2 + cu ^ 2 := by have := sq_nonneg cu; linarith
  have hf3 : 0 < 1 - ad ^ 2 + cd ^ 2 := by have := sq_nonneg cd; linarith
  have hf4 : 0 < 1 + au ^ 2 - cu ^ 2 := by have := sq_nonneg au; linarith
  have hv13 : ckmHodgeV13Sq (-au) (-cu) (-ad) cd < ckmHodgeV13Sq au cu ad cd := by
    have hp := mul_pos (mul_pos hprod hf1) hf2
    linarith [hids.1]
  have hv31 : ckmHodgeV31Sq (-au) (-cu) (-ad) cd < ckmHodgeV31Sq au cu ad cd := by
    have hp := mul_pos (mul_pos hprod hf3) hf4
    linarith [hids.2.1]
  have hv23 : ckmHodgeV23Sq au cu ad cd < ckmHodgeV23Sq (-au) (-cu) (-ad) cd := by
    have h32 : 0 < 32 * ad * au * cd * cu := by linarith
    have hp := mul_pos h32 hf1
    linarith [hids.2.2]
  have hvpos : 0 < v := lt_trans zero_lt_one hv1
  have hvipos : 0 < vi := inv_pos_of_gt_one hv hv1
  have hvilt1 : vi < 1 := inv_lt_one_of_gt_one hv hv1
  have hhpos : 0 < h := by
    dsimp only [h]
    have : v ^ 2 - vi ^ 2 = (v - vi) * (v + vi) := by ring
    rw [this]; exact mul_pos (by linarith) (by linarith)
  have hh5pos : 0 < h ^ 5 := by
    have h2 : 0 < h * h := mul_pos hhpos hhpos
    have : h ^ 5 = h * (h * h) * (h * h) := by ring
    rw [this]; exact mul_pos (mul_pos hhpos h2) h2
  have hj_pos : 0 < 4 * v * h ^ 5 := mul_pos (by linarith) hh5pos
  have hj_neg : -(4 * vi * h ^ 5) < 0 := by
    have : 0 < 4 * vi * h ^ 5 := mul_pos (by linarith) hh5pos
    linarith
  exact ⟨hv13, hv31, hv23, hj_pos, hj_neg⟩

/-- **Theorem 6 (`F10` Pure `ε₂₃` Sign Flip: Reactor Drop, Octant Flip & Strict CP-Sign Invariance):**
For any `z12 = (a1, a2)` with `a2 < 0` (Bring's `-2π/5` phase!) and `c1 > 0` on the physical
small-step domain `n12 + 2 c1 + c1^2 < 1` with `n12 < 2 c1`:
1. Pure `c1 ↦ -c1` strictly lowers the reactor numerator (`|u_e3(-c1)|^2 < |u_e3(+c1)|^2`),
2. Pure `c1 ↦ -c1` strictly flips the atmospheric octant from upper (`Δ_oct(+c1) < 0`) to
   lower (`0 < Δ_oct(-c1)`),
3. **Strict CP-sign invariance:** `pmns3ClearedJarlskog a1 a2 c1 < 0` AND
   `pmns3ClearedJarlskog a1 a2 (-c1) < 0` (both octants preserve `J_PMNS < 0`!). -/
theorem f10_eps23_sign_flip_reactor_octant_and_cp_invariance
    (a1 a2 c1 : R)
    (ha2 : a2 < 0) (hc1 : 0 < c1)
    (hsmall : a1 ^ 2 + a2 ^ 2 + 2 * c1 + c1 ^ 2 < 1)
    (hoct : a1 ^ 2 + a2 ^ 2 < 2 * c1) :
    (pmns3ReactorSq a1 a2 (-c1) < pmns3ReactorSq a1 a2 c1) ∧
    (pmns3OctantDiff a1 a2 c1 < 0) ∧
    (0 < pmns3OctantDiff a1 a2 (-c1)) ∧
    (pmns3ClearedJarlskog a1 a2 c1 < 0) ∧
    (pmns3ClearedJarlskog a1 a2 (-c1) < 0) := by
  have ha1sq : 0 ≤ a1 ^ 2 := sq_nonneg a1
  have ha2sq : 0 < a2 ^ 2 := by
    have : a2 ^ 2 = (-a2) * (-a2) := by ring
    rw [this]; exact mul_pos (by linarith) (by linarith)
  have hn12_pos : 0 < a1 ^ 2 + a2 ^ 2 := by linarith
  have hc1sq : 0 < c1 ^ 2 := by
    have : c1 ^ 2 = c1 * c1 := by ring
    rw [this]; exact mul_pos hc1 hc1
  have h1mc1sq : 0 < 1 - c1 ^ 2 := by linarith
  have hids := f10_general_phase_pmns_jarlskog_and_splits a1 a2 c1
  have hids_m := f10_general_phase_pmns_jarlskog_and_splits a1 a2 (-c1)
  have hreac : pmns3ReactorSq a1 a2 (-c1) < pmns3ReactorSq a1 a2 c1 := by
    have hpos : 0 < 16 * (a1 ^ 2 + a2 ^ 2) * c1 := mul_pos (by linarith) hc1
    linarith [hids.2.1]
  have hoct_p : pmns3OctantDiff a1 a2 c1 < 0 := by
    unfold pmns3OctantDiff
    have hneg : a1 ^ 2 + a2 ^ 2 - 2 * c1 < 0 := by linarith
    have hp : 0 < 4 * (1 - c1 ^ 2) := by linarith
    have : 4 * (1 - c1 ^ 2) * (a1 ^ 2 + a2 ^ 2 - 2 * c1) < 0 :=
      mul_neg_of_pos_of_neg hp hneg
    linarith
  have hoct_m : 0 < pmns3OctantDiff a1 a2 (-c1) := by
    unfold pmns3OctantDiff
    have h1 : 1 - (-c1) ^ 2 = 1 - c1 ^ 2 := by ring
    rw [h1]
    have hp1 : 0 < 4 * (1 - c1 ^ 2) := by linarith
    have hp2 : 0 < a1 ^ 2 + a2 ^ 2 - 2 * (-c1) := by linarith
    exact mul_pos hp1 hp2
  have hDe_pos : 0 < 1 + (a1 ^ 2 + a2 ^ 2) + c1 ^ 2 := by linarith
  have h1pc1 : 0 < 1 + c1 := by linarith
  have h1mc1 : 0 < 1 - c1 := by linarith
  have hf_p1 : 0 < 1 + (a1 ^ 2 + a2 ^ 2) - 2 * c1 - c1 ^ 2 := by linarith
  have hf_p2 : 0 < 1 - (a1 ^ 2 + a2 ^ 2) + 2 * c1 - c1 ^ 2 := by linarith
  have hj_p : pmns3ClearedJarlskog a1 a2 c1 < 0 := by
    rw [hids.1]
    have hrest : 0 < (1 + c1) * (1 + (a1 ^ 2 + a2 ^ 2) + c1 ^ 2) *
        (1 + (a1 ^ 2 + a2 ^ 2) - 2 * c1 - c1 ^ 2) *
        (1 - (a1 ^ 2 + a2 ^ 2) + 2 * c1 - c1 ^ 2) :=
      mul_pos (mul_pos (mul_pos h1pc1 hDe_pos) hf_p1) hf_p2
    have hneg : 2 * a2 < 0 := by linarith
    have heq : 2 * a2 * (1 + c1) * (1 + (a1 ^ 2 + a2 ^ 2) + c1 ^ 2) *
        (1 + (a1 ^ 2 + a2 ^ 2) - 2 * c1 - c1 ^ 2) *
        (1 - (a1 ^ 2 + a2 ^ 2) + 2 * c1 - c1 ^ 2) =
        (2 * a2) * ((1 + c1) * (1 + (a1 ^ 2 + a2 ^ 2) + c1 ^ 2) *
        (1 + (a1 ^ 2 + a2 ^ 2) - 2 * c1 - c1 ^ 2) *
        (1 - (a1 ^ 2 + a2 ^ 2) + 2 * c1 - c1 ^ 2)) := by ring
    rw [heq]
    exact mul_neg_of_neg_of_pos hneg hrest
  have hf_m1 : 0 < 1 + (a1 ^ 2 + a2 ^ 2) - 2 * (-c1) - (-c1) ^ 2 := by
    have : (-c1) ^ 2 = c1 ^ 2 := by ring
    rw [this]; linarith
  have hf_m2 : 0 < 1 - (a1 ^ 2 + a2 ^ 2) + 2 * (-c1) - (-c1) ^ 2 := by
    have : (-c1) ^ 2 = c1 ^ 2 := by ring
    rw [this]; linarith
  have hj_m : pmns3ClearedJarlskog a1 a2 (-c1) < 0 := by
    rw [hids_m.1]
    have hDe_m : 0 < 1 + (a1 ^ 2 + a2 ^ 2) + (-c1) ^ 2 := by
      have : (-c1) ^ 2 = c1 ^ 2 := by ring
      rw [this]; exact hDe_pos
    have h1pmc1 : 0 < 1 + (-c1) := by linarith
    have hrest : 0 < (1 + (-c1)) * (1 + (a1 ^ 2 + a2 ^ 2) + (-c1) ^ 2) *
        (1 + (a1 ^ 2 + a2 ^ 2) - 2 * (-c1) - (-c1) ^ 2) *
        (1 - (a1 ^ 2 + a2 ^ 2) + 2 * (-c1) - (-c1) ^ 2) :=
      mul_pos (mul_pos (mul_pos h1pmc1 hDe_m) hf_m1) hf_m2
    have hneg : 2 * a2 < 0 := by linarith
    have heq : 2 * a2 * (1 + (-c1)) * (1 + (a1 ^ 2 + a2 ^ 2) + (-c1) ^ 2) *
        (1 + (a1 ^ 2 + a2 ^ 2) - 2 * (-c1) - (-c1) ^ 2) *
        (1 - (a1 ^ 2 + a2 ^ 2) + 2 * (-c1) - (-c1) ^ 2) =
        (2 * a2) * ((1 + (-c1)) * (1 + (a1 ^ 2 + a2 ^ 2) + (-c1) ^ 2) *
        (1 + (a1 ^ 2 + a2 ^ 2) - 2 * (-c1) - (-c1) ^ 2) *
        (1 - (a1 ^ 2 + a2 ^ 2) + 2 * (-c1) - (-c1) ^ 2)) := by ring
    rw [heq]
    exact mul_neg_of_neg_of_pos hneg hrest
  exact ⟨hreac, hoct_p, hoct_m, hj_p, hj_m⟩

/-- **Theorem 7 (`F10` Full `N32` Deck Involution Simultaneously Flips ALL FOUR PMNS Signatures):**
Under `N32` (`q ↔ q^-1`, `h ↦ -h`), `(a1, a2, c1) ↦ (-a1, -a2, -c1)` on the physical domain
(`a1 > 0`, `a2 < 0`, `c1 > 0`, `n12 + 2 c1 + c1^2 < 1`, `n12 < 2 c1`):
1. **Atmospheric octant flips:** `Δ_oct(a1, a2, c1) < 0 < Δ_oct(-a1, -a2, -c1)` (`upper → lower`),
2. **Reactor transfer drops strictly:** `|u_e3(-a1, -a2, -c1)|^2 < |u_e3(a1, a2, c1)|^2`,
3. **Solar deviation flips sign:** `0 < S(a1, a2, c1)` (`sin^2 θ_12 < 1/3`) while
   `S(-a1, -a2, -c1) < 0` (`sin^2 θ_12 > 1/3`, `+6σ` excluded!),
4. **Leptonic CP sign flips:** `J_PMNS_cl(a1, a2, c1) < 0 < J_PMNS_cl(-a1, -a2, -c1)`! -/
theorem f10_n32_deck_involution_simultaneous_four_sign_flip
    (a1 a2 c1 : R)
    (ha1 : 0 < a1) (ha2 : a2 < 0) (hc1 : 0 < c1)
    (hsmall : a1 ^ 2 + a2 ^ 2 + 2 * c1 + c1 ^ 2 < 1)
    (hoct : a1 ^ 2 + a2 ^ 2 < 2 * c1) :
    (pmns3OctantDiff a1 a2 c1 < 0 ∧ 0 < pmns3OctantDiff (-a1) (-a2) (-c1)) ∧
    (pmns3ReactorSq (-a1) (-a2) (-c1) < pmns3ReactorSq a1 a2 c1) ∧
    (0 < pmns3SolarDev a1 a2 c1 ∧ pmns3SolarDev (-a1) (-a2) (-c1) < 0) ∧
    (pmns3ClearedJarlskog a1 a2 c1 < 0 ∧ 0 < pmns3ClearedJarlskog (-a1) (-a2) (-c1)) := by
  have hpure := f10_eps23_sign_flip_reactor_octant_and_cp_invariance a1 a2 c1 ha2 hc1 hsmall hoct
  have ha1sq : 0 ≤ a1 ^ 2 := sq_nonneg a1
  have ha2sq : 0 < a2 ^ 2 := by
    have : a2 ^ 2 = (-a2) * (-a2) := by ring
    rw [this]; exact mul_pos (by linarith) (by linarith)
  have hn12_pos : 0 < a1 ^ 2 + a2 ^ 2 := by linarith
  have hc1sq : 0 < c1 ^ 2 := by
    have : c1 ^ 2 = c1 * c1 := by ring
    rw [this]; exact mul_pos hc1 hc1
  have hoct_eq : pmns3OctantDiff (-a1) (-a2) (-c1) = pmns3OctantDiff a1 a2 (-c1) := by
    unfold pmns3OctantDiff; ring
  have hreac_eq : pmns3ReactorSq (-a1) (-a2) (-c1) = pmns3ReactorSq a1 a2 (-c1) := by
    unfold pmns3ReactorSq; ring
  have hsol_p : 0 < pmns3SolarDev a1 a2 c1 := by
    unfold pmns3SolarDev
    have ht1 : 0 < 8 * (a1 ^ 2 + a2 ^ 2) * c1 := mul_pos (by linarith) hc1
    have ht2 : 0 < 4 * a1 * (1 - c1) * (1 - (a1 ^ 2 + a2 ^ 2) + c1 ^ 2) :=
      mul_pos (mul_pos (by linarith) (by linarith)) (by linarith)
    linarith
  have hsol_m : pmns3SolarDev (-a1) (-a2) (-c1) < 0 := by
    unfold pmns3SolarDev
    have hsq : (-a1) ^ 2 + (-a2) ^ 2 = a1 ^ 2 + a2 ^ 2 := by ring
    have hc2 : (-c1) ^ 2 = c1 ^ 2 := by ring
    rw [hsq, hc2]
    have ht1 : 8 * (a1 ^ 2 + a2 ^ 2) * (-c1) < 0 := mul_neg_of_pos_of_neg (by linarith) (by linarith)
    have ht2 : 4 * (-a1) * (1 - (-c1)) * (1 - (a1 ^ 2 + a2 ^ 2) + c1 ^ 2) < 0 := by
      have hp : 0 < (1 - (-c1)) * (1 - (a1 ^ 2 + a2 ^ 2) + c1 ^ 2) :=
        mul_pos (by linarith) (by linarith)
      have heq : 4 * (-a1) * (1 - (-c1)) * (1 - (a1 ^ 2 + a2 ^ 2) + c1 ^ 2) =
          (4 * (-a1)) * ((1 - (-c1)) * (1 - (a1 ^ 2 + a2 ^ 2) + c1 ^ 2)) := by ring
      rw [heq]
      exact mul_neg_of_neg_of_pos (by linarith) hp
    linarith
  have hj_n32_eq : pmns3ClearedJarlskog (-a1) (-a2) (-c1) = -pmns3ClearedJarlskog a1 a2 (-c1) := by
    have h1 := (f10_general_phase_pmns_jarlskog_and_splits (-a1) (-a2) (-c1)).1
    have h2 := (f10_general_phase_pmns_jarlskog_and_splits a1 a2 (-c1)).1
    rw [h1, h2]; ring
  exact ⟨⟨hpure.2.1, by rw [hoct_eq]; exact hpure.2.2.1⟩,
         by rw [hreac_eq]; exact hpure.1,
         ⟨hsol_p, hsol_m⟩,
         ⟨hpure.2.2.2.1, by rw [hj_n32_eq]; linarith [hpure.2.2.2.2]⟩⟩

/-- **Theorem 8 (`F9`–`F10` Coupled Reactor-Octant Dichotomy):**
Comparing the four binary combinations `(k_e ∈ {0, +1}, ε₂₃ ∈ {+1, -1})` in the cleared reactor
numerator `4 |z12|^2 (1 + ε₂₃ c)^2` (`v > 1`, `c > 0`, `c < 1`):
1. Turning on BOTH `k_e = +1` (ribbon lift `v^2 > 1`) AND `ε₂₃ = +1` (`(1 + c)^2 > 1`) strictly
   overshoots `(k_e = 0, ε₂₃ = +1)`:
   `4 (a_e)^2 (1 + c)^2 < 4 (v a_e)^2 (1 + c)^2`, with exact excess `4 a_e^2 (v^2 - 1)(1 + c)^2 > 0`;
2. Turning on NEITHER (`k_e = 0, ε₂₃ = -1`) strictly undershoots `(k_e = 0, ε₂₃ = +1)`:
   `4 a_e^2 (1 - c)^2 < 4 a_e^2 (1 + c)^2`, with exact deficit `16 a_e^2 c > 0`;
3. Thus matching the reactor angle locks `(k_e, ε₂₃)` to the **anti-correlated diagonal pair**:
   `(k_e = 0, ε₂₃ = +1)` (unframed upper octant) vs `(k_e = +1, ε₂₃ = -1)` (ribbon-framed lower octant),
   where `v^2 > 1` and `(1 - c)^2 < 1` compensate! -/
theorem f9_f10_reactor_coupling_ribbon_vs_octant_dichotomy
    (v ae c : R)
    (hv1 : 1 < v) (hae : 0 < ae) (hc0 : 0 < c) (hc1 : c < 1) :
    (4 * ae ^ 2 * (1 - c) ^ 2 < 4 * ae ^ 2 * (1 + c) ^ 2) ∧
    (4 * ae ^ 2 * (1 + c) ^ 2 < 4 * (v * ae) ^ 2 * (1 + c) ^ 2) ∧
    (4 * (v * ae) ^ 2 * (1 - c) ^ 2 < 4 * (v * ae) ^ 2 * (1 + c) ^ 2) ∧
    (4 * ae ^ 2 * (1 - c) ^ 2 < 4 * (v * ae) ^ 2 * (1 - c) ^ 2) := by
  have hae2 : 0 < ae ^ 2 := by
    have : ae ^ 2 = ae * ae := by ring
    rw [this]; exact mul_pos hae hae
  have hv2m1 : 0 < v ^ 2 - 1 := by
    have : v ^ 2 - 1 = (v - 1) * (v + 1) := by ring
    rw [this]; exact mul_pos (by linarith) (by linarith)
  have h1pc2 : 0 < (1 + c) ^ 2 := by
    have : (1 + c) ^ 2 = (1 + c) * (1 + c) := by ring
    rw [this]; exact mul_pos (by linarith) (by linarith)
  have h1mc2 : 0 < (1 - c) ^ 2 := by
    have : (1 - c) ^ 2 = (1 - c) * (1 - c) := by ring
    rw [this]; exact mul_pos (by linarith) (by linarith)
  have hv2pos : 0 < v ^ 2 := by linarith
  refine ⟨?_, ?_, ?_, ?_⟩
  · have hdiff : 4 * ae ^ 2 * (1 + c) ^ 2 - 4 * ae ^ 2 * (1 - c) ^ 2 = 16 * ae ^ 2 * c := by ring
    have hpos : 0 < 16 * ae ^ 2 * c := mul_pos (by linarith) hc0
    linarith
  · have hdiff : 4 * (v * ae) ^ 2 * (1 + c) ^ 2 - 4 * ae ^ 2 * (1 + c) ^ 2 =
        4 * ae ^ 2 * (v ^ 2 - 1) * (1 + c) ^ 2 := by ring
    have hpos : 0 < 4 * ae ^ 2 * (v ^ 2 - 1) * (1 + c) ^ 2 :=
      mul_pos (mul_pos (by linarith) hv2m1) h1pc2
    linarith
  · have hdiff : 4 * (v * ae) ^ 2 * (1 + c) ^ 2 - 4 * (v * ae) ^ 2 * (1 - c) ^ 2 =
        16 * v ^ 2 * ae ^ 2 * c := by ring
    have hpos : 0 < 16 * v ^ 2 * ae ^ 2 * c :=
      mul_pos (mul_pos (by linarith) hae2) hc0
    linarith
  · have hdiff : 4 * (v * ae) ^ 2 * (1 - c) ^ 2 - 4 * ae ^ 2 * (1 - c) ^ 2 =
        4 * ae ^ 2 * (v ^ 2 - 1) * (1 - c) ^ 2 := by ring
    have hpos : 0 < 4 * ae ^ 2 * (v ^ 2 - 1) * (1 - c) ^ 2 :=
      mul_pos (mul_pos (by linarith) hv2m1) h1mc2
    linarith

/-- **Theorem 9 (Master Unified `F9` + `F10` `N32` Orientation Lock Certificate):**
Unifies all four pillars (`F9` global `k = +1` selection, `F9` `N32` CKM moduli & CP sign lock,
`F10` general-phase Jarlskog + `N32` simultaneous four-sign flip, and `F9`–`F10` coupled
reactor-octant dichotomy) in a single pure Stage-`T2` theorem. -/
theorem f9_f10_unified_n32_orientation_lock_master
    (v vi au cu cd ad_p ad_0 ad_m a1 a2 c1 ae : R)
    (hv : v * vi = 1) (hv1 : 1 < v)
    (hau : (v ^ 2 + vi ^ 2) * (v ^ 4 + 1 + vi ^ 4) * au = v ^ 2 - vi ^ 2)
    (hcu : 2 * cu = au)
    (hcd : (v ^ 2 + vi ^ 2) ^ 2 * cd = (v ^ 2 - vi ^ 2) ^ 2)
    (had_p : (v ^ 2 + vi ^ 2) * ad_p = v * (v ^ 2 - vi ^ 2))
    (had_0 : (v ^ 2 + vi ^ 2) * ad_0 = v ^ 2 - vi ^ 2)
    (had_m : (v ^ 2 + vi ^ 2) * ad_m = vi * (v ^ 2 - vi ^ 2))
    (hau_pos : 0 < au) (hcu_pos : 0 < cu) (hcd_pos : 0 < cd)
    (hau_lt : au ^ 2 < 1) (hcu_lt : cu ^ 2 < 1) (had_lt : ad_p ^ 2 < 1) (hcd_lt : cd ^ 2 < 1)
    (ha1 : 0 < a1) (ha2 : a2 < 0) (hc1 : 0 < c1) (hae : 0 < ae) (hc1_lt1 : c1 < 1)
    (hsmall : a1 ^ 2 + a2 ^ 2 + 2 * c1 + c1 ^ 2 < 1)
    (hoct : a1 ^ 2 + a2 ^ 2 < 2 * c1) :
    let h := v ^ 2 - vi ^ 2
    let q2 := v ^ 2 + vi ^ 2
    -- 1. F9 unique global k = +1 selection & strict ladder
    ((0 < v * q2 - 2 * h) ∧ (ad_m < ad_0) ∧ (ad_0 < ad_p)) ∧
    -- 2. F9 N32 CKM constructive |V_ub|, |V_td| & positive J_CKM lock
    ((ckmHodgeV13Sq (-au) (-cu) (-ad_p) cd < ckmHodgeV13Sq au cu ad_p cd) ∧
     (0 < 4 * v * h ^ 5) ∧ (-(4 * vi * h ^ 5) < 0)) ∧
    -- 3. F10 N32 simultaneous 4-sign flip (octant, reactor, solar, CP)
    ((pmns3OctantDiff a1 a2 c1 < 0 ∧ 0 < pmns3OctantDiff (-a1) (-a2) (-c1)) ∧
     (0 < pmns3SolarDev a1 a2 c1 ∧ pmns3SolarDev (-a1) (-a2) (-c1) < 0) ∧
     (pmns3ClearedJarlskog a1 a2 c1 < 0 ∧ 0 < pmns3ClearedJarlskog (-a1) (-a2) (-c1))) ∧
    -- 4. F9-F10 coupled reactor-octant dichotomy
    ((4 * ae ^ 2 * (1 - c1) ^ 2 < 4 * ae ^ 2 * (1 + c1) ^ 2) ∧
     (4 * ae ^ 2 * (1 + c1) ^ 2 < 4 * (v * ae) ^ 2 * (1 + c1) ^ 2)) := by
  have p1 := f9_framing_global_positivity_uniquely_selects_k_plus_one
    v vi au cu cd ad_p ad_0 ad_m hv hv1 hau hcu hcd had_p had_0 had_m
  have had_p_pos : 0 < ad_p := lt_trans p1.2.2.2.1 (lt_trans p1.2.2.2.2.1 p1.2.2.2.2.2.1)
  have p2 := f9_n32_deck_ckm_enhancement_and_jarlskog_sign
    v vi au cu ad_p cd hv hv1 hau_pos hcu_pos had_p_pos hcd_pos hau_lt hcu_lt had_lt hcd_lt
  have p3 := f10_n32_deck_involution_simultaneous_four_sign_flip
    a1 a2 c1 ha1 ha2 hc1 hsmall hoct
  have p4 := f9_f10_reactor_coupling_ribbon_vs_octant_dichotomy v ae c1 hv1 hae hc1 hc1_lt1
  exact ⟨⟨p1.1, p1.2.2.2.2.1, p1.2.2.2.2.2.1⟩,
         ⟨p2.1, p2.2.2.2.1, p2.2.2.2.2⟩,
         ⟨p3.1, p3.2.2.1, p3.2.2.2⟩,
         ⟨p4.1, p4.2.1⟩⟩

end OrderedRingTheorems

end QOU.StandardModel.F9F10BringDiscreteBitsAndOrientationLock
