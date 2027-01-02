import Mathlib.Combinatorics.Enumerative.Partition.Basic
import MathlibContrib.QuantumAlgebra.YoungDiagramCells
import Mathlib.Tactic
import HeckeTemperleyLieb.Common
import HeckeTemperleyLieb.QIntegerCanonical

/-!
# QOU.HeckeAlgebra.JonesMarkovWenzl

The Wenzl 1988 §3 closed form for the Jones-Markov central
coefficients `y_λ(q)`:

    y_λ(q) = z^{n-1} · ∏_{(i,j) ∈ λ} [h_{(i,j)}^λ]_q^{-1} · q^{|λ| · c_{(i,j)}^λ}

where:
- `z = 1 / (q^{1/2} + q^{-1/2})` is the Markov parameter
- `[k]_q := (q^{k/2} - q^{-k/2}) / (q^{1/2} - q^{-1/2})` is the
  q-integer
- `h_{(i,j)}^λ` is the hook length of cell `(i,j)` in `λ`
- `c_{(i,j)}^λ = j - i` is the cell's content

## What this module provides

- `qInteger k t` — the q-integer `[k]` in the half-power variable `t` (`q = t²`)
- `partsList` / `rowLen` / `colLen` — row and column lengths of `λ`,
  computed from `Nat.Partition.parts`
- `cellContent` / `cellHookLength` — **definitions** (`c = j − i`;
  `h = arm + leg + 1`), with `cellContent_diag`, `cellContent_swap` and
  `cellHookLength_corner` as proved sanity lemmas
- `wenzlClosedForm λ t` — the closed-form expression for `y_λ`, written out
  as a product over the cells of `λ`
- `JonesMarkovCoefficient_eq_wenzl` — the one genuine external input
  (Wenzl 1988 Theorem 3.6), identifying the abstract `y_λ` with that product

Everything except the last item is now computed. Until 2026-08-08 the middle
three were opaque `axiom`s, which left the identification an equation between
two unconstrained functions — no content whatsoever, while the module header
advertised "the Wenzl 1988 §3 closed form".

## Base ring (AGENTS.md §7c) — generic over a commutative ring, in the half-power variable `t`

Everything here is stated in the variable `t` with `q = t²`, over an arbitrary
`{K : Type*} [CommRing K]`. The q-integer is the balanced bracket
`[k] = (t^k − t^{−k}) / (t − t⁻¹)` (`QOU.QInteger.qIntBal`), the Markov
parameter (convention D, `z = q³/(q²+1)`) is `t⁶/(t⁴+1)`, and the content weight
`q^{n·c}` is the integer power `t^{2·n·c}` (`QOU.QInteger.ringZpow`); every inverse is
`Ring.inverse`, which over a field is `⁻¹` (`Ring.inverse_eq_inv'`, `ringZpow_eq_zpow`), so the
field statements are these at `K` a field. No square root, no real power and no
order structure appears, so the module sits **on the category side** of the
substrate→archimedean wall. Until 2026-12-05 it was stated over `ℝ` in the
variable `q` with `Real.rpow` half-powers; the owner ruled it be restated over
`t` (owner ruling 2026-12-05, `docs/coordination/owner-rulings.md`).

The one real input — a real `t₀` with `t₀² = q₀` — is supplied from behind the
cut by `QOU.Transcendental.BraidsAndKnots.QSubstrateSqrt` (`substrateRoot`).

## Categorical content

The Wenzl closed form is one half of the q-Hecke / q-Plancherel
duality; the other half (`χ^lam_q` from Hoefsmit) is in
`QOU.HeckeAlgebra.Hoefsmit`.  Together they implement the
manuscript's `prop:wenzl-jones-markov-closure`.

## Open Lean port

The combinatorial accessors on `Nat.Partition` (hook length,
content) require Mathlib's `YoungDiagram` ↔ `Partition` bridge,
which is partial as of Mathlib 2024.  This module captures the
type-level interface; concrete computation is deferred.

## References

- [wenzl1988] Wenzl, *Hecke algebras of type A_n and subfactors*,
  Inventiones Math. 92 (1988), Lemma 3.2.
- [jones1985] Jones, *A polynomial invariant for knots via von
  Neumann algebras*, Bull. AMS 12 (1985).
- [stanley1999] Stanley, *Enumerative Combinatorics II*, §7.21
  (RSK and the hook-length formula).
- `computations/wedderburn_jones_markov.py` —
  Python implementation of the Wenzl closed form.
-/

namespace QOU.HeckeAlgebra.JonesMarkovWenzl

open QOU.HeckeAlgebra

variable {K : Type*} [CommRing K]

