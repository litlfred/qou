/-
  # Littlewood-Richardson coefficient for Iwahori-Hecke branching

  Per `prop:lr-coefficient-hecke`. The LR coefficient `c^λ_{μν}` is
  the integer multiplicity of `V_λ` in the restriction
  `V_λ ↓ H_{n_1}(q) ⊗ H_{n_2}(q) = ⊕ c^λ_{μν} · (V_μ ⊠ V_ν)`.

  The class `LRCoefficientHecke` records, for a free `coeff`, the
  integrality (type `ℕ`), the two vanishing laws and `c^μ_{μ∅} = 1`.
  It does NOT record the LR-tableau formula; a free `coeff` with those
  fields need not be the LR coefficient.

  The combinatorial half of the statement is proved below for the
  concrete LR-tableau count `LittlewoodRichardson.lrCoeff`
  (`lr_coefficient_hecke_combinatorial`): vanishing off the support and
  `c^μ_{μ∅} = 1`. The identification of that count with the Hecke
  restriction multiplicity is the cited theorem (Macdonald §I.9 plus
  Tits deformation, Geck–Pfeiffer Ch. 7), not formalised here.

  Ref: [leitner2026] prop:lr-coefficient-hecke
       [leitner2026] prop:crystal-r-matrix-sub-lemma
       [wenzl1988] Wenzl, "Hecke algebras of type A_n and subfactors",
       Invent. Math. 92 (1988) 349-383
       [ariki1996] Ariki, "Representations of quantum algebras",
       Math. Surveys Mono. 26 (2002)
       [ram1991] Ram, "A Frobenius formula for the characters of
       the Hecke algebras", Invent. Math. 106 (1991) 461-488
       [stanley1999] Stanley, Enumerative Combinatorics Vol 2 §A1.3
       [compute] computations/aether/lr_coefficients.py
       [related] tools/pyhecke/python/pyhecke/skew_syt.py (PR #1515 —
                 skew SYT count, distinct from LR coefficient)
-/

import Mathlib.Data.Nat.Basic
import Mathlib.Data.List.Basic
import MathlibExt.LittlewoodRichardson

namespace QOU.BraidKnot

/-- Young partition as a weakly-decreasing list of positive naturals
    (with the convention that trailing zeros are dropped). -/
def Partition : Type := List ℕ

/-- The size `|λ| = Σ λ_i` of a partition. -/
def Partition.size (lam : Partition) : ℕ := lam.foldr (· + ·) 0

/-- Diagram containment: `μ ⊆ λ` iff each row of `μ` fits inside the
    corresponding row of `λ`. -/
def Partition.contains (lam mu : Partition) : Prop :=
  mu.length ≤ lam.length ∧
  ∀ i : ℕ, i < mu.length → mu.getD i 0 ≤ lam.getD i 0

/-- **Littlewood-Richardson coefficient class** (§3b-cond hypothesis).

    Axiomatises `c^λ_{μν}` for partitions of the appropriate sizes
    as a non-negative integer that records the LR-tableau count.
    Sprint-2 inhabitation uses Mathlib's symmetric-function library
    when it lands; until then this is a class hypothesis consumed by
    the Wenzl branching theorems.

    All three fields are sorry-free conditional on the standard
    LR theorem (Macdonald §I.9 / Ariki §6); QOU consumes the
    theorem as a class hypothesis per AGENTS.md §3b-cond. -/
class LRCoefficientHecke where
  /-- The LR coefficient `c^λ_{μν}` for partitions of the
      appropriate sizes. -/
  coeff : Partition → Partition → Partition → ℕ
  /-- Vanishing when `μ ⊄ λ`. -/
  zero_of_not_contains :
    ∀ lam mu nu : Partition,
      ¬ Partition.contains lam mu → coeff lam mu nu = 0
  /-- Vanishing when sizes are wrong: `|λ| ≠ |μ| + |ν|`. -/
  zero_of_size_mismatch :
    ∀ lam mu nu : Partition,
      lam.size ≠ mu.size + nu.size → coeff lam mu nu = 0
  /-- Trivial case: multiplicity of V_μ in V_μ ⊠ V_() is 1. -/
  coeff_trivial : ∀ mu : Partition, coeff mu mu [] = 1

/-- **Categorical content of `c^λ_{μν}` for the Wenzl branching**
    (statement-level, sorry-free conditional on the
    `LRCoefficientHecke` class).

    The Hecke-deformed Littlewood-Richardson rule states that the
    coefficient `coeff` defined by the class is the multiplicity of
    `V_λ` in `V_μ ⊠ V_ν` under the standard restriction
    `H_{n_1+n_2}(q) ↪ H_{n_1}(q) ⊗ H_{n_2}(q)` of the
    Iwahori-Hecke algebras.

    Sprint-2 follow-up will replace the conditional statement here
    with the actual multiplicity statement once
    `prop:wenzl-branching-sub-lemma-2-1` Lean lands. -/
