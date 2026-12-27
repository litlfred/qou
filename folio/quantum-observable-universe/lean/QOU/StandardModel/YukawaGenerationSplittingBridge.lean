/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.StandardModel.BetaWordTraceSeparation

/-!
# Yukawa Chirality Sandwich (`F15`), `q`-Georgi–Jarlskog Mass Norms (`F11`), and Bring `4 = 3 + 1` Splitting (`N64`) (`[CommRing R]`)

Pure ring-first (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
zero `ℝ`/`ℂ`, zero `[Field]`, zero `Matrix`, zero `Module`/`LinearMap`, zero `Classical`,
zero `sorry`, zero empirical literals) algebraic closure linking four sectors of the
generation-splitting and Yukawa hierarchy programme:

1. **Exact Specht `(2, 1)` Evaluation & Non-Vanishing of the `F15` Yukawa Chirality Sandwich
   (`Section 1`):**
   Using the division-free `H₃(q)` Specht `(2, 1)` representation (`BetaWordTraceSeparation`),
   with chiral line projectors `Π_L(σ₁) = σ₁ + q⁻¹ I` and `Π_R(σ₁) = q I - σ₁`, proves for
   EVERY `k : ℕ` over ANY `[CommRing R]` with `q * qi = 1`:
   - `Π_L(σ₁) · σ₂^{2k} · Π_R(σ₁) = [[0, Y_{2k}(q)], [0, 0]]`, where
     `Y_{2k}(q) = [3]_q · (q - q⁻¹) · [k]_{q²}` is a division-free bar-odd Laurent polynomial!
   - At the `F15` Higgs rung `k = 4` (`σ₂⁸`), `Y_8(q) = [3]_q (q - q⁻¹) (q² + q⁻²) (q⁴ + q⁻⁴)`
     (closing the non-vanishing gap noted in `YukawaCovariantVertexWords.lean`).
   - Connects directly to the Frohman–Gelca torus-skein winding `W_FG(g) = q^g - q⁻^g`
     (`CoendGenerationSplitting.frohmanGelcaWeight`):
     `[2]_q · Y_{2k}(q) = [3]_q · W_FG(2k) = [3]_q (q^k + q⁻^k) W_FG(k)`.
2. **Exact `F11`–`F15` Defect Identity & `q`-Deformed Georgi–Jarlskog Mass Ratios (`Section 2`):**
   For the `F11` second-generation `q`-Clebsch `g = -q⁴ [3]_q` and bar conjugate `ḡ = -q⁻⁴ [3]_q`:
   - Proves `g · ḡ = [3]_q²` and the exact unification identity
     `g² - ḡ² = [2]_q · [3]_q · Y_8(q)` (the bar-breaking defect of the `F11` charm-lock Clebsch
     is identically `[2]_q [3]_q` times the `F15` Higgs Yukawa sandwich amplitude).
   - Upgrades the classical (`q = 1`) Georgi–Jarlskog / Fritzsch / charm-lock identities to
     arbitrary `q` over any `[CommRing R]`: `y_μ y_e = y_s y_d`, `g² m_s m_e = m_d m_μ`,
     bar-even mass-squared ratio `[3]_q⁴ (m_s m_s')(m_e m_e') = (m_d m_d')(m_μ m_μ')`, and the
     bar-even lepton-square charm lock `y_b y_b' y_c = [3]_q² y_s y_s' y_t ↔ y_τ y_τ' y_c = y_μ y_μ' y_t`.
3. **Division-Free Bring `N64` `W_4` `4 = 3 + 1` Orthogonal Generation Splitting (`Section 3`):**
   Upgrades Bring's `S₄ ⊂ S₅` zero-sum hyperplane decomposition `W_4 = V_{(3,1)} ⊕ V_{(4)}`
   to pure `[CommRing R]` (cleared by `4`, zero `[Field]`, zero `Matrix`), proving completeness,
   cleared idempotence, mutual annihilation, `S₄` equivariance, and exact Pythagorean orthogonality
   `16 ‖v‖² = ‖P₃ v‖² + ‖P₁ v‖²` under Bring's `N64` `S₅`-isotropic metric.
4. **Ordered-Ring Strict Generation Hierarchy & `F15` Non-Vanishing (`Section 4`):**
   For every strictly ordered commutative ring with `1 < q`:
   - `0 = Y_0 < Y_2 < Y_4 < Y_6 < Y_8` (strict Yukawa hierarchy across `g = 1, 2, 3` and strict
     non-vanishing of the `F15` Higgs sandwich `Y_8 > 0`),
   - `9 < [3]_q²` and `0 < g² - ḡ²` (strict quantum enhancement and bar-even norm selection).

`0` `sorry`, `0` custom axioms.
-/

set_option autoImplicit false

namespace QOU.StandardModel.YukawaGenerationSplittingBridge

open QOU.StandardModel.BetaWordTraceSeparation

section YukawaSandwichAndClebsch

variable {R : Type*} [CommRing R]

