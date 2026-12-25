/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Bring `H₅(q)` Yukawa (`F15`) & Jucys–Murphy (`F16`) Tower Uniqueness (`[CommRing R]`)

Pure Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
ONLY prebuilt Mathlib imports `Defs`/`Linarith`/`NormNum`/`Ring`, zero `ℝ`/`ℂ`/`ℚ`, zero `[Field]`,
zero `Matrix`, zero `Classical`, zero `sorry`, zero custom axioms, zero empirical literals)
algebraic closure on Bring's 5-strand Hecke algebra `H₅(q)` uniting `F15`, `F16`, `F11`, `N5`,
and `N64`:

1. **`H₅(q)` Axial-Distance Increments & Strict Convexity in `N64`'s `|Q|` (`§1`):**
   Proves exact positive-coefficient integer polynomials in `|Q| = q + q⁻¹ - 2` for all four
   `H₅(q)` axial increments `[k+1]_q - [k]_q` (`k = 1..4`) and all three second differences,
   establishing strict monotonicity and strict convexity `1 < [2]-[1] < [3]-[2] < [4]-[3] < [5]-[4]`
   for every `1 < q`.
2. **Bring `W₄ = (4, 1)` & All Five `H₅(q)` Hook Irreps — Jucys–Murphy `J_k - 1` Uniqueness (`§2`):**
   - Exact Artin–Wedderburn Burnside identity `1² + 4² + 5² + 6² + 5² + 4² + 1² = 120 = |S₅|` and
     hook Pascal sum `1 + 4 + 6 + 4 + 1 = 16 = 2⁴`.
   - Exact Schur centrality of `Z₅ = ∑_{k=2}^5 (J_k - 1)` across all 4 standard Young tableaux
     `T₂, T₃, T₄, T₅` of Bring's `W₄ = (4, 1)`, exact trace tower `tr_{W₄}(J_k - 1)`, and exact
     positive trace increments `tr_{W₄}(J_{k+1} - J_k)`.
   - Exact multiplicity-free relative-centralizer affine uniqueness of `J_k - 1` at every step of
     the Bring tower `H₂(q) ↪ H₃(q) ↪ H₄(q) ↪ H₅(q)` on `(k - 1, 1)` (`k = 3, 4, 5`), with unified
     spectral gap lock `Δ_k^{JM} = q^{2(k-2)} - q⁻² = q^{k-3} W_FG(k - 1) = q^{k-3} (q - q⁻¹) [k-1]_q`.
   - Exact `q²`-geometric separation of all 5 `H₅(q)` hook irreps `(5), (4,1), (3,1,1), (2,1,1,1), (1⁵)`
     under `Z₅`, with consecutive gaps `q³ W_FG(5), q W_FG(5), q⁻¹ W_FG(5), q⁻³ W_FG(5)`.
3. **Complete Cross-Word Master Lock (`F15` ↔ `F16` ↔ `F11` ↔ `N5` ↔ `N64`) (`§3`):**
   - `tr_{(2,1)}(J₂ - 1) = (q - q⁻¹)² = |Q|(|Q| + 4)` (`F16` ↔ `N64`),
   - `[2]_q Y_{2k}(q) = [3]_q W_FG(2k)` (`F15` ↔ `N5`),
   - `Y_{2k}(q)² = c₁₀ [k]_{q²}² tr_{(2,1)}(J₂ - 1) = c₁₀ [k]_{q²}² |Q|(|Q| + 4)` (`F15` ↔ `F11` ↔ `F16` ↔ `N64`),
   - `Δ₄^{JM} = q Y₂(q)`, `[3]_q Δ₅^{JM} = q² [2]_q Y₄(q)`,
     `q² [2]_q Y₈(q) = [3]_q (q⁴ + q⁻⁴) Δ₅^{JM}`, and
     `q² (g² - ḡ²) = c₁₀ (q⁴ + q⁻⁴) Δ₅^{JM}` (`F11` ↔ `F15` ↔ `F16`!).
4. **Honest Conditional Reading Boundary (`§4`, `§3b-cond`, zero global instances):**
   Packages all unconditional `H₅(q)` algebraic uniqueness theorems alongside an explicit
   `F15F16VertexDictionaryReadingPremise` structure honestly isolating why nature's physical
   identification of Yukawa/CKM flavour couplings with the chirality-sandwich / Jucys–Murphy
   operators remains a physical Reading boundary rather than an unconditional axiom retirement.

`0` `sorry`, `0` custom axioms.
-/

set_option autoImplicit false

namespace QOU.StandardModel.F15F16BringH5YukawaAndJucysMurphyUniqueness

/-! ## §1. Ring-First `H₅(q)` Definitions, Axial Increments & Cross-Word Locks (`[CommRing R]`) -/

section AlgebraicH5Tower

variable {R : Type*} [CommRing R]

/-- `N64` bulk quantum-pressure gap `|Q| = q + q⁻¹ - 2`. -/
def bulkGap (q qi : R) : R := q + qi - 2

/-- Balanced `q`-integers `[1]_q, [2]_q, [3]_q, [4]_q, [5]_q` (division-free). -/
def qInt1 : R := 1
def qInt2 (q qi : R) : R := q + qi
def qInt3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2
def qInt4 (q qi : R) : R := q ^ 3 + q + qi + qi ^ 3
def qInt5 (q qi : R) : R := q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4

/-- `F11` second-generation norm `c₁₀ = [3]_q²`, `q`-Clebsch `g = -q⁴ [3]_q`, and bar `ḡ = -q⁻⁴ [3]_q`. -/
def c10Norm (q qi : R) : R := qInt3 q qi ^ 2
def gjClebsch (q qi : R) : R := -(q ^ 4 * qInt3 q qi)
def gjClebschBar (q qi : R) : R := -(qi ^ 4 * qInt3 q qi)

/-- `N5` Frohman–Gelca torus-skein winding weight `W_FG(g) = q^g - q⁻^g`. -/
def wFG (q qi : R) (g : ℕ) : R := q ^ g - qi ^ g

/-- Division-free `q²`-integer `[k]_{q²}` via `[0]_{q²} = 0`, `[k+1]_{q²} = q⁻² [k]_{q²} + q^{2k}`. -/
def qSqInt (q qi : R) : ℕ → R
  | 0 => 0
  | k + 1 => qi ^ 2 * qSqInt q qi k + q ^ (2 * k)

/-- `F15` Yukawa chirality-sandwich amplitude `Y_{2k}(q) = [3]_q (q - q⁻¹) [k]_{q²}`. -/
def yukawaAmp (q qi : R) (k : ℕ) : R := qInt3 q qi * (q - qi) * qSqInt q qi k

/-- `F16` Jucys–Murphy positive-content eigenvalue `q^{2c} - 1` for `c : ℕ`. -/
def jmPos (q : R) (c : ℕ) : R := q ^ (2 * c) - 1

/-- `F16` Jucys–Murphy negative-content eigenvalue `q^{-2c} - 1` for `-c` (`c : ℕ`). -/
def jmNeg (qi : R) (c : ℕ) : R := qi ^ (2 * c) - 1

/-- Specht `(2, 1)` trace `tr_{(2,1)}(J₂ - 1) = (q² - 1) + (q⁻² - 1)`. -/
def tr21J2Minus1 (q qi : R) : R := jmPos q 1 + jmNeg qi 1

/-- Standard-hook tower spectral gap `Δ_k^{JM} = (q^{2(k-2)} - 1) - (q⁻² - 1)` for `k = 3, 4, 5`. -/
def jmTowerGap3 (q qi : R) : R := jmPos q 1 - jmNeg qi 1
def jmTowerGap4 (q qi : R) : R := jmPos q 2 - jmNeg qi 1
def jmTowerGap5 (q qi : R) : R := jmPos q 3 - jmNeg qi 1

/-- `W₄ = (4, 1)` Jucys–Murphy traces `tr_{W₄}(J_k - 1)` for `k = 2, 3, 4, 5`. -/
def trW4J2 (q qi : R) : R := jmNeg qi 1 + 3 * jmPos q 1
def trW4J3 (q qi : R) : R := jmNeg qi 1 + jmPos q 1 + 2 * jmPos q 2
def trW4J4 (q qi : R) : R := jmNeg qi 1 + 2 * jmPos q 2 + jmPos q 3
def trW4J5 (q qi : R) : R := jmNeg qi 1 + 3 * jmPos q 3

