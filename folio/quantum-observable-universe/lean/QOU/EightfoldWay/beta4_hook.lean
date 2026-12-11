import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import QOU.Core.LawvereCut

/-!
# Constructive `[CommRing R]` & `LawvereCut.Cut ℚ` Derivation of `β₄ = -½ w_{[2,2]}(4)`

Canonical Stage-`T2` (`[CommRing R]` + `LawvereCut.Cut ℚ`, `0 ℝ`, `0 [Field]`, `0 field_simp`,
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

2. **Proton-Pinned `LawvereCut.Cut ℚ` Enclosure (`beta4_hook`, Discharging `Hook22Weight`):**
   Writing `w_{[2,2]}(q)` over `ℚ` in rational `u = q²` form
   `w22Rat q = q² (q⁴ + 1) / ((q⁴ + q² + 1)(q² + 1)²)`, both numerator `u³ + u` and denominator
   `(u² + u + 1)(u + 1)²` are sums of positive powers of `u`. Across the certified proton-pinned
   substrate enclosure `q ∈ [110997858 / 10⁸, 110997859 / 10⁸]`, constructive `LawvereCut.Cut ℚ`
   interval certificates (`w22ProtonCut`, `beta4ProtonCut`) prove unconditionally (`0` axioms,
   `0` `Hook22Weight` hypothesis):
   - `1660489 / 10⁷ ≤ w22Rat q ≤ 1660491 / 10⁷` (resolution `2 × 10⁻⁷`), hence
     `|w22Rat q - 166 / 1000| < 1 / 100` (in fact `< 5 / 10⁵`);
   - `beta4Rat q = -(1 / 2) * w22Rat q`, `-830246 / 10⁷ ≤ beta4Rat q ≤ -830244 / 10⁷`, and
     `|beta4Rat q + 83 / 1000| < 5 / 1000` (in fact `< 3 / 10⁵`).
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

/-! ## §2. Constructive `LawvereCut.Cut ℚ` Certificate for `w_{[2,2]}(q₀)` and `β₄(q₀)` -/

/-- Exact rational Wedderburn–Artin hook weight
`w_{[2,2]}(q) = dim_q([2,2])² / [4]_q! = q² (q⁴ + 1) / ((q⁴ + q² + 1)(q² + 1)²)` over `ℚ`. -/
def w22Rat (q : ℚ) : ℚ :=
  w22PolyNum (q ^ 2) / w22PolyDen (q ^ 2)

/-- Exact rational hook coefficient `β₄(q) := -(1 / 2) * w_{[2,2]}(q)` over `ℚ`. -/
def beta4Rat (q : ℚ) : ℚ :=
  -(1 / 2 : ℚ) * w22Rat q

/-- Lower endpoint `1660489 / 10⁷` of the proton-pinned `Cut ℚ` enclosure for `w_{[2,2]}(q₀)`. -/
def w22ProtonLo : ℚ := 1660489 / 10000000

/-- Upper endpoint `1660491 / 10⁷` of the proton-pinned `Cut ℚ` enclosure for `w_{[2,2]}(q₀)`. -/
def w22ProtonHi : ℚ := 1660491 / 10000000

/-- Constructive `LawvereCut.Cut ℚ` bracketing `w_{[2,2]}(q₀)` at resolution `2 × 10⁻⁷`. -/
def w22ProtonCut : Cut ℚ :=
  Cut.ofInterval w22ProtonLo w22ProtonHi (by unfold w22ProtonLo w22ProtonHi; norm_num)

/-- Lower endpoint `-830246 / 10⁷` of the proton-pinned `Cut ℚ` enclosure for `β₄(q₀)`. -/
def beta4ProtonLo : ℚ := -830246 / 10000000

/-- Upper endpoint `-830244 / 10⁷` of the proton-pinned `Cut ℚ` enclosure for `β₄(q₀)`. -/
def beta4ProtonHi : ℚ := -830244 / 10000000

/-- Constructive `LawvereCut.Cut ℚ` bracketing `β₄(q₀)` at resolution `2 × 10⁻⁷`. -/
def beta4ProtonCut : Cut ℚ :=
  Cut.ofInterval beta4ProtonLo beta4ProtonHi (by unfold beta4ProtonLo beta4ProtonHi; norm_num)

lemma w22PolyNum_mono_nonneg {u1 u2 : ℚ} (h0 : 0 ≤ u1) (h12 : u1 ≤ u2) :
    w22PolyNum u1 ≤ w22PolyNum u2 := by
  unfold w22PolyNum
  have hsq : u1 ^ 2 ≤ u2 ^ 2 := by nlinarith
  have h0' : 0 ≤ u1 ^ 2 + 1 := by positivity
  nlinarith

lemma w22PolyDen_mono_nonneg {u1 u2 : ℚ} (h0 : 0 ≤ u1) (h12 : u1 ≤ u2) :
    w22PolyDen u1 ≤ w22PolyDen u2 := by
  unfold w22PolyDen
  have hsq : u1 ^ 2 ≤ u2 ^ 2 := by nlinarith
  have ha : u1 ^ 2 + u1 + 1 ≤ u2 ^ 2 + u2 + 1 := by linarith
  have hb : (u1 + 1) ^ 2 ≤ (u2 + 1) ^ 2 := by nlinarith
  have ha0 : 0 ≤ u1 ^ 2 + u1 + 1 := by positivity
  have hb0 : 0 ≤ (u2 + 1) ^ 2 := by positivity
  exact mul_le_mul ha hb (by positivity) (by linarith)

/-- **Constructive Hook-Weight Theorem (`beta4_hook`, Discharging `Hook22Weight`, `0 ℝ`, `0 [Field]`):**
1. Both `w22ProtonCut` and `beta4ProtonCut` have certified Lawvere `ev` resolution `2 / 10⁷`;
2. Classical limit: `w22Rat 1 = 1 / 6` and `beta4Rat 1 = -1 / 12`;
3. For every rational `q` in the proton-pinned substrate enclosure
   `q ∈ [110997858 / 10⁸, 110997859 / 10⁸]`:
   - `beta4Rat q = -(1 / 2) * w22Rat q` (exact hook definition);
   - `w22ProtonCut.Contains (w22Rat q)` and `beta4ProtonCut.Contains (beta4Rat q)`;
   - `|w22Rat q - 166 / 1000| < 1 / 100` (discharging the former `Hook22Weight.w_22_approx` premise);
   - `|beta4Rat q + 83 / 1000| < 5 / 1000` (in fact `< 3 / 10⁵`). -/
-- Ref: [leitner2026] folio/quantum-observable-universe/mass-theory/hook-weight-derivation.ts
theorem beta4_hook :
    w22ProtonCut.WithinResolution (2 / 10000000) ∧
      beta4ProtonCut.WithinResolution (2 / 10000000) ∧
      w22Rat 1 = 1 / 6 ∧
      beta4Rat 1 = -(1 / 12) ∧
      ∀ q : ℚ,
        110997858 / 100000000 ≤ q → q ≤ 110997859 / 100000000 →
        beta4Rat q = -(1 / 2 : ℚ) * w22Rat q ∧
          w22ProtonCut.Contains (w22Rat q) ∧
          beta4ProtonCut.Contains (beta4Rat q) ∧
          |w22Rat q - 166 / 1000| < 1 / 100 ∧
          |beta4Rat q + 83 / 1000| < 5 / 1000 := by
  have hw_res : w22ProtonCut.WithinResolution (2 / 10000000) := by
    have h0 := Cut.ofInterval_withinResolution w22ProtonLo w22ProtonHi
      (by unfold w22ProtonLo w22ProtonHi; norm_num)
    exact h0.mono (by unfold w22ProtonLo w22ProtonHi; norm_num)
  have hb_res : beta4ProtonCut.WithinResolution (2 / 10000000) := by
    have h0 := Cut.ofInterval_withinResolution beta4ProtonLo beta4ProtonHi
      (by unfold beta4ProtonLo beta4ProtonHi; norm_num)
    exact h0.mono (by unfold beta4ProtonLo beta4ProtonHi; norm_num)
  refine ⟨hw_res, hb_res, ?_, ?_, ?_⟩
  · unfold w22Rat w22PolyNum w22PolyDen; norm_num
  · unfold beta4Rat w22Rat w22PolyNum w22PolyDen; norm_num
  · intro q hq_lo hq_hi
    set qLo : ℚ := 110997858 / 100000000
    set qHi : ℚ := 110997859 / 100000000
    have hqLo_pos : (0 : ℚ) ≤ qLo := by norm_num [qLo]
    have hu_lo : qLo ^ 2 ≤ q ^ 2 := by nlinarith
    have hu_hi : q ^ 2 ≤ qHi ^ 2 := by nlinarith
    have huLo_nonneg : (0 : ℚ) ≤ qLo ^ 2 := sq_nonneg qLo
    have hu_nonneg : (0 : ℚ) ≤ q ^ 2 := sq_nonneg q
    have hnum_lo : w22PolyNum (qLo ^ 2) ≤ w22PolyNum (q ^ 2) :=
      w22PolyNum_mono_nonneg huLo_nonneg hu_lo
    have hnum_hi : w22PolyNum (q ^ 2) ≤ w22PolyNum (qHi ^ 2) :=
      w22PolyNum_mono_nonneg hu_nonneg hu_hi
    have hden_lo : w22PolyDen (qLo ^ 2) ≤ w22PolyDen (q ^ 2) :=
      w22PolyDen_mono_nonneg huLo_nonneg hu_lo
    have hden_hi : w22PolyDen (q ^ 2) ≤ w22PolyDen (qHi ^ 2) :=
      w22PolyDen_mono_nonneg hu_nonneg hu_hi
    have hdenLo_pos : (0 : ℚ) < w22PolyDen (qLo ^ 2) := by
      unfold w22PolyDen; positivity
    have hden_pos : (0 : ℚ) < w22PolyDen (q ^ 2) := lt_of_lt_of_le hdenLo_pos hden_lo
    have hw_lower : w22ProtonLo ≤ w22Rat q := by
      unfold w22Rat
      rw [le_div_iff₀ hden_pos]
      have h1 : w22ProtonLo * w22PolyDen (q ^ 2) ≤ w22ProtonLo * w22PolyDen (qHi ^ 2) := by
        have hw_pos : (0 : ℚ) ≤ w22ProtonLo := by unfold w22ProtonLo; norm_num
        exact mul_le_mul_of_nonneg_left hden_hi hw_pos
      have h2 : w22ProtonLo * w22PolyDen (qHi ^ 2) ≤ w22PolyNum (qLo ^ 2) := by
        unfold w22ProtonLo w22PolyDen w22PolyNum
        norm_num [qLo, qHi]
      linarith
    have hw_upper : w22Rat q ≤ w22ProtonHi := by
      unfold w22Rat
      rw [div_le_iff₀ hden_pos]
      have h1 : w22PolyNum (qHi ^ 2) ≤ w22ProtonHi * w22PolyDen (qLo ^ 2) := by
        unfold w22ProtonHi w22PolyDen w22PolyNum
        norm_num [qLo, qHi]
      have h2 : w22ProtonHi * w22PolyDen (qLo ^ 2) ≤ w22ProtonHi * w22PolyDen (q ^ 2) := by
        have hw_pos : (0 : ℚ) ≤ w22ProtonHi := by unfold w22ProtonHi; norm_num
        exact mul_le_mul_of_nonneg_left hden_lo hw_pos
      linarith
    have hb_lower : beta4ProtonLo ≤ beta4Rat q := by
      unfold beta4Rat beta4ProtonLo
      unfold w22ProtonHi at hw_upper
      linarith
    have hb_upper : beta4Rat q ≤ beta4ProtonHi := by
      unfold beta4Rat beta4ProtonHi
      unfold w22ProtonLo at hw_lower
      linarith
    have hw_cont : w22ProtonCut.Contains (w22Rat q) :=
      ⟨fun a ha => le_trans ha hw_lower, fun b hb => le_trans hw_upper hb⟩
    have hb_cont : beta4ProtonCut.Contains (beta4Rat q) :=
      ⟨fun a ha => le_trans ha hb_lower, fun b hb => le_trans hb_upper hb⟩
    have hw_abs : |w22Rat q - 166 / 1000| < 1 / 100 := by
      rw [abs_lt]
      unfold w22ProtonLo at hw_lower
      unfold w22ProtonHi at hw_upper
      constructor <;> linarith
    have hb_abs : |beta4Rat q + 83 / 1000| < 5 / 1000 := by
      rw [abs_lt]
      unfold beta4ProtonLo at hb_lower
      unfold beta4ProtonHi at hb_upper
      constructor <;> linarith
    exact ⟨rfl, hw_cont, hb_cont, hw_abs, hb_abs⟩

end QOU.BaryonWeight

namespace QOU.EightfoldWay

/-- Namespace alias matching `lean.ref: "qou:QOU.EightfoldWay.beta4_hook"` in
`folio/quantum-observable-universe/mass-theory/hook-weight-derivation.ts`. -/
abbrev beta4_hook := @QOU.BaryonWeight.beta4_hook

end QOU.EightfoldWay