/-- Frohman–Gelca torus-skein commutator weight `W_FG(g) = q^g - q⁻^g` (matching
`QOU.Leptons.CoendGenerationSplitting.frohmanGelcaWeight`). -/
def frohmanGelcaWeight (q qi : R) (g : ℕ) : R := q ^ g - qi ^ g

/-- Balanced `q`-integer `[3]_q = q² + 1 + q⁻²`. -/
def qInt3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Division-free `q²`-integer `[k]_{q²} = q^{2k-2} + q^{2k-6} + ⋯ + q^{-(2k-2)}`
defined by the one-step recurrence `[0]_{q²} = 0`, `[k+1]_{q²} = q⁻² [k]_{q²} + q^{2k}`. -/
def qSqInt (q qi : R) : ℕ → R
  | 0 => 0
  | k + 1 => qi ^ 2 * qSqInt q qi k + q ^ (2 * k)

/-- Fundamental clearing identity `(q² - q⁻²) · [k]_{q²} = q^{2k} - q^{-2k}` over any `[CommRing R]`. -/
theorem qSqInt_cleared (q qi : R) (k : ℕ) :
    (q ^ 2 - qi ^ 2) * qSqInt q qi k = q ^ (2 * k) - qi ^ (2 * k) := by
  induction k with
  | zero =>
    simp [qSqInt]
  | succ m ih =>
    unfold qSqInt
    have hpowq : q ^ (2 * (m + 1)) = q ^ (2 * m) * q ^ 2 := by rw [mul_add, pow_add]
    have hpowqi : qi ^ (2 * (m + 1)) = qi ^ (2 * m) * qi ^ 2 := by rw [mul_add, pow_add]
    rw [hpowq, hpowqi]
    linear_combination qi ^ 2 * ih

/-- Explicit closed forms of `[k]_{q²}` for `k = 0, 1, 2, 3, 4`. -/
theorem qSqInt_small_values {q qi : R} (hq : q * qi = 1) :
    qSqInt q qi 0 = 0 ∧
    qSqInt q qi 1 = 1 ∧
    qSqInt q qi 2 = q ^ 2 + qi ^ 2 ∧
    qSqInt q qi 3 = q ^ 4 + 1 + qi ^ 4 ∧
    qSqInt q qi 4 = (q ^ 2 + qi ^ 2) * (q ^ 4 + qi ^ 4) := by
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hq
  have h1 : qSqInt q qi 1 = 1 := by simp [qSqInt]
  have h2 : qSqInt q qi 2 = q ^ 2 + qi ^ 2 := by
    simp only [qSqInt]
    ring
  have h3 : qSqInt q qi 3 = q ^ 4 + 1 + qi ^ 4 := by
    show qi ^ 2 * qSqInt q qi 2 + q ^ (2 * 2) = q ^ 4 + 1 + qi ^ 4
    rw [h2]
    linear_combination hq2
  have h4 : qSqInt q qi 4 = (q ^ 2 + qi ^ 2) * (q ^ 4 + qi ^ 4) := by
    show qi ^ 2 * qSqInt q qi 3 + q ^ (2 * 3) = (q ^ 2 + qi ^ 2) * (q ^ 4 + qi ^ 4)
    rw [h3]
    linear_combination -qi ^ 2 * hq2
  exact ⟨rfl, h1, h2, h3, h4⟩

/-- Unconditional bar symmetry of `[k]_{q²}`: swapping `(q, qi) ↦ (qi, q)` leaves `[k]_{q²}`
invariant over every `[CommRing R]`. -/
theorem qSqInt_bar_even (q qi : R) (k : ℕ) :
    qSqInt qi q k = qSqInt q qi k := by
  have hstep : ∀ n : ℕ, qSqInt q qi (n + 1) = q ^ 2 * qSqInt q qi n + qi ^ (2 * n) := by
    intro n
    induction n with
    | zero => simp [qSqInt]
    | succ j ihj =>
      change qi ^ 2 * qSqInt q qi (j + 1) + q ^ (2 * (j + 1)) =
        q ^ 2 * (qi ^ 2 * qSqInt q qi j + q ^ (2 * j)) + qi ^ (2 * (j + 1))
      rw [ihj]
      have hqj : q ^ (2 * (j + 1)) = q ^ 2 * q ^ (2 * j) := by rw [mul_add, pow_add]; ring
      have hqij : qi ^ (2 * (j + 1)) = qi ^ 2 * qi ^ (2 * j) := by rw [mul_add, pow_add]; ring
      rw [hqj, hqij]
      ring
  induction k with
  | zero => rfl
  | succ m ih =>
    change q ^ 2 * qSqInt qi q m + qi ^ (2 * m) = qSqInt q qi (m + 1)
    rw [ih, ← hstep m]

/-- Left chiral line projector `Π_L(σ₁) = σ₁ + q⁻¹ I` on the Specht `(2, 1)` doublet. -/
def piLeft (q qi : R) : Mat2 R :=
  madd (sigma1 q qi) (msmul qi eye2)

/-- Right chiral line projector `Π_R(σ₁) = q I - σ₁` on the Specht `(2, 1)` doublet. -/
def piRight (q qi : R) : Mat2 R :=
  msub (msmul q eye2) (sigma1 q qi)

