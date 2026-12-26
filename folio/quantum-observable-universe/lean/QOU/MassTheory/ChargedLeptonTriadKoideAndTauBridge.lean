/-
Copyright (c) 2026 Quantum Observable Universe Project.
Released under the MIT license.

Wave 5 — Complete Charged-Lepton Triad `(m_e, m_μ, m_τ)`:
Non-Circular Koide `Q = 2/3` (`N5`), `m_τ/m_e` & `m_τ/m_μ` Exact Algebra,
Universal `(9, 6√3)` Sensitivity Lock, `q`-Deformed Koide Monotonicity & `Q_piv(q)` Exclusion,
and Correlated `μ–τ` Flavor-Non-Universal Residual Bridge.

Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` Lean 4 module:
  * 0 `sorry`, 0 custom axioms
  * 0 `[Field]`, 0 `ℝ`/`ℂ`/`ℚ`, 0 `Matrix`, 0 `Classical`, 0 `by_contra`, 0 `grind`
  * Prebuilt Mathlib imports ONLY (`Mathlib.Algebra.Order.Ring.Defs`,
    `Mathlib.Tactic.Ring`, `Mathlib.Tactic.Linarith`, `Mathlib.Tactic.NormNum`)
  * Honest zero-instance `§3b-cond` structure (`fake_retirements = 0`).

Companion dual-engine 115-dps FLINT + 105-dps mpmath + exact SymPy probe (85-dps witness):
  `computations/standard_model/charged_lepton_triad_koide_tau_probe.py`
  `computations/standard_model/charged-lepton-triad-koide-tau.witness.json`
-/

import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

set_option autoImplicit false

namespace QOU.MassTheory.ChargedLeptonTriadKoideAndTauBridge

/-! ## §0. Constructive Ordered-Ring Helpers & Algebraic Definitions -/

section Helpers

/-- Constructive left cancellation by a strictly positive factor in any strictly ordered ring. -/
private theorem pos_mul_cancel_left
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b c : R} (ha : 0 < a) (h : a * b = a * c) : b = c := by
  rcases lt_trichotomy b c with hlt | heq | hgt
  · exact absurd h (ne_of_lt (mul_lt_mul_of_pos_left hlt ha))
  · exact heq
  · exact absurd h.symm (ne_of_lt (mul_lt_mul_of_pos_left hgt ha))

/-- Constructive positivity of the right factor when `0 < a` and `0 < a * b`. -/
private theorem pos_of_mul_pos_left
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_trichotomy b 0 with hneg | hzero | hpos
  · have hmul : a * b < a * 0 := mul_lt_mul_of_pos_left hneg ha
    rw [mul_zero] at hmul
    exact absurd hab (not_lt_of_ge (le_of_lt hmul))
  · rw [hzero, mul_zero] at hab
    exact absurd hab (lt_irrefl 0)
  · exact hpos

/-- Constructive `a < b` from `0 ≤ a`, `0 < b`, and `a^2 < b^2` (no `Classical`). -/
private theorem lt_of_sq_lt_sq_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hb : 0 < b) (hsq : a ^ 2 < b ^ 2) : a < b := by
  have hsum : 0 < b + a := add_pos hb ha
  have hfac : 0 < (b + a) * (b - a) := by
    have heq : (b + a) * (b - a) = b ^ 2 - a ^ 2 := by ring
    linarith
  have hdiff : 0 < b - a := pos_of_mul_pos_left hsum hfac
  linarith

/-- Cleared Koide `Q = 2/3` quadratic in `s_τ`:
`koideQuad se sm st = st² - 4 (se + sm) st + (se² - 4 se sm + sm²)`. -/
def koideQuad {R : Type*} [CommRing R] (se sm st : R) : R :=
  st ^ 2 - 4 * (se + sm) * st + (se ^ 2 - 4 * se * sm + sm ^ 2)

/-- Cleared general deformed Koide quadratic `D (se² + sm² + st²) - N (se + sm + st)²`:
`deformedKoideQuad N D se sm st = (D - N) st² - 2 N (se + sm) st + (D (se² + sm²) - N (se + sm)²)`. -/
def deformedKoideQuad {R : Type*} [CommRing R] (N D se sm st : R) : R :=
  (D - N) * st ^ 2 - 2 * N * (se + sm) * st + (D * (se ^ 2 + sm ^ 2) - N * (se + sm) ^ 2)

/-- Exact discriminant of `deformedKoideQuad N D se sm` as a quadratic in `st`:
`4 D ((2 N - D) (se + sm)² + 2 (D - N) se sm)`. -/
def deformedKoideDisc {R : Type*} [CommRing R] (N D se sm : R) : R :=
  4 * D * ((2 * N - D) * (se + sm) ^ 2 + 2 * (D - N) * se * sm)

/-- Linear Koide sensitivity weight `W_k(s_k, e_1) = s_k (3 s_k - 2 e_1)`. -/
def koideWeight {R : Type*} [CommRing R] (sk e1 : R) : R :=
  sk * (3 * sk - 2 * e1)

/-- Pivotal `TL_3(q)` / `U_q(sl_2)` Koide numerator `N_piv(q) = (q² + 1)²`. -/
def pivotalN {R : Type*} [CommRing R] (q : R) : R :=
  (q ^ 2 + 1) ^ 2

/-- Pivotal `TL_3(q)` / `U_q(sl_2)` Koide denominator `D_piv(q) = 3 (q⁴ + 1)`. -/
def pivotalD {R : Type*} [CommRing R] (q : R) : R :=
  3 * (q ^ 4 + 1)

end Helpers

/-! ## §1. Pillar 1 — Exact Charged-Lepton Koide `Q = 2/3` Quad, `45°`-Cone Equivalence, & Heavy-Branch `11/3` Lower Bound -/

section Pillar1_KoideQuadAndCone

/-- **Theorem 1 (Exact Charged-Lepton Koide `Q = 2/3` Cone Equivalence, Discriminant, & `11/3` Heavy-Branch Lower Bound):**
Over ANY strictly ordered commutative ring `R`, for any positive root-masses `0 < se, sm`:
1. Exact three-way identity for the cleared Koide defect:
   `3 (se² + sm² + st²) - 2 (se + sm + st)² = ((se - sm)² + (sm - st)² + (st - se)²) - (se + sm + st)² = koideQuad se sm st`.
2. Exact discriminant factorization & positivity:
   `(-4 (se + sm))² - 4 * 1 * (se² - 4 se sm + sm²) = 12 (se² + 4 se sm + sm²) > 0`.
3. Positive Vieta product on the lepton hierarchy (`4 * se < sm`):
   `0 < se² - 4 se sm + sm²` (so both quadratic roots `s_τ^- < s_τ^+` are strictly positive).
4. **Universal `11/3` Heavy-Branch Lower Bound:** Whenever `koideQuad se sm st = 0` and
   `2 * (se + sm) < st` (the heavy tau branch), we have **`11 * (se + sm) < 3 * st`** unconditionally! -/
theorem charged_lepton_koide_cone_quadratic_and_discriminant
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {se sm st : R}
    (hse : 0 < se) (hsm : 0 < sm) :
    (3 * (se ^ 2 + sm ^ 2 + st ^ 2) - 2 * (se + sm + st) ^ 2 =
        ((se - sm) ^ 2 + (sm - st) ^ 2 + (st - se) ^ 2) - (se + sm + st) ^ 2 ∧
      3 * (se ^ 2 + sm ^ 2 + st ^ 2) - 2 * (se + sm + st) ^ 2 = koideQuad se sm st) ∧
    ((-4 * (se + sm)) ^ 2 - 4 * (se ^ 2 - 4 * se * sm + sm ^ 2) =
        12 * (se ^ 2 + 4 * se * sm + sm ^ 2) ∧
      0 < 12 * (se ^ 2 + 4 * se * sm + sm ^ 2)) ∧
    (4 * se < sm → 0 < se ^ 2 - 4 * se * sm + sm ^ 2) ∧
    (koideQuad se sm st = 0 → 2 * (se + sm) < st → 11 * (se + sm) < 3 * st) := by
  have hcone :
      3 * (se ^ 2 + sm ^ 2 + st ^ 2) - 2 * (se + sm + st) ^ 2 =
        ((se - sm) ^ 2 + (sm - st) ^ 2 + (st - se) ^ 2) - (se + sm + st) ^ 2 := by
    ring
  have hquad :
      3 * (se ^ 2 + sm ^ 2 + st ^ 2) - 2 * (se + sm + st) ^ 2 = koideQuad se sm st := by
    unfold koideQuad; ring
  have hdisc_eq :
      (-4 * (se + sm)) ^ 2 - 4 * (se ^ 2 - 4 * se * sm + sm ^ 2) =
        12 * (se ^ 2 + 4 * se * sm + sm ^ 2) := by
    ring
  have hse2 : 0 < se ^ 2 := by
    have h := mul_pos hse hse
    have e : se ^ 2 = se * se := by ring
    linarith
  have hsm2 : 0 < sm ^ 2 := by
    have h := mul_pos hsm hsm
    have e : sm ^ 2 = sm * sm := by ring
    linarith
  have hsesm : 0 < se * sm := mul_pos hse hsm
  have hdisc_pos : 0 < 12 * (se ^ 2 + 4 * se * sm + sm ^ 2) := by
    linarith
  have hvieta : 4 * se < sm → 0 < se ^ 2 - 4 * se * sm + sm ^ 2 := by
    intro h4
    have hsub : 0 < sm - 4 * se := by linarith
    have hm : 0 < sm * (sm - 4 * se) := mul_pos hsm hsub
    have heq : se ^ 2 - 4 * se * sm + sm ^ 2 = se ^ 2 + sm * (sm - 4 * se) := by ring
    linarith
  have h11 : koideQuad se sm st = 0 → 2 * (se + sm) < st → 11 * (se + sm) < 3 * st := by
    intro hP hheavy
    have hsq_eq :
        (3 * st - 6 * (se + sm)) ^ 2 - (5 * (se + sm)) ^ 2 =
          9 * koideQuad se sm st + 2 * (se ^ 2 + 29 * se * sm + sm ^ 2) := by
      unfold koideQuad; ring
    have hsq_lt : (5 * (se + sm)) ^ 2 < (3 * st - 6 * (se + sm)) ^ 2 := by
      rw [hP] at hsq_eq
      linarith
    have ha : 0 < 5 * (se + sm) := by linarith
    have hb : 0 < 3 * st - 6 * (se + sm) := by linarith
    have hlt := lt_of_sq_lt_sq_pos ha hb hsq_lt
    linarith
  exact ⟨⟨hcone, hquad⟩, ⟨hdisc_eq, hdisc_pos⟩, hvieta, h11⟩

end Pillar1_KoideQuadAndCone

/-! ## §2. Pillar 2 — Exact Elasticity Jacobian `(E_{τ,μ}, E_{τ,e}, E_{τ/μ, μ})` & Universal `(9, 6√3)` Sensitivity Lock -/

section Pillar2_ElasticityAndUniversalLock

/-- **Theorem 2 (Exact Cleared Koide Elasticity Jacobian, `m_τ/m_μ` Anti-Tilt, & `9/10 < E_{τ,μ} < 1` Bracket):**
Over ANY strictly ordered commutative ring `R`, for positive root-masses `0 < se, sm, st` with
`e1 = se + sm + st` and weights `W_k = koideWeight s_k e1`:
1. Exact polynomial identifications with the implicit Jacobian entries of `koideQuad`:
   `W_τ = st * (st - 2*se - 2*sm)`, `-W_μ = sm * (2*se + 2*st - sm)`, `-W_e = se * (2*sm + 2*st - se)`,
   and `W_e + W_μ + W_τ = koideQuad se sm st`.
2. On the heavy Koide manifold (`koideQuad se sm st = 0`, `2 * (se + sm) < st`, `se < sm`):
   - Exact cleared Euler sum rule: `W_τ = (-W_μ) + (-W_e)` with `0 < -W_e`, `0 < -W_μ`, `0 < W_τ`.
   - Strict sub-unity elasticity & `m_τ/m_μ` anti-tilt: `0 < -W_μ < W_τ`, so `0 < E_{τ,μ} < 1` and
     `E_{τ/μ, μ} = E_{τ,μ} - 1 = -E_{τ,e} < 0` (opposite sign to `m_μ/m_e` shift!).
   - Sharp charged-lepton bracket (`14 * se < sm`, covering `m_μ/m_e > 196`):
     **`9 * W_τ < 10 * (-W_μ)`** (so `9/10 < E_{τ,μ} < 1` and `-1/10 < E_{τ/μ, μ} < 0`, suppressing
     `m_τ/m_μ` drift by `> 10×` relative to `m_μ/m_e`!). -/
theorem koide_elasticity_jacobian_and_ratio_antitilt
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {se sm st : R}
    (hse : 0 < se) (hsm : 0 < sm) (hst : 0 < st)
    (hord : se < sm)
    (hP : koideQuad se sm st = 0)
    (hheavy : 2 * (se + sm) < st) :
    let e1 := se + sm + st
    let We := koideWeight se e1
    let Wmu := koideWeight sm e1
    let Wtau := koideWeight st e1
    (Wtau = st * (st - 2 * se - 2 * sm) ∧
     -Wmu = sm * (2 * se + 2 * st - sm) ∧
     -We = se * (2 * sm + 2 * st - se) ∧
     We + Wmu + Wtau = koideQuad se sm st) ∧
    (Wtau = (-Wmu) + (-We) ∧ 0 < -We ∧ 0 < -Wmu ∧ 0 < Wtau ∧ -Wmu < Wtau) ∧
    (14 * se < sm → 9 * Wtau < 10 * (-Wmu)) := by
  intro e1 We Wmu Wtau
  have hWt : Wtau = st * (st - 2 * se - 2 * sm) := by
    dsimp only [Wtau, e1, koideWeight]; ring
  have hWm : -Wmu = sm * (2 * se + 2 * st - sm) := by
    dsimp only [Wmu, e1, koideWeight]; ring
  have hWe : -We = se * (2 * sm + 2 * st - se) := by
    dsimp only [We, e1, koideWeight]; ring
  have hsum : We + Wmu + Wtau = koideQuad se sm st := by
    dsimp only [We, Wmu, Wtau, e1, koideWeight, koideQuad]; ring
  have heuler : Wtau = (-Wmu) + (-We) := by linarith
  have hWt_pos : 0 < Wtau := by
    rw [hWt]
    exact mul_pos hst (by linarith)
  have hWm_pos : 0 < -Wmu := by
    rw [hWm]
    exact mul_pos hsm (by linarith)
  have hWe_pos : 0 < -We := by
    rw [hWe]
    exact mul_pos hse (by linarith)
  have hsub_unit : -Wmu < Wtau := by linarith
  have hbracket : 14 * se < sm → 9 * Wtau < 10 * (-Wmu) := by
    intro h14
    have h11 : 11 * (se + sm) < 3 * st :=
      (charged_lepton_koide_cone_quadratic_and_discriminant hse hsm).2.2.2 hP hheavy
    have hu_pos : 0 < sm - 14 * se := by linarith
    have hm9_pos : 0 < sm - 9 * se := by linarith
    have hgap_pos : 0 < 3 * st - 11 * (se + sm) := by linarith
    have ht1 : 0 < (sm - 9 * se) * (3 * st - 11 * (se + sm)) := mul_pos hm9_pos hgap_pos
    have hse2 : 0 < se ^ 2 := by
      have h := mul_pos hse hse
      have e : se ^ 2 = se * se := by ring
      linarith
    have hseu : 0 < se * (sm - 14 * se) := mul_pos hse hu_pos
    have hu2 : 0 < (sm - 14 * se) ^ 2 := by
      have h := mul_pos hu_pos hu_pos
      have e : (sm - 14 * se) ^ 2 = (sm - 14 * se) * (sm - 14 * se) := by ring
      linarith
    have hid :
        3 * (10 * (-Wmu) - 9 * Wtau) =
          -27 * koideQuad se sm st +
          2 * (sm - 9 * se) * (3 * st - 11 * (se + sm)) +
          (417 * se ^ 2 + 308 * se * (sm - 14 * se) + 19 * (sm - 14 * se) ^ 2) := by
      rw [hWt, hWm]
      unfold koideQuad
      ring
    rw [hP] at hid
    linarith
  exact ⟨⟨hWt, hWm, hWe, hsum⟩, ⟨heuler, hWe_pos, hWm_pos, hWt_pos, hsub_unit⟩, hbracket⟩

/-- **Theorem 3 (Universal `(9, 6√3)` Koide-to-Tau Sensitivity Lock over Every Ordered Ring):**
For EVERY distinct strictly positive heavy-branch Koide triple (`0 < se < sm`, `0 < st`,
`koideQuad se sm st = 0`, `2 * (se + sm) < st`), letting `e1 = se + sm + st` and
`W_τ = koideWeight st e1`:
1. Exact universal lower-bound polynomial identity:
   `3 * e1^2 - 9 * W_τ = -6 * koideQuad se sm st + 9 * (se - sm)^2`.
2. Exact universal upper-bound quartic identity:
   `12 * W_τ^2 - e1^4 = koideQuad se sm st * (11 * st^2 - 8 * (se + sm) * st - se^2 + 64 * se * sm - sm^2) + 36 * se * sm * (2 * (se + sm) * (3 * st - 11 * (se + sm)) + 20 * se^2 + 51 * se * sm + 20 * sm^2)`.
3. **Universal Two-Sided Sensitivity Lock:**
   **`9 * W_τ < 3 * e1^2`** AND **`(3 * e1^2)^2 < 108 * W_τ^2`**
   (i.e. `9 < ∂(ln m_τ)/∂Q < 6√3 ≈ 10.3923` unconditionally across the entire positive Koide manifold!). -/
theorem koide_universal_nine_to_six_sqrt3_sensitivity_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {se sm st : R}
    (hse : 0 < se) (hsm : 0 < sm)
    (hneq : se < sm)
    (hP : koideQuad se sm st = 0)
    (hheavy : 2 * (se + sm) < st) :
    let e1 := se + sm + st
    let Wtau := koideWeight st e1
    (3 * e1 ^ 2 - 9 * Wtau = -6 * koideQuad se sm st + 9 * (se - sm) ^ 2) ∧
    (12 * Wtau ^ 2 - e1 ^ 4 =
        koideQuad se sm st * (11 * st ^ 2 - 8 * (se + sm) * st - se ^ 2 + 64 * se * sm - sm ^ 2) +
        36 * se * sm * (2 * (se + sm) * (3 * st - 11 * (se + sm)) +
          20 * se ^ 2 + 51 * se * sm + 20 * sm ^ 2)) ∧
    9 * Wtau < 3 * e1 ^ 2 ∧
    (3 * e1 ^ 2) ^ 2 < 108 * Wtau ^ 2 := by
  intro e1 Wtau
  have hlow_id : 3 * e1 ^ 2 - 9 * Wtau = -6 * koideQuad se sm st + 9 * (se - sm) ^ 2 := by
    dsimp only [e1, Wtau, koideWeight, koideQuad]; ring
  have hhigh_id :
      12 * Wtau ^ 2 - e1 ^ 4 =
        koideQuad se sm st * (11 * st ^ 2 - 8 * (se + sm) * st - se ^ 2 + 64 * se * sm - sm ^ 2) +
        36 * se * sm * (2 * (se + sm) * (3 * st - 11 * (se + sm)) +
          20 * se ^ 2 + 51 * se * sm + 20 * sm ^ 2) := by
    dsimp only [e1, Wtau, koideWeight, koideQuad]; ring
  have hdiff_pos : 0 < sm - se := by linarith
  have hdiff_sq : 0 < (se - sm) ^ 2 := by
    have h := mul_pos hdiff_pos hdiff_pos
    have e : (se - sm) ^ 2 = (sm - se) * (sm - se) := by ring
    linarith
  have hlow : 9 * Wtau < 3 * e1 ^ 2 := by
    rw [hP] at hlow_id
    linarith
  have h11 : 11 * (se + sm) < 3 * st :=
    (charged_lepton_koide_cone_quadratic_and_discriminant hse hsm).2.2.2 hP hheavy
  have hsesm : 0 < se * sm := mul_pos hse hsm
  have hse2 : 0 < se ^ 2 := by
    have h := mul_pos hse hse
    have e : se ^ 2 = se * se := by ring
    linarith
  have hsm2 : 0 < sm ^ 2 := by
    have h := mul_pos hsm hsm
    have e : sm ^ 2 = sm * sm := by ring
    linarith
  have hprod1 : 0 < (se + sm) * (3 * st - 11 * (se + sm)) :=
    mul_pos (by linarith) (by linarith)
  have hinner :
      0 < 2 * (se + sm) * (3 * st - 11 * (se + sm)) +
          20 * se ^ 2 + 51 * se * sm + 20 * sm ^ 2 := by
    linarith
  have hterm : 0 < (36 * se * sm) *
      (2 * (se + sm) * (3 * st - 11 * (se + sm)) +
        20 * se ^ 2 + 51 * se * sm + 20 * sm ^ 2) :=
    mul_pos (by linarith) hinner
  have h12 : e1 ^ 4 < 12 * Wtau ^ 2 := by
    rw [hP] at hhigh_id
    have heq : 36 * se * sm *
        (2 * (se + sm) * (3 * st - 11 * (se + sm)) +
          20 * se ^ 2 + 51 * se * sm + 20 * sm ^ 2) =
        (36 * se * sm) *
        (2 * (se + sm) * (3 * st - 11 * (se + sm)) +
          20 * se ^ 2 + 51 * se * sm + 20 * sm ^ 2) := by ring
    linarith
  have hhigh : (3 * e1 ^ 2) ^ 2 < 108 * Wtau ^ 2 := by
    have heq : (3 * e1 ^ 2) ^ 2 = 9 * e1 ^ 4 := by ring
    linarith
  exact ⟨hlow_id, hhigh_id, hlow, hhigh⟩

end Pillar2_ElasticityAndUniversalLock

/-! ## §3. Pillar 3 — General `q`-Deformed Koide `Q = N/D` Window, Strict Monotonicity, & `Q_piv(q)` Exclusion -/

section Pillar3_DeformedKoideAndPivotalExclusion

/-- **Theorem 4 (General `Q = N/D` Deformed Koide Discriminant, Real-Branch Window `[1/2, 1)`, & Boundary Obstructions):**
Over ANY strictly ordered commutative ring `R`, for any `N, D, se, sm, st : R`:
1. Exact quadratic & discriminant identities:
   `D * (se² + sm² + st²) - N * (se + sm + st)² = deformedKoideQuad N D se sm st`, and
   `(-2 * N * (se + sm))² - 4 * (D - N) * (D * (se² + sm²) - N * (se + sm)²) = deformedKoideDisc N D se sm`.
2. **Real-Branch Existence Window (`1/2 ≤ Q < 1`):** whenever `0 < D`, `D ≤ 2 * N`, `N < D`,
   `0 < se`, `0 < sm`, we have `0 < D - N` and `0 < deformedKoideDisc N D se sm`.
3. **`Q = 1` Positive-Cone Obstruction (`N = D > 0`):**
   `deformedKoideQuad D D se sm st = -2 * D * (se * sm + sm * st + st * se) < 0` on `se, sm, st > 0`.
4. **`Q = 1/3` Crystal Obstruction (`D = 3 * N`, `N > 0`):**
   `deformedKoideDisc N (3 * N) se sm = -12 * N² * (se - sm)² < 0` whenever `se ≠ sm` (zero real
   roots off the equal-mass locus). -/
theorem deformed_koide_discriminant_and_boundary_obstructions
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (N D se sm st : R) :
    (D * (se ^ 2 + sm ^ 2 + st ^ 2) - N * (se + sm + st) ^ 2 = deformedKoideQuad N D se sm st ∧
      (-2 * N * (se + sm)) ^ 2 - 4 * (D - N) * (D * (se ^ 2 + sm ^ 2) - N * (se + sm) ^ 2) =
        deformedKoideDisc N D se sm) ∧
    (0 < D → D ≤ 2 * N → N < D → 0 < se → 0 < sm →
      0 < D - N ∧ 0 < deformedKoideDisc N D se sm) ∧
    (0 < D → 0 < se → 0 < sm → 0 < st → deformedKoideQuad D D se sm st < 0) ∧
    (0 < N → se ≠ sm → deformedKoideDisc N (3 * N) se sm < 0) := by
  have hq : D * (se ^ 2 + sm ^ 2 + st ^ 2) - N * (se + sm + st) ^ 2 =
      deformedKoideQuad N D se sm st := by
    unfold deformedKoideQuad; ring
  have hd : (-2 * N * (se + sm)) ^ 2 - 4 * (D - N) * (D * (se ^ 2 + sm ^ 2) - N * (se + sm) ^ 2) =
      deformedKoideDisc N D se sm := by
    unfold deformedKoideDisc; ring
  have hwin : 0 < D → D ≤ 2 * N → N < D → 0 < se → 0 < sm →
      0 < D - N ∧ 0 < deformedKoideDisc N D se sm := by
    intro hD h2N hND hse hsm
    have hDN : 0 < D - N := by linarith
    have hsesm : 0 < se * sm := mul_pos hse hsm
    have hsq_nonneg : 0 ≤ (se + sm) ^ 2 := by
      have h := mul_pos (add_pos hse hsm) (add_pos hse hsm)
      have e : (se + sm) ^ 2 = (se + sm) * (se + sm) := by ring
      linarith
    have hterm1 : 0 ≤ (2 * N - D) * (se + sm) ^ 2 :=
      mul_nonneg (by linarith) hsq_nonneg
    have hterm2 : 0 < 2 * (D - N) * se * sm := by
      have h1 : 0 < (2 * (D - N)) * (se * sm) := mul_pos (by linarith) hsesm
      have e : 2 * (D - N) * se * sm = (2 * (D - N)) * (se * sm) := by ring
      linarith
    have hinner : 0 < (2 * N - D) * (se + sm) ^ 2 + 2 * (D - N) * se * sm := by linarith
    have hdisc_pos : 0 < deformedKoideDisc N D se sm := by
      unfold deformedKoideDisc
      exact mul_pos (by linarith) hinner
    exact ⟨hDN, hdisc_pos⟩
  have hq1 : 0 < D → 0 < se → 0 < sm → 0 < st → deformedKoideQuad D D se sm st < 0 := by
    intro hD hse hsm hst
    have hid : deformedKoideQuad D D se sm st = -(2 * D * (se * sm + sm * st + st * se)) := by
      unfold deformedKoideQuad; ring
    have hpos : 0 < (2 * D) * (se * sm + sm * st + st * se) :=
      mul_pos (by linarith) (by
        have h1 := mul_pos hse hsm
        have h2 := mul_pos hsm hst
        have h3 := mul_pos hst hse
        linarith)
    have heq : 2 * D * (se * sm + sm * st + st * se) = (2 * D) * (se * sm + sm * st + st * se) := by ring
    linarith
  have hq13 : 0 < N → se ≠ sm → deformedKoideDisc N (3 * N) se sm < 0 := by
    intro hN hne
    have hid : deformedKoideDisc N (3 * N) se sm = -(12 * N ^ 2 * (se - sm) ^ 2) := by
      unfold deformedKoideDisc; ring
    have hN2 : 0 < N ^ 2 := by
      have h := mul_pos hN hN
      have e : N ^ 2 = N * N := by ring
      linarith
    have hd2 : 0 < (se - sm) ^ 2 := by
      rcases lt_trichotomy se sm with hlt | heq | hgt
      · have h := mul_pos (show 0 < sm - se by linarith) (show 0 < sm - se by linarith)
        have e : (se - sm) ^ 2 = (sm - se) * (sm - se) := by ring
        linarith
      · exact absurd heq hne
      · have h := mul_pos (show 0 < se - sm by linarith) (show 0 < se - sm by linarith)
        have e : (se - sm) ^ 2 = (se - sm) * (se - sm) := by ring
        linarith
    have hprod : 0 < (12 * N ^ 2) * (se - sm) ^ 2 := mul_pos (by linarith) hd2
    have heq : 12 * N ^ 2 * (se - sm) ^ 2 = (12 * N ^ 2) * (se - sm) ^ 2 := by ring
    linarith
  exact ⟨⟨hq, hd⟩, hwin, hq1, hq13⟩

/-- **Theorem 5 (Exact Heavy-Branch Strict Monotonicity in `Q = N/D` over Every Ordered Ring):**
For ANY `Q_1 = N_1/D_1 < Q_2 = N_2/D_2 < 1` (`0 < D_1, D_2`, `N_1 < D_1`, `N_2 < D_2`,
`N_1 * D_2 < N_2 * D_1`), positive `(se, sm)`, and positive heavy-branch roots `s1, s2 > 0`
solving `deformedKoideQuad N_i D_i se sm s_i = 0` with `(D_i - N_i) * s_i > N_i * (se + sm)`:
**`s1 < s2`** and **`s1 ^ 2 < s2 ^ 2`** strictly!
(Zero square roots, zero `[Field]`, zero `Classical`.) -/
theorem deformed_koide_heavy_branch_strict_monotonicity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {N1 D1 N2 D2 se sm s1 s2 : R}
    (hD2 : 0 < D2)
    (hND1 : N1 < D1) (hND2 : N2 < D2)
    (hQlt : N1 * D2 < N2 * D1)
    (hse : 0 < se) (hsm : 0 < sm)
    (hs1 : 0 < s1) (hs2 : 0 < s2)
    (hroot1 : deformedKoideQuad N1 D1 se sm s1 = 0)
    (hroot2 : deformedKoideQuad N2 D2 se sm s2 = 0)
    (hheavy1 : N1 * (se + sm) < (D1 - N1) * s1)
    (hheavy2 : N2 * (se + sm) < (D2 - N2) * s2) :
    s1 < s2 ∧ s1 ^ 2 < s2 ^ 2 := by
  have hDN1 : 0 < D1 - N1 := by linarith
  have hDN2 : 0 < D2 - N2 := by linarith
  -- Step 1: vertex ordering forces `(D1 - N1) * s2 > N1 * (se + sm)`
  have hv_id :
      (D2 - N2) * ((D1 - N1) * s2 - N1 * (se + sm)) =
        (D1 - N1) * ((D2 - N2) * s2 - N2 * (se + sm)) +
        (D1 * N2 - D2 * N1) * (se + sm) := by ring
  have hv_pos : 0 < (D2 - N2) * ((D1 - N1) * s2 - N1 * (se + sm)) := by
    have t1 : 0 < (D1 - N1) * ((D2 - N2) * s2 - N2 * (se + sm)) :=
      mul_pos hDN1 (by linarith)
    have t2 : 0 < (D1 * N2 - D2 * N1) * (se + sm) :=
      mul_pos (by linarith) (by linarith)
    linarith
  have hheavy1_at_s2 : N1 * (se + sm) < (D1 - N1) * s2 := by
    have h := pos_of_mul_pos_left hDN2 hv_pos
    linarith
  -- Step 2: `D2 * P1(s2) = (N2*D1 - N1*D2) * (se + sm + s2)^2 > 0`
  have hval_id :
      D2 * deformedKoideQuad N1 D1 se sm s2 - D1 * deformedKoideQuad N2 D2 se sm s2 =
        (N2 * D1 - N1 * D2) * (se + sm + s2) ^ 2 := by
    unfold deformedKoideQuad; ring
  have he12_sq : 0 < (se + sm + s2) ^ 2 := by
    have h := mul_pos (show 0 < se + sm + s2 by linarith) (show 0 < se + sm + s2 by linarith)
    have e : (se + sm + s2) ^ 2 = (se + sm + s2) * (se + sm + s2) := by ring
    linarith
  have hD2P1_pos : 0 < D2 * deformedKoideQuad N1 D1 se sm s2 := by
    rw [hroot2] at hval_id
    have hrhs : 0 < (N2 * D1 - N1 * D2) * (se + sm + s2) ^ 2 :=
      mul_pos (by linarith) he12_sq
    linarith
  have hP1_s2_pos : 0 < deformedKoideQuad N1 D1 se sm s2 :=
    pos_of_mul_pos_left hD2 hD2P1_pos
  -- Step 3: parabola difference `P1(s2) - P1(s1) = (s2 - s1) * ((D1 - N1)*(s2 + s1) - 2*N1*(se + sm))`
  have hdiff_id :
      deformedKoideQuad N1 D1 se sm s2 - deformedKoideQuad N1 D1 se sm s1 =
        ((D1 - N1) * (s2 + s1) - 2 * N1 * (se + sm)) * (s2 - s1) := by
    unfold deformedKoideQuad; ring
  have hfac_pos : 0 < (D1 - N1) * (s2 + s1) - 2 * N1 * (se + sm) := by
    have heq :
        (D1 - N1) * (s2 + s1) - 2 * N1 * (se + sm) =
          ((D1 - N1) * s2 - N1 * (se + sm)) + ((D1 - N1) * s1 - N1 * (se + sm)) := by ring
    linarith
  have hprod_pos : 0 < ((D1 - N1) * (s2 + s1) - 2 * N1 * (se + sm)) * (s2 - s1) := by
    rw [hroot1] at hdiff_id
    linarith
  have hs12 : s1 < s2 := by
    have h := pos_of_mul_pos_left hfac_pos hprod_pos
    linarith
  have hsq : s1 ^ 2 < s2 ^ 2 := by
    have hp : 0 < (s2 + s1) * (s2 - s1) := mul_pos (add_pos hs2 hs1) (by linarith)
    have heq : s2 ^ 2 - s1 ^ 2 = (s2 + s1) * (s2 - s1) := by ring
    linarith
  exact ⟨hs12, hsq⟩

/-- **Theorem 6 (Pivotal `TL_3(q)` / `U_q(sl_2)` Koide `Q_piv(q)` Exact `h`-Factorization, Strict Mass Deficit, & `> 5/1000` Quantitative Exclusion):**
Over ANY strictly ordered commutative ring `R`, for `q, qi` with `q * qi = 1` and `h = q - qi`:
1. Exact `h`-factorization: `2 * pivotalD q - 3 * pivotalN q = 3 * (q^2 - 1)^2`,
   `qi^2 * (q^2 - 1)^2 = h^2`, `qi^2 * (q^4 + 1) = h^2 + 2`, and `pivotalD q - pivotalN q = 2 * (q^4 - q^2 + 1)`.
2. For EVERY `q > 1` with `2 * q < 3` (hyperbolic window covering `q_0 ≈ 1.11`):
   - `1/2 < Q_piv(q) < 2/3 < 1` (real heavy branch exists with strictly positive discriminant).
   - By Theorem 5, any heavy-branch root `s_piv > 0` of `Q_piv(q)` lies strictly below the exact
     `Q = 2/3` heavy-branch root `s_k > 0`: **`s_piv < s_k`** and **`s_piv^2 < s_k^2`**!
3. **Quantitative `O(h²)` Deficit Bound (`11 < 10 * q`, covering `q_0 ≈ 1.1103`):**
   **`15 * pivotalD q < 1000 * (2 * pivotalD q - 3 * pivotalN q)`**, i.e.
   `2/3 - Q_piv(q) > 5/1000 = 0.005` (which, combined with Theorem 3's `∂(ln m_τ)/∂Q > 9`, forces
   a downward `m_τ` displacement exceeding `4.5%` — exact nonlinear value `-6.85% = -121.74 MeV`,
   `-1,352σ` from PDG 2024!). -/
theorem pivotal_q_koide_strict_deficit_and_h_factorization
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi se sm s_piv s_k : R}
    (hqi : q * qi = 1)
    (hq1 : 1 < q) (hqhi : 2 * q < 3)
    (hse : 0 < se) (hsm : 0 < sm) :
    let h := q - qi
    (2 * pivotalD q - 3 * pivotalN q = 3 * (q ^ 2 - 1) ^ 2 ∧
      qi ^ 2 * (q ^ 2 - 1) ^ 2 = h ^ 2 ∧
      qi ^ 2 * (q ^ 4 + 1) = h ^ 2 + 2 ∧
      pivotalD q - pivotalN q = 2 * (q ^ 4 - q ^ 2 + 1)) ∧
    (0 < pivotalD q ∧ pivotalN q < pivotalD q ∧ pivotalD q < 2 * pivotalN q ∧
      3 * pivotalN q < 2 * pivotalD q ∧
      0 < deformedKoideDisc (pivotalN q) (pivotalD q) se sm) ∧
    (0 < s_piv → 0 < s_k →
      deformedKoideQuad (pivotalN q) (pivotalD q) se sm s_piv = 0 →
      koideQuad se sm s_k = 0 →
      pivotalN q * (se + sm) < (pivotalD q - pivotalN q) * s_piv →
      2 * (se + sm) < s_k →
      s_piv < s_k ∧ s_piv ^ 2 < s_k ^ 2) ∧
    (11 < 10 * q → 15 * pivotalD q < 1000 * (2 * pivotalD q - 3 * pivotalN q)) := by
  intro h
  have hq2i2 : q ^ 2 * qi ^ 2 = 1 := by
    have e : q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
    rw [e, hqi]; ring
  have hid1 : 2 * pivotalD q - 3 * pivotalN q = 3 * (q ^ 2 - 1) ^ 2 := by
    unfold pivotalD pivotalN; ring
  have hid2 : qi ^ 2 * (q ^ 2 - 1) ^ 2 = h ^ 2 := by
    have heq : qi ^ 2 * (q ^ 2 - 1) ^ 2 - h ^ 2 =
        (q ^ 2 * qi ^ 2 - 1) * (q ^ 2 - 2) + 2 * (q * qi - 1) := by
      dsimp only [h]; ring
    rw [hq2i2, hqi] at heq
    linarith
  have hid3 : qi ^ 2 * (q ^ 4 + 1) = h ^ 2 + 2 := by
    have heq : qi ^ 2 * (q ^ 4 + 1) - (h ^ 2 + 2) =
        (q ^ 2 * qi ^ 2 - 1) * q ^ 2 + 2 * (q * qi - 1) := by
      dsimp only [h]; ring
    rw [hq2i2, hqi] at heq
    linarith
  have hid4 : pivotalD q - pivotalN q = 2 * (q ^ 4 - q ^ 2 + 1) := by
    unfold pivotalD pivotalN; ring
  have hqpos : 0 < q := by linarith
  have hq2 : 1 < q ^ 2 := by
    have h := mul_pos (show 0 < q - 1 by linarith) (show 0 < q + 1 by linarith)
    have e : q ^ 2 - 1 = (q - 1) * (q + 1) := by ring
    linarith
  have hq4 : 1 < q ^ 4 := by
    have h := mul_pos (show 0 < q ^ 2 - 1 by linarith) (show 0 < q ^ 2 + 1 by linarith)
    have e : q ^ 4 - 1 = (q ^ 2 - 1) * (q ^ 2 + 1) := by ring
    linarith
  have hDpos : 0 < pivotalD q := by unfold pivotalD; linarith
  have hND : pivotalN q < pivotalD q := by
    have hsq : 0 < (q ^ 2 - 1) ^ 2 := by
      have h := mul_pos (show 0 < q ^ 2 - 1 by linarith) (show 0 < q ^ 2 - 1 by linarith)
      have e : (q ^ 2 - 1) ^ 2 = (q ^ 2 - 1) * (q ^ 2 - 1) := by ring
      linarith
    have heq : pivotalD q - pivotalN q = 2 * ((q ^ 2 - 1) ^ 2 + q ^ 2) := by
      unfold pivotalD pivotalN; ring
    linarith
  have h2ND : pivotalD q < 2 * pivotalN q := by
    -- `2 N - D = -q^4 + 4 q^2 - 1`; for `1 < q < 3/2`, `1 < q^2 < 9/4` so `(q^2 - 1) < 5/4`
    have hq2_hi : 4 * q ^ 2 < 9 := by
      have h := mul_pos (show 0 < 3 - 2 * q by linarith) (show 0 < 3 + 2 * q by linarith)
      have e : 9 - 4 * q ^ 2 = (3 - 2 * q) * (3 + 2 * q) := by ring
      linarith
    have hsq_hi : (4 * q ^ 2 - 4) ^ 2 < 25 := by
      have ha : 0 < 4 * q ^ 2 - 4 := by linarith
      have hb : 0 < 5 - (4 * q ^ 2 - 4) := by linarith
      have hc : 0 < 5 + (4 * q ^ 2 - 4) := by linarith
      have hp := mul_pos hb hc
      have e : 25 - (4 * q ^ 2 - 4) ^ 2 = (5 - (4 * q ^ 2 - 4)) * (5 + (4 * q ^ 2 - 4)) := by ring
      linarith
    have heq : 16 * (2 * pivotalN q - pivotalD q) = 32 * q ^ 2 - (4 * q ^ 2 - 4) ^ 2 := by
      unfold pivotalN pivotalD; ring
    linarith
  have h3N2D : 3 * pivotalN q < 2 * pivotalD q := by
    have hsq : 0 < (q ^ 2 - 1) ^ 2 := by
      have h := mul_pos (show 0 < q ^ 2 - 1 by linarith) (show 0 < q ^ 2 - 1 by linarith)
      have e : (q ^ 2 - 1) ^ 2 = (q ^ 2 - 1) * (q ^ 2 - 1) := by ring
      linarith
    linarith
  have hdisc_pos : 0 < deformedKoideDisc (pivotalN q) (pivotalD q) se sm :=
    ((deformed_koide_discriminant_and_boundary_obstructions (pivotalN q) (pivotalD q) se sm 0).2.1
      hDpos (le_of_lt h2ND) hND hse hsm).2
  have hmono :
      0 < s_piv → 0 < s_k →
      deformedKoideQuad (pivotalN q) (pivotalD q) se sm s_piv = 0 →
      koideQuad se sm s_k = 0 →
      pivotalN q * (se + sm) < (pivotalD q - pivotalN q) * s_piv →
      2 * (se + sm) < s_k →
      s_piv < s_k ∧ s_piv ^ 2 < s_k ^ 2 := by
    intro hsp hsk hrp hrk hhp hhk
    have hrk' : deformedKoideQuad 2 3 se sm s_k = 0 := by
      have heq : deformedKoideQuad 2 3 se sm s_k = koideQuad se sm s_k := by
        unfold deformedKoideQuad koideQuad; ring
      linarith
    have hhk' : (2 : R) * (se + sm) < (3 - 2) * s_k := by linarith
    exact deformed_koide_heavy_branch_strict_monotonicity
      (by norm_num) hND (by norm_num) (by linarith) hse hsm hsp hsk hrp hrk' hhp hhk'
  have hquant : 11 < 10 * q → 15 * pivotalD q < 1000 * (2 * pivotalD q - 3 * pivotalN q) := by
    intro h11
    have hv : 0 < 10 * q - 11 := by linarith
    have hv2 : 0 < (10 * q - 11) ^ 2 := by
      have h := mul_pos hv hv
      have e : (10 * q - 11) ^ 2 = (10 * q - 11) * (10 * q - 11) := by ring
      linarith
    have hv3 : 0 < (10 * q - 11) ^ 3 := by
      have h := mul_pos hv2 hv
      have e : (10 * q - 11) ^ 3 = (10 * q - 11) ^ 2 * (10 * q - 11) := by ring
      linarith
    have hv4 : 0 < (10 * q - 11) ^ 4 := by
      have h := mul_pos hv2 hv2
      have e : (10 * q - 11) ^ 4 = (10 * q - 11) ^ 2 * (10 * q - 11) ^ 2 := by ring
      linarith
    have hpoly :
        10000 * (1000 * (2 * pivotalD q - 3 * pivotalN q) - 15 * pivotalD q) =
          3 * (985 * (10 * q - 11) ^ 4 + 43340 * (10 * q - 11) ^ 3 +
               515110 * (10 * q - 11) ^ 2 + 844140 * (10 * q - 11) + 71385) := by
      unfold pivotalD pivotalN; ring
    linarith
  exact ⟨⟨hid1, hid2, hid3, hid4⟩, ⟨hDpos, hND, h2ND, h3N2D, hdisc_pos⟩, hmono, hquant⟩

end Pillar3_DeformedKoideAndPivotalExclusion

/-! ## §4. Pillar 4 — Flavor-Non-Universal Rank-2 Residual Decomposition & Zero-Instance `§3b-cond` Premise -/

section Pillar4_ResidualDecompositionAndOpenPremise

/-- **Theorem 7 (Exact Charged-Lepton Flavor-Non-Universal Rank-2 Residual Decomposition over `[CommRing R]`):**
For ANY fractional mass shifts `(ε_e, ε_μ, ε_τ)` and uniform rescaling `c` around an exact Koide
triple (`koideQuad se sm st = 0`), with `e1 = se + sm + st`, `d_μ = ε_μ - ε_e`, `d_τ = ε_τ - ε_e`,
and linear Koide response `δQ_lin(ε_e, ε_μ, ε_τ) = W_e ε_e + W_μ ε_μ + W_τ ε_τ`:
1. **Exact Uniform Scale Invariance:** shifting `(ε_e, ε_μ, ε_τ) ↦ (ε_e + c, ε_μ + c, ε_τ + c)`
   leaves `d_μ`, `d_τ`, `ε_τ - ε_μ`, AND `δQ_lin` identically invariant!
2. **Exact Tangent/Normal Decomposition:** `δQ_lin(ε_e, ε_μ, ε_τ) = W_μ * d_μ + W_τ * d_τ`.
3. **Correlated `μ–τ` Koide-Preserving Channel:** Whenever `W_μ * d_μ + W_τ * d_τ = 0` (`δQ_lin = 0`),
   we have **`W_τ * (d_τ - d_μ) = W_e * d_μ`** — proving that along `Q = 2/3`, the `m_τ/m_μ` ratio
   shift `d_τ - d_μ` has strictly OPPOSITE sign to `d_μ` and is suppressed by `(-W_e)/W_τ = E_{τ,e} < 1/10`! -/
theorem charged_lepton_flavor_residual_rank2_decomposition
    {R : Type*} [CommRing R]
    {se sm st epsE epsMu epsTau c : R}
    (hP : koideQuad se sm st = 0) :
    let e1 := se + sm + st
    let We := koideWeight se e1
    let Wmu := koideWeight sm e1
    let Wtau := koideWeight st e1
    let dMu := epsMu - epsE
    let dTau := epsTau - epsE
    (We * (epsE + c) + Wmu * (epsMu + c) + Wtau * (epsTau + c) =
        We * epsE + Wmu * epsMu + Wtau * epsTau) ∧
    (We * epsE + Wmu * epsMu + Wtau * epsTau = Wmu * dMu + Wtau * dTau) ∧
    (Wmu * dMu + Wtau * dTau = 0 → Wtau * (dTau - dMu) = We * dMu) := by
  intro e1 We Wmu Wtau dMu dTau
  have hsum : We + Wmu + Wtau = 0 := by
    have h : We + Wmu + Wtau = koideQuad se sm st := by
      dsimp only [We, Wmu, Wtau, e1, koideWeight, koideQuad]; ring
    rw [h, hP]
  have hinv :
      We * (epsE + c) + Wmu * (epsMu + c) + Wtau * (epsTau + c) =
        We * epsE + Wmu * epsMu + Wtau * epsTau := by
    have h :
        We * (epsE + c) + Wmu * (epsMu + c) + Wtau * (epsTau + c) -
          (We * epsE + Wmu * epsMu + Wtau * epsTau) =
        (We + Wmu + Wtau) * c := by ring
    rw [hsum] at h
    have h0 : (0 : R) * c = 0 := zero_mul c
    rw [h0] at h
    have hsub := sub_eq_zero.mp h
    exact hsub
  have hdecomp : We * epsE + Wmu * epsMu + Wtau * epsTau = Wmu * dMu + Wtau * dTau := by
    have h :
        (We * epsE + Wmu * epsMu + Wtau * epsTau) - (Wmu * dMu + Wtau * dTau) =
          (We + Wmu + Wtau) * epsE := by
      dsimp only [dMu, dTau]; ring
    rw [hsum, zero_mul] at h
    exact sub_eq_zero.mp h
  have hcorr : Wmu * dMu + Wtau * dTau = 0 → Wtau * (dTau - dMu) = We * dMu := by
    intro h0
    have h : Wtau * (dTau - dMu) - We * dMu =
        (Wmu * dMu + Wtau * dTau) - (We + Wmu + Wtau) * dMu := by ring
    rw [h0, hsum, zero_mul, sub_zero] at h
    exact sub_eq_zero.mp h
  exact ⟨hinv, hdecomp, hcorr⟩

/-- **Zero-Instance `§3b-cond` Open Premise Structure (`fake_retirements = 0`):**
Explicitly isolates the remaining microscopic flavor-non-universal premise for the charged-lepton
triad `(m_e, m_μ, m_τ)`: a first-principles substrate mechanism producing BOTH exact `Q = 2/3` (`N5`)
at the physical pole scale AND the `-211.206 ppb` flavor-non-universal muon shift `d_μ` (with
correlated Koide-preserving tau shift `d_τ = E_{τ,μ} d_μ ≈ -192.71 ppb`).
NO global `instance` is declared. -/
structure ChargedLeptonTriadFlavorPremise
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  se : R
  sm : R
  st : R
  dMu : R
  dTau : R
  hse_pos : 0 < se
  hsm_pos : 0 < sm
  hst_pos : 0 < st
  h14 : 14 * se < sm
  hheavy : 2 * (se + sm) < st
  hkoide : koideQuad se sm st = 0
  hkoide_preserving : koideWeight sm (se + sm + st) * dMu + koideWeight st (se + sm + st) * dTau = 0

/-- **Theorem 8 (Conditional Triad Closure from `ChargedLeptonTriadFlavorPremise`):**
Given any realization of `ChargedLeptonTriadFlavorPremise R`, every structural consequence of
Theorems 1–7 fires simultaneously: `11*(se + sm) < 3*st`, `9/10 < E_{τ,μ} < 1`, universal sensitivity
`9 < ∂(ln m_τ)/∂Q < 6√3`, and exact opposite-sign `m_τ/m_μ` ratio suppression `W_τ (d_τ - d_μ) = W_e d_μ`! -/
theorem charged_lepton_triad_conditional_closure
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : ChargedLeptonTriadFlavorPremise R) :
    let e1 := P.se + P.sm + P.st
    let We := koideWeight P.se e1
    let Wmu := koideWeight P.sm e1
    let Wtau := koideWeight P.st e1
    11 * (P.se + P.sm) < 3 * P.st ∧
    9 * Wtau < 10 * (-Wmu) ∧
    -Wmu < Wtau ∧
    9 * Wtau < 3 * e1 ^ 2 ∧
    (3 * e1 ^ 2) ^ 2 < 108 * Wtau ^ 2 ∧
    Wtau * (P.dTau - P.dMu) = We * P.dMu := by
  intro e1 We Wmu Wtau
  have hord : P.se < P.sm := by linarith [P.hse_pos, P.h14]
  have h11 : 11 * (P.se + P.sm) < 3 * P.st :=
    (charged_lepton_koide_cone_quadratic_and_discriminant P.hse_pos P.hsm_pos).2.2.2
      P.hkoide P.hheavy
  have hjac := koide_elasticity_jacobian_and_ratio_antitilt
    P.hse_pos P.hsm_pos P.hst_pos hord P.hkoide P.hheavy
  have hlock := koide_universal_nine_to_six_sqrt3_sensitivity_lock
    P.hse_pos P.hsm_pos hord P.hkoide P.hheavy
  have hdec := charged_lepton_flavor_residual_rank2_decomposition
    (epsE := 0) (epsMu := P.dMu) (epsTau := P.dTau) (c := 0) P.hkoide
  have hcorr : Wtau * (P.dTau - P.dMu) = We * P.dMu := by
    have hp' : koideWeight P.sm e1 * (P.dMu - 0) + koideWeight P.st e1 * (P.dTau - 0) = 0 := by
      simpa [sub_zero] using P.hkoide_preserving
    have hres := hdec.2.2 hp'
    simpa [sub_zero] using hres
  exact ⟨h11, hjac.2.2 P.h14, hjac.2.1.2.2.2.2, hlock.2.2.1, hlock.2.2.2, hcorr⟩

end Pillar4_ResidualDecompositionAndOpenPremise

end QOU.MassTheory.ChargedLeptonTriadKoideAndTauBridge
