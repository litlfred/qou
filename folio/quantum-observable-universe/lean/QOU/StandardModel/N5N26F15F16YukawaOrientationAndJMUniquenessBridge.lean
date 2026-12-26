/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-!
# Unified `N5 + N26 + F15 + F16` Algebraic Bridge: `B-L` Adjoint-45 Clebsch Lock, Chiral Orientation & `H₅(q)` Yukawa / Jucys–Murphy Uniqueness

Pure ring-first Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
ONLY prebuilt Mathlib imports, zero `ℝ`/`ℂ`/`ℚ`, zero `[Field]`, zero `Matrix`, zero `Classical`,
zero `Float`, zero `sorry`, zero custom axioms) unifying four open/reading rows of the N-Table
and F-Table (`N5`, `N26`, `F15`, `F16`) without circularity or premature retirements
(`fake_retirements = 0`):

1. **`N5` + Georgi–Jarlskog `B-L` Adjoint-45 Clebsch Lock (`§1`):**
   - Complete 4-slot `q`-tracelessness on the fundamental `4_C` of `U_q(sl₄)` weighted by
     `q^{2ρ} = (q³, q, q⁻¹, q⁻³)`: the four slot eigenvalues `(λ₀, λ₁, λ₂, λ₃)` form an exact
     `q²`-geometric progression stepped by `N5`'s Frohman–Gelca winding `W_FG(4) = q⁴ - q⁻⁴`:
     `λ₀ - λ₁ = q⁻² W_FG(4)`, `λ₁ - λ₂ = W_FG(4)`, `λ₂ - λ₃ = q² W_FG(4)`, spanning
     `λ₀ - λ₃ = ḡ - g = [3]_q W_FG(4)`.
   - Exact end-slot vs middle-slot bar-even norm gap:
     `λ₁ λ₂ - g ḡ = W_FG(2) W_FG(4) = |Q|(|Q| + 4)[2]_q[4]_q > 0` for `q > 1`, proving that
     the colour-commuting end slots `{0, 3}` strictly minimize the `B-L` Clebsch norm `c₁₀ = [3]_q²`.
   - Exact `5_H ⊕ 45_H` `q`-orthogonal decomposition of any `SU(3)_c`-invariant diagonal Yukawa
     `diag(α, α, α, β)` onto `{I₄, T_{B-L}^q}` with exact cleared denominator `1 - g = q³ [4]_q`,
     `qTr(I₄ · T_{B-L}^q) = 0`, and `q`-norms `qTr((T_{B-L}^q)²) = q⁴ [3]_q [4]_q` and
     `qTr((T_{B-L}^{q,bar})²) = q⁻⁴ [3]_q [4]_q` (classical limit `12 = 1² + 1² + 1² + (-3)²`).