/-- Chiral projectors annihilate classically and quantum-mechanically: `Π_L(σ₁) · Π_R(σ₁) = 0`. -/
theorem piLeft_mul_piRight_eq_zero (q qi : R) :
    mm (piLeft q qi) (piRight q qi) = (0, 0, 0, 0) := by
  unfold mm piLeft piRight madd msub msmul sigma1 eye2
  simp only [Prod.mk.injEq]
  exact ⟨by ring, by ring, by ring, by ring⟩

/-- Closed form of the even power `σ₂^{2k}` on Specht `(2, 1)` over any `[CommRing R]`. -/
theorem sigma2_even_pow (q qi : R) (k : ℕ) :
    mpow (sigma2 q qi) (2 * k) =
      (qi ^ (2 * k), 0, (q - qi) * qSqInt q qi k, q ^ (2 * k)) := by
  have hsq : mm (sigma2 q qi) (sigma2 q qi) = (qi ^ 2, 0, q - qi, q ^ 2) := by
    unfold mm sigma2
    simp only [Prod.mk.injEq]
    exact ⟨by ring, by ring, by ring, by ring⟩
  induction k with
  | zero =>
    simp [mpow, eye2, qSqInt]
  | succ m ih =>
    have hm : 2 * (m + 1) = (2 * m + 1) + 1 := by omega
    rw [hm]
    simp only [mpow]
    have hassoc :
        mm (mm (mpow (sigma2 q qi) (2 * m)) (sigma2 q qi)) (sigma2 q qi) =
        mm (mpow (sigma2 q qi) (2 * m)) (mm (sigma2 q qi) (sigma2 q qi)) := by
      rcases mpow (sigma2 q qi) (2 * m) with ⟨a, b, c, d⟩
      unfold mm sigma2
      simp only [Prod.mk.injEq]
      exact ⟨by ring, by ring, by ring, by ring⟩
    rw [hassoc, ih, hsq]
    change mm (qi ^ (2 * m), 0, (q - qi) * qSqInt q qi m, q ^ (2 * m)) (qi ^ 2, 0, q - qi, q ^ 2) =
      (qi ^ (2 * m + 1 + 1), 0, (q - qi) * (qi ^ 2 * qSqInt q qi m + q ^ (2 * m)), q ^ (2 * m + 1 + 1))
    unfold mm
    simp only [Prod.mk.injEq]
    have hpowq : q ^ (2 * m + 1 + 1) = q ^ (2 * m) * q ^ 2 := by rw [pow_succ, pow_succ]; ring
    have hpowqi : qi ^ (2 * m + 1 + 1) = qi ^ (2 * m) * qi ^ 2 := by rw [pow_succ, pow_succ]; ring
    rw [hpowq, hpowqi]
    exact ⟨by ring, by ring, by ring, by ring⟩

/-- The `F15` Yukawa chirality sandwich operator `Π_L(σ₁) · σ₂^{2k} · Π_R(σ₁)` on Specht `(2, 1)`. -/
def yukawaSandwich (q qi : R) (k : ℕ) : Mat2 R :=
  mm (mm (piLeft q qi) (mpow (sigma2 q qi) (2 * k))) (piRight q qi)

/-- The exact scalar Yukawa sandwich amplitude `Y_{2k}(q) = [3]_q · (q - q⁻¹) · [k]_{q²}`. -/
def yukawaAmp (q qi : R) (k : ℕ) : R :=
  qInt3 q qi * (q - qi) * qSqInt q qi k

/-- **Exact Specht `(2, 1)` Evaluation of the `F15` Yukawa Sandwich (`yukawaSandwich_specht21_exact`):**
Over EVERY `[CommRing R]` with `q * qi = 1` and EVERY `k : ℕ`:
`Π_L(σ₁) · σ₂^{2k} · Π_R(σ₁) = [[0, [3]_q (q - q⁻¹) [k]_{q²}], [0, 0]]`. -/
theorem yukawaSandwich_specht21_exact {q qi : R} (hq : q * qi = 1) (k : ℕ) :
    yukawaSandwich q qi k = (0, yukawaAmp q qi k, 0, 0) := by
  unfold yukawaSandwich yukawaAmp qInt3
  rw [sigma2_even_pow q qi k]
  have hcl := qSqInt_cleared q qi k
  unfold mm piLeft piRight madd msub msmul sigma1 eye2
  simp only [Prod.mk.injEq]
  refine ⟨by ring, ?_, by ring, by ring⟩
  linear_combination -(q + qi) * hcl + 2 * ((q - qi) * qSqInt q qi k) * hq

/-- **Unified Yukawa–Frohman–Gelca–Higgs Identity (`yukawa_frohman_gelca_and_higgs_identities`):**
Over every `[CommRing R]` with `q * qi = 1`:
1. `[2]_q · Y_{2k}(q) = [3]_q · W_FG(2k) = [3]_q (q^k + q⁻^k) W_FG(k)` (exact link to
   `CoendGenerationSplitting.frohmanGelcaWeight`),