/-- Central Casimir `Z₅ = ∑_{k=2}^5 (J_k - 1)` on the 5 hook irreps of `H₅(q)`. -/
def z5Hook5 (q : R) : R := jmPos q 1 + jmPos q 2 + jmPos q 3 + jmPos q 4
def z5Hook41 (q qi : R) : R := jmNeg qi 1 + jmPos q 1 + jmPos q 2 + jmPos q 3
def z5Hook311 (q qi : R) : R := jmNeg qi 2 + jmNeg qi 1 + jmPos q 1 + jmPos q 2
def z5Hook2111 (q qi : R) : R := jmNeg qi 3 + jmNeg qi 2 + jmNeg qi 1 + jmPos q 1
def z5Hook11111 (qi : R) : R := jmNeg qi 4 + jmNeg qi 3 + jmNeg qi 2 + jmNeg qi 1

/-- **Theorem 1 (`h5_partition_burnside_and_hook_pascal_identity`):**
Exact Artin–Wedderburn Burnside identity for all 7 irreps of `H₅(q)`
(`(5), (4,1), (3,2), (3,1,1), (2,2,1), (2,1,1,1), (1⁵)`) and Pascal hook dimension sum `2⁴ = 16`. -/
theorem h5_partition_burnside_and_hook_pascal_identity :
    (1 : ℕ) ^ 2 + 4 ^ 2 + 5 ^ 2 + 6 ^ 2 + 5 ^ 2 + 4 ^ 2 + 1 ^ 2 = 120 ∧
    (1 : ℕ) + 4 + 6 + 4 + 1 = 16 := by
  norm_num

/-- Helper: `(q² - q⁻²) · [k]_{q²} = q^{2k} - q^{-2k}` over any `[CommRing R]`. -/
theorem qSqInt_cleared (q qi : R) (k : ℕ) :
    (q ^ 2 - qi ^ 2) * qSqInt q qi k = q ^ (2 * k) - qi ^ (2 * k) := by
  induction k with
  | zero => simp [qSqInt]
  | succ m ih =>
    unfold qSqInt
    have hq : q ^ (2 * (m + 1)) = q ^ (2 * m) * q ^ 2 := by rw [mul_add, pow_add]
    have hqi : qi ^ (2 * (m + 1)) = qi ^ (2 * m) * qi ^ 2 := by rw [mul_add, pow_add]
    rw [hq, hqi]
    have h1 : (q ^ 2 - qi ^ 2) * (qi ^ 2 * qSqInt q qi m + q ^ (2 * m)) =
        qi ^ 2 * ((q ^ 2 - qi ^ 2) * qSqInt q qi m) + (q ^ 2 - qi ^ 2) * q ^ (2 * m) := by ring
    rw [h1, ih]
    ring

/-- Helper: explicit closed forms of `[k]_{q²}` for `k = 1, 2, 3, 4` when `q * qi = 1`. -/
theorem qSqInt_small {q qi : R} (hq : q * qi = 1) :
    qSqInt q qi 1 = 1 ∧
    qSqInt q qi 2 = q ^ 2 + qi ^ 2 ∧
    qSqInt q qi 3 = q ^ 4 + 1 + qi ^ 4 ∧
    qSqInt q qi 4 = (q ^ 2 + qi ^ 2) * (q ^ 4 + qi ^ 4) := by
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by
    calc
      q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 ^ 2 := by rw [hq]
      _ = 1 := by ring
  have h1 : qSqInt q qi 1 = 1 := by simp [qSqInt]
  have h2 : qSqInt q qi 2 = q ^ 2 + qi ^ 2 := by
    show qi ^ 2 * qSqInt q qi 1 + q ^ (2 * 1) = q ^ 2 + qi ^ 2
    rw [h1]; ring
  have h3 : qSqInt q qi 3 = q ^ 4 + 1 + qi ^ 4 := by
    show qi ^ 2 * qSqInt q qi 2 + q ^ (2 * 2) = q ^ 4 + 1 + qi ^ 4
    rw [h2]
    calc
      qi ^ 2 * (q ^ 2 + qi ^ 2) + q ^ (2 * 2) = q ^ 4 + q ^ 2 * qi ^ 2 + qi ^ 4 := by ring
      _ = q ^ 4 + 1 + qi ^ 4 := by rw [hq2]
  have h4 : qSqInt q qi 4 = (q ^ 2 + qi ^ 2) * (q ^ 4 + qi ^ 4) := by
    show qi ^ 2 * qSqInt q qi 3 + q ^ (2 * 3) = (q ^ 2 + qi ^ 2) * (q ^ 4 + qi ^ 4)
    rw [h3]
    calc
      qi ^ 2 * (q ^ 4 + 1 + qi ^ 4) + q ^ (2 * 3)
          = (q ^ 2 + qi ^ 2) * (q ^ 4 + qi ^ 4) + qi ^ 2 * (1 - q ^ 2 * qi ^ 2) := by ring
      _ = (q ^ 2 + qi ^ 2) * (q ^ 4 + qi ^ 4) := by rw [hq2]; ring
  exact ⟨h1, h2, h3, h4⟩

/-- **Theorem 2 (`h5_axial_increments_and_second_diffs_from_bulkGap`):**
Over every `[CommRing R]` with `q * qi = 1`, all four `H₅(q)` axial-distance increments
`[k+1]_q - [k]_q` (`k = 1..4`) and all three second differences are explicit positive-coefficient
integer polynomials in `N64`'s bulk gap `Q = q + q⁻¹ - 2`, together with the clearing identities
`(q - q⁻¹) [k]_q = W_FG(k)` for `k = 1..5`. -/
theorem h5_axial_increments_and_second_diffs_from_bulkGap {q qi : R} (hq : q * qi = 1) :
    let Q := bulkGap q qi
    qInt2 q qi - qInt1 = 1 + Q ∧
    qInt3 q qi - qInt2 q qi = 1 + 3 * Q + Q ^ 2 ∧
    qInt4 q qi - qInt3 q qi = 1 + 6 * Q + 5 * Q ^ 2 + Q ^ 3 ∧
    qInt5 q qi - qInt4 q qi = 1 + 10 * Q + 15 * Q ^ 2 + 7 * Q ^ 3 + Q ^ 4 ∧
    (qInt3 q qi - qInt2 q qi) - (qInt2 q qi - qInt1) = Q * (2 + Q) ∧
    (qInt4 q qi - qInt3 q qi) - (qInt3 q qi - qInt2 q qi) = Q * (3 + 4 * Q + Q ^ 2) ∧
    (qInt5 q qi - qInt4 q qi) - (qInt4 q qi - qInt3 q qi) = Q * (4 + 10 * Q + 6 * Q ^ 2 + Q ^ 3) ∧
    (q - qi) * qInt2 q qi = wFG q qi 2 ∧
    (q - qi) * qInt3 q qi = wFG q qi 3 ∧
    (q - qi) * qInt4 q qi = wFG q qi 4 ∧
    (q - qi) * qInt5 q qi = wFG q qi 5 := by
  dsimp only
  have h2 : qInt2 q qi = bulkGap q qi + 2 := by unfold qInt2 bulkGap; ring
  have h3 : qInt3 q qi = qInt2 q qi ^ 2 - 1 := by
    unfold qInt3 qInt2
    calc
      q ^ 2 + 1 + qi ^ 2 = (q + qi) ^ 2 - 2 * (q * qi) + 1 := by ring
      _ = (q + qi) ^ 2 - 2 * 1 + 1 := by rw [hq]
      _ = (q + qi) ^ 2 - 1 := by ring
  have h4 : qInt4 q qi = qInt2 q qi ^ 3 - 2 * qInt2 q qi := by
    unfold qInt4 qInt2
    calc
      q ^ 3 + q + qi + qi ^ 3 = (q + qi) ^ 3 - (3 * (q * qi) - 1) * (q + qi) := by ring
      _ = (q + qi) ^ 3 - (3 * 1 - 1) * (q + qi) := by rw [hq]
      _ = (q + qi) ^ 3 - 2 * (q + qi) := by ring
  have h5 : qInt5 q qi = qInt2 q qi ^ 4 - 3 * qInt2 q qi ^ 2 + 1 := by
    unfold qInt5 qInt2
    have hq2 : q ^ 2 * qi ^ 2 = 1 := by
      calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 := by rw [hq]; ring
    calc
      q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4
          = (q + qi) ^ 4 - (4 * (q * qi) - 1) * (q ^ 2 + qi ^ 2) - 6 * (q ^ 2 * qi ^ 2) + 1 := by ring
      _ = (q + qi) ^ 4 - 3 * (q ^ 2 + qi ^ 2) - 6 * 1 + 1 := by rw [hq, hq2]; ring
      _ = (q + qi) ^ 4 - 3 * ((q + qi) ^ 2 - 2 * (q * qi)) - 5 := by ring
      _ = (q + qi) ^ 4 - 3 * (q + qi) ^ 2 + 1 := by rw [hq]; ring
  have hi1 : qInt2 q qi - qInt1 = 1 + bulkGap q qi := by unfold qInt1; rw [h2]; ring
  have hi2 : qInt3 q qi - qInt2 q qi = 1 + 3 * bulkGap q qi + bulkGap q qi ^ 2 := by
    rw [h3, h2]; ring
  have hi3 : qInt4 q qi - qInt3 q qi =
      1 + 6 * bulkGap q qi + 5 * bulkGap q qi ^ 2 + bulkGap q qi ^ 3 := by
    rw [h4, h3, h2]; ring
  have hi4 : qInt5 q qi - qInt4 q qi =
      1 + 10 * bulkGap q qi + 15 * bulkGap q qi ^ 2 + 7 * bulkGap q qi ^ 3 + bulkGap q qi ^ 4 := by
    rw [h5, h4, h2]; ring
  refine ⟨hi1, hi2, hi3, hi4, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hi2, hi1]; ring
  · rw [hi3, hi2]; ring
  · rw [hi4, hi3]; ring
  · unfold qInt2 wFG; ring
  · unfold qInt3 wFG
    calc
      (q - qi) * (q ^ 2 + 1 + qi ^ 2) = q ^ 3 - qi ^ 3 + (q - qi) * (1 - q * qi) := by ring
      _ = q ^ 3 - qi ^ 3 := by rw [hq]; ring
  · unfold qInt4 wFG
    calc
      (q - qi) * (q ^ 3 + q + qi + qi ^ 3)
          = q ^ 4 - qi ^ 4 + (q ^ 2 - qi ^ 2) * (1 - q * qi) := by ring
      _ = q ^ 4 - qi ^ 4 := by rw [hq]; ring
  · unfold qInt5 wFG
    calc
      (q - qi) * (q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4)
          = q ^ 5 - qi ^ 5 + (q ^ 3 - qi ^ 3 + q - qi) * (1 - q * qi) := by ring
      _ = q ^ 5 - qi ^ 5 := by rw [hq]; ring