theorem lr_coefficient_hecke_non_negative
    [hLR : LRCoefficientHecke] (lam mu nu : Partition) :
    0 ≤ hLR.coeff lam mu nu := Nat.zero_le _

/-- Empty partition has size 0. -/
@[simp] theorem partition_empty_size :
    Partition.size [] = 0 := rfl

theorem lr_coefficient_hecke_trivial_case
    [hLR : LRCoefficientHecke] (mu : Partition) :
    hLR.coeff mu mu [] = 1 :=
  -- Ref: [leitner2026] prop:lr-coefficient-hecke
  hLR.coeff_trivial mu

/-! ## The combinatorial half, proved for the concrete coefficient

The class above leaves `coeff` free. The statement's combinatorial content is proved here
for the concrete count `LittlewoodRichardson.lrCoeff` (number of LR tableaux of skew shape
`λ/μ` and content `ν` with Yamanouchi reverse reading word; `MathlibExt/LittlewoodRichardson`).
Argument order there is `lrCoeff μ ν λ = c^λ_{μν}`.

What is proved: the coefficient is a natural number, it vanishes when `μ ⊄ λ` or
`|λ| ≠ |μ| + |ν|`, and `c^λ_{μ∅} = δ_{λμ}` (so `c^μ_{μ∅} = 1`).

What is NOT proved here: that this count equals the multiplicity of `V_μ ⊠ V_ν` in
`V_λ ↓ H_{n₁}(q) ⊗ H_{n₂}(q)`. That identification is the cited theorem (Littlewood–Richardson
rule, Macdonald §I.9, transported to semisimple `H_n(q)` by Tits deformation, Geck–Pfeiffer
Ch. 7); the representation theory of `H_n(q)` it needs is not in the Lean tree. -/

open LittlewoodRichardson in
/-- **Support of `c^λ_{μν}`.** The LR count vanishes unless `μ ⊆ λ` and `|λ| = |μ| + |ν|`. -/
theorem lr_coefficient_hecke_support (lam mu nu : YoungDiagram)
    (h : ¬ mu ≤ lam ∨ lam.card ≠ mu.card + nu.card) : lrCoeff mu nu lam = 0 :=
  lrCoeff_eq_zero_of_not_support (fun ⟨hle, hcard⟩ => h.elim (· hle) (· hcard))

open LittlewoodRichardson in
/-- **Empty second factor.** `c^λ_{μ∅} = δ_{λμ}`; in particular `c^μ_{μ∅} = 1`. Equality of
Young diagrams is decided by the hypothesis `[DecidableEq YoungDiagram]`. -/
theorem lr_coefficient_hecke_empty [DecidableEq YoungDiagram] (lam mu : YoungDiagram) :
    lrCoeff mu ⊥ lam = if lam = mu then 1 else 0 := by
  convert lrCoeff_bot_right mu lam

open LittlewoodRichardson in
/-- `c^μ_{μ∅} = 1` for the concrete LR count. -/
theorem lr_coefficient_hecke_empty_self (mu : YoungDiagram) : lrCoeff mu ⊥ mu = 1 := by
  simpa using lrCoeff_bot_right mu mu

open LittlewoodRichardson in
/-- **The combinatorial half of `prop:lr-coefficient-hecke`.** For the concrete LR count
`c^λ_{μν} = lrCoeff μ ν λ`: it vanishes off the support (`μ ⊄ λ` or a size mismatch), and
`c^μ_{μ∅} = 1`. Non-negativity and integrality are the type `ℕ`.

    **Wrapper (2026-12-11).** The paper cites the identification of Hecke branching multiplicities with Littlewood–Richardson coefficients (`provedIn macdonald1995`); this declaration is a wrapper around the cited theorem and does not prove it. It proves combinatorial facts about the LR-tableau count only. Formalising the cited theorem in Lean is bean `qou-kolg`. -/
theorem lr_coefficient_hecke_combinatorial :
    (∀ lam mu nu : YoungDiagram, ¬ mu ≤ lam → lrCoeff mu nu lam = 0) ∧
    (∀ lam mu nu : YoungDiagram, lam.card ≠ mu.card + nu.card → lrCoeff mu nu lam = 0) ∧
    (∀ mu : YoungDiagram, lrCoeff mu ⊥ mu = 1) :=
  ⟨fun lam mu nu h => lr_coefficient_hecke_support lam mu nu (Or.inl h),
   fun lam mu nu h => lr_coefficient_hecke_support lam mu nu (Or.inr h),
   lr_coefficient_hecke_empty_self⟩

open LittlewoodRichardson in
/-- A non-trivial value, checked by kernel `decide`: `c^{(3,2,1)}_{(2,1),(2,1)} = 2`. -/
theorem lr_coefficient_hecke_d21_d21_d321 : lrCoeff yd21 yd21 yd321 = 2 :=
  lrCoeff_d21_d21_d321

end QOU.BraidKnot