/-- The q-integer in the half-power variable `t` (`q = t²`):
    `[k] := (t^k − t^{−k}) / (t − t⁻¹)`, the canonical balanced bracket, with the inverses
    taken as `Ring.inverse`.  Equals `1 + q + ⋯ + q^{k−1}` up to the unit `t^{1−k}` when
    `t − t⁻¹` is a unit. -/
noncomputable def qInteger (k : ℕ) (t : K) : K := QOU.QInteger.qIntBal t k

/-- Unfolding equation: `qInteger` *is* the canonical balanced bracket, with no
    side condition (it used to be a bridge theorem over `ℝ` needing `0 ≤ q`). -/
theorem qInteger_eq_canonical (t : K) (k : ℕ) :
    qInteger k t = QOU.QInteger.qIntBal t k := rfl

/-- `[1] = 1` when the denominator `t − t⁻¹` is a unit (over a field: nonzero, `t² ≠ 1`). -/
theorem qInteger_one (t : K) (h_denom : IsUnit (t - Ring.inverse t)) : qInteger 1 t = 1 := by
  unfold qInteger
  simp only [QOU.QInteger.qIntBal, QOU.Mass.QHookDimensionBalanced.qIntBal, pow_one]
  exact Ring.mul_inverse_cancel _ h_denom

/-- `[0] = 0`. -/
theorem qInteger_zero (t : K) : qInteger 0 t = 0 := by
  unfold qInteger
  simp [QOU.QInteger.qIntBal, QOU.Mass.QHookDimensionBalanced.qIntBal]

/-- **Markov parameter, convention D, in the half-power variable:**
    `z = q³/(q²+1)` with `q = t²`, i.e. `t⁶/(t⁴+1)`, the division by `Ring.inverse`. -/
noncomputable def markovZ (t : K) : K := t ^ 6 * Ring.inverse (t ^ 4 + 1)

/-! ## Partition combinatorics — computed, not axiomatised

`cellContent`, `cellHookLength` and `wenzlClosedForm` were previously three
opaque `axiom`s, which made the fourth axiom (`JonesMarkovCoefficient_eq_wenzl`,
`y_λ = wenzlClosedForm`) an equation between two *unconstrained* opaque
functions — satisfiable by anything, hence no content at all. The module
advertised "the Wenzl 1988 §3 closed form" and supplied none of it.

The two combinatorial accessors were also redundant: `cellContent i j = j − i`
is already defined for real in three other places in this corpus
(`MathlibExt/QPartitionCombinatorics`, `MathlibExt/WenzlSchurElement`,
`BraidKnot/JucysMurphy`). Re-declaring them opaque here was strictly weaker
than what the corpus already had.

All three are now definitions, so `JonesMarkovCoefficient_eq_wenzl` states
something falsifiable. Bean `qou-t7zg`. -/

/-- The parts of `λ` as a descending list — the row lengths `λ₀ ≥ λ₁ ≥ …`. -/
def partsList {n : ℕ} (lam : Nat.Partition n) : List ℕ :=
  lam.parts.sort (· ≥ ·)

/-- Row length `λ_i` (`0` past the last row). -/
def rowLen {n : ℕ} (lam : Nat.Partition n) (i : ℕ) : ℕ :=
  ((partsList lam)[i]?).getD 0

/-- Column length `λ'_j = #{ i : λ_i > j }` — the conjugate partition's `j`-th
    part, computed by counting the rows long enough to reach column `j`. -/
def colLen {n : ℕ} (lam : Nat.Partition n) (j : ℕ) : ℕ :=
  ((partsList lam).filter (fun r => j < r)).length

/-- **Cell content** `c_{(i,j)} = j − i` (column index minus row index).
    Independent of `λ`; the partition argument is kept for call-site symmetry
    with `cellHookLength`. -/
-- Ref: [fulton1997] https://doi.org/10.1017/CBO9780511626241 §1 (cell content c=j−i on Young diagrams)
@[deprecated QOU.MathlibExt.YoungDiagramCells.content (since := "2026-12-30")]
def cellContent {n : ℕ} (_lam : Nat.Partition n) (i j : ℕ) : ℤ :=
  (j : ℤ) - (i : ℤ)

/-- **Hook length** `h_{(i,j)} = (λ_i − j) + (λ'_j − i) − 1`: the arm to the
    right of `(i,j)`, plus the leg below it, plus the cell itself. -/
-- Ref: [fulton1997] https://doi.org/10.1017/CBO9780511626241 §4 (hook length formula on Young diagrams)
def cellHookLength {n : ℕ} (lam : Nat.Partition n) (i j : ℕ) : ℕ :=
  (rowLen lam i - j) + (colLen lam j - i) - 1

@[simp] theorem cellContent_apply {n : ℕ} (lam : Nat.Partition n) (i j : ℕ) :
    cellContent lam i j = (j : ℤ) - (i : ℤ) := rfl