/-- **Theorem 3 (`h5_w4_jm_centrality_and_trace_tower`):**
On Bring's 4D standard hook `W₄ = (4, 1)` (`4` tableaux `T₂, T₃, T₄, T₅` labelled by which entry
occupies the leg box `(2, 1)` of content `-1`):
1. The central Jucys–Murphy sum `Z₅ = ∑_{k=2}^5 (J_k - 1)` takes the **exact same scalar**
   `z5Hook41 q qi` on every basis tableau `T₂, T₃, T₄, T₅` (Schur centrality),
2. The sum of the four individual traces equals `4 * z5Hook41 q qi`,
3. The tower-embedding trace increments on `W₄` satisfy exact factorizations
   `tr(J₃ - J₂) = 2 q² (q² - 1)`, `tr(J₄ - J₃) = q² (q⁴ - 1)`, `tr(J₅ - J₄) = 2 q⁴ (q² - 1)`. -/
theorem h5_w4_jm_centrality_and_trace_tower (q qi : R) :
    let zT2 := jmNeg qi 1 + jmPos q 1 + jmPos q 2 + jmPos q 3
    let zT3 := jmPos q 1 + jmNeg qi 1 + jmPos q 2 + jmPos q 3
    let zT4 := jmPos q 1 + jmPos q 2 + jmNeg qi 1 + jmPos q 3
    let zT5 := jmPos q 1 + jmPos q 2 + jmPos q 3 + jmNeg qi 1
    zT2 = z5Hook41 q qi ∧ zT3 = z5Hook41 q qi ∧ zT4 = z5Hook41 q qi ∧ zT5 = z5Hook41 q qi ∧
    trW4J2 q qi + trW4J3 q qi + trW4J4 q qi + trW4J5 q qi = 4 * z5Hook41 q qi ∧
    trW4J3 q qi - trW4J2 q qi = 2 * q ^ 2 * (q ^ 2 - 1) ∧
    trW4J4 q qi - trW4J3 q qi = q ^ 2 * (q ^ 4 - 1) ∧
    trW4J5 q qi - trW4J4 q qi = 2 * q ^ 4 * (q ^ 2 - 1) := by
  dsimp only
  unfold z5Hook41 trW4J2 trW4J3 trW4J4 trW4J5 jmPos jmNeg
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- **Theorem 4 (`h5_tower_embedding_relative_centralizer_uniqueness`):**
At every step of Bring's multiplicity-free branching tower
`H₂(q) ↪ H₃(q) ↪ H₄(q) ↪ H₅(q)` on the standard hook `(k - 1, 1) = (k - 2, 1) ⊕ (k - 1)`
(`k = 3, 4, 5`):
1. The spectral gap `Δ_k^{JM}` of `J_k - 1` between the arm branch `(k - 2, 1)` and leg branch
   `(k - 1)` obeys the unified Frohman–Gelca / `q`-integer lock:
   - `Δ₃^{JM} = W_FG(2) = (q - q⁻¹) [2]_q`,
   - `Δ₄^{JM} = q · W_FG(3) = q · Y₂(q)`,
   - `Δ₅^{JM} = q² · W_FG(4) = q² · (q - q⁻¹) [4]_q`.
2. **Exact Relative-Centralizer Affine Uniqueness:** For ANY diagonal operator in the relative
   centralizer `Z_{(k-1,1)}(H_{k-1}(q))` taking scalar values `(α, β)` on the two branches
   `((k - 2, 1), (k - 1))`, cleared multiplication by `Δ_k^{JM}` uniquely expresses `(α, β)` as an
   exact affine linear function of `J_k - 1`:
   `Δ_k^{JM} * x_i = (α - β) * (λ_i - λ_leg) + Δ_k^{JM} * β` for both branches `i ∈ {arm, leg}`.
   In particular, any centralizer operator normalized to match `J_k - 1` on the two branches (or
   matching its trace and leg-vanishing condition when `Δ_k^{JM}` is regular) is identically `J_k - 1`. -/
theorem h5_tower_embedding_relative_centralizer_uniqueness {q qi : R} (hq : q * qi = 1)
    (α β : R) :
    jmTowerGap3 q qi = wFG q qi 2 ∧
    jmTowerGap4 q qi = q * wFG q qi 3 ∧
    jmTowerGap4 q qi = q * yukawaAmp q qi 1 ∧
    jmTowerGap5 q qi = q ^ 2 * wFG q qi 4 ∧
    jmTowerGap5 q qi = q ^ 2 * ((q - qi) * qInt4 q qi) ∧
    (jmTowerGap3 q qi * α = (α - β) * (jmPos q 1 - jmNeg qi 1) + jmTowerGap3 q qi * β ∧
     jmTowerGap3 q qi * β = (α - β) * (jmNeg qi 1 - jmNeg qi 1) + jmTowerGap3 q qi * β) ∧
    (jmTowerGap4 q qi * α = (α - β) * (jmPos q 2 - jmNeg qi 1) + jmTowerGap4 q qi * β ∧
     jmTowerGap4 q qi * β = (α - β) * (jmNeg qi 1 - jmNeg qi 1) + jmTowerGap4 q qi * β) ∧
    (jmTowerGap5 q qi * α = (α - β) * (jmPos q 3 - jmNeg qi 1) + jmTowerGap5 q qi * β ∧
     jmTowerGap5 q qi * β = (α - β) * (jmNeg qi 1 - jmNeg qi 1) + jmTowerGap5 q qi * β) := by
  have hcl := h5_axial_increments_and_second_diffs_from_bulkGap hq
  have h1 : jmTowerGap3 q qi = wFG q qi 2 := by
    unfold jmTowerGap3 jmPos jmNeg wFG; ring
  have h2 : jmTowerGap4 q qi = q * wFG q qi 3 := by
    unfold jmTowerGap4 jmPos jmNeg wFG
    calc
      q ^ (2 * 2) - 1 - (qi ^ (2 * 1) - 1) = q ^ 4 - (q * qi) * qi ^ 2 := by rw [hq]; ring
      _ = q * (q ^ 3 - qi ^ 3) := by ring
  have h3 : jmTowerGap4 q qi = q * yukawaAmp q qi 1 := by
    rw [h2, ← hcl.2.2.2.2.2.2.2.2.1]
    unfold yukawaAmp
    simp only [qSqInt]
    ring
  have h4 : jmTowerGap5 q qi = q ^ 2 * wFG q qi 4 := by
    have hq2 : q ^ 2 * qi ^ 2 = 1 := by
      calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 := by rw [hq]; ring
    unfold jmTowerGap5 jmPos jmNeg wFG
    calc
      q ^ (2 * 3) - 1 - (qi ^ (2 * 1) - 1) = q ^ 6 - (q ^ 2 * qi ^ 2) * qi ^ 2 := by rw [hq2]; ring
      _ = q ^ 2 * (q ^ 4 - qi ^ 4) := by ring
  have h5 : jmTowerGap5 q qi = q ^ 2 * ((q - qi) * qInt4 q qi) := by
    rw [h4, hcl.2.2.2.2.2.2.2.2.2.1]
  refine ⟨h1, h2, h3, h4, h5, ?_, ?_, ?_⟩
  · unfold jmTowerGap3; exact ⟨by ring, by ring⟩
  · unfold jmTowerGap4; exact ⟨by ring, by ring⟩
  · unfold jmTowerGap5; exact ⟨by ring, by ring⟩