2. Exact `F15` Higgs rung (`k = 4`): `Y_8(q) = [3]_q (q - q⁻¹) (q² + q⁻²) (q⁴ + q⁻⁴)`,
3. Exact bar-oddness `Y_{2k}(q⁻¹) = -Y_{2k}(q)` and bar-evenness of mass-squared norm
   `Y_{2k}(q⁻¹)² = Y_{2k}(q)²`. -/
theorem yukawa_frohman_gelca_and_higgs_identities {q qi : R} (hq : q * qi = 1) (k : ℕ) :
    (q + qi) * yukawaAmp q qi k = qInt3 q qi * frohmanGelcaWeight q qi (2 * k) ∧
    (q + qi) * yukawaAmp q qi k =
      qInt3 q qi * (q ^ k + qi ^ k) * frohmanGelcaWeight q qi k ∧
    yukawaAmp q qi 4 = qInt3 q qi * (q - qi) * (q ^ 2 + qi ^ 2) * (q ^ 4 + qi ^ 4) ∧
    yukawaAmp qi q k = -yukawaAmp q qi k ∧
    yukawaAmp qi q k ^ 2 = yukawaAmp q qi k ^ 2 := by
  have hcl := qSqInt_cleared q qi k
  have h1 : (q + qi) * yukawaAmp q qi k = qInt3 q qi * frohmanGelcaWeight q qi (2 * k) := by
    unfold yukawaAmp frohmanGelcaWeight
    linear_combination qInt3 q qi * hcl
  have h2 : (q + qi) * yukawaAmp q qi k =
      qInt3 q qi * (q ^ k + qi ^ k) * frohmanGelcaWeight q qi k := by
    rw [h1]
    unfold frohmanGelcaWeight
    have hq2k : q ^ (2 * k) = (q ^ k) ^ 2 := by rw [mul_comm, pow_mul]
    have hqi2k : qi ^ (2 * k) = (qi ^ k) ^ 2 := by rw [mul_comm, pow_mul]
    rw [hq2k, hqi2k]
    ring
  have h4 : yukawaAmp q qi 4 = qInt3 q qi * (q - qi) * (q ^ 2 + qi ^ 2) * (q ^ 4 + qi ^ 4) := by
    unfold yukawaAmp
    rw [(qSqInt_small_values hq).2.2.2.2]
    ring
  have hbar : yukawaAmp qi q k = -yukawaAmp q qi k := by
    unfold yukawaAmp qInt3
    rw [qSqInt_bar_even q qi k]
    ring
  have hbarsq : yukawaAmp qi q k ^ 2 = yukawaAmp q qi k ^ 2 := by
    rw [hbar]
    ring
  exact ⟨h1, h2, h4, hbar, hbarsq⟩

/-- Second-generation Georgi–Jarlskog `q`-Clebsch `g = -q⁴ [3]_q` (`F11`). -/
def gjClebsch (q qi : R) : R := -(q ^ 4 * qInt3 q qi)

/-- Bar conjugate of the Georgi–Jarlskog `q`-Clebsch `ḡ = -q⁻⁴ [3]_q`. -/
def gjClebschBar (q qi : R) : R := -(qi ^ 4 * qInt3 q qi)

/-- **Exact `F11`–`F15` Unification Theorem (`gj_clebsch_bar_defect_eq_f15_yukawa`):**
Over EVERY `[CommRing R]` with `q * qi = 1`:
1. Bar-even norm `g · ḡ = [3]_q²` (`c₁₀`),
2. **Exact defect identity:** `g² - ḡ² = [2]_q · [3]_q · Y_8(q)` (the bar-breaking defect of
   the `F11` charm-lock Clebsch is identically `[2]_q [3]_q` times the `F15` Higgs Yukawa
   sandwich amplitude!),
3. Classical specialization at `q = qi = 1`: `g(1) = -3`, `g(1) ḡ(1) = 9`, `Y_{2k}(1) = 0`. -/
theorem gj_clebsch_bar_defect_eq_f15_yukawa {q qi : R} (hq : q * qi = 1) (k : ℕ) :
    gjClebsch q qi * gjClebschBar q qi = qInt3 q qi ^ 2 ∧
    gjClebsch q qi ^ 2 - gjClebschBar q qi ^ 2 = (q + qi) * qInt3 q qi * yukawaAmp q qi 4 ∧
    gjClebsch (1 : R) 1 = -3 ∧
    gjClebsch (1 : R) 1 * gjClebschBar (1 : R) 1 = 9 ∧
    yukawaAmp (1 : R) 1 k = 0 := by
  have hq4 : q ^ 4 * qi ^ 4 = 1 := by rw [← mul_pow, hq, one_pow]
  have hnorm : gjClebsch q qi * gjClebschBar q qi = qInt3 q qi ^ 2 := by
    unfold gjClebsch gjClebschBar
    linear_combination qInt3 q qi ^ 2 * hq4
  have hdef : gjClebsch q qi ^ 2 - gjClebschBar q qi ^ 2 =
      (q + qi) * qInt3 q qi * yukawaAmp q qi 4 := by
    have hf4 := (yukawa_frohman_gelca_and_higgs_identities hq 4).1
    unfold frohmanGelcaWeight at hf4
    unfold gjClebsch gjClebschBar
    linear_combination -qInt3 q qi * hf4
  have hcl : gjClebsch (1 : R) 1 = -3 := by unfold gjClebsch qInt3; ring
  have hcl9 : gjClebsch (1 : R) 1 * gjClebschBar (1 : R) 1 = 9 := by
    unfold gjClebsch gjClebschBar qInt3; ring
  have hy0 : yukawaAmp (1 : R) 1 k = 0 := by unfold yukawaAmp; ring
  exact ⟨hnorm, hdef, hcl, hcl9, hy0⟩

