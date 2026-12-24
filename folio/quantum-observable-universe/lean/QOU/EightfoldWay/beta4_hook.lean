import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import QOU.Core.LawvereCut

/-!
# Constructive `[CommRing R]` & `ℚ` Derivation of `β₄ = -½ w_{[2,2]}(4)`

Canonical Stage-`T2` (`[CommRing R]` + `ℚ`, `0 ℝ`, `0 [Field]`, `0 field_simp`,
`0` uninstantiated classes) formalization for content block `conj:hook-weight-derivation`
(*Hook weight `β₄ = -½ w_{[2,2]}(4)` from baryon Wedderburn–Artin decomposition*).

## What Is Derived Constructively (Discharging `Hook22Weight`)

1. **Exact `[CommRing R]` `H₄(q)` Quantum Hook-Length Factorization (`qDim22_hook_factorization`):**
   In the 4-strand Iwahori–Hecke algebra `H₄(R, q)` (`3` valence quarks `+ 1` gluon strand), the
   balanced quantum integers `[2]_q = q + q⁻¹`, `[3]_q = q² + 1 + q⁻²`, `[4]_q = q³ + q + q⁻¹ + q⁻³`,
   the quantum factorial `[4]_q! = [4]_q [3]_q [2]_q`, and the `[2,2]` Young-diagram hook-length
   product `∏_{(i,j) ∈ [2,2]} [h_{i,j}]_q = [3]_q [2]_q [2]_q [1]_q = [3]_q [2]_q²` satisfy over
   **every** commutative ring `R` and invertible `q` (`q * qi = 1`):
   - `[2]_q · (q² + q⁻²) = [4]_q`, hence `([3]_q [2]_q²) · (q² + q⁻²) = [4]_q!`
     (identifying `dim_q([2,2]) = q² + q⁻²` division-free);
   - `([3]_q [2]_q²) · dim_q([2,2])² = [4]_q! · (q² + q⁻²)`, clearing the Wedderburn–Artin weight
     `w_{[2,2]}(q) = dim_q([2,2])² / [4]_q! = (q² + q⁻²) / ([3]_q [2]_q²)`;
   - Classical specialization `q = qi = 1`: `dim₁([2,2]) = 2`, `[4]₁! = 24`, and
     `6 · dim₁([2,2])² = [4]₁!` (`w_{[2,2]}(1) = 1 / 6`, `β₄(1) = -1 / 12`);
   - Universal polynomial global maximum bound in `u = q²`:
     `(u² + u + 1)(u + 1)² - 6 u (u² + 1) = (u - 1)² (u² - u + 1)`, establishing `w_{[2,2]}(q) ≤ 1/6`
     for all `q > 0` with equality solely at `q = 1`.

2. **Rational Hook Weight, Symbolic in `q` (`beta4_hook`):**
   Writing `w_{[2,2]}(q)` over `ℚ` in rational `u = q²` form
   `w22Rat q = q² (q⁴ + 1) / ((q⁴ + q² + 1)(q² + 1)²)`, both numerator `u³ + u` and denominator
   `(u² + u + 1)(u + 1)²` are sums of positive powers of `u`. For every rational `q`,
   `beta4Rat q = -(1 / 2) * w22Rat q`, `w22Rat q ≤ 1 / 6` and `-(1 / 12) ≤ beta4Rat q`, with the
   classical values `w22Rat 1 = 1 / 6`, `beta4Rat 1 = -1 / 12`. Evaluation at the proton pin
   `q₀` lives in the block's "Evaluation at q₀" paragraph (owner card 2026-12-11).
-/

namespace QOU.BaryonWeight

open QOU.Core.LawvereCut

/-! ## §1. Division-Free `[CommRing R]` `H₄(q)` `[2,2]` Quantum Hook Algebra -/

section CommRingHookAlgebra

variable {R : Type*} [CommRing R]

/-- Balanced quantum integer `[2]_q = q + q⁻¹` over `[CommRing R]`. -/
def qInt2 (q qi : R) : R := q + qi

/-- Balanced quantum integer `[3]_q = q² + 1 + q⁻²` over `[CommRing R]`. -/
def qInt3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Balanced quantum integer `[4]_q = q³ + q + q⁻¹ + q⁻³` over `[CommRing R]`. -/
def qInt4 (q qi : R) : R := q ^ 3 + q + qi + qi ^ 3

/-- Balanced quantum factorial `[4]_q! = [4]_q [3]_q [2]_q` in `H₄(R, q)`. -/
def qFact4 (q qi : R) : R := qInt4 q qi * qInt3 q qi * qInt2 q qi

/-- Quantum hook-length product `∏_{(i,j) ∈ [2,2]} [h_{i,j}]_q = [3]_q [2]_q² [1]_q` for `[2,2] ⊢ 4`
(hook lengths `(3, 2)` in row 1 and `(2, 1)` in row 2). -/
def hookProd22 (q qi : R) : R := qInt3 q qi * (qInt2 q qi) ^ 2