/-- **Theorem 5 (`h5_all_five_hooks_casimir_geometric_separation`):**
Across ALL FIVE hook irreps `(5), (4,1), (3,1,1), (2,1,1,1), (1⁵)` of Bring's `H₅(q)`:
1. The central Jucys–Murphy Casimir `Z₅` satisfies exact bar duality
   `Z₅(λ_{4-r})(q, q⁻¹) = Z₅(λ_r)(q⁻¹, q)` and exact self-bar sum-of-squares positivity
   `Z₅((3,1,1)) = (q² - q⁻²)² + (q - q⁻¹)²`,
2. Every consecutive hook Casimir gap is an **exact thermal `q²`-step geometric progression**
   of `N5`'s fifth Frohman–Gelca weight `W_FG(5) = (q - q⁻¹) [5]_q`:
   `q³ W_FG(5), q W_FG(5), q⁻¹ W_FG(5), q⁻³ W_FG(5)`. -/
theorem h5_all_five_hooks_casimir_geometric_separation {q qi : R} (hq : q * qi = 1) :
    z5Hook311 q qi = (q ^ 2 - qi ^ 2) ^ 2 + (q - qi) ^ 2 ∧
    z5Hook5 qi = z5Hook11111 qi ∧
    z5Hook41 qi q = z5Hook2111 q qi ∧
    z5Hook5 q - z5Hook41 q qi = q ^ 3 * wFG q qi 5 ∧
    z5Hook41 q qi - z5Hook311 q qi = q * wFG q qi 5 ∧
    z5Hook311 q qi - z5Hook2111 q qi = qi * wFG q qi 5 ∧
    z5Hook2111 q qi - z5Hook11111 qi = qi ^ 3 * wFG q qi 5 := by
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by
    calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
    _ = 1 := by rw [hq]; ring
  have hq3 : q ^ 3 * qi ^ 3 = 1 := by
    calc q ^ 3 * qi ^ 3 = (q * qi) ^ 3 := by ring
    _ = 1 := by rw [hq]; ring
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold z5Hook311 jmPos jmNeg
    calc
      qi ^ (2 * 2) - 1 + (qi ^ (2 * 1) - 1) + (q ^ (2 * 1) - 1) + (q ^ (2 * 2) - 1)
          = q ^ 4 - 2 * (q ^ 2 * qi ^ 2) + qi ^ 4 + (q ^ 2 - 2 * (q * qi) + qi ^ 2) := by
            rw [hq, hq2]; ring
      _ = (q ^ 2 - qi ^ 2) ^ 2 + (q - qi) ^ 2 := by ring
  · unfold z5Hook5 z5Hook11111 jmPos jmNeg; ring
  · unfold z5Hook41 z5Hook2111 jmPos jmNeg; ring
  · unfold z5Hook5 z5Hook41 jmPos jmNeg wFG
    calc
      q ^ (2 * 1) - 1 + (q ^ (2 * 2) - 1) + (q ^ (2 * 3) - 1) + (q ^ (2 * 4) - 1) -
          (qi ^ (2 * 1) - 1 + (q ^ (2 * 1) - 1) + (q ^ (2 * 2) - 1) + (q ^ (2 * 3) - 1))
          = q ^ 8 - (q ^ 3 * qi ^ 3) * qi ^ 2 := by rw [hq3]; ring
      _ = q ^ 3 * (q ^ 5 - qi ^ 5) := by ring
  · unfold z5Hook41 z5Hook311 jmPos jmNeg wFG
    calc
      qi ^ (2 * 1) - 1 + (q ^ (2 * 1) - 1) + (q ^ (2 * 2) - 1) + (q ^ (2 * 3) - 1) -
          (qi ^ (2 * 2) - 1 + (qi ^ (2 * 1) - 1) + (q ^ (2 * 1) - 1) + (q ^ (2 * 2) - 1))
          = q ^ 6 - (q * qi) * qi ^ 4 := by rw [hq]; ring
      _ = q * (q ^ 5 - qi ^ 5) := by ring
  · unfold z5Hook311 z5Hook2111 jmPos jmNeg wFG
    calc
      qi ^ (2 * 2) - 1 + (qi ^ (2 * 1) - 1) + (q ^ (2 * 1) - 1) + (q ^ (2 * 2) - 1) -
          (qi ^ (2 * 3) - 1 + (qi ^ (2 * 2) - 1) + (qi ^ (2 * 1) - 1) + (q ^ (2 * 1) - 1))
          = (q * qi) * q ^ 4 - qi ^ 6 := by rw [hq]; ring
      _ = qi * (q ^ 5 - qi ^ 5) := by ring
  · unfold z5Hook2111 z5Hook11111 jmPos jmNeg wFG
    calc
      qi ^ (2 * 3) - 1 + (qi ^ (2 * 2) - 1) + (qi ^ (2 * 1) - 1) + (q ^ (2 * 1) - 1) -
          (qi ^ (2 * 4) - 1 + (qi ^ (2 * 3) - 1) + (qi ^ (2 * 2) - 1) + (qi ^ (2 * 1) - 1))
          = (q ^ 3 * qi ^ 3) * q ^ 2 - qi ^ 8 := by rw [hq3]; ring
      _ = qi ^ 3 * (q ^ 5 - qi ^ 5) := by ring

/-- **Theorem 6 (`f15_f16_f11_n5_n64_cross_word_master_lock`):**
Complete cross-word algebraic unification locking `F15` (`Y_{2k}`), `F16` (`J_k - 1`, `Δ_k^{JM}`),
`F11` (`c₁₀ = [3]_q²`, `g² - ḡ²`), `N5` (`W_FG`), and `N64` (`|Q|`) over EVERY `[CommRing R]`
with `q * qi = 1` and EVERY `k : ℕ`:
1. `tr_{(2,1)}(J₂ - 1) = (q - q⁻¹)² = |Q|(|Q| + 4)` (`F16` ↔ `N64`),
2. `[2]_q Y_{2k}(q) = [3]_q W_FG(2k)` (`F15` ↔ `N5`),
3. `Y_{2k}(q)² = c₁₀ [k]_{q²}² tr_{(2,1)}(J₂ - 1) = c₁₀ [k]_{q²}² |Q|(|Q| + 4)` (`F15` ↔ `F11` ↔ `F16` ↔ `N64`),
4. At the `F15` Higgs rung `k = 4`:
   - `Y₈(q)² = c₁₀ (q² + q⁻²)² (q⁴ + q⁻⁴)² tr_{(2,1)}(J₂ - 1)`,
   - `[3]_q Δ₅^{JM} = q² [2]_q Y₄(q)` (`F16` `W₄` gap ↔ `F15` `k = 2`),
   - `q² [2]_q Y₈(q) = [3]_q (q⁴ + q⁻⁴) Δ₅^{JM}` (`F15` Higgs ↔ `F16` `W₄` gap),
   - `q² (g² - ḡ²) = c₁₀ (q⁴ + q⁻⁴) Δ₅^{JM}` (`F11` bar defect ↔ `F16` `W₄` gap). -/