/-- A cell on the diagonal has content `0`. -/
@[simp] theorem cellContent_diag {n : ℕ} (lam : Nat.Partition n) (i : ℕ) :
    cellContent lam i i = 0 := by simp

/-- **Content is antisymmetric under transposing the cell** — the chirality
    atom (cf. `BraidsAndKnots.KeystoneChiralityInvolution`). -/
theorem cellContent_swap {n : ℕ} (lam : Nat.Partition n) (i j : ℕ) :
    cellContent lam j i = - cellContent lam i j := by simp

/-- The corner cell `(0,0)` of a nonempty partition has hook length
    `λ₀ + λ'₀ − 1`, the full first row plus the full first column. -/
theorem cellHookLength_corner {n : ℕ} (lam : Nat.Partition n) :
    cellHookLength lam 0 0 = rowLen lam 0 + colLen lam 0 - 1 := by
  simp [cellHookLength]

/-- **Wenzl closed form** for the Jones-Markov coefficient `y_λ(q)`
    (Wenzl 1988 Theorem 3.6):

        y_λ(t) = z(t)^{n-1} · ∏_{(i,j) ∈ λ} [h_{(i,j)}^λ]⁻¹ · t^{2·|λ|·c_{(i,j)}^λ}   (q = t²)

    with `z = markovZ` the Markov parameter and `[k]` the `qInteger` above. The product runs over the cells of `λ`: rows
    `i < (partsList λ).length`, and within each row columns `j < λ_i`.

    **Transcription note.** The formula is transcribed from this module's own
    header (the manuscript's statement of Wenzl §3) and has *not* been checked
    against Wenzl 1988 independently — in particular the `q^{|λ|·c}` exponent
    convention (rather than the more common `q^{c}`) is the manuscript's, not
    a correction of mine. Making it an explicit definition is what turns the
    identification below into a checkable claim; verifying the convention
    against the source is the remaining task in bean `qou-t7zg`. -/
-- Ref: [wenzl1988] https://doi.org/10.1007/BF01404457 Theorem 3.6 (closed form for y_λ(q))
noncomputable def wenzlClosedForm {n : ℕ} (lam : Nat.Partition n) (t : K) : K :=
  markovZ t ^ (n - 1) *
    (List.range (partsList lam).length).foldl
      (fun acc i =>
        acc * (List.range (rowLen lam i)).foldl
          (fun a j =>
            a * Ring.inverse (qInteger (cellHookLength lam i j) t)
              * QOU.QInteger.ringZpow t (2 * (n : ℤ) * cellContent lam i j))
          1)
      1

/-- The empty partition contributes the bare Markov-parameter prefactor: the
    cell product is empty, so `y_∅(q) = z^{0-1} = z⁻¹`… but `n = 0` here, and
    `0 - 1 = 0` in `ℕ`, so the prefactor is `z^0 = 1`. A sanity check that the
    fold bottoms out rather than a statement about Wenzl's formula. -/
@[simp] theorem wenzlClosedForm_empty (lam : Nat.Partition 0) (t : K) :
    wenzlClosedForm lam t = 1 := by
  -- `Nat.Partition 0` has no parts: each part is positive and they sum to `0`.
  have : partsList lam = [] := by simp [partsList]
  simp [wenzlClosedForm, this]

/-! ## Identification with the abstract Jones-Markov coefficient

`QOU.HeckeAlgebra.MarkovTrace.JonesMarkovCoefficient` is now **defined** to be
`wenzlClosedForm`, so the Wenzl 1988 Theorem 3.6 identification is definitional
rather than an axiom. It is recorded as a `rfl` theorem at the definition site
(`MarkovTrace.jonesMarkovCoefficient_eq_wenzlClosedForm`) rather than here,
because `MarkovTrace` imports this module and not the other way round.

History, because the shape is worth recognising: this used to be
`axiom JonesMarkovCoefficient_eq_wenzl`, and before `wenzlClosedForm` was
defined it was *vacuous* — both sides were opaque, so the equation constrained
nothing. Commit `fa0aa1c5c8` correctly deleted the axiom, but left this comment
attached to nothing, which is a PARSE ERROR: a `/-- -/` doc comment must be
followed by a declaration. The module has not compiled from source since.

It went unnoticed for the reason documented in
`docs/audits/2026-08-26-live-axiom-surface-recheck.md` §4 — a stale `.olean`
(this one dated 2026-07-02) kept satisfying every `import`, so nothing that
merely *used* the module ever noticed it could not be *built*. That is the
same class of defect one step worse: not a wrong axiom verdict, an unbuildable
module hidden behind a cache.
-/


end QOU.HeckeAlgebra.JonesMarkovWenzl