/-- Quantum Specht dimension `dim_q([2,2]) = [4]_q / [2]_q = q² + q⁻²` in `H₄(R, q)`. -/
def qDim22 (q qi : R) : R := q ^ 2 + qi ^ 2

/-- Cleared polynomial numerator `u (u² + 1)` of `w_{[2,2]}(q)` in `u = q²`. -/
def w22PolyNum (u : R) : R := u * (u ^ 2 + 1)

/-- Cleared polynomial denominator `(u² + u + 1)(u + 1)²` of `w_{[2,2]}(q)` in `u = q²`. -/
def w22PolyDen (u : R) : R := (u ^ 2 + u + 1) * (u + 1) ^ 2

/-- **Division-Free `[CommRing R]` `H₄(q)` `[2,2]` Hook-Weight Identities (`qDim22_hook_factorization`):**
Over every commutative ring `R` and Laurent pair `(q, qi)` with `q * qi = 1`:
1. `[2]_q · dim_q([2,2]) = [4]_q` and `hookProd22(q) · dim_q([2,2]) = [4]_q!`;
2. `hookProd22(q) · dim_q([2,2])² = [4]_q! · (q² + q⁻²)` (clearing `w_{[2,2]} = dim_q([2,2])² / [4]_q!`);
3. Multiplying numerator and denominator by `q⁴` clears Laurent powers to polynomial `u = q²`:
   `q⁴ · dim_q([2,2]) = w22PolyNum (q²)` and `q⁴ · hookProd22(q) = w22PolyDen (q²)`;
4. Classical `q = 1` specialization: `dim₁([2,2]) = 2`, `[4]₁! = 24`, `6 · dim₁([2,2])² = [4]₁!`;
5. Global polynomial defect identity `w22PolyDen u - 6 * w22PolyNum u = (u - 1)² * (u² - u + 1)`. -/
theorem qDim22_hook_factorization {q qi : R} (hqi : q * qi = 1) :
    qInt2 q qi * qDim22 q qi = qInt4 q qi ∧
      hookProd22 q qi * qDim22 q qi = qFact4 q qi ∧
      hookProd22 q qi * (qDim22 q qi) ^ 2 = qFact4 q qi * qDim22 q qi ∧
      q ^ 4 * qDim22 q qi = w22PolyNum (q ^ 2) ∧
      q ^ 4 * hookProd22 q qi = w22PolyDen (q ^ 2) ∧
      qDim22 (1 : R) 1 = 2 ∧
      qFact4 (1 : R) 1 = 24 ∧
      6 * (qDim22 (1 : R) 1) ^ 2 = qFact4 (1 : R) 1 ∧
      (∀ u : R, w22PolyDen u - 6 * w22PolyNum u = (u - 1) ^ 2 * (u ^ 2 - u + 1)) := by
  have h24 : qInt2 q qi * qDim22 q qi = qInt4 q qi := by
    unfold qInt2 qDim22 qInt4
    linear_combination (q + qi) * hqi
  have hfact : hookProd22 q qi * qDim22 q qi = qFact4 q qi := by
    calc
      hookProd22 q qi * qDim22 q qi
          = (qInt2 q qi * qDim22 q qi) * qInt3 q qi * qInt2 q qi := by
              unfold hookProd22; ring
      _ = qInt4 q qi * qInt3 q qi * qInt2 q qi := by rw [h24]
      _ = qFact4 q qi := rfl
  have hsq : hookProd22 q qi * (qDim22 q qi) ^ 2 = qFact4 q qi * qDim22 q qi := by
    calc
      hookProd22 q qi * (qDim22 q qi) ^ 2
          = (hookProd22 q qi * qDim22 q qi) * qDim22 q qi := by ring
      _ = qFact4 q qi * qDim22 q qi := by rw [hfact]
  have hqi2 : q ^ 2 * qi ^ 2 = 1 := by
    linear_combination (q * qi + 1) * hqi
  have hnum_u : q ^ 4 * qDim22 q qi = w22PolyNum (q ^ 2) := by
    unfold qDim22 w22PolyNum
    linear_combination q ^ 2 * hqi2
  have hden_u : q ^ 4 * hookProd22 q qi = w22PolyDen (q ^ 2) := by
    have h3 : q ^ 2 * qInt3 q qi = (q ^ 2) ^ 2 + q ^ 2 + 1 := by
      unfold qInt3
      linear_combination hqi2
    have h2 : q * qInt2 q qi = q ^ 2 + 1 := by
      unfold qInt2
      linear_combination hqi
    calc
      q ^ 4 * hookProd22 q qi
          = (q ^ 2 * qInt3 q qi) * (q * qInt2 q qi) ^ 2 := by
              unfold hookProd22; ring
      _ = ((q ^ 2) ^ 2 + q ^ 2 + 1) * (q ^ 2 + 1) ^ 2 := by rw [h3, h2]
      _ = w22PolyDen (q ^ 2) := rfl
  refine ⟨h24, hfact, hsq, hnum_u, hden_u, ?_, ?_, ?_, ?_⟩
  · unfold qDim22; ring
  · unfold qFact4 qInt4 qInt3 qInt2; ring
  · unfold qDim22 qFact4 qInt4 qInt3 qInt2; ring
  · intro u; unfold w22PolyDen w22PolyNum; ring