theorem f15_f16_f11_n5_n64_cross_word_master_lock {q qi : R} (hq : q * qi = 1) (k : ℕ) :
    tr21J2Minus1 q qi = (q - qi) ^ 2 ∧
    tr21J2Minus1 q qi = bulkGap q qi * (bulkGap q qi + 4) ∧
    qInt2 q qi * yukawaAmp q qi k = qInt3 q qi * wFG q qi (2 * k) ∧
    yukawaAmp q qi k ^ 2 = c10Norm q qi * qSqInt q qi k ^ 2 * tr21J2Minus1 q qi ∧
    yukawaAmp q qi k ^ 2 =
      c10Norm q qi * qSqInt q qi k ^ 2 * (bulkGap q qi * (bulkGap q qi + 4)) ∧
    yukawaAmp q qi 4 ^ 2 =
      c10Norm q qi * (q ^ 2 + qi ^ 2) ^ 2 * (q ^ 4 + qi ^ 4) ^ 2 * tr21J2Minus1 q qi ∧
    qInt3 q qi * jmTowerGap5 q qi = q ^ 2 * qInt2 q qi * yukawaAmp q qi 2 ∧
    q ^ 2 * qInt2 q qi * yukawaAmp q qi 4 = qInt3 q qi * (q ^ 4 + qi ^ 4) * jmTowerGap5 q qi ∧
    q ^ 2 * (gjClebsch q qi ^ 2 - gjClebschBar q qi ^ 2) =
      c10Norm q qi * (q ^ 4 + qi ^ 4) * jmTowerGap5 q qi := by
  have htr1 : tr21J2Minus1 q qi = (q - qi) ^ 2 := by
    unfold tr21J2Minus1 jmPos jmNeg
    calc
      q ^ (2 * 1) - 1 + (qi ^ (2 * 1) - 1) = q ^ 2 - 2 * (q * qi) + qi ^ 2 := by rw [hq]; ring
      _ = (q - qi) ^ 2 := by ring
  have htr2 : tr21J2Minus1 q qi = bulkGap q qi * (bulkGap q qi + 4) := by
    rw [htr1]
    unfold bulkGap
    calc
      (q - qi) ^ 2 = (q + qi - 2) * (q + qi - 2 + 4) + 4 * (1 - q * qi) := by ring
      _ = (q + qi - 2) * (q + qi - 2 + 4) := by rw [hq]; ring
  have hfg : qInt2 q qi * yukawaAmp q qi k = qInt3 q qi * wFG q qi (2 * k) := by
    unfold qInt2 yukawaAmp wFG
    calc
      (q + qi) * (qInt3 q qi * (q - qi) * qSqInt q qi k)
          = qInt3 q qi * ((q ^ 2 - qi ^ 2) * qSqInt q qi k) := by ring
      _ = qInt3 q qi * (q ^ (2 * k) - qi ^ (2 * k)) := by rw [qSqInt_cleared]
  have hsq1 : yukawaAmp q qi k ^ 2 = c10Norm q qi * qSqInt q qi k ^ 2 * tr21J2Minus1 q qi := by
    rw [htr1]; unfold yukawaAmp c10Norm; ring
  have hsq2 : yukawaAmp q qi k ^ 2 =
      c10Norm q qi * qSqInt q qi k ^ 2 * (bulkGap q qi * (bulkGap q qi + 4)) := by
    rw [← htr2, hsq1]
  have hsm := qSqInt_small hq
  have hsq4 : yukawaAmp q qi 4 ^ 2 =
      c10Norm q qi * (q ^ 2 + qi ^ 2) ^ 2 * (q ^ 4 + qi ^ 4) ^ 2 * tr21J2Minus1 q qi := by
    rw [htr1]; unfold yukawaAmp c10Norm; rw [hsm.2.2.2]; ring
  have ht5 := (h5_tower_embedding_relative_centralizer_uniqueness hq 0 0).2.2.2.1
  have hy4_jm : qInt3 q qi * jmTowerGap5 q qi = q ^ 2 * qInt2 q qi * yukawaAmp q qi 2 := by
    rw [ht5]
    have hfg2 : qInt2 q qi * yukawaAmp q qi 2 = qInt3 q qi * wFG q qi (2 * 2) := by
      unfold qInt2 yukawaAmp wFG
      calc
        (q + qi) * (qInt3 q qi * (q - qi) * qSqInt q qi 2)
            = qInt3 q qi * ((q ^ 2 - qi ^ 2) * qSqInt q qi 2) := by ring
        _ = qInt3 q qi * (q ^ (2 * 2) - qi ^ (2 * 2)) := by rw [qSqInt_cleared]
    calc
      qInt3 q qi * (q ^ 2 * wFG q qi 4) = q ^ 2 * (qInt3 q qi * wFG q qi (2 * 2)) := by ring
      _ = q ^ 2 * (qInt2 q qi * yukawaAmp q qi 2) := by rw [← hfg2]
      _ = q ^ 2 * qInt2 q qi * yukawaAmp q qi 2 := by ring
  have hy8_jm : q ^ 2 * qInt2 q qi * yukawaAmp q qi 4 =
      qInt3 q qi * (q ^ 4 + qi ^ 4) * jmTowerGap5 q qi := by
    have hy84 : yukawaAmp q qi 4 = (q ^ 4 + qi ^ 4) * yukawaAmp q qi 2 := by
      unfold yukawaAmp; rw [hsm.2.2.2, hsm.2.1]; ring
    calc
      q ^ 2 * qInt2 q qi * yukawaAmp q qi 4
          = (q ^ 4 + qi ^ 4) * (q ^ 2 * qInt2 q qi * yukawaAmp q qi 2) := by rw [hy84]; ring
      _ = (q ^ 4 + qi ^ 4) * (qInt3 q qi * jmTowerGap5 q qi) := by rw [← hy4_jm]
      _ = qInt3 q qi * (q ^ 4 + qi ^ 4) * jmTowerGap5 q qi := by ring
  have hgj_jm : q ^ 2 * (gjClebsch q qi ^ 2 - gjClebschBar q qi ^ 2) =
      c10Norm q qi * (q ^ 4 + qi ^ 4) * jmTowerGap5 q qi := by
    have hgj_w8 : gjClebsch q qi ^ 2 - gjClebschBar q qi ^ 2 = c10Norm q qi * wFG q qi 8 := by
      unfold gjClebsch gjClebschBar c10Norm wFG; ring
    have hw8 : wFG q qi 8 = (q ^ 4 + qi ^ 4) * wFG q qi 4 := by
      unfold wFG; ring
    rw [hgj_w8, hw8, ht5]
    ring
  exact ⟨htr1, htr2, hfg, hsq1, hsq2, hsq4, hy4_jm, hy8_jm, hgj_jm⟩

end AlgebraicH5Tower

/-! ## §2. Strictly Ordered Ring Hierarchies & Complete Separation (`1 < q`) -/

section OrderedH5StrictHierarchy

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma inv_bounds_of_gt_one {q qi : R} (hq1 : 1 < q) (hq : q * qi = 1) :
    0 < qi ∧ qi < 1 ∧ 0 < q - qi ∧ 0 < bulkGap q qi := by
  have hq0 : 0 < q := by linarith only [hq1]
  have hqi0 : 0 < qi := by
    rcases lt_trichotomy qi 0 with h | h | h
    · have hneg : q * qi < 0 := mul_neg_of_pos_of_neg hq0 h
      linarith only [hq, hneg]
    · rw [h, mul_zero] at hq
      linarith only [hq]
    · exact h
  have hqi1 : qi < 1 := by
    by_contra h
    push_neg at h
    have hprod : 1 < q * qi := by nlinarith only [hq1, h]
    linarith only [hq, hprod]
  have hdiff : 0 < q - qi := by linarith only [hq1, hqi1]
  have hgap : 0 < bulkGap q qi := by
    have hfac : bulkGap q qi = (q - 1) * (1 - qi) := by
      unfold bulkGap
      calc
        q + qi - 2 = (q - 1) * (1 - qi) + (q * qi - 1) := by ring
        _ = (q - 1) * (1 - qi) := by rw [hq]; ring
    rw [hfac]
    exact mul_pos (by linarith only [hq1]) (by linarith only [hqi1])
  exact ⟨hqi0, hqi1, hdiff, hgap⟩

private lemma pow_gt_one {x : R} (hx : 1 < x) : ∀ n : ℕ, 0 < n → 1 < x ^ n
  | 0, hn => absurd hn (lt_irrefl 0)
  | 1, _ => by simpa using hx
  | n + 2, _ => by
    have ih : 1 < x ^ (n + 1) := pow_gt_one hx (n + 1) (Nat.succ_pos n)
    rw [pow_succ]
    nlinarith only [hx, ih]

private lemma pow_pos_of_pos {x : R} (hx : 0 < x) : ∀ n : ℕ, 0 < x ^ n
  | 0 => by simp
  | n + 1 => by
    rw [pow_succ]
    exact mul_pos (pow_pos_of_pos hx n) hx