/-- **`q`-Deformed Georgi–Jarlskog, Fritzsch, and Bar-Even Charm-Lock Laws
(`q_georgi_jarlskog_mass_ratio_laws`):**
Upgrades the classical (`q = 1`) identities to arbitrary `q` (`q * qi = 1`) over any `[CommRing R]`:
1. `y_μ = -g y_s` and `y_d = -g y_e` force exact `q`-independent reciprocity `y_μ y_e = y_s y_d`
   and transported ratio `g² m_s m_e = m_d m_μ`;
2. Adding conjugate-block relations `y_μ' = -ḡ y_s'`, `y_d' = -ḡ y_e'` forces the bar-even
   mass-squared ratio `[3]_q⁴ (m_s m_s')(m_e m_e') = (m_d m_d')(m_μ m_μ')` (`(g ḡ)² = [3]_q⁴`);
3. Under `y_b y_b' = y_τ y_τ'` and `y_μ y_μ' = (g ḡ)(y_s y_s')`, the `[3]_q²`-weighted charm lock
   is strictly equivalent to the lepton-square lock `y_τ y_τ' y_c = y_μ y_μ' y_t`. -/
theorem q_georgi_jarlskog_mass_ratio_laws {q qi : R} (hq : q * qi = 1)
    {y_t y_c y_b y_b' y_s y_s' y_d y_d' y_τ y_τ' y_μ y_μ' y_e y_e' Rq Rl : R}
    (hmu : y_μ = -(gjClebsch q qi) * y_s)
    (hd : y_d = -(gjClebsch q qi) * y_e)
    (hmu' : y_μ' = -(gjClebschBar q qi) * y_s')
    (hd' : y_d' = -(gjClebschBar q qi) * y_e')
    (hbt : y_b * y_b' = y_τ * y_τ') :
    let ms := Rq * y_s
    let ms' := Rq * y_s'
    let md := Rq * y_d
    let md' := Rq * y_d'
    let mmu := Rl * y_μ
    let mmu' := Rl * y_μ'
    let me := Rl * y_e
    let me' := Rl * y_e'
    y_μ * y_e = y_s * y_d ∧
    gjClebsch q qi ^ 2 * ms * me = md * mmu ∧
    qInt3 q qi ^ 4 * (ms * ms') * (me * me') = (md * md') * (mmu * mmu') ∧
    (y_b * y_b' * y_c = qInt3 q qi ^ 2 * (y_s * y_s') * y_t ↔
      y_τ * y_τ' * y_c = y_μ * y_μ' * y_t) := by
  dsimp only
  have hnorm : gjClebsch q qi * gjClebschBar q qi = qInt3 q qi ^ 2 :=
    (gj_clebsch_bar_defect_eq_f15_yukawa hq 0).1
  have hrec : y_μ * y_e = y_s * y_d := by
    rw [hmu, hd]; ring
  have hmass : gjClebsch q qi ^ 2 * (Rq * y_s) * (Rl * y_e) = (Rq * y_d) * (Rl * y_μ) := by
    rw [hmu, hd]; ring
  have hnormRatio :
      qInt3 q qi ^ 4 * (Rq * y_s * (Rq * y_s')) * (Rl * y_e * (Rl * y_e')) =
      (Rq * y_d * (Rq * y_d')) * (Rl * y_μ * (Rl * y_μ')) := by
    rw [hmu, hd, hmu', hd']
    have hnorm2 : gjClebsch q qi ^ 2 * gjClebschBar q qi ^ 2 = qInt3 q qi ^ 4 := by
      calc
        gjClebsch q qi ^ 2 * gjClebschBar q qi ^ 2 = (gjClebsch q qi * gjClebschBar q qi) ^ 2 := by
          ring
        _ = (qInt3 q qi ^ 2) ^ 2 := by rw [hnorm]
        _ = qInt3 q qi ^ 4 := by ring
    calc
      qInt3 q qi ^ 4 * (Rq * y_s * (Rq * y_s')) * (Rl * y_e * (Rl * y_e')) =
          (gjClebsch q qi ^ 2 * gjClebschBar q qi ^ 2) *
            (Rq * y_s * (Rq * y_s')) * (Rl * y_e * (Rl * y_e')) := by rw [hnorm2]
      _ = Rq * (-gjClebsch q qi * y_e) * (Rq * (-gjClebschBar q qi * y_e')) *
            (Rl * (-gjClebsch q qi * y_s) * (Rl * (-gjClebschBar q qi * y_s'))) := by ring
  have hcharm :
      y_b * y_b' * y_c = qInt3 q qi ^ 2 * (y_s * y_s') * y_t ↔
      y_τ * y_τ' * y_c = y_μ * y_μ' * y_t := by
    have hmuProd : y_μ * y_μ' = qInt3 q qi ^ 2 * (y_s * y_s') := by
      rw [hmu, hmu', ← hnorm]; ring
    rw [hbt, hmuProd]
  exact ⟨hrec, hmass, hnormRatio, hcharm⟩

end YukawaSandwichAndClebsch

section BringFourEqThreePlusOne

variable {R : Type*} [CommRing R]

/-- Ambient 5-coordinate vector on Bring's `R^5` (zero `Matrix`, zero `Module`). -/
@[ext]
structure Vec5 (R : Type*) where
  x1 : R
  x2 : R
  x3 : R
  x4 : R
  x5 : R

/-- Zero-sum hyperplane `W_4 = {v ∈ R^5 | x₁ + x₂ + x₃ + x₄ + x₅ = 0}` (`N64`). -/
def inW4 (v : Vec5 R) : Prop :=
  v.x1 + v.x2 + v.x3 + v.x4 + v.x5 = 0

/-- Bring `S_5`-isotropic squared norm `∑_{i=1}^5 x_i²` on `W_4` (`N64`). -/
def normSq5 (v : Vec5 R) : R :=
  v.x1 ^ 2 + v.x2 ^ 2 + v.x3 ^ 2 + v.x4 ^ 2 + v.x5 ^ 2

/-- Entrywise addition on `Vec5 R`. -/
def vadd5 (u v : Vec5 R) : Vec5 R :=
  ⟨u.x1 + v.x1, u.x2 + v.x2, u.x3 + v.x3, u.x4 + v.x4, u.x5 + v.x5⟩

/-- Entrywise scalar multiplication on `Vec5 R`. -/
def vsmul5 (c : R) (v : Vec5 R) : Vec5 R :=
  ⟨c * v.x1, c * v.x2, c * v.x3, c * v.x4, c * v.x5⟩

/-- Zero vector in `Vec5 R`. -/
def vzero5 : Vec5 R := ⟨0, 0, 0, 0, 0⟩

/-- Division-free `4×`-cleared `S_4`-equivariant 3-generation projector `4 P₃` on `W_4`:
maps `(x₁, x₂, x₃, x₄, x₅) ↦ (4 x₁ + x₅, 4 x₂ + x₅, 4 x₃ + x₅, 4 x₄ + x₅, 0)`. -/
def projGen3Cl (v : Vec5 R) : Vec5 R :=
  ⟨4 * v.x1 + v.x5, 4 * v.x2 + v.x5, 4 * v.x3 + v.x5, 4 * v.x4 + v.x5, 0⟩

/-- Division-free `4×`-cleared `S_4`-invariant fission-singlet projector `4 P₁` on `W_4`:
maps `(x₁, x₂, x₃, x₄, x₅) ↦ (-x₅, -x₅, -x₅, -x₅, 4 x₅)`. -/
def projSing1Cl (v : Vec5 R) : Vec5 R :=
  ⟨-v.x5, -v.x5, -v.x5, -v.x5, 4 * v.x5⟩

/-- Adjacent `S_4` coordinate transpositions acting on the first four coordinates of `Vec5 R`. -/
def swap12 (v : Vec5 R) : Vec5 R := ⟨v.x2, v.x1, v.x3, v.x4, v.x5⟩
def swap23 (v : Vec5 R) : Vec5 R := ⟨v.x1, v.x3, v.x2, v.x4, v.x5⟩
def swap34 (v : Vec5 R) : Vec5 R := ⟨v.x1, v.x2, v.x4, v.x3, v.x5⟩

/-- **Division-Free Bring `W_4` `4 = 3 + 1` Orthogonal Generation Splitting (`N64`):**
Over EVERY `[CommRing R]` (zero division by `4` or `5`, zero `[Field]`, zero `Matrix`), for
every `v ∈ W_4`:
1. Completeness: `projGen3Cl v + projSing1Cl v = 4 • v`;
2. Cleared idempotence: `projGen3Cl (projGen3Cl v) = 4 • projGen3Cl v` and
   `projSing1Cl (projSing1Cl v) = 4 • projSing1Cl v`;
3. Mutual annihilation: `projGen3Cl (projSing1Cl v) = 0` and `projSing1Cl (projGen3Cl v) = 0`;
4. `W_4` closure: `inW4 (projGen3Cl v)` and `inW4 (projSing1Cl v)`;
5. Exact Pythagorean orthogonality under Bring's `N64` `S_5`-isotropic metric:
   `16 * normSq5 v = normSq5 (projGen3Cl v) + normSq5 (projSing1Cl v)` with
   `normSq5 (projSing1Cl v) = 20 * v.x5²`. -/
theorem bring_w4_four_eq_three_plus_one_orthogonal {v : Vec5 R} (hv : inW4 v) :
    vadd5 (projGen3Cl v) (projSing1Cl v) = vsmul5 4 v ∧
    projGen3Cl (projGen3Cl v) = vsmul5 4 (projGen3Cl v) ∧
    projSing1Cl (projSing1Cl v) = vsmul5 4 (projSing1Cl v) ∧
    projGen3Cl (projSing1Cl v) = vzero5 ∧
    projSing1Cl (projGen3Cl v) = vzero5 ∧
    inW4 (projGen3Cl v) ∧
    inW4 (projSing1Cl v) ∧
    16 * normSq5 v = normSq5 (projGen3Cl v) + normSq5 (projSing1Cl v) ∧
    normSq5 (projSing1Cl v) = 20 * v.x5 ^ 2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext <;> dsimp only [vadd5, vsmul5, projGen3Cl, projSing1Cl] <;> ring
  · ext <;> dsimp only [vsmul5, projGen3Cl] <;> ring
  · ext <;> dsimp only [vsmul5, projSing1Cl] <;> ring
  · ext <;> dsimp only [vzero5, projGen3Cl, projSing1Cl] <;> ring
  · ext <;> dsimp only [vzero5, projGen3Cl, projSing1Cl] <;> ring
  · unfold inW4 at hv
    unfold inW4 projGen3Cl
    linear_combination 4 * hv
  · unfold inW4 projSing1Cl
    ring
  · unfold normSq5 projGen3Cl projSing1Cl
    unfold inW4 at hv
    linear_combination -8 * v.x5 * hv
  · unfold normSq5 projSing1Cl
    ring

/-- **Exact `S_4` Equivariance of the `4 = 3 + 1` Bring Generation Projectors:**
All three Coxeter generators `swap12`, `swap23`, `swap34` of `S_4 ⊂ S_5` commute identically
with both `projGen3Cl` and `projSing1Cl` over every `[CommRing R]`. -/
theorem bring_w4_projectors_s4_equivariant (v : Vec5 R) :
    (projGen3Cl (swap12 v) = swap12 (projGen3Cl v) ∧
      projSing1Cl (swap12 v) = swap12 (projSing1Cl v)) ∧
    (projGen3Cl (swap23 v) = swap23 (projGen3Cl v) ∧
      projSing1Cl (swap23 v) = swap23 (projSing1Cl v)) ∧
    (projGen3Cl (swap34 v) = swap34 (projGen3Cl v) ∧
      projSing1Cl (swap34 v) = swap34 (projSing1Cl v)) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;>
    (ext <;> simp [projGen3Cl, projSing1Cl, swap12, swap23, swap34])

end BringFourEqThreePlusOne

section OrderedHierarchy

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma qi_pos_of_gt_one {q qi : R} (hq1 : 1 < q) (hq : q * qi = 1) : 0 < qi := by
  rcases lt_trichotomy qi 0 with h | h | h
  · have : q * qi < 0 := mul_neg_of_pos_of_neg (by linarith) h
    linarith
  · rw [h, mul_zero] at hq
    linarith
  · exact h

private lemma qi_lt_one_of_gt_one {q qi : R} (hq1 : 1 < q) (hq : q * qi = 1) : qi < 1 := by
  by_contra h
  push_neg at h
  have : 1 < q * qi := by nlinarith
  linarith

/-- Strict positivity of `[k]_{q²}` for all `1 ≤ k` when `1 < q`. -/
theorem qSqInt_pos {q qi : R} (hq1 : 1 < q) (hq : q * qi = 1) :
    ∀ k : ℕ, 1 ≤ k → 0 < qSqInt q qi k := by
  have hqi : 0 < qi := qi_pos_of_gt_one hq1 hq
  intro k hk
  induction k with
  | zero => omega
  | succ m ih =>
    unfold qSqInt
    have hqpow : 0 < q ^ (2 * m) := pow_pos (by linarith) _
    cases m with
    | zero =>
      simp [qSqInt]
    | succ j =>
      have hm : 0 < qSqInt q qi (j + 1) := ih (by omega)
      have hterm : 0 < qi ^ 2 * qSqInt q qi (j + 1) := mul_pos (pow_pos hqi 2) hm
      linarith

/-- Strict monotonicity `0 = [0]_{q²} < [1]_{q²} < [2]_{q²} < [3]_{q²} < [4]_{q²}`
(and in general `[k]_{q²} < [k + 1]_{q²}` for all `k : ℕ`) whenever `1 < q`. -/
theorem qSqInt_strict_mono {q qi : R} (hq1 : 1 < q) (hq : q * qi = 1) (k : ℕ) :
    qSqInt q qi k < qSqInt q qi (k + 1) := by
  have hqi : 0 < qi := qi_pos_of_gt_one hq1 hq
  have hqi_lt : qi < 1 := qi_lt_one_of_gt_one hq1 hq
  have hq2_sub : 0 < q ^ 2 - qi ^ 2 := by nlinarith
  have hcl_k := qSqInt_cleared q qi k
  have hcl_s := qSqInt_cleared q qi (k + 1)
  have hdiff : (q ^ 2 - qi ^ 2) * (qSqInt q qi (k + 1) - qSqInt q qi k) =
      q ^ (2 * k) * (q ^ 2 - 1) + qi ^ (2 * k) * (1 - qi ^ 2) := by
    have hpowq : q ^ (2 * (k + 1)) = q ^ (2 * k) * q ^ 2 := by rw [mul_add, pow_add]
    have hpowqi : qi ^ (2 * (k + 1)) = qi ^ (2 * k) * qi ^ 2 := by rw [mul_add, pow_add]
    rw [hpowq, hpowqi] at hcl_s
    linear_combination hcl_s - hcl_k
  have hpos1 : 0 < q ^ (2 * k) * (q ^ 2 - 1) :=
    mul_pos (pow_pos (by linarith) _) (by nlinarith)
  have hpos2 : 0 < qi ^ (2 * k) * (1 - qi ^ 2) :=
    mul_pos (pow_pos hqi _) (by nlinarith)
  have hprod_pos : 0 < (q ^ 2 - qi ^ 2) * (qSqInt q qi (k + 1) - qSqInt q qi k) := by
    linarith
  by_contra hle
  push_neg at hle
  have hnonpos : (q ^ 2 - qi ^ 2) * (qSqInt q qi (k + 1) - qSqInt q qi k) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos hq2_sub.le (sub_nonpos.mpr hle)
  linarith

/-- **Strict Yukawa Generation Hierarchy, `F15` Non-Vanishing, & `F11` Quantum Enhancement
(`yukawa_generation_strict_hierarchy`):**
Over EVERY strictly ordered commutative ring with `1 < q` (`q * qi = 1`):
1. `0 = Y_0 < Y_2 < Y_4 < Y_6 < Y_8` (strict ordering of the `F15` sandwich amplitudes at the
   rungs `k = 0, …, 4`, proving strict non-vanishing `Y_8 > 0` of the `F15` Yukawa chirality
   sandwich on Specht `(2, 1)`. This orders bar-odd amplitudes; it is not a three-generation mass
   hierarchy: see `QOU.StandardModel.YukawaH3FamilyNoGo.family_nogo_H3`);
2. `9 < [3]_q²` (strict quantum enhancement of the `F11` bar-even Georgi–Jarlskog mass-squared
   norm above its classical value `9`);
3. `0 < g² - ḡ²` (strict positivity of the `F11` bar-breaking defect, forcing `g^C = ḡ` under
   Premise B across every ordered commutative ring with `1 < q`). -/
theorem yukawa_generation_strict_hierarchy {q qi : R} (hq1 : 1 < q) (hq : q * qi = 1) :
    yukawaAmp q qi 0 = 0 ∧
    yukawaAmp q qi 0 < yukawaAmp q qi 1 ∧
    yukawaAmp q qi 1 < yukawaAmp q qi 2 ∧
    yukawaAmp q qi 2 < yukawaAmp q qi 3 ∧
    yukawaAmp q qi 3 < yukawaAmp q qi 4 ∧
    0 < yukawaAmp q qi 4 ∧
    9 < qInt3 q qi ^ 2 ∧
    0 < gjClebsch q qi ^ 2 - gjClebschBar q qi ^ 2 := by
  have hqi : 0 < qi := qi_pos_of_gt_one hq1 hq
  have hqi_lt : qi < 1 := qi_lt_one_of_gt_one hq1 hq
  have hh_pos : 0 < q - qi := by linarith
  have hq3_gt3 : 3 < qInt3 q qi := by
    unfold qInt3
    have hsq : 0 < (q - qi) ^ 2 := pow_pos hh_pos 2
    have hid : q ^ 2 + 1 + qi ^ 2 - 3 = (q - qi) ^ 2 := by linear_combination 2 * hq
    linarith
  have hpref_pos : 0 < qInt3 q qi * (q - qi) := mul_pos (by linarith) hh_pos
  have hmono : ∀ k : ℕ, yukawaAmp q qi k < yukawaAmp q qi (k + 1) := fun k => by
    unfold yukawaAmp
    exact mul_lt_mul_of_pos_left (qSqInt_strict_mono hq1 hq k) hpref_pos
  have hy0 : yukawaAmp q qi 0 = 0 := by simp [yukawaAmp, qSqInt]
  have hy01 := hmono 0
  have hy12 := hmono 1
  have hy23 := hmono 2
  have hy34 := hmono 3
  have hy4_pos : 0 < yukawaAmp q qi 4 := by linarith
  have h9 : 9 < qInt3 q qi ^ 2 := by nlinarith
  have hdef_eq := (gj_clebsch_bar_defect_eq_f15_yukawa hq 0).2.1
  have hdef_pos : 0 < gjClebsch q qi ^ 2 - gjClebschBar q qi ^ 2 := by
    rw [hdef_eq]
    exact mul_pos (mul_pos (by linarith) (by linarith)) hy4_pos
  exact ⟨hy0, hy01, hy12, hy23, hy34, hy4_pos, h9, hdef_pos⟩

end OrderedHierarchy

end QOU.StandardModel.YukawaGenerationSplittingBridge