end CommRingHookAlgebra

/-! ## §2. Exact Rational Hook Weight `w_{[2,2]}(q)` and `β₄(q)`, Symbolic in `q` -/

/-- Exact rational Wedderburn–Artin hook weight
`w_{[2,2]}(q) = dim_q([2,2])² / [4]_q! = q² (q⁴ + 1) / ((q⁴ + q² + 1)(q² + 1)²)` over `ℚ`. -/
def w22Rat (q : ℚ) : ℚ :=
  w22PolyNum (q ^ 2) / w22PolyDen (q ^ 2)

/-- Exact rational hook coefficient `β₄(q) := -(1 / 2) * w_{[2,2]}(q)` over `ℚ`. -/
def beta4Rat (q : ℚ) : ℚ :=
  -(1 / 2 : ℚ) * w22Rat q

/-- **Hook-Weight Theorem (`beta4_hook`, `0 ℝ`, `0 [Field]`), symbolic in `q`:**
1. Classical limit: `w22Rat 1 = 1 / 6` and `beta4Rat 1 = -1 / 12`;
2. For every rational `q`:
   - `beta4Rat q = -(1 / 2) * w22Rat q` (exact hook definition);
   - `w22Rat q ≤ 1 / 6`, from the defect identity
     `w22PolyDen u - 6 · w22PolyNum u = (u - 1)² (u² - u + 1)` at `u = q²`;
   - hence `-(1 / 12) ≤ beta4Rat q`.

Evaluation at the proton pin `q₀` (`w_{[2,2]}(q₀) = 0.1660490…`, `β₄(q₀) = -0.0830245…`)
lives in the block's "Evaluation at q₀" paragraph, not in Lean (owner card 2026-12-11,
"Extend the Dec 7 rule to all"; the former `LawvereCut.Cut ℚ` enclosures `w22ProtonCut`,
`beta4ProtonCut` on the window `q ∈ [110997858 / 10⁸, 110997859 / 10⁸]` are archived in
fsh-guts, `retired-lean/q0-windows-2026-12-11/`). -/
-- Ref: [leitner2026] folio/quantum-observable-universe/mass-archimedean-realisation/hook-weight-derivation.ts
theorem beta4_hook :
    w22Rat 1 = 1 / 6 ∧
      beta4Rat 1 = -(1 / 12) ∧
      ∀ q : ℚ,
        beta4Rat q = -(1 / 2 : ℚ) * w22Rat q ∧
          w22Rat q ≤ 1 / 6 ∧
          -(1 / 12 : ℚ) ≤ beta4Rat q := by
  refine ⟨?_, ?_, ?_⟩
  · unfold w22Rat w22PolyNum w22PolyDen; norm_num
  · unfold beta4Rat w22Rat w22PolyNum w22PolyDen; norm_num
  · intro q
    have hu : (0 : ℚ) ≤ q ^ 2 := sq_nonneg q
    have hden_pos : (0 : ℚ) < w22PolyDen (q ^ 2) := by
      unfold w22PolyDen; positivity
    have hdefect := (qDim22_hook_factorization (R := ℚ) (q := 1) (qi := 1) (by norm_num)).2.2.2.2.2.2.2.2
      (q ^ 2)
    have hquad : (0 : ℚ) ≤ (q ^ 2) ^ 2 - q ^ 2 + 1 := by nlinarith [sq_nonneg (q ^ 2 - 1)]
    have hgap : (0 : ℚ) ≤ w22PolyDen (q ^ 2) - 6 * w22PolyNum (q ^ 2) := by
      rw [hdefect]; exact mul_nonneg (sq_nonneg _) hquad
    have hw : w22Rat q ≤ 1 / 6 := by
      unfold w22Rat
      rw [div_le_iff₀ hden_pos]
      linarith
    refine ⟨rfl, hw, ?_⟩
    unfold beta4Rat
    linarith

end QOU.BaryonWeight

namespace QOU.EightfoldWay

/-- Namespace alias matching `lean.ref: "qou:QOU.EightfoldWay.beta4_hook"` in
`folio/quantum-observable-universe/mass-archimedean-realisation/hook-weight-derivation.ts`. -/
abbrev beta4_hook := @QOU.BaryonWeight.beta4_hook

end QOU.EightfoldWay