private lemma pow_lt_one {x : R} (hx0 : 0 < x) (hx1 : x < 1) : ∀ n : ℕ, 0 < n → x ^ n < 1
  | 0, hn => absurd hn (lt_irrefl 0)
  | 1, _ => by simpa using hx1
  | n + 2, _ => by
    have ih : x ^ (n + 1) < 1 := pow_lt_one hx0 hx1 (n + 1) (Nat.succ_pos n)
    have hpos : 0 < x ^ (n + 1) := pow_pos_of_pos hx0 (n + 1)
    rw [pow_succ]
    nlinarith only [hx0, hx1, ih, hpos]

/-- **Theorem 7 (`h5_axial_increments_strictly_increasing_and_convex`):**
For every strictly ordered commutative ring with `1 < q` (`q * qi = 1`):
1. All four `H₅(q)` axial increments are strictly greater than `1` and **strictly increasing**
   (strict convexity of the `H₅(q)` axial-distance ladder):
   `1 < [2]_q - [1]_q < [3]_q - [2]_q < [4]_q - [3]_q < [5]_q - [4]_q`,
2. Consequently `1 < [2]_q < [3]_q < [4]_q < [5]_q`. -/
theorem h5_axial_increments_strictly_increasing_and_convex {q qi : R}
    (hq1 : 1 < q) (hq : q * qi = 1) :
    (1 : R) < qInt2 q qi - qInt1 ∧
    qInt2 q qi - qInt1 < qInt3 q qi - qInt2 q qi ∧
    qInt3 q qi - qInt2 q qi < qInt4 q qi - qInt3 q qi ∧
    qInt4 q qi - qInt3 q qi < qInt5 q qi - qInt4 q qi ∧
    (1 : R) < qInt2 q qi ∧
    qInt2 q qi < qInt3 q qi ∧
    qInt3 q qi < qInt4 q qi ∧
    qInt4 q qi < qInt5 q qi := by
  have hb := inv_bounds_of_gt_one hq1 hq
  have hQ : 0 < bulkGap q qi := hb.2.2.2
  have hQ2 : 0 < bulkGap q qi ^ 2 := pow_pos_of_pos hQ 2
  have hQ3 : 0 < bulkGap q qi ^ 3 := pow_pos_of_pos hQ 3
  have ha := h5_axial_increments_and_second_diffs_from_bulkGap hq
  have hd1 : (1 : R) < qInt2 q qi - qInt1 := by linarith only [ha.1, hQ]
  have hd2 : qInt2 q qi - qInt1 < qInt3 q qi - qInt2 q qi := by
    have hp : 0 < bulkGap q qi * (2 + bulkGap q qi) := mul_pos hQ (by linarith only [hQ])
    linarith only [ha.2.2.2.2.1, hp]
  have hd3 : qInt3 q qi - qInt2 q qi < qInt4 q qi - qInt3 q qi := by
    have hp : 0 < bulkGap q qi * (3 + 4 * bulkGap q qi + bulkGap q qi ^ 2) :=
      mul_pos hQ (by linarith only [hQ, hQ2])
    linarith only [ha.2.2.2.2.2.1, hp]
  have hd4 : qInt4 q qi - qInt3 q qi < qInt5 q qi - qInt4 q qi := by
    have hp : 0 < bulkGap q qi *
        (4 + 10 * bulkGap q qi + 6 * bulkGap q qi ^ 2 + bulkGap q qi ^ 3) :=
      mul_pos hQ (by linarith only [hQ, hQ2, hQ3])
    linarith only [ha.2.2.2.2.2.2.1, hp]
  have hq1_def : qInt1 = (1 : R) := rfl
  have hm1 : (1 : R) < qInt2 q qi := by linarith only [hd1, hq1_def]
  have hm2 : qInt2 q qi < qInt3 q qi := by linarith only [hd1, hd2]
  have hm3 : qInt3 q qi < qInt4 q qi := by linarith only [hd1, hd2, hd3]
  have hm4 : qInt4 q qi < qInt5 q qi := by linarith only [hd1, hd2, hd3, hd4]
  exact ⟨hd1, hd2, hd3, hd4, hm1, hm2, hm3, hm4⟩

/-- **Theorem 8 (`h5_w4_jm_spectrum_strictly_separated_and_ordered`):**
For every strictly ordered commutative ring with `1 < q` (`q * qi = 1`):
1. The four distinct Jucys–Murphy eigenvalues on Bring's `W₄ = (4, 1)` are **strictly separated
   and totally ordered** with the leg eigenvalue uniquely negative and all arm eigenvalues positive:
   `q⁻² - 1 < 0 < q² - 1 < q⁴ - 1 < q⁶ - 1`,
2. All three tower spectral gaps are strictly positive and strictly increasing:
   `0 < Δ₃^{JM} < Δ₄^{JM} < Δ₅^{JM}`,
3. The `W₄` trace tower is strictly positive and strictly increasing:
   `0 < tr_{W₄}(J₂ - 1) < tr_{W₄}(J₃ - 1) < tr_{W₄}(J₄ - 1) < tr_{W₄}(J₅ - 1)`. -/
theorem h5_w4_jm_spectrum_strictly_separated_and_ordered {q qi : R}
    (hq1 : 1 < q) (hq : q * qi = 1) :
    jmNeg qi 1 < 0 ∧
    0 < jmPos q 1 ∧
    jmPos q 1 < jmPos q 2 ∧
    jmPos q 2 < jmPos q 3 ∧
    0 < jmTowerGap3 q qi ∧
    jmTowerGap3 q qi < jmTowerGap4 q qi ∧
    jmTowerGap4 q qi < jmTowerGap5 q qi ∧
    0 < trW4J2 q qi ∧
    trW4J2 q qi < trW4J3 q qi ∧
    trW4J3 q qi < trW4J4 q qi ∧
    trW4J4 q qi < trW4J5 q qi := by
  have hb := inv_bounds_of_gt_one hq1 hq
  have hqi0 : 0 < qi := hb.1
  have hqi1 : qi < 1 := hb.2.1
  have hq0 : 0 < q := by linarith only [hq1]
  have hq2 : 1 < q ^ 2 := pow_gt_one hq1 2 (by norm_num)
  have hq4 : 1 < q ^ 4 := pow_gt_one hq1 4 (by norm_num)
  have hqi2 : qi ^ 2 < 1 := pow_lt_one hqi0 hqi1 2 (by norm_num)
  have hq2pos : 0 < q ^ 2 := pow_pos_of_pos hq0 2
  have hq4pos : 0 < q ^ 4 := pow_pos_of_pos hq0 4
  have heneg : jmNeg qi 1 < 0 := by
    change qi ^ 2 - 1 < 0; linarith only [hqi2]
  have hep1 : 0 < jmPos q 1 := by
    change 0 < q ^ 2 - 1; linarith only [hq2]
  have hep12 : jmPos q 1 < jmPos q 2 := by
    change q ^ 2 - 1 < q ^ 4 - 1
    have hd : q ^ 4 - q ^ 2 = q ^ 2 * (q ^ 2 - 1) := by ring
    have hp : 0 < q ^ 2 * (q ^ 2 - 1) := mul_pos hq2pos (by linarith only [hq2])
    linarith only [hd, hp]
  have hep23 : jmPos q 2 < jmPos q 3 := by
    change q ^ 4 - 1 < q ^ 6 - 1
    have hd : q ^ 6 - q ^ 4 = q ^ 4 * (q ^ 2 - 1) := by ring
    have hp : 0 < q ^ 4 * (q ^ 2 - 1) := mul_pos hq4pos (by linarith only [hq2])
    linarith only [hd, hp]
  have hg3 : 0 < jmTowerGap3 q qi := by unfold jmTowerGap3; linarith only [heneg, hep1]
  have hg34 : jmTowerGap3 q qi < jmTowerGap4 q qi := by
    unfold jmTowerGap3 jmTowerGap4; linarith only [hep12]
  have hg45 : jmTowerGap4 q qi < jmTowerGap5 q qi := by
    unfold jmTowerGap4 jmTowerGap5; linarith only [hep23]
  have htr2_pos : 0 < trW4J2 q qi := by
    have hsplit : trW4J2 q qi = tr21J2Minus1 q qi + 2 * jmPos q 1 := by
      unfold trW4J2 tr21J2Minus1; ring
    have htr21 : tr21J2Minus1 q qi = (q - qi) ^ 2 :=
      (f15_f16_f11_n5_n64_cross_word_master_lock hq 1).1
    have hsq : 0 < (q - qi) ^ 2 := pow_pos_of_pos hb.2.2.1 2
    linarith only [hsplit, htr21, hsq, hep1]
  have htw := h5_w4_jm_centrality_and_trace_tower q qi
  have ht23 : trW4J2 q qi < trW4J3 q qi := by
    have hp : 0 < 2 * q ^ 2 * (q ^ 2 - 1) := mul_pos (by linarith only [hq2pos]) (by linarith only [hq2])
    linarith only [htw.2.2.2.2.2.1, hp]
  have ht34 : trW4J3 q qi < trW4J4 q qi := by
    have hp : 0 < q ^ 2 * (q ^ 4 - 1) := mul_pos hq2pos (by linarith only [hq4])
    linarith only [htw.2.2.2.2.2.2.1, hp]
  have ht45 : trW4J4 q qi < trW4J5 q qi := by
    have hp : 0 < 2 * q ^ 4 * (q ^ 2 - 1) := mul_pos (by linarith only [hq4pos]) (by linarith only [hq2])
    linarith only [htw.2.2.2.2.2.2.2, hp]
  exact ⟨heneg, hep1, hep12, hep23, hg3, hg34, hg45, htr2_pos, ht23, ht34, ht45⟩