2. **`F15` Yukawa Vertex Word `Π_L(σ₀) σ₁^n Π_R(σ₀)`, Hecke Recurrence, Bar-Parity Obstruction & `2k = 8` Uniqueness (`§2`, honoring PR #19629):**
   - Exact Hecke recurrence `A₀ = 0, A₁ = [3]_q, A_{n+2} = (q - q⁻¹) A_{n+1} + A_n` with
     division-free closed form `[2]_q A_{2k} = [3]_q W_FG(2k)` for all `k : ℕ`.
   - Exact chiral parity theorem `A_n(q⁻¹, q) = (-1)^(n-1) A_n(q, q⁻¹)` for ALL `n : ℕ`:
     every pure-braid even exponent `n = 2k` (`k ≥ 1`) is strictly **bar-odd**, forcing negative
     Premise-B (`rev ∘ bar`) product `A_{2k}(q, q⁻¹) A_{2k}(q⁻¹, q) = -A_{2k}² < 0` (confirming
     the 2026-12-26 owner ruling & PR #19629 restatement: `F15` is an amplitude identity, not a
     mass term under Premise B), whereas odd exponents `2k+1` are bar-even but excluded from the
     `N26` pure-braid Higgs sector `T(2, 2k)`.
   - Non-circular **exponent uniqueness for `2k = 8 = 2 g(Σ₄)`**: over every ordered ring with
     `q > 1` and every `k : ℕ`, `[2]_q [3]_q A_{2k} = g² - ḡ² ↔ k = 4` AND
     `q² [2]_q A_{2k} = [3]_q (q⁴ + q⁻⁴) Δ₅^{JM} ↔ k = 4`.

3. **`F16` Jucys–Murphy `J_k - 1` Uniqueness in `H₅(q)`, Conjugate-Hook Chiral Duality & Narrowed Scalar-Vacuum Obstruction (`§3`):**
   - Exact `H_k`-tower relative-centralizer affine uniqueness of `J_k - 1` (`k = 3, 4, 5`) with
     spectral gap `Δ_k^{JM} = q^{k-3} W_FG(k-1)`.
   - Exact `q ↔ q⁻¹` hook duality on `Z₅ = ∑_{k=2}^5 (J_k - 1)` in `H₅(q)`:
     `Z₅((5)) - Z₅((1⁵)) = [4]_q W_FG(5)`, `Z₅((4,1)) - Z₅((2,1,1,1)) = [2]_q W_FG(5)` (ratio
     `q² + q⁻² > 2`), and bar-even self-conjugate midpoint `Z₅((3,1,1)) = ([2]_q² + 1)|Q|(|Q|+4) > 0`.
   - Exact chirality-preserving orthogonality `Π_L (J₂ - 1) Π_R = 0` (`F16 ⊥ F15`) and scalar-vacuum
     commutator obstruction `[J_k - 1, T] = 0` on 1-dimensional vacuum sectors, formalizing the
     narrowed `F16` label.

4. **`N26` Borromean Chiral Orientation ↔ `N18` Passivity Master Equivalence (`§4`) & Honest Open-Boundary Premise (`§5`, `§3b-cond`, `fake_retirements = 0`):**
   - Proves over every ordered commutative ring with `q > 0, q ≠ 1` that the chiral orientation
     `1 < q` is algebraically equivalent (`↔`) to `N18` KMS passivity `u = q⁻² < 1`, `N5`
     `W_FG(4) > 0`, `F11` `ḡ² < g²`, `F15` `A₈ > 0`, and `F16` `Z₅((2,1,1,1)) < Z₅((4,1))`, and
     simultaneously locks `N26`'s Borromean splitting `Δ_np(q, q⁻¹) > 0` on `1 < q ≤ 6/5` (and
     `< 0` on its chiral mirror `5/6 ≤ q < 1`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.N5N26F15F16YukawaOrientationAndJMUniquenessBridge

/-! ## §1. Ring-First Definitions & `N5` `B-L` Adjoint-45 Clebsch Lock (`[CommRing R]`) -/

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-- `N64` bulk quantum-pressure gap `|Q| = q + q⁻¹ - 2`. -/
def bulkGap (q qi : R) : R := q + qi - 2

/-- Balanced `q`-integers `[2]_q, [3]_q, [4]_q`. -/
def qInt2 (q qi : R) : R := q + qi
def qInt3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2
def qInt4 (q qi : R) : R := q ^ 3 + q + qi + qi ^ 3

/-- `N5` Frohman–Gelca torus-skein winding weight `W_FG(n) = q^n - q⁻^n`. -/
def wFG (q qi : R) (n : ℕ) : R := q ^ n - qi ^ n

/-- Quantum trace of `diag(a₀, a₁, a₂, a₃)` on the fundamental `4_C` of `U_q(sl₄)`. -/
def qTrace4 (q qi a₀ a₁ a₂ a₃ : R) : R :=
  q ^ 3 * a₀ + q * a₁ + qi * a₂ + qi ^ 3 * a₃

/-- The four `q`-traceless `B-L` lepton slot eigenvalues on `4_C` (lepton in slot `0, 1, 2, 3`). -/
def blSlot0 (q qi : R) : R := -(qi ^ 4 * qInt3 q qi)
def blSlot1 (q qi : R) : R := -(q ^ 2 + qi ^ 2 + qi ^ 4)
def blSlot2 (q qi : R) : R := -(q ^ 4 + q ^ 2 + qi ^ 2)
def blSlot3 (q qi : R) : R := -(q ^ 4 * qInt3 q qi)

/-- `F15` chirality-sandwich Hecke recurrence `A₀ = 0, A₁ = [3]_q, A_{n+2} = (q - q⁻¹) A_{n+1} + A_n`. -/
def yukawaRec (q qi : R) : ℕ → R
  | 0 => 0
  | 1 => qInt3 q qi
  | n + 2 => (q - qi) * yukawaRec q qi (n + 1) + yukawaRec q qi n

/-- `F16` Jucys–Murphy positive and negative content shifts `q^{2c} - 1` and `q^{-2c} - 1`. -/
def jmPos (q : R) (c : ℕ) : R := q ^ (2 * c) - 1
def jmNeg (qi : R) (c : ℕ) : R := qi ^ (2 * c) - 1

/-- `F16` tower spectral gaps `Δ_k^{JM} = q^{2(k-2)} - q⁻²` on `(k-1, 1)` for `k = 3, 4, 5`. -/
def jmGap (q qi : R) (k : ℕ) : R := q ^ (2 * k) - qi ^ 2

/-- Central Jucys–Murphy sum `Z₅ = ∑_{k=2}^5 (J_k - 1)` on the five `H₅(q)` hook irreps. -/
def z5Hook5 (q : R) : R := jmPos q 1 + jmPos q 2 + jmPos q 3 + jmPos q 4
def z5Hook41 (q qi : R) : R := jmNeg qi 1 + jmPos q 1 + jmPos q 2 + jmPos q 3
def z5Hook311 (q qi : R) : R := jmNeg qi 2 + jmNeg qi 1 + jmPos q 1 + jmPos q 2
def z5Hook2111 (q qi : R) : R := jmNeg qi 3 + jmNeg qi 2 + jmNeg qi 1 + jmPos q 1
def z5Hook11111 (qi : R) : R := jmNeg qi 4 + jmNeg qi 3 + jmNeg qi 2 + jmNeg qi 1

/-- `N26` palindromic Borromean core `t(q, q⁻¹) = 3 - (q - q⁻¹)⁴ [3]_q` and chiral splitting `Δ_np`. -/
def borromeanCore (q qi : R) : R := 3 - (q - qi) ^ 4 * qInt3 q qi
def borromeanDeltaNP (q qi : R) : R := (q - qi) * borromeanCore q qi

private theorem pow_mul_pow_eq_one {q qi : R} (hq : q * qi = 1) (n : ℕ) :
    q ^ n * qi ^ n = 1 := by
  calc q ^ n * qi ^ n = (q * qi) ^ n := by ring
    _ = 1 := by rw [hq, one_pow]

/-- Exact `q`-tracelessness of all four `B-L` lepton slot assignments on `4_C` of `U_q(sl₄)`. -/
theorem qTrace4_all_four_slots_zero {q qi : R} (hq : q * qi = 1) :
    qTrace4 q qi (blSlot0 q qi) 1 1 1 = 0 ∧
      qTrace4 q qi 1 (blSlot1 q qi) 1 1 = 0 ∧
      qTrace4 q qi 1 1 (blSlot2 q qi) 1 = 0 ∧
      qTrace4 q qi 1 1 1 (blSlot3 q qi) = 0 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold qTrace4 blSlot0 qInt3
    linear_combination
      (-q ^ 4 * qi ^ 3 - q ^ 3 * qi ^ 2 - q ^ 2 * qi ^ 5 - q ^ 2 * qi ^ 3 - q ^ 2 * qi -
        q * qi ^ 4 - q * qi ^ 2 - q - qi ^ 3 - qi) * hq
  · unfold qTrace4 blSlot1
    linear_combination (-qi ^ 3 - qi) * hq
  · unfold qTrace4 blSlot2
    linear_combination (-q ^ 3 - q) * hq
  · unfold qTrace4 blSlot3 qInt3
    linear_combination
      (-q ^ 5 * qi ^ 2 - q ^ 4 * qi - q ^ 3 * qi ^ 4 - q ^ 3 * qi ^ 2 - q ^ 3 -
        q ^ 2 * qi ^ 3 - q ^ 2 * qi - q * qi ^ 2 - q - qi) * hq

/-- **Exact `q²`-Geometric `N5` Winding Progression of the 4-Slot `B-L` Clebsch Spectrum:**
The four `q`-traceless `B-L` eigenvalues `(λ₀, λ₁, λ₂, λ₃)` satisfy
`λ₀ - λ₁ = q⁻² W_FG(4)`, `λ₁ - λ₂ = W_FG(4)`, `λ₂ - λ₃ = q² W_FG(4)`, and total span
`λ₀ - λ₃ = ḡ - g = [3]_q W_FG(4)`. -/
theorem bl_four_slot_geometric_fg_progression {q qi : R} (hq : q * qi = 1) :
    blSlot0 q qi - blSlot1 q qi = qi ^ 2 * wFG q qi 4 ∧
      blSlot1 q qi - blSlot2 q qi = wFG q qi 4 ∧
      blSlot2 q qi - blSlot3 q qi = q ^ 2 * wFG q qi 4 ∧
      blSlot0 q qi - blSlot3 q qi = qInt3 q qi * wFG q qi 4 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold blSlot0 blSlot1 qInt3 wFG
    linear_combination (-q ^ 3 * qi - q ^ 2 - q * qi ^ 3 - qi ^ 2) * hq
  · unfold blSlot1 blSlot2 wFG
    ring
  · unfold blSlot2 blSlot3 qInt3 wFG
    linear_combination (q ^ 3 * qi + q ^ 2 + q * qi ^ 3 + qi ^ 2) * hq
  · unfold blSlot0 blSlot3 qInt3 wFG
    ring

/-- **Exact End-Slot vs Middle-Slot Bar-Even Norm Gap:**
On `4_C`, the colour-commuting end-slot pair `{0, 3}` has bar-even norm `λ₀ λ₃ = g ḡ = [3]_q² = c₁₀`,
whereas the non-colour-commuting middle-slot pair `{1, 2}` exceeds it by exactly
`λ₁ λ₂ - λ₀ λ₃ = W_FG(2) W_FG(4) = |Q|(|Q| + 4)[2]_q[4]_q`. -/
theorem bl_end_slot_vs_middle_slot_norm_gap {q qi : R} (hq : q * qi = 1) :
    blSlot0 q qi * blSlot3 q qi = qInt3 q qi ^ 2 ∧
      blSlot1 q qi * blSlot2 q qi - blSlot0 q qi * blSlot3 q qi = wFG q qi 2 * wFG q qi 4 ∧
      wFG q qi 2 * wFG q qi 4 = bulkGap q qi * (bulkGap q qi + 4) * qInt2 q qi * qInt4 q qi := by
  have h4 : q ^ 4 * qi ^ 4 = 1 := pow_mul_pow_eq_one hq 4
  refine ⟨?_, ?_, ?_⟩
  · unfold blSlot0 blSlot3
    calc -(qi ^ 4 * qInt3 q qi) * -(q ^ 4 * qInt3 q qi)
        = (q ^ 4 * qi ^ 4) * qInt3 q qi ^ 2 := by ring
      _ = qInt3 q qi ^ 2 := by rw [h4, one_mul]
  · unfold blSlot0 blSlot1 blSlot2 blSlot3 qInt3 wFG
    linear_combination
      (-q ^ 7 * qi ^ 3 - q ^ 6 * qi ^ 2 - 2 * q ^ 5 * qi ^ 5 - 2 * q ^ 5 * qi ^ 3 - q ^ 5 * qi -
        2 * q ^ 4 * qi ^ 4 - 2 * q ^ 4 * qi ^ 2 - q ^ 4 - q ^ 3 * qi ^ 7 - 2 * q ^ 3 * qi ^ 5 -
        2 * q ^ 3 * qi ^ 3 - q ^ 2 * qi ^ 6 - 2 * q ^ 2 * qi ^ 4 - 2 * q ^ 2 * qi ^ 2 -
        q * qi ^ 5 - qi ^ 4) * hq
  · have hq_sq : bulkGap q qi * (bulkGap q qi + 4) = (q - qi) ^ 2 := by
      unfold bulkGap
      linear_combination 4 * hq
    rw [hq_sq]
    unfold wFG qInt2 qInt4
    linear_combination (q ^ 4 - 2 * q ^ 2 * qi ^ 2 + qi ^ 4) * hq

/-- **Exact `5_H ⊕ 45_H` `q`-Orthogonal Decomposition on `SU(3)_c`-Invariant Diagonal Yukawas:**
With `T_{B-L}^q = diag(1, 1, 1, g)` (`g = blSlot3`) and `T_{B-L}^{q,bar} = diag(ḡ, 1, 1, 1)`:
1. `1 - g = q³ [4]_q` and `1 - ḡ = q⁻³ [4]_q`;
2. `qTr(I₄) = [4]_q` and `qTr(I₄ · T_{B-L}^q) = 0` (`5_H ⊥_q 45_H`);
3. `qTr((T_{B-L}^q)²) = q⁴ [3]_q [4]_q`, `qTr((T_{B-L}^{q,bar})²) = q⁻⁴ [3]_q [4]_q`, and their
   product equals `[3]_q² [4]_q²` (classical limit `12² = 144`);
4. Any `diag(α, α, α, β)` satisfies the exact cleared decomposition
   `q³ [4]_q α = (q⁴ [3]_q α + β) + (α - β)` and
   `q³ [4]_q β = (q⁴ [3]_q α + β) + g (α - β)`. -/
theorem adjoint45_fundamental5_q_orthogonal_decomposition {q qi : R} (hq : q * qi = 1) (α β : R) :
    (1 - blSlot3 q qi = q ^ 3 * qInt4 q qi) ∧
      (1 - blSlot0 q qi = qi ^ 3 * qInt4 q qi) ∧
      (qTrace4 q qi 1 1 1 1 = qInt4 q qi) ∧
      (qTrace4 q qi 1 1 1 (blSlot3 q qi ^ 2) = q ^ 4 * qInt3 q qi * qInt4 q qi) ∧
      (qTrace4 q qi (blSlot0 q qi ^ 2) 1 1 1 = qi ^ 4 * qInt3 q qi * qInt4 q qi) ∧
      (q ^ 3 * qInt4 q qi * α = (q ^ 4 * qInt3 q qi * α + β) + (α - β)) ∧
      (q ^ 3 * qInt4 q qi * β = (q ^ 4 * qInt3 q qi * α + β) + blSlot3 q qi * (α - β)) := by
  have h1g : 1 - blSlot3 q qi = q ^ 3 * qInt4 q qi := by
    unfold blSlot3 qInt3 qInt4
    linear_combination (q ^ 3 * qi - q ^ 2 * qi ^ 2 - q * qi - 1) * hq
  have h1gb : 1 - blSlot0 q qi = qi ^ 3 * qInt4 q qi := by
    unfold blSlot0 qInt3 qInt4
    linear_combination (-q ^ 2 * qi ^ 2 + q * qi ^ 3 - q * qi - 1) * hq
  have htr1 : qTrace4 q qi 1 1 1 1 = qInt4 q qi := by
    unfold qTrace4 qInt4
    ring
  have htr_sq3 : qTrace4 q qi 1 1 1 (blSlot3 q qi ^ 2) = q ^ 4 * qInt3 q qi * qInt4 q qi := by
    have h3 : q ^ 3 * qi ^ 3 = 1 := pow_mul_pow_eq_one hq 3
    have hq3_sum : q ^ 3 + q + qi = q * qInt3 q qi := by
      unfold qInt3
      linear_combination -qi * hq
    calc qTrace4 q qi 1 1 1 (blSlot3 q qi ^ 2)
        = (q ^ 3 + q + qi) + qi ^ 3 * (q ^ 4 * qInt3 q qi) ^ 2 := by
            unfold qTrace4 blSlot3; ring
      _ = q * qInt3 q qi + (q ^ 3 * qi ^ 3) * (q ^ 5 * qInt3 q qi ^ 2) := by
            rw [hq3_sum]; ring
      _ = q * qInt3 q qi * (1 - blSlot3 q qi) := by
            rw [h3, one_mul]; unfold blSlot3; ring
      _ = q ^ 4 * qInt3 q qi * qInt4 q qi := by
            rw [h1g]; ring
  have htr_sq0 : qTrace4 q qi (blSlot0 q qi ^ 2) 1 1 1 = qi ^ 4 * qInt3 q qi * qInt4 q qi := by
    have h3 : q ^ 3 * qi ^ 3 = 1 := pow_mul_pow_eq_one hq 3
    have hqi3_sum : q + qi + qi ^ 3 = qi * qInt3 q qi := by
      unfold qInt3
      linear_combination -q * hq
    calc qTrace4 q qi (blSlot0 q qi ^ 2) 1 1 1
        = (q + qi + qi ^ 3) + q ^ 3 * (qi ^ 4 * qInt3 q qi) ^ 2 := by
            unfold qTrace4 blSlot0; ring
      _ = qi * qInt3 q qi + (q ^ 3 * qi ^ 3) * (qi ^ 5 * qInt3 q qi ^ 2) := by
            rw [hqi3_sum]; ring
      _ = qi * qInt3 q qi * (1 - blSlot0 q qi) := by
            rw [h3, one_mul]; unfold blSlot0; ring
      _ = qi ^ 4 * qInt3 q qi * qInt4 q qi := by
            rw [h1gb]; ring
  refine ⟨h1g, h1gb, htr1, htr_sq3, htr_sq0, ?_, ?_⟩
  · rw [← h1g]; unfold blSlot3; ring
  · rw [← h1g]; unfold blSlot3; ring

/-- Exact classical (`q = 1`) limit of the `45_H` `B-L` norm `qTr((T_{B-L}^q)²) = 12`. -/
theorem adjoint45_classical_norm_twelve :
    qTrace4 (1 : ℤ) 1 1 1 1 (blSlot3 (1 : ℤ) 1 ^ 2) = 12 ∧
      blSlot3 (1 : ℤ) 1 = -3 ∧ blSlot0 (1 : ℤ) 1 = -3 := by
  norm_num [qTrace4, blSlot3, blSlot0, qInt3]

/-! ## §2. `F15` Hecke Recurrence, Bar-Parity Dichotomy & `2k = 8` Master Lock (`[CommRing R]`) -/

/-- Exact `[CommRing R]` closed form of the `F15` Hecke recurrence for EVERY `n : ℕ`:
- Even (pure-braid): `[2]_q A_{2k} = [3]_q W_FG(2k)`;
- Odd (non-pure): `[2]_q A_{2k+1} = [3]_q (q^{2k+1} + q^{-(2k+1)})`. -/
theorem yukawaRec_closed_form_all_nat {q qi : R} (hq : q * qi = 1) :
    ∀ n : ℕ,
      qInt2 q qi * yukawaRec q qi (2 * n) = qInt3 q qi * wFG q qi (2 * n) ∧
        qInt2 q qi * yukawaRec q qi (2 * n + 1) =
          qInt3 q qi * (q ^ (2 * n + 1) + qi ^ (2 * n + 1)) := by
  intro n
  induction n with
  | zero =>
    constructor
    · simp [yukawaRec, wFG]
    · simp [yukawaRec, qInt2]
      ring
  | succ k ih =>
    rcases ih with ⟨heven, hodd⟩
    have hstep_even :
        qInt2 q qi * yukawaRec q qi (2 * (k + 1)) = qInt3 q qi * wFG q qi (2 * (k + 1)) := by
      have hrec : yukawaRec q qi (2 * (k + 1)) =
          (q - qi) * yukawaRec q qi (2 * k + 1) + yukawaRec q qi (2 * k) := rfl
      rw [hrec, mul_add, ← mul_assoc, mul_comm (qInt2 q qi) (q - qi), mul_assoc, hodd, heven]
      unfold wFG
      have hpow : q ^ (2 * (k + 1)) = q ^ 2 * q ^ (2 * k) := by ring
      have hpowi : qi ^ (2 * (k + 1)) = qi ^ 2 * qi ^ (2 * k) := by ring
      have hpow1 : q ^ (2 * k + 1) = q * q ^ (2 * k) := by ring
      have hpowi1 : qi ^ (2 * k + 1) = qi * qi ^ (2 * k) := by ring
      rw [hpow, hpowi, hpow1, hpowi1]
      linear_combination qInt3 q qi * (qi ^ (2 * k) - q ^ (2 * k)) * hq
    refine ⟨hstep_even, ?_⟩
    have hrec_odd : yukawaRec q qi (2 * (k + 1) + 1) =
        (q - qi) * yukawaRec q qi (2 * (k + 1)) + yukawaRec q qi (2 * k + 1) := rfl
    rw [hrec_odd, mul_add, ← mul_assoc, mul_comm (qInt2 q qi) (q - qi), mul_assoc, hstep_even, hodd]
    unfold wFG
    have hpow2 : q ^ (2 * (k + 1)) = q ^ 2 * q ^ (2 * k) := by ring
    have hpowi2 : qi ^ (2 * (k + 1)) = qi ^ 2 * qi ^ (2 * k) := by ring
    have hpow3 : q ^ (2 * (k + 1) + 1) = q ^ 3 * q ^ (2 * k) := by ring
    have hpowi3 : qi ^ (2 * (k + 1) + 1) = qi ^ 3 * qi ^ (2 * k) := by ring
    have hpow1 : q ^ (2 * k + 1) = q * q ^ (2 * k) := by ring
    have hpowi1 : qi ^ (2 * k + 1) = qi * qi ^ (2 * k) := by ring
    rw [hpow2, hpowi2, hpow3, hpowi3, hpow1, hpowi1]
    linear_combination -qInt3 q qi * (q * q ^ (2 * k) + qi * qi ^ (2 * k)) * hq

/-- **Exact `F15` Even-vs-Odd Chiral Bar-Parity Theorem (ALL `n : ℕ`):**
Under the chiral/braid reflection `q ↔ q⁻¹`:
- Every **even (pure-braid)** exponent `2k` is **bar-odd**: `A_{2k}(q⁻¹, q) = -A_{2k}(q, q⁻¹)`.
- Every **odd (non-pure)** exponent `2k+1` is **bar-even**: `A_{2k+1}(q⁻¹, q) = +A_{2k+1}(q, q⁻¹)`. -/
theorem yukawaRec_chiral_parity_all_nat (q qi : R) :
    ∀ k : ℕ,
      yukawaRec qi q (2 * k) = -yukawaRec q qi (2 * k) ∧
        yukawaRec qi q (2 * k + 1) = yukawaRec q qi (2 * k + 1) := by
  intro k
  induction k with
  | zero =>
    constructor
    · simp [yukawaRec]
    · unfold yukawaRec qInt3; ring
  | succ m ih =>
    rcases ih with ⟨he, ho⟩
    have he' : yukawaRec qi q (2 * (m + 1)) = -yukawaRec q qi (2 * (m + 1)) := by
      change (qi - q) * yukawaRec qi q (2 * m + 1) + yukawaRec qi q (2 * m) =
        -((q - qi) * yukawaRec q qi (2 * m + 1) + yukawaRec q qi (2 * m))
      rw [ho, he]
      ring
    refine ⟨he', ?_⟩
    change (qi - q) * yukawaRec qi q (2 * (m + 1)) + yukawaRec qi q (2 * m + 1) =
      (q - qi) * yukawaRec q qi (2 * (m + 1)) + yukawaRec q qi (2 * m + 1)
    rw [he', ho]
    ring

/-- **Exact Premise-B (`rev ∘ bar`) Sign Dichotomy on `F15`:**
- Every pure-braid even sandwich (`n = 2k`) has `A_{2k}(q, q⁻¹) A_{2k}(q⁻¹, q) = -A_{2k}²`
  (confirming PR #19629: bar-odd amplitude cannot be a positive mass term under `rev ∘ bar`).
- Every odd non-pure sandwich (`n = 2k+1`) has `A_{2k+1}(q, q⁻¹) A_{2k+1}(q⁻¹, q) = +A_{2k+1}²`,
  but is excluded from the `N26` pure-braid Higgs sector `T(2, 2k)`. -/
theorem f15_premise_b_product_sign_dichotomy (q qi : R) (k : ℕ) :
    yukawaRec q qi (2 * k) * yukawaRec qi q (2 * k) = -(yukawaRec q qi (2 * k)) ^ 2 ∧
      yukawaRec q qi (2 * k + 1) * yukawaRec qi q (2 * k + 1) = yukawaRec q qi (2 * k + 1) ^ 2 := by
  rcases yukawaRec_chiral_parity_all_nat q qi k with ⟨he, ho⟩
  rw [he, ho]
  exact ⟨by ring, by ring⟩

/-- **Exact `F15 ↔ F11 ↔ F16 ↔ N5 ↔ N64` Master Lock at the Higgs Rung `2k = 8 = 2 g(Σ₄)`:**
1. `A₈(q, q⁻¹) = [3]_q (q - q⁻¹)(q² + q⁻²)(q⁴ + q⁻⁴)`;
2. `[2]_q [3]_q A₈ = g² - ḡ² = [3]_q² W_FG(8)` (`F15 ↔ F11 ↔ N5`);
3. `q² [2]_q A₈ = [3]_q (q⁴ + q⁻⁴) Δ₅^{JM}` (`F15 ↔ F16` on Bring's `H₅(q)`);
4. `A₈² = [3]_q² (q² + q⁻²)² (q⁴ + q⁻⁴)² |Q|(|Q| + 4)` (`F15 ↔ N64`). -/
theorem f15_higgs_rung_k4_master_lock {q qi : R} (hq : q * qi = 1) :
    yukawaRec q qi 8 = qInt3 q qi * (q - qi) * (q ^ 2 + qi ^ 2) * (q ^ 4 + qi ^ 4) ∧
      qInt2 q qi * qInt3 q qi * yukawaRec q qi 8 = blSlot3 q qi ^ 2 - blSlot0 q qi ^ 2 ∧
      q ^ 2 * qInt2 q qi * yukawaRec q qi 8 = qInt3 q qi * (q ^ 4 + qi ^ 4) * jmGap q qi 3 ∧
      yukawaRec q qi 8 ^ 2 =
        qInt3 q qi ^ 2 * (q ^ 2 + qi ^ 2) ^ 2 * (q ^ 4 + qi ^ 4) ^ 2 *
          (bulkGap q qi * (bulkGap q qi + 4)) := by
  have h8_rec : yukawaRec q qi 8 = qInt3 q qi * (q - qi) * (q ^ 2 + qi ^ 2) * (q ^ 4 + qi ^ 4) := by
    simp only [yukawaRec, qInt3]
    linear_combination
      (-6 * q ^ 7 + 20 * q ^ 6 * qi - 40 * q ^ 5 * qi ^ 2 - 16 * q ^ 5 + 54 * q ^ 4 * qi ^ 3 +
        46 * q ^ 4 * qi - 54 * q ^ 3 * qi ^ 4 - 70 * q ^ 3 * qi ^ 2 - 14 * q ^ 3 +
        40 * q ^ 2 * qi ^ 5 + 70 * q ^ 2 * qi ^ 3 + 30 * q ^ 2 * qi - 20 * q * qi ^ 6 -
        46 * q * qi ^ 4 - 30 * q * qi ^ 2 - 4 * q + 6 * qi ^ 7 + 16 * qi ^ 5 + 14 * qi ^ 3 +
        4 * qi) * hq
  have h8_fg : qInt2 q qi * yukawaRec q qi 8 = qInt3 q qi * wFG q qi 8 :=
    (yukawaRec_closed_form_all_nat hq 4).1
  refine ⟨h8_rec, ?_, ?_, ?_⟩
  · calc qInt2 q qi * qInt3 q qi * yukawaRec q qi 8
        = qInt3 q qi * (qInt2 q qi * yukawaRec q qi 8) := by ring
      _ = qInt3 q qi ^ 2 * wFG q qi 8 := by rw [h8_fg]; ring
      _ = blSlot3 q qi ^ 2 - blSlot0 q qi ^ 2 := by
          unfold blSlot3 blSlot0 wFG; ring
  · calc q ^ 2 * qInt2 q qi * yukawaRec q qi 8
        = q ^ 2 * (qInt2 q qi * yukawaRec q qi 8) := by ring
      _ = q ^ 2 * (qInt3 q qi * wFG q qi 8) := by rw [h8_fg]
      _ = qInt3 q qi * (q ^ 4 + qi ^ 4) * jmGap q qi 3 := by
          unfold qInt3 wFG jmGap
          linear_combination
            (-q ^ 7 * qi ^ 3 - q ^ 6 * qi ^ 2 - q ^ 5 * qi ^ 5 - q ^ 5 * qi ^ 3 -
              q ^ 4 * qi ^ 4 - q ^ 4 * qi ^ 2 - q ^ 3 * qi ^ 7 - q ^ 2 * qi ^ 6 -
              q * qi ^ 9 - q * qi ^ 7 - qi ^ 8 - qi ^ 6) * hq
  · rw [h8_rec]
    have hq_sq : bulkGap q qi * (bulkGap q qi + 4) = (q - qi) ^ 2 := by
      unfold bulkGap; linear_combination 4 * hq
    rw [hq_sq]
    ring

/-! ## §3. `F16` Jucys–Murphy `J_k - 1` Uniqueness, `H₅(q)` Conjugate-Hook Duality & Narrowed Obstruction (`[CommRing R]`) -/

/-- **Relative-Centralizer Affine Uniqueness of `J_k - 1` across `H₂ ↪ H₃ ↪ H₄ ↪ H₅`:**
On any 2-channel relative centralizer spanned by `{1, J_k}`, imposing classical vanishing
(`c₀ + c₁ = 0` at `q = 1`) uniquely forces `c₀ + c₁ J_k = c₁ (J_k - 1)`, with spectral gap
`c₁ Δ_k^{JM}` locked to `N5`'s Frohman–Gelca winding `Δ_k^{JM} = q^{k-3} W_FG(k-1)`. -/
theorem jm_relative_centralizer_affine_uniqueness {q qi : R} (hq : q * qi = 1) (c₀ c₁ jVal : R)
    (h_vanish : c₀ + c₁ = 0) :
    c₀ + c₁ * jVal = c₁ * (jVal - 1) ∧
      jmGap q qi 1 = wFG q qi 2 ∧
      jmGap q qi 2 = q * wFG q qi 3 ∧
      jmGap q qi 3 = q ^ 2 * wFG q qi 4 := by
  have h2 : q ^ 2 * qi ^ 2 = 1 := pow_mul_pow_eq_one hq 2
  refine ⟨by linear_combination h_vanish, ?_, ?_, ?_⟩
  · unfold jmGap wFG; ring
  · unfold jmGap wFG; linear_combination qi ^ 2 * hq
  · unfold jmGap wFG; linear_combination qi ^ 2 * h2

/-- **Exact `H₅(q)` Conjugate-Hook Chiral Duality & `W_FG(5)` Asymmetries:**
Under chiral mirror reflection `q ↔ q⁻¹`:
1. `Z₅((5))(q⁻¹) = Z₅((1⁵))(q)`, `Z₅((4,1))(q⁻¹) = Z₅((2,1,1,1))(q)`, `Z₅((3,1,1))(q⁻¹) = Z₅((3,1,1))(q)`;
2. Exact bar-odd conjugate gaps:
   `Z₅((5)) - Z₅((1⁵)) = [4]_q W_FG(5)` and `Z₅((4,1)) - Z₅((2,1,1,1)) = [2]_q W_FG(5)`;
3. Exact bar-even self-conjugate midpoint:
   `Z₅((3,1,1)) = ([2]_q² + 1) |Q|(|Q| + 4)`. -/
theorem h5_hook_z5_chiral_duality_and_asymmetries {q qi : R} (hq : q * qi = 1) :
    (z5Hook5 qi = z5Hook11111 qi) ∧
      (z5Hook41 qi q = z5Hook2111 q qi) ∧
      (z5Hook311 qi q = z5Hook311 q qi) ∧
      (z5Hook5 q - z5Hook11111 qi = qInt4 q qi * wFG q qi 5) ∧
      (z5Hook41 q qi - z5Hook2111 q qi = qInt2 q qi * wFG q qi 5) ∧
      (z5Hook311 q qi = (qInt2 q qi ^ 2 + 1) * (bulkGap q qi * (bulkGap q qi + 4))) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold z5Hook5 z5Hook11111 jmPos jmNeg; ring
  · unfold z5Hook41 z5Hook2111 jmPos jmNeg; ring
  · unfold z5Hook311 jmPos jmNeg; ring
  · unfold z5Hook5 z5Hook11111 jmPos jmNeg qInt4 wFG
    linear_combination
      (-q ^ 4 * qi ^ 2 - q ^ 4 - q ^ 3 * qi + q ^ 2 * qi ^ 4 - q ^ 2 + q * qi ^ 3 + qi ^ 4 + qi ^ 2) * hq
  · unfold z5Hook41 z5Hook2111 jmPos jmNeg qInt2 wFG
    linear_combination (-q ^ 4 + qi ^ 4) * hq
  · have hq_sq : bulkGap q qi * (bulkGap q qi + 4) = (q - qi) ^ 2 := by
      unfold bulkGap; linear_combination 4 * hq
    rw [hq_sq]
    unfold z5Hook311 jmPos jmNeg qInt2
    linear_combination (2 * q * qi + 4) * hq

/-- Exact bar-even conjugate-hook sums in `H₅(q)` as explicit sums of `N5` winding squares. -/
theorem h5_hook_conjugate_sums_as_winding_squares {q qi : R} (hq : q * qi = 1) :
    z5Hook5 q + z5Hook11111 qi =
        wFG q qi 1 ^ 2 + wFG q qi 2 ^ 2 + wFG q qi 3 ^ 2 + wFG q qi 4 ^ 2 ∧
      z5Hook41 q qi + z5Hook2111 q qi =
        2 * wFG q qi 1 ^ 2 + wFG q qi 2 ^ 2 + wFG q qi 3 ^ 2 := by
  have h1 : q * qi = 1 := hq
  have h2 : q ^ 2 * qi ^ 2 = 1 := pow_mul_pow_eq_one hq 2
  have h3 : q ^ 3 * qi ^ 3 = 1 := pow_mul_pow_eq_one hq 3
  have h4 : q ^ 4 * qi ^ 4 = 1 := pow_mul_pow_eq_one hq 4
  constructor
  · unfold z5Hook5 z5Hook11111 jmPos jmNeg wFG
    linear_combination 2 * h1 + 2 * h2 + 2 * h3 + 2 * h4
  · unfold z5Hook41 z5Hook2111 jmPos jmNeg wFG
    linear_combination 4 * h1 + 2 * h2 + 2 * h3

/-- **Exact `F16 ⊥ F15` Chirality-Preserving Orthogonality:**
In any associative ring `A`, if `Π_L` and `Π_R` are orthogonal chirality projectors (`Π_L * Π_R = 0`)
and `J` commutes with `Π_L` (as `J₂ - 1` commutes with `H₂(q) = ⟨σ₀⟩`), then the chirality-flipping
sandwich `Π_L * J * Π_R` vanishes identically. -/
theorem f16_chirality_preserving_orthogonality {A : Type*} [Ring A] (PiL PiR J : A)
    (h_orth : PiL * PiR = 0) (h_comm : PiL * J = J * PiL) :
    PiL * J * PiR = 0 := by
  calc PiL * J * PiR = J * PiL * PiR := by rw [h_comm]
    _ = J * (PiL * PiR) := by rw [mul_assoc]
    _ = J * 0 := by rw [h_orth]
    _ = 0 := by rw [mul_zero]

/-- **Narrowed `F16` Scalar-Vacuum Obstruction:**
On any sector where `J_k - 1` acts as a central scalar `J` (`∀ T, J * T = T * J`), its
commutator with every operator `T` vanishes identically (`J * T - T * J = 0`), so `J_k - 1`
cannot generate off-diagonal charged-current or Higgs-vacuum transitions. -/
theorem f16_scalar_vacuum_commutator_zero {A : Type*} [Ring A] (J T : A)
    (h_central : ∀ X : A, J * X = X * J) :
    J * T - T * J = 0 := by
  rw [h_central T, sub_self]

/-- Exact `N26` Borromean chiral oddness `Δ_np(q⁻¹, q) = -Δ_np(q, q⁻¹)` and core evenness. -/
theorem borromean_chiral_parity (q qi : R) :
    borromeanCore qi q = borromeanCore q qi ∧
      borromeanDeltaNP qi q = -borromeanDeltaNP q qi := by
  have hc : borromeanCore qi q = borromeanCore q qi := by
    unfold borromeanCore qInt3; ring
  refine ⟨hc, ?_⟩
  unfold borromeanDeltaNP
  rw [hc]
  ring

end CommRingAlgebra

/-! ## §4. Ordered-Ring Uniqueness, Exhaustion & Unified 4-Row Chiral Orientation Lock -/

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private theorem pos_of_mul_pos_left {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  nlinarith

private theorem sq_pos_of_pos' {a : R} (ha : 0 < a) : 0 < a ^ 2 := by
  nlinarith

private theorem pow_gt_one {q : R} (h1 : 1 < q) : ∀ n : ℕ, 0 < n → 1 < q ^ n := by
  intro n hn
  induction n with
  | zero => exact absurd hn (lt_irrefl 0)
  | succ k ih =>
    cases k with
    | zero => simpa using h1
    | succ m =>
      have hk : 1 < q ^ (m + 1) := ih (Nat.succ_pos m)
      have hq0 : 0 < q := lt_trans zero_lt_one h1
      have : q ^ (m + 2) = q ^ (m + 1) * q := by ring
      rw [this]
      nlinarith

private theorem pow_strict_mono_of_gt_one {q : R} (h1 : 1 < q) {m n : ℕ} (hmn : m < n) :
    q ^ m < q ^ n := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hmn
  have hqm : 0 < q ^ m := by
    cases m with
    | zero => simp
    | succ k => exact lt_trans zero_lt_one (pow_gt_one h1 (k + 1) (Nat.succ_pos k))
  have hqd : 1 < q ^ (d + 1) := pow_gt_one h1 (d + 1) (Nat.succ_pos d)
  have hpow : q ^ (m + d + 1) = q ^ m * q ^ (d + 1) := by ring
  rw [hpow]
  nlinarith

private theorem qi_pos_and_lt_one {q qi : R} (hq : q * qi = 1) (h1 : 1 < q) :
    0 < qi ∧ qi < 1 := by
  have hq0 : 0 < q := lt_trans zero_lt_one h1
  have hqi0 : 0 < qi := pos_of_mul_pos_left hq0 (by rw [hq]; exact zero_lt_one)
  have hqi1 : qi < 1 := by nlinarith
  exact ⟨hqi0, hqi1⟩

private theorem qi_pow_lt_one {q qi : R} (hq : q * qi = 1) (h1 : 1 < q) {n : ℕ} (hn : 0 < n) :
    0 < qi ^ n ∧ qi ^ n < 1 := by
  have hqn : 1 < q ^ n := pow_gt_one h1 n hn
  have hprod : q ^ n * qi ^ n = 1 := pow_mul_pow_eq_one hq n
  have hqn0 : 0 < q ^ n := lt_trans zero_lt_one hqn
  have hqin0 : 0 < qi ^ n := pos_of_mul_pos_left hqn0 (by rw [hprod]; exact zero_lt_one)
  have hqin1 : qi ^ n < 1 := by nlinarith
  exact ⟨hqin0, hqin1⟩

private theorem qi_pow_strict_anti_of_gt_one {q qi : R} (hq : q * qi = 1) (h1 : 1 < q)
    {m n : ℕ} (hmn : m < n) :
    qi ^ n < qi ^ m := by
  have hqn_gt : q ^ m < q ^ n := pow_strict_mono_of_gt_one h1 hmn
  have hm : q ^ m * qi ^ m = 1 := pow_mul_pow_eq_one hq m
  have hn : q ^ n * qi ^ n = 1 := pow_mul_pow_eq_one hq n
  have hqm0 : 0 < q ^ m := by
    cases m with
    | zero => simp
    | succ k => exact lt_trans zero_lt_one (pow_gt_one h1 (k + 1) (Nat.succ_pos k))
  have hqn0 : 0 < q ^ n := lt_trans hqm0 hqn_gt
  have hqin0 : 0 < qi ^ n := pos_of_mul_pos_left hqn0 (by rw [hn]; exact zero_lt_one)
  nlinarith

/-- Strict positivity and strict monotonicity of `N5` Frohman–Gelca windings `W_FG(n)` for `q > 1`. -/
theorem wFG_strict_pos_and_mono {q qi : R} (hq : q * qi = 1) (h1 : 1 < q) :
    (∀ n : ℕ, 0 < n → 0 < wFG q qi n) ∧
      (∀ m n : ℕ, m < n → wFG q qi m < wFG q qi n) := by
  constructor
  · intro n hn
    unfold wFG
    have hqn : 1 < q ^ n := pow_gt_one h1 n hn
    have hqin : qi ^ n < 1 := (qi_pow_lt_one hq h1 hn).2
    linarith
  · intro m n hmn
    unfold wFG
    have hq_lt : q ^ m < q ^ n := pow_strict_mono_of_gt_one h1 hmn
    have hqi_lt : qi ^ n < qi ^ m := qi_pow_strict_anti_of_gt_one hq h1 hmn
    linarith

/-- **Strict Ordering & End-Slot Norm Minimality of the 4-Slot `B-L` Clebsch Spectrum (`N5` + `F11`):**
For every `q > 1` (`q * q⁻¹ = 1`):
1. `g = λ₃ < λ₂ < λ₁ < λ₀ = ḡ < 0`;
2. `0 < -ḡ < 3 < -g` (the classical `-3` sits strictly between the two `45_H` end-slot values);
3. `g ḡ < λ₁ λ₂` (colour-commuting end slots strictly minimize the bar-even `B-L` Clebsch norm). -/
theorem bl_four_slot_strict_ordering_and_end_norm_minimality {q qi : R}
    (hq : q * qi = 1) (h1 : 1 < q) :
    (blSlot3 q qi < blSlot2 q qi ∧ blSlot2 q qi < blSlot1 q qi ∧
      blSlot1 q qi < blSlot0 q qi ∧ blSlot0 q qi < 0) ∧
      (blSlot3 q qi < -3 ∧ -3 < blSlot0 q qi) ∧
      (blSlot0 q qi * blSlot3 q qi < blSlot1 q qi * blSlot2 q qi) := by
  have hw4 : 0 < wFG q qi 4 := (wFG_strict_pos_and_mono hq h1).1 4 (by norm_num)
  have hw2 : 0 < wFG q qi 2 := (wFG_strict_pos_and_mono hq h1).1 2 (by norm_num)
  have hq0 : 0 < q := lt_trans zero_lt_one h1
  have hqi0 : 0 < qi := (qi_pos_and_lt_one hq h1).1
  have hq2_pos : 0 < q ^ 2 := sq_pos_of_pos' hq0
  have hqi2_pos : 0 < qi ^ 2 := sq_pos_of_pos' hqi0
  have hprog := bl_four_slot_geometric_fg_progression hq
  have hnorm := bl_end_slot_vs_middle_slot_norm_gap hq
  have hq2_gt1 : 1 < q ^ 2 := pow_gt_one h1 2 (by norm_num)
  have hq4_gt1 : 1 < q ^ 4 := pow_gt_one h1 4 (by norm_num)
  have hq6_gt1 : 1 < q ^ 6 := pow_gt_one h1 6 (by norm_num)
  have hqi2_lt1 : qi ^ 2 < 1 := (qi_pow_lt_one hq h1 (by norm_num : 0 < 2)).2
  have hqi4_lt1 : qi ^ 4 < 1 := (qi_pow_lt_one hq h1 (by norm_num : 0 < 4)).2
  have hqi6_lt1 : qi ^ 6 < 1 := (qi_pow_lt_one hq h1 (by norm_num : 0 < 6)).2
  have hqi4_pos : 0 < qi ^ 4 := (qi_pow_lt_one hq h1 (by norm_num : 0 < 4)).1
  have hq3_pos : 0 < qInt3 q qi := by unfold qInt3; nlinarith
  have hbl3_exp : blSlot3 q qi = -(q ^ 6 + q ^ 4 + q ^ 2) := by
    unfold blSlot3 qInt3
    linear_combination -q ^ 2 * pow_mul_pow_eq_one hq 2
  have hbl0_exp : blSlot0 q qi = -(qi ^ 2 + qi ^ 4 + qi ^ 6) := by
    unfold blSlot0 qInt3
    linear_combination -qi ^ 2 * pow_mul_pow_eq_one hq 2
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩, ?_⟩
  · have : 0 < q ^ 2 * wFG q qi 4 := mul_pos hq2_pos hw4
    linarith [hprog.2.2.1]
  · linarith [hprog.2.1]
  · have : 0 < qi ^ 2 * wFG q qi 4 := mul_pos hqi2_pos hw4
    linarith [hprog.1]
  · unfold blSlot0
    have : 0 < qi ^ 4 * qInt3 q qi := mul_pos hqi4_pos hq3_pos
    linarith
  · rw [hbl3_exp]; linarith
  · rw [hbl0_exp]; linarith
  · have : 0 < wFG q qi 2 * wFG q qi 4 := mul_pos hw2 hw4
    linarith [hnorm.2.1]

/-- **Non-Circular Exponent Uniqueness of the Higgs Rung `2k = 8 = 2 g(Σ₄)` in `F15`:**
Over EVERY ordered commutative ring with `q > 1` (`q * q⁻¹ = 1`) and EVERY `k : ℕ`:
1. `[2]_q [3]_q A_{2k} = g² - ḡ² ↔ k = 4` (uniquely locked to `N5`/`F11` `45_H` Clebsch defect);
2. `q² [2]_q A_{2k} = [3]_q (q⁴ + q⁻⁴) Δ₅^{JM} ↔ k = 4` (uniquely locked to `F16` Bring `H₅(q)`). -/
theorem f15_higgs_exponent_k4_uniqueness {q qi : R} (hq : q * qi = 1) (h1 : 1 < q) (k : ℕ) :
    (qInt2 q qi * qInt3 q qi * yukawaRec q qi (2 * k) = blSlot3 q qi ^ 2 - blSlot0 q qi ^ 2 ↔
        k = 4) ∧
      (q ^ 2 * qInt2 q qi * yukawaRec q qi (2 * k) =
          qInt3 q qi * (q ^ 4 + qi ^ 4) * jmGap q qi 3 ↔
        k = 4) := by
  have hq0 : 0 < q := lt_trans zero_lt_one h1
  have hqi0 : 0 < qi := (qi_pos_and_lt_one hq h1).1
  have hq3_pos : 0 < qInt3 q qi := by unfold qInt3; nlinarith
  have hq3_sq_pos : 0 < qInt3 q qi ^ 2 := sq_pos_of_pos' hq3_pos
  have hq2_pos : 0 < q ^ 2 := sq_pos_of_pos' hq0
  have hmono := (wFG_strict_pos_and_mono hq h1).2
  have hk_closed : qInt2 q qi * yukawaRec q qi (2 * k) = qInt3 q qi * wFG q qi (2 * k) :=
    (yukawaRec_closed_form_all_nat hq k).1
  have h8_closed : qInt2 q qi * yukawaRec q qi 8 = qInt3 q qi * wFG q qi 8 :=
    (yukawaRec_closed_form_all_nat hq 4).1
  have hmaster := f15_higgs_rung_k4_master_lock hq
  have h_wfg_inj : wFG q qi (2 * k) = wFG q qi 8 → k = 4 := by
    intro heq
    rcases lt_trichotomy k 4 with hlt | rfl | hgt
    · have : wFG q qi (2 * k) < wFG q qi 8 := hmono (2 * k) 8 (by omega)
      linarith
    · rfl
    · have : wFG q qi 8 < wFG q qi (2 * k) := hmono 8 (2 * k) (by omega)
      linarith
  constructor
  · constructor
    · intro h_eq
      have h_lhs : qInt2 q qi * qInt3 q qi * yukawaRec q qi (2 * k) =
          qInt3 q qi ^ 2 * wFG q qi (2 * k) := by
        calc qInt2 q qi * qInt3 q qi * yukawaRec q qi (2 * k)
            = qInt3 q qi * (qInt2 q qi * yukawaRec q qi (2 * k)) := by ring
          _ = qInt3 q qi ^ 2 * wFG q qi (2 * k) := by rw [hk_closed]; ring
      have h_rhs : blSlot3 q qi ^ 2 - blSlot0 q qi ^ 2 = qInt3 q qi ^ 2 * wFG q qi 8 := by
        unfold blSlot3 blSlot0 wFG; ring
      have hdiff : qInt3 q qi ^ 2 * (wFG q qi (2 * k) - wFG q qi 8) = 0 := by
        linarith
      rcases mul_eq_zero.mp hdiff with h0 | h0
      · linarith
      · exact h_wfg_inj (by linarith)
    · rintro rfl
      exact hmaster.2.1
  · constructor
    · intro h_eq
      have h_eq' : q ^ 2 * qInt2 q qi * yukawaRec q qi (2 * k) =
          q ^ 2 * qInt2 q qi * yukawaRec q qi 8 := by
        linarith [hmaster.2.2.1]
      have h_lhs : q ^ 2 * qInt2 q qi * yukawaRec q qi (2 * k) =
          q ^ 2 * qInt3 q qi * wFG q qi (2 * k) := by
        calc q ^ 2 * qInt2 q qi * yukawaRec q qi (2 * k)
            = q ^ 2 * (qInt2 q qi * yukawaRec q qi (2 * k)) := by ring
          _ = q ^ 2 * qInt3 q qi * wFG q qi (2 * k) := by rw [hk_closed]; ring
      have h_rhs : q ^ 2 * qInt2 q qi * yukawaRec q qi 8 =
          q ^ 2 * qInt3 q qi * wFG q qi 8 := by
        calc q ^ 2 * qInt2 q qi * yukawaRec q qi 8
            = q ^ 2 * (qInt2 q qi * yukawaRec q qi 8) := by ring
          _ = q ^ 2 * qInt3 q qi * wFG q qi 8 := by rw [h8_closed]; ring
      have hpos : 0 < q ^ 2 * qInt3 q qi := mul_pos hq2_pos hq3_pos
      have hdiff : (q ^ 2 * qInt3 q qi) * (wFG q qi (2 * k) - wFG q qi 8) = 0 := by
        linarith
      rcases mul_eq_zero.mp hdiff with h0 | h0
      · linarith
      · exact h_wfg_inj (by linarith)
    · rintro rfl
      exact hmaster.2.2.1

/-- **Strict `F15` Bar-Odd Mass-Squared Obstruction (Honoring PR #19629):**
For EVERY pure-braid even exponent `2k` (`k ≥ 1`) and EVERY ordered ring with `q > 1`:
`A_{2k}(q, q⁻¹) > 0` and `A_{2k}(q, q⁻¹) · A_{2k}(q⁻¹, q) = -A_{2k}² < 0`, while every odd
exponent `2k+1` has `A_{2k+1}(q, q⁻¹) > 0` and `A_{2k+1}(q, q⁻¹) · A_{2k+1}(q⁻¹, q) > 0`. -/
theorem f15_even_pure_braid_premise_b_strict_obstruction {q qi : R} (hq : q * qi = 1)
    (h1 : 1 < q) (k : ℕ) :
    (0 < k → 0 < yukawaRec q qi (2 * k) ∧
        yukawaRec q qi (2 * k) * yukawaRec qi q (2 * k) < 0) ∧
      (0 < yukawaRec q qi (2 * k + 1) ∧
        0 < yukawaRec q qi (2 * k + 1) * yukawaRec qi q (2 * k + 1)) := by
  have hq0 : 0 < q := lt_trans zero_lt_one h1
  have hqi0 : 0 < qi := (qi_pos_and_lt_one hq h1).1
  have hq2_pos : 0 < qInt2 q qi := by unfold qInt2; linarith
  have hq3_pos : 0 < qInt3 q qi := by unfold qInt3; nlinarith
  have hcl := yukawaRec_closed_form_all_nat hq k
  have hdich := f15_premise_b_product_sign_dichotomy q qi k
  constructor
  · intro hk
    have hw_pos : 0 < wFG q qi (2 * k) := (wFG_strict_pos_and_mono hq h1).1 (2 * k) (by omega)
    have hprod_pos : 0 < qInt2 q qi * yukawaRec q qi (2 * k) := by
      rw [hcl.1]; exact mul_pos hq3_pos hw_pos
    have hA_pos : 0 < yukawaRec q qi (2 * k) := pos_of_mul_pos_left hq2_pos hprod_pos
    have hsq_pos : 0 < yukawaRec q qi (2 * k) ^ 2 := sq_pos_of_pos' hA_pos
    exact ⟨hA_pos, by rw [hdich.1]; linarith⟩
  · have hqp : 0 < q ^ (2 * k + 1) := lt_trans zero_lt_one (pow_gt_one h1 (2 * k + 1) (by omega))
    have hqip : 0 < qi ^ (2 * k + 1) := (qi_pow_lt_one hq h1 (by omega : 0 < 2 * k + 1)).1
    have hsum_pos : 0 < q ^ (2 * k + 1) + qi ^ (2 * k + 1) := by linarith
    have hprod_pos : 0 < qInt2 q qi * yukawaRec q qi (2 * k + 1) := by
      rw [hcl.2]; exact mul_pos hq3_pos hsum_pos
    have hA_pos : 0 < yukawaRec q qi (2 * k + 1) := pos_of_mul_pos_left hq2_pos hprod_pos
    have hsq_pos : 0 < yukawaRec q qi (2 * k + 1) ^ 2 := sq_pos_of_pos' hA_pos
    exact ⟨hA_pos, by rw [hdich.2]; exact hsq_pos⟩

/-- **Strict `H₅(q)` Conjugate-Hook Chiral Asymmetry Bounds (`F16`):**
For every `q > 1`:
1. `0 < Z₅((3,1,1))` (bar-even self-conjugate midpoint is strictly positive);
2. `0 < Z₅((4,1)) - Z₅((2,1,1,1))` and `2 · (Z₅((4,1)) - Z₅((2,1,1,1))) < Z₅((5)) - Z₅((1⁵))`
   (since `[4]_q - 2 [2]_q = [2]_q (q - q⁻¹)² > 0`). -/
theorem h5_hook_chiral_asymmetry_strict_bounds {q qi : R} (hq : q * qi = 1) (h1 : 1 < q) :
    0 < z5Hook311 q qi ∧
      0 < z5Hook41 q qi - z5Hook2111 q qi ∧
      2 * (z5Hook41 q qi - z5Hook2111 q qi) < z5Hook5 q - z5Hook11111 qi := by
  have hq0 : 0 < q := lt_trans zero_lt_one h1
  have hqi0 : 0 < qi := (qi_pos_and_lt_one hq h1).1
  have hq2_pos : 0 < qInt2 q qi := by unfold qInt2; linarith
  have hw5_pos : 0 < wFG q qi 5 := (wFG_strict_pos_and_mono hq h1).1 5 (by norm_num)
  have hq_sub : 0 < q - qi := by linarith [(qi_pos_and_lt_one hq h1).2]
  have hsq : 0 < (q - qi) ^ 2 := sq_pos_of_pos' hq_sub
  have hdu := h5_hook_z5_chiral_duality_and_asymmetries hq
  have hgap_eq : qInt4 q qi - 2 * qInt2 q qi = qInt2 q qi * (q - qi) ^ 2 := by
    unfold qInt4 qInt2
    linear_combination (q + qi) * hq
  have hq_sq : bulkGap q qi * (bulkGap q qi + 4) = (q - qi) ^ 2 := by
    unfold bulkGap; linear_combination 4 * hq
  refine ⟨?_, ?_, ?_⟩
  · rw [hdu.2.2.2.2.2, hq_sq]
    have hfac : 0 < qInt2 q qi ^ 2 + 1 := by nlinarith
    exact mul_pos hfac hsq
  · rw [hdu.2.2.2.2.1]
    exact mul_pos hq2_pos hw5_pos
  · rw [hdu.2.2.2.1, hdu.2.2.2.2.1]
    have hdiff_pos : 0 < (qInt4 q qi - 2 * qInt2 q qi) * wFG q qi 5 := by
      rw [hgap_eq]
      exact mul_pos (mul_pos hq2_pos hsq) hw5_pos
    linarith

/-- **Unified 4-Row Chiral Orientation ↔ `N18` Passivity Equivalence (`N5 + N26 + F15 + F16`):**
Over EVERY ordered commutative ring with `q * q⁻¹ = 1` and `0 < q`, the physical chiral
orientation `1 < q` is algebraically equivalent (`↔`) to EVERY ONE of:
1. `N18` KMS passivity `q⁻² < 1`;
2. `N5` Frohman–Gelca winding positivity `0 < W_FG(4)`;
3. `F11`/`N5` `45_H` Clebsch hierarchy `ḡ² < g²`;
4. `F15` Higgs-rung amplitude positivity `0 < A₈`;
5. `F16` Bring conjugate-hook ordering `Z₅((2,1,1,1)) < Z₅((4,1))`. -/
theorem four_row_chiral_orientation_iff_passivity {q qi : R} (hq : q * qi = 1) (hq0 : 0 < q) :
    (1 < q ↔ qi ^ 2 < 1) ∧
      (1 < q ↔ 0 < wFG q qi 4) ∧
      (1 < q ↔ blSlot0 q qi ^ 2 < blSlot3 q qi ^ 2) ∧
      (1 < q ↔ 0 < yukawaRec q qi 8) ∧
      (1 < q ↔ z5Hook2111 q qi < z5Hook41 q qi) := by
  have hqi0 : 0 < qi := pos_of_mul_pos_left hq0 (by rw [hq]; exact zero_lt_one)
  have h_sym_le : q ≤ 1 → 1 ≤ qi := by
    intro hle
    rcases le_or_gt 1 qi with hge | hlt
    · exact hge
    · exfalso; nlinarith
  have h_wfg_nonpos_of_le : ∀ n : ℕ, q ≤ 1 → wFG q qi n ≤ 0 := by
    intro n hle
    have hqi_ge : 1 ≤ qi := h_sym_le hle
    rcases eq_or_lt_of_le hle with rfl | hlt
    · have hqi1 : qi = 1 := by linarith
      subst hqi1; unfold wFG; simp
    · have hqi_gt : 1 < qi := by nlinarith
      cases n with
      | zero => unfold wFG; simp
      | succ m =>
        have hw_rev : 0 < wFG qi q (m + 1) :=
          (wFG_strict_pos_and_mono (by rw [mul_comm]; exact hq) hqi_gt).1 (m + 1) (Nat.succ_pos m)
        unfold wFG at hw_rev ⊢
        linarith
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · constructor
    · intro h1; exact (qi_pow_lt_one hq h1 (by norm_num : 0 < 2)).2
    · intro hqi2
      rcases lt_or_ge 1 q with h1 | hle
      · exact h1
      · exfalso
        have hqi_ge : 1 ≤ qi := h_sym_le hle
        nlinarith
  · constructor
    · intro h1; exact (wFG_strict_pos_and_mono hq h1).1 4 (by norm_num)
    · intro hw
      rcases lt_or_ge 1 q with h1 | hle
      · exact h1
      · exfalso
        have := h_wfg_nonpos_of_le 4 hle
        linarith
  · have h_diff : blSlot3 q qi ^ 2 - blSlot0 q qi ^ 2 = qInt3 q qi ^ 2 * wFG q qi 8 := by
      unfold blSlot3 blSlot0 wFG; ring
    have hq3_pos : 0 < qInt3 q qi := by unfold qInt3; nlinarith
    have hq3_sq_pos : 0 < qInt3 q qi ^ 2 := sq_pos_of_pos' hq3_pos
    constructor
    · intro h1
      have hw8 : 0 < wFG q qi 8 := (wFG_strict_pos_and_mono hq h1).1 8 (by norm_num)
      have : 0 < qInt3 q qi ^ 2 * wFG q qi 8 := mul_pos hq3_sq_pos hw8
      linarith
    · intro hbl
      rcases lt_or_ge 1 q with h1 | hle
      · exact h1
      · exfalso
        have hw8 : wFG q qi 8 ≤ 0 := h_wfg_nonpos_of_le 8 hle
        have : qInt3 q qi ^ 2 * wFG q qi 8 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq3_sq_pos) hw8
        linarith
  · have hcl8 : qInt2 q qi * yukawaRec q qi 8 = qInt3 q qi * wFG q qi 8 :=
      (yukawaRec_closed_form_all_nat hq 4).1
    have hq2_pos : 0 < qInt2 q qi := by unfold qInt2; linarith
    have hq3_pos : 0 < qInt3 q qi := by unfold qInt3; nlinarith
    constructor
    · intro h1
      exact (f15_even_pure_braid_premise_b_strict_obstruction hq h1 4).1 (by norm_num) |>.1
    · intro hA
      rcases lt_or_ge 1 q with h1 | hle
      · exact h1
      · exfalso
        have hw8 : wFG q qi 8 ≤ 0 := h_wfg_nonpos_of_le 8 hle
        have h_rhs : qInt3 q qi * wFG q qi 8 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq3_pos) hw8
        have h_lhs : 0 < qInt2 q qi * yukawaRec q qi 8 := mul_pos hq2_pos hA
        linarith
  · have hdu := (h5_hook_z5_chiral_duality_and_asymmetries hq).2.2.2.2.1
    have hq2_pos : 0 < qInt2 q qi := by unfold qInt2; linarith
    constructor
    · intro h1
      have := (h5_hook_chiral_asymmetry_strict_bounds hq h1).2.1
      linarith
    · intro hz
      rcases lt_or_ge 1 q with h1 | hle
      · exact h1
      · exfalso
        have hw5 : wFG q qi 5 ≤ 0 := h_wfg_nonpos_of_le 5 hle
        have h_rhs : qInt2 q qi * wFG q qi 5 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq2_pos) hw5
        linarith

/-- **Physical Patch (`1 < q ≤ 6/5`, containing proton-pinned `q₀ ≈ 1.10997858`) Simultaneous `N26` + `N5` + `F15` + `F16` Sign Lock (and Chiral Mirror Reversal):**
On `1 < q` with `5 * q ≤ 6`, `borromeanDeltaNP q qi > 0` locks simultaneously with `W_FG(4) > 0`,
`A₈ > 0`, `ḡ² < g²`, and `Z₅((2,1,1,1)) < Z₅((4,1))`; and under chiral reflection `(q, qi) ↦ (qi, q)`
every single one of these five chiral-odd observables reverses sign strictly. -/
theorem n26_physical_patch_chiral_sign_lock_and_mirror_reversal {q qi : R}
    (hq : q * qi = 1) (h1 : 1 < q) (h65 : 5 * q ≤ 6) :
    (0 < borromeanCore q qi ∧ 0 < borromeanDeltaNP q qi ∧
      0 < wFG q qi 4 ∧ 0 < yukawaRec q qi 8 ∧ z5Hook2111 q qi < z5Hook41 q qi) ∧
      (borromeanDeltaNP qi q < 0 ∧ wFG qi q 4 < 0 ∧
        yukawaRec qi q 8 < 0 ∧ z5Hook41 qi q < z5Hook2111 qi q) := by
  have hq0 : 0 < q := lt_trans zero_lt_one h1
  have hqi_b := qi_pos_and_lt_one hq h1
  have hqi0 : 0 < qi := hqi_b.1
  have hqi1 : qi < 1 := hqi_b.2
  -- On 1 < q ≤ 6/5, 0 < q - qi = (q^2 - 1)/q < 11/25 < 1/2, so (q - qi)^4 * [3]_q < (1/16)*(13/4) < 3.
  have h5q_ge : (5 : R) ≤ 5 * q := by linarith
  have h_sub_pos : 0 < q - qi := by linarith
  have h_25q_sub : 25 * (q ^ 2 - 1) ≤ 11 := by
    have ha : (0 : R) ≤ 5 * q - 5 := by linarith
    have hb : 5 * q - 5 ≤ 1 := by linarith
    have hc : (0 : R) ≤ 5 * q + 5 := by linarith
    have hd : 5 * q + 5 ≤ 11 := by linarith
    have hprod : (5 * q - 5) * (5 * q + 5) ≤ 1 * 11 :=
      le_trans (mul_le_mul_of_nonneg_right hb hc) (mul_le_mul_of_nonneg_left hd (by norm_num))
    linarith
  have h_2h_lt_1 : 2 * (q - qi) < 1 := by
    have hq_mul : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hq
    have : 25 * (q - qi) ≤ 25 * (q ^ 2 - 1) := by
      have : 0 ≤ (q - 1) * (q - qi) := mul_nonneg (by linarith) (le_of_lt h_sub_pos)
      linarith
    linarith
  have h_4h2_lt_1 : 4 * (q - qi) ^ 2 < 1 := by nlinarith
  have h_16h4_lt_1 : 16 * (q - qi) ^ 4 < 1 := by
    have hsq_pos : 0 < (q - qi) ^ 2 := sq_pos_of_pos' h_sub_pos
    have : (4 * (q - qi) ^ 2) * (4 * (q - qi) ^ 2) < 1 * 1 := by nlinarith
    linarith
  have h_q3_eq : qInt3 q qi = (q - qi) ^ 2 + 3 := by
    unfold qInt3; linear_combination 2 * hq
  have h_q3_lt_4 : qInt3 q qi < 4 := by
    rw [h_q3_eq]; linarith
  have h_q3_pos : 0 < qInt3 q qi := by unfold qInt3; nlinarith
  have h_h4_pos : 0 < (q - qi) ^ 4 := by
    have hsq_pos : 0 < (q - qi) ^ 2 := sq_pos_of_pos' h_sub_pos
    have : (q - qi) ^ 4 = (q - qi) ^ 2 * (q - qi) ^ 2 := by ring
    rw [this]; exact mul_pos hsq_pos hsq_pos
  have hcore_pos : 0 < borromeanCore q qi := by
    unfold borromeanCore
    have : (q - qi) ^ 4 * qInt3 q qi < (q - qi) ^ 4 * 4 :=
      mul_lt_mul_of_pos_left h_q3_lt_4 h_h4_pos
    linarith
  have hdelta_pos : 0 < borromeanDeltaNP q qi := mul_pos h_sub_pos hcore_pos
  have hiff := four_row_chiral_orientation_iff_passivity hq hq0
  have hw4_pos : 0 < wFG q qi 4 := hiff.2.1.mp h1
  have hA8_pos : 0 < yukawaRec q qi 8 := hiff.2.2.2.1.mp h1
  have hz_lt : z5Hook2111 q qi < z5Hook41 q qi := hiff.2.2.2.2.mp h1
  have hbp := borromean_chiral_parity q qi
  have hA8_par := (yukawaRec_chiral_parity_all_nat q qi 4).1
  have hdu := h5_hook_z5_chiral_duality_and_asymmetries hq
  have hdu_rev : z5Hook2111 qi q = z5Hook41 q qi := by
    unfold z5Hook2111 z5Hook41 jmPos jmNeg; ring
  refine ⟨⟨hcore_pos, hdelta_pos, hw4_pos, hA8_pos, hz_lt⟩, ?_, ?_, ?_, ?_⟩
  · rw [hbp.2]; linarith
  · unfold wFG at hw4_pos ⊢; linarith
  · rw [hA8_par]; linarith
  · rw [hdu.2.1, hdu_rev]; exact hz_lt

end OrderedRingTheorems

/-! ## §5. Honest `§3b-cond` Open-Boundary Premise (`fake_retirements = 0`, Zero Global Instances) -/

/-- Honest `§3b-cond` open-boundary premise explicitly recording the irreducible physical Reading /
root boundaries across all four rows (`N5`, `N26`, `F15`, `F16`) with ZERO global instances and
`fake_retirements = 0`:
- `N5` (Dependent on `N26`): `45_H` `B-L` Clebsch algebra and `W_FG(g)` identities are proved
  unconditionally; the physical lepton-ladder / Koide phase reading stays open.
- `N26` (Top-level root): chiral orientation `1 < q` ↔ `N18` KMS passivity `q⁻² < 1` ↔
  Borromean `Δ_np > 0` is proved unconditionally; one-strand-per-constituent stays a root.
- `F15` (Reading, per PR #19629): amplitude identities, `2k = 8` exponent uniqueness, and the
  bar-odd Premise-B obstruction `A_{2k} Ā_{2k} = -A_{2k}² < 0` are proved unconditionally; `F15`
  is NOT a Premise-B mass term and NOT a three-generation hierarchy in `H₃(q)`.
- `F16` (Reading, label narrowed): relative-centralizer uniqueness of `J_k - 1` in `H₅(q)`,
  conjugate-hook `W_FG(5)` chiral asymmetries, and `F16 ⊥ F15` chirality-preserving orthogonality
  are proved unconditionally; on a 1D Higgs vacuum `J_k - 1` acts as a scalar (`[J_k - 1, T] = 0`). -/
structure N5N26F15F16IrreducibleReadingBoundary (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  q : R
  qi : R
  h_inv : q * qi = 1
  h_passivity_kms : qi ^ 2 < 1
  h_q_pos : 0 < q
  h_patch : 5 * q ≤ 6

/-- Conditional consequence: under `N5N26F15F16IrreducibleReadingBoundary`, `N18` KMS passivity
(`q⁻² < 1`) alone forces the unified chiral orientation `1 < q` and locks all four rows
(`N5`, `N26`, `F15`, `F16`) simultaneously. -/
theorem conditional_four_row_chiral_sign_lock {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (B : N5N26F15F16IrreducibleReadingBoundary R) :
    1 < B.q ∧
      0 < borromeanDeltaNP B.q B.qi ∧
      blSlot3 B.q B.qi < -3 ∧
      -3 < blSlot0 B.q B.qi ∧
      yukawaRec B.q B.qi 8 * yukawaRec B.qi B.q 8 < 0 ∧
      z5Hook2111 B.q B.qi < z5Hook41 B.q B.qi := by
  have h1 : 1 < B.q :=
    (four_row_chiral_orientation_iff_passivity B.h_inv B.h_q_pos).1.mpr B.h_passivity_kms
  have hpatch := n26_physical_patch_chiral_sign_lock_and_mirror_reversal B.h_inv h1 B.h_patch
  have hbl := bl_four_slot_strict_ordering_and_end_norm_minimality B.h_inv h1
  have hf15 := (f15_even_pure_braid_premise_b_strict_obstruction B.h_inv h1 4).1 (by norm_num)
  exact ⟨h1, hpatch.1.2.1, hbl.2.1.1, hbl.2.1.2, hf15.2, hpatch.1.2.2.2.2⟩

end QOU.StandardModel.N5N26F15F16YukawaOrientationAndJMUniquenessBridge