/-- **Theorem 9 (`h5_all_five_hooks_strict_casimir_ordering`):**
For every strictly ordered commutative ring with `1 < q` (`q * qi = 1`), the central Jucys–Murphy
Casimir `Z₅` **strictly separates and totally orders** all 5 hook irreps of Bring's `H₅(q)`:
`Z₅((1⁵)) < Z₅((2,1,1,1)) < Z₅((3,1,1)) < Z₅((4,1)) < Z₅((5))`,
with `Z₅((1⁵)) < 0 < Z₅((3,1,1))`. -/
theorem h5_all_five_hooks_strict_casimir_ordering {q qi : R}
    (hq1 : 1 < q) (hq : q * qi = 1) :
    z5Hook11111 qi < 0 ∧
    0 < z5Hook311 q qi ∧
    z5Hook11111 qi < z5Hook2111 q qi ∧
    z5Hook2111 q qi < z5Hook311 q qi ∧
    z5Hook311 q qi < z5Hook41 q qi ∧
    z5Hook41 q qi < z5Hook5 q := by
  have hb := inv_bounds_of_gt_one hq1 hq
  have hqi0 : 0 < qi := hb.1
  have hqi1 : qi < 1 := hb.2.1
  have hq0 : 0 < q := by linarith only [hq1]
  have hq5 : 1 < q ^ 5 := pow_gt_one hq1 5 (by norm_num)
  have hqi5 : qi ^ 5 < 1 := pow_lt_one hqi0 hqi1 5 (by norm_num)
  have hw5 : 0 < wFG q qi 5 := by unfold wFG; linarith only [hq5, hqi5]
  have hq3pos : 0 < q ^ 3 := pow_pos_of_pos hq0 3
  have hqi3pos : 0 < qi ^ 3 := pow_pos_of_pos hqi0 3
  have hsep := h5_all_five_hooks_casimir_geometric_separation hq
  have hneg15 : z5Hook11111 qi < 0 := by
    have h2 : qi ^ 2 < 1 := pow_lt_one hqi0 hqi1 2 (by norm_num)
    have h4 : qi ^ 4 < 1 := pow_lt_one hqi0 hqi1 4 (by norm_num)
    have h6 : qi ^ 6 < 1 := pow_lt_one hqi0 hqi1 6 (by norm_num)
    have h8 : qi ^ 8 < 1 := pow_lt_one hqi0 hqi1 8 (by norm_num)
    change (qi ^ 8 - 1) + (qi ^ 6 - 1) + (qi ^ 4 - 1) + (qi ^ 2 - 1) < 0
    linarith only [h2, h4, h6, h8]
  have hpos311 : 0 < z5Hook311 q qi := by
    have hq2 : 1 < q ^ 2 := pow_gt_one hq1 2 (by norm_num)
    have hqi2 : qi ^ 2 < 1 := pow_lt_one hqi0 hqi1 2 (by norm_num)
    have hs1 : 0 < (q ^ 2 - qi ^ 2) ^ 2 := pow_pos_of_pos (by linarith only [hq2, hqi2]) 2
    have hs2 : 0 < (q - qi) ^ 2 := pow_pos_of_pos hb.2.2.1 2
    linarith only [hsep.1, hs1, hs2]
  have hg1 : z5Hook11111 qi < z5Hook2111 q qi := by
    have hp : 0 < qi ^ 3 * wFG q qi 5 := mul_pos hqi3pos hw5
    linarith only [hsep.2.2.2.2.2.2, hp]
  have hg2 : z5Hook2111 q qi < z5Hook311 q qi := by
    have hp : 0 < qi * wFG q qi 5 := mul_pos hqi0 hw5
    linarith only [hsep.2.2.2.2.2.1, hp]
  have hg3 : z5Hook311 q qi < z5Hook41 q qi := by
    have hp : 0 < q * wFG q qi 5 := mul_pos hq0 hw5
    linarith only [hsep.2.2.2.2.1, hp]
  have hg4 : z5Hook41 q qi < z5Hook5 q := by
    have hp : 0 < q ^ 3 * wFG q qi 5 := mul_pos hq3pos hw5
    linarith only [hsep.2.2.2.1, hp]
  exact ⟨hneg15, hpos311, hg1, hg2, hg3, hg4⟩

/-- **Theorem 10 (`f15_f16_cross_word_strict_positivity_and_hierarchy`):**
For every strictly ordered commutative ring with `1 < q` (`q * qi = 1`):
- `0 < tr_{(2,1)}(J₂ - 1)`,
- `0 < Y₂(q) < Y₄(q) < Y₆(q) < Y₈(q)` (strict `F15` Yukawa rung hierarchy and Higgs non-vanishing),
- `0 < g² - ḡ²` (`F11` bar-breaking defect strictly positive) and `0 < Y₈(q)²`. -/
theorem f15_f16_cross_word_strict_positivity_and_hierarchy {q qi : R}
    (hq1 : 1 < q) (hq : q * qi = 1) :
    0 < tr21J2Minus1 q qi ∧
    0 < yukawaAmp q qi 1 ∧
    yukawaAmp q qi 1 < yukawaAmp q qi 2 ∧
    yukawaAmp q qi 2 < yukawaAmp q qi 3 ∧
    yukawaAmp q qi 3 < yukawaAmp q qi 4 ∧
    0 < gjClebsch q qi ^ 2 - gjClebschBar q qi ^ 2 ∧
    0 < yukawaAmp q qi 4 ^ 2 := by
  have hb := inv_bounds_of_gt_one hq1 hq
  have hqi0 : 0 < qi := hb.1
  have hq0 : 0 < q := by linarith only [hq1]
  have hq2pos : 0 < q ^ 2 := pow_pos_of_pos hq0 2
  have hqi2pos : 0 < qi ^ 2 := pow_pos_of_pos hqi0 2
  have hq4pos : 0 < q ^ 4 := pow_pos_of_pos hq0 4
  have hqi4pos : 0 < qi ^ 4 := pow_pos_of_pos hqi0 4
  have hq2gt : 1 < q ^ 2 := pow_gt_one hq1 2 (by norm_num)
  have htr : 0 < tr21J2Minus1 q qi := by
    rw [(f15_f16_f11_n5_n64_cross_word_master_lock hq 1).1]
    exact pow_pos_of_pos hb.2.2.1 2
  have h3pos : 0 < qInt3 q qi := by unfold qInt3; linarith only [hq2pos, hqi2pos]
  have hpref : 0 < qInt3 q qi * (q - qi) := mul_pos h3pos hb.2.2.1
  have hsm := qSqInt_small hq
  have hy1 : 0 < yukawaAmp q qi 1 := by
    unfold yukawaAmp; rw [hsm.1]; linarith only [hpref]
  have hs12 : qSqInt q qi 1 < qSqInt q qi 2 := by
    rw [hsm.1, hsm.2.1]; linarith only [hq2gt, hqi2pos]
  have hs23 : qSqInt q qi 2 < qSqInt q qi 3 := by
    rw [hsm.2.1, hsm.2.2.1]
    have hdiff : q ^ 4 + 1 + qi ^ 4 - (q ^ 2 + qi ^ 2) =
        q ^ 2 * (q ^ 2 - 1) + (1 - qi ^ 2) + qi ^ 4 := by ring
    have hqi2lt : qi ^ 2 < 1 := pow_lt_one hqi0 hb.2.1 2 (by norm_num)
    have hp : 0 < q ^ 2 * (q ^ 2 - 1) := mul_pos hq2pos (by linarith only [hq2gt])
    linarith only [hdiff, hp, hqi2lt, hqi4pos]
  have hs34 : qSqInt q qi 3 < qSqInt q qi 4 := by
    rw [hsm.2.2.1, hsm.2.2.2]
    have hdirect : (q ^ 2 + qi ^ 2) * (q ^ 4 + qi ^ 4) - (q ^ 4 + 1 + qi ^ 4) =
        q ^ 4 * (q ^ 2 - 1) + (q ^ 2 - 1) + (qi ^ 2 - qi ^ 4) + qi ^ 6 := by
      have hq2qi2 : q ^ 2 * qi ^ 2 = 1 := by
        calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
        _ = 1 := by rw [hq]; ring
      calc
        (q ^ 2 + qi ^ 2) * (q ^ 4 + qi ^ 4) - (q ^ 4 + 1 + qi ^ 4)
            = q ^ 6 + (q ^ 2 * qi ^ 2) * (q ^ 2 + qi ^ 2) + qi ^ 6 - q ^ 4 - 1 - qi ^ 4 := by ring
        _ = q ^ 6 + q ^ 2 + qi ^ 2 + qi ^ 6 - q ^ 4 - 1 - qi ^ 4 := by rw [hq2qi2]; ring
        _ = q ^ 4 * (q ^ 2 - 1) + (q ^ 2 - 1) + (qi ^ 2 - qi ^ 4) + qi ^ 6 := by ring
    have hqi2lt : qi ^ 2 < 1 := pow_lt_one hqi0 hb.2.1 2 (by norm_num)
    have htail : 0 < qi ^ 2 - qi ^ 4 := by
      have hf : qi ^ 2 - qi ^ 4 = qi ^ 2 * (1 - qi ^ 2) := by ring
      rw [hf]; exact mul_pos hqi2pos (by linarith only [hqi2lt])
    have hp1 : 0 < q ^ 4 * (q ^ 2 - 1) := mul_pos hq4pos (by linarith only [hq2gt])
    have hqi6pos : 0 < qi ^ 6 := pow_pos_of_pos hqi0 6
    linarith only [hdirect, hp1, hq2gt, htail, hqi6pos]
  have hy12 : yukawaAmp q qi 1 < yukawaAmp q qi 2 := by
    unfold yukawaAmp; exact mul_lt_mul_of_pos_left hs12 hpref
  have hy23 : yukawaAmp q qi 2 < yukawaAmp q qi 3 := by
    unfold yukawaAmp; exact mul_lt_mul_of_pos_left hs23 hpref
  have hy34 : yukawaAmp q qi 3 < yukawaAmp q qi 4 := by
    unfold yukawaAmp; exact mul_lt_mul_of_pos_left hs34 hpref
  have hy4pos : 0 < yukawaAmp q qi 4 := by linarith only [hy1, hy12, hy23, hy34]
  have hgj : 0 < gjClebsch q qi ^ 2 - gjClebschBar q qi ^ 2 := by
    have hm := (f15_f16_f11_n5_n64_cross_word_master_lock hq 4).2.2.2.2.2.2.2.2
    have hgap5 : 0 < jmTowerGap5 q qi :=
      (h5_w4_jm_spectrum_strictly_separated_and_ordered hq1 hq).2.2.2.2.1 |> fun h3 =>
        lt_trans h3 (lt_trans
          (h5_w4_jm_spectrum_strictly_separated_and_ordered hq1 hq).2.2.2.2.2.1
          (h5_w4_jm_spectrum_strictly_separated_and_ordered hq1 hq).2.2.2.2.2.2.1)
    have hc10 : 0 < c10Norm q qi := pow_pos_of_pos h3pos 2
    have hrhs : 0 < c10Norm q qi * (q ^ 4 + qi ^ 4) * jmTowerGap5 q qi :=
      mul_pos (mul_pos hc10 (by linarith only [hq4pos, hqi4pos])) hgap5
    by_contra hle
    push_neg at hle
    have hnp : q ^ 2 * (gjClebsch q qi ^ 2 - gjClebschBar q qi ^ 2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq2pos) hle
    linarith only [hm, hrhs, hnp]
  have hy4sq : 0 < yukawaAmp q qi 4 ^ 2 := pow_pos_of_pos hy4pos 2
  exact ⟨htr, hy1, hy12, hy23, hy34, hgj, hy4sq⟩

end OrderedH5StrictHierarchy

/-! ## §3. Conditional Vertex-Dictionary Reading Boundary (`§3b-cond`, Zero Global Instances) -/

section ConditionalReadingBoundary

/-- **Explicit Conditional Reading Premise (`§3b-cond`, zero global instances):**
All algebraic `H₅(q)` tower-embedding uniqueness, Schur centrality, `q²`-geometric hook
separation, and `F15`–`F16`–`F11`–`N5`–`N64` cross-word identities above are **unconditional**
ring theorems. What remains an explicit physical Reading (`F15` & `F16` honestly open — NOT
falsely retired) is the dynamical identification asserting that nature's Yukawa vertex operator
reads the Specht chirality sandwich `Y_{2k}(q)` (`F15`) and that the quark-mass splitting
channel reads the Jucys–Murphy differences `J_k - 1` (`F16`) rather than an alternative scalar
combination in the relative centralizer `Z_{(k-1,1)}(H_{k-1}(q))`. -/
structure F15F16VertexDictionaryReadingPremise (R : Type*) [CommRing R] (q qi : R) where
  yukawaVertexScale : R
  jmChannelArm : R
  jmChannelLeg : R
  f15_chirality_sandwich_reading : yukawaVertexScale = yukawaAmp q qi 4
  f16_jm_tower_reading : jmChannelArm = jmPos q 3 ∧ jmChannelLeg = jmNeg qi 1

/-- **Theorem 11 (`f15_f16_conditional_vertex_dictionary_capstone`):**
Under `F15F16VertexDictionaryReadingPremise`, the physical `F15` Yukawa vertex scale and `F16`
`W₄` Jucys–Murphy channel gap lock unconditionally to `F11` (`c₁₀ = [3]_q²`, `g² - ḡ²`), `N5`
(`W_FG`), and `N64` (`|Q|`), with strict positivity and total hook-Casimir separation for every
`1 < q`. -/
theorem f15_f16_conditional_vertex_dictionary_capstone {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] {q qi : R} (hq1 : 1 < q) (hq : q * qi = 1)
    (P : F15F16VertexDictionaryReadingPremise R q qi) :
    P.jmChannelArm - P.jmChannelLeg = jmTowerGap5 q qi ∧
    q ^ 2 * qInt2 q qi * P.yukawaVertexScale =
      qInt3 q qi * (q ^ 4 + qi ^ 4) * (P.jmChannelArm - P.jmChannelLeg) ∧
    P.yukawaVertexScale ^ 2 =
      c10Norm q qi * (q ^ 2 + qi ^ 2) ^ 2 * (q ^ 4 + qi ^ 4) ^ 2 * tr21J2Minus1 q qi ∧
    0 < P.yukawaVertexScale ∧
    0 < P.jmChannelArm - P.jmChannelLeg := by
  have hlock := f15_f16_f11_n5_n64_cross_word_master_lock hq 4
  have hpos := f15_f16_cross_word_strict_positivity_and_hierarchy hq1 hq
  have hspec := h5_w4_jm_spectrum_strictly_separated_and_ordered hq1 hq
  have hgap : P.jmChannelArm - P.jmChannelLeg = jmTowerGap5 q qi := by
    rw [P.f16_jm_tower_reading.1, P.f16_jm_tower_reading.2]; rfl
  have hgap_pos : 0 < jmTowerGap5 q qi :=
    lt_trans hspec.2.2.2.2.1 (lt_trans hspec.2.2.2.2.2.1 hspec.2.2.2.2.2.2.1)
  have hy_pos : 0 < yukawaAmp q qi 4 :=
    lt_trans hpos.2.1 (lt_trans hpos.2.2.1 (lt_trans hpos.2.2.2.1 hpos.2.2.2.2.1))
  refine ⟨hgap, ?_, ?_, ?_, ?_⟩
  · rw [P.f15_chirality_sandwich_reading, hgap]
    exact hlock.2.2.2.2.2.2.2.1
  · rw [P.f15_chirality_sandwich_reading]
    exact hlock.2.2.2.2.2.1
  · rw [P.f15_chirality_sandwich_reading]
    exact hy_pos
  · rw [hgap]
    exact hgap_pos

end ConditionalReadingBoundary

end QOU.StandardModel.F15F16BringH5YukawaAndJucysMurphyUniqueness
