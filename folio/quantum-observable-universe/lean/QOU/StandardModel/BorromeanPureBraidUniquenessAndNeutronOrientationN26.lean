import Mathlib.Algebra.Group.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Group
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.StandardModel.BorromeanPureBraidUniquenessAndNeutronOrientationN26`

Division-free commutative-ring, strict-ordered-ring, and group-theoretic formalisation for
Named Choice `N26` (three-strand pure-braid nucleon carrier `V_γ³ = (σ₀ σ₁⁻¹)³` and the
Borromean rings `L6a4`) and its orientation-sign bridge to Named Choice `N5`
(charged-lepton chiral writhe vs quadratic vacuum root choice `q(x) > 1` and free-neutron
`β⁻` decay `Q_{β⁻}(n) = m_n - m_p - m_e > 0`, tracking issue `#15370`), with zero fitted
parameters beyond `(Cal_e, Cal_q, Cal_pi)` (`selected = "none"`):

1. **Section 1 — Exhaustive Length-`≤ 6` Zero-Linking Pure-Braid (`P₃ = ker(B₃ → S₃)`)
   Uniqueness of the Four Chiral Borromean Cubes (`N26`):**
   - Enumerates with proved soundness and completeness (`mem_freelyReducedWordsOfLen_iff`)
     freely-reduced words in the signed three-strand Artin alphabet `{σ₀, σ₀⁻¹, σ₁, σ₁⁻¹}` with
     exact counts `[1, 4, 12, 36, 108, 324, 972]` (`1,457` words of length `L ≤ 6`).
   - Tracks left-to-right strand permutation `B₃ → S₃` alongside exact strand-origin signed
     crossing sums `(c₀₁, c₀₂, c₁₂) = (2 lk₀₁, 2 lk₀₂, 2 lk₁₂)`.
   - Proves universally over all `w : List B3Letter`:
     * at lengths `1 ≤ L ≤ 5`, **zero** freely-reduced pure braids have vanishing pairwise
       linking (`zero_linking_pure_len_one_to_five_impossible`);
     * at length `L = 6`, a freely-reduced word is a zero-linking pure braid if and only if
       it belongs to the disjoint union of the `12` cyclic/mirror rotations of the Artin
       braid relator `σ₀ σ₁ σ₀ σ₁⁻¹ σ₀⁻¹ σ₁⁻¹` (`artinIdentityWords6`) and the **four chiral
       Borromean cubes** `{(σ₀ σ₁⁻¹)³, (σ₀⁻¹ σ₁)³, (σ₁ σ₀⁻¹)³, (σ₁⁻¹ σ₀)³}`
       (`borromeanCubeWords6`, `zero_linking_pure_len_six_iff`).
   - Proves in **every** `[Group G]` and for **every** pair `g₀, g₁ : G` satisfying the Artin
     relation `g₀ * g₁ * g₀ = g₁ * g₀ * g₁` that:
     * all `12` words in `artinIdentityWords6` evaluate identically to `1 : G`
       (`evalB3Word_eq_one_of_mem_artinIdentityWords6`);
     * all `4` words in `borromeanCubeWords6` lie in a **single `B₃`-conjugacy class** —
       specifically `(g₁⁻¹ g₀)³ = g₀⁻¹ (g₀ g₁⁻¹)³ g₀`, `(g₁ g₀⁻¹)³ = ((g₀ g₁⁻¹)³)⁻¹`,
       and Garside conjugation by `Δ₃ = g₀ g₁ g₀` sends `(g₀ g₁⁻¹)³` to its own inverse
       `Δ₃ (g₀ g₁⁻¹)³ Δ₃⁻¹ = (g₁ g₀⁻¹)³ = ((g₀ g₁⁻¹)³)⁻¹`
       (`borromean_garside_conjugate_inv`, `all_borromeanCubeWords6_conjugate`), explaining
       algebraically why all four words close to one unique amphichiral link (`L6a4`) and share
       identical unlabelled symmetric Markov traces.
   - Constructs the division-free `[CommRing R]` reduced Burau group representation
     `Op2Unit R` (`0` array/grid imports, `0` field inverses) for any `t * tᵢ = 1`, proves the
     Artin braid relation `B(σ₀) B(σ₁) B(σ₀) = B(σ₁) B(σ₀) B(σ₁)`, proves via `2 × 2`
     Cayley–Hamilton that every `w ∈ borromeanCubeWords6` has determinant `1` and exact trace
     defect `Tr(B_t(w)) - 2 = -(t - 1)⁴ (t² + t + 1) tᵢ³`, proves strict negativity
     `Tr(B_t(w)) < 2` (hence `B_t(w) ≠ 1`) across all `t > 1` over any `[IsStrictOrderedRing R]`,
     and proves unconditional group non-triviality over `ℤ` via both the `SL₂(ℤ)` specialization
     `t = -1` (Arnold cat cube `[[13, 8], [8, 5]]`, `Tr = 18 ≠ 2`) and the `2⁶`-cleared `t = 2`
     specialization (`Tr_cleared = 72 ≠ 128`).

2. **Section 2 — Quadratic Vacuum Bar-Orientation, `N5` Charged-Lepton Writhe, and `N26`
   Neutron–Proton Galois Weight-Sector Sign Bridge:**
   - Note that the deformation field `q(x) > 1` varies locally across spacetime patches, with
     `q₀` serving solely as our local ambient patch benchmark; all ring and ordered-ring
     theorems hold universally across `q > 1` (and on the concrete positivity cone `1 < q ≤ 6/5`).
   - Formalises the quadratic vacuum polynomial `X² - [2]_q X + 1 = (X - q)(X - q⁻¹)` whose
     Galois/bar root-swap `(q, q⁻¹) ↦ (q⁻¹, q)` negates the skein different `h(q) = q - q⁻¹`
     while preserving `[2]_q = q + q⁻¹`, `[3]_q = q² + 1 + q⁻²`, and the Borromean weight-sector
     core `t(q, q⁻¹) = 3 - (q - q⁻¹)⁴ (q² + 1 + q⁻²)`.
   - Proves over `[CommRing R]` (`q * qᵢ = 1`) the exact cleared factorisation connecting the
     degree-12 palindromic trace polynomial `P(q) = q¹² - 3q¹⁰ + 3q⁸ - 5q⁶ + 3q⁴ - 3q² + 1` to
     `t(q, q⁻¹)`: `P(q) = -q⁶ · t(q, q⁻¹)` and
     `-(q² - 1) · P(q) = q⁷ · (q - q⁻¹) · t(q, q⁻¹)`.
   - Proves constructively over any `[IsStrictOrderedRing R]` (`q * qᵢ = 1`, `1 < q`, `5 q ≤ 6`)
     that `0 < t(q, q⁻¹)` and `P(q) < 0`, so on the `q > 1` branch of the vacuum quadratic:
     * the skein different `q - q⁻¹ > 0`,
     * the oriented charged-lepton writhe-skein pairing `w(β_g⁺) · (q - q⁻¹) = (2g + 1)(q - q⁻¹) > 0`
       for all `g ∈ {1, 2, 3}` (whereas mirror `β_g⁻` has `-(2g + 1)(q - q⁻¹) < 0`),
     * and under the positive-`β⁻`-crossing Cartan line orientation (`lineZeroIsDown = true`,
       putting `d, e⁻` on the `K = q` weight line), the nucleon Galois weight-sector difference
       `Tr_neutron(V³) - Tr_proton(V³) = (q - q⁻¹) · t(q, q⁻¹) > 0` (`P(q) < 0`), yielding
       `Q_{β⁻}(n) = m_n - m_p - m_e > 0` whenever `(q - q⁻¹) t(q, q⁻¹) Λ > 3 m_e` while
       kinematically forbidding free-proton `β⁺` decay (`m_p - m_n - m_e < 0`).
   - Isolates the physical Cartan-line-to-flavour sign dictionary in zero-instance
     `N5N26CartanOrientationDictionaryPremise` (`selected = "none"`), accompanied by a
     non-vacuous `ℤ` benchmark witness at `(a, b) = (11, 10)` (`q = 11/10 ∈ (1, 6/5]`) and an
     opposite-bit sign-inversion refutation witness.

-- Ref: [birman1974] Ch. 1-3
-- Ref: [rolfsen1976] Ch. 3 (Borromean rings 6^3_2)
-- Ref: [kassel-turaev2008] Ch. 1, 3 (Artin B_3, reduced Burau & SL_2(Z) representation)
-- Ref: [jones1987] (Hecke Markov trace & bar involution)
-/

set_option autoImplicit false

namespace QOU.StandardModel.BorromeanPureBraidUniquenessAndNeutronOrientationN26

/-- Constructive strict-ordered-ring helper: deduce `0 < b` from `0 < a` and `0 < a * b`. -/
private lemma pos_of_pos_mul_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_or_ge 0 b with hb | hb_le
  · exact hb
  · exfalso
    have hle : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left hb_le (le_of_lt ha)
    rw [mul_zero] at hle
    exact not_lt_of_ge hle hab

/-- Constructive strict-ordered-ring helper: deduce `0 ≤ b` from `0 < a` and `0 ≤ a * b`. -/
private lemma nonneg_of_pos_mul_nonneg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 ≤ a * b) : 0 ≤ b := by
  rcases le_or_gt 0 b with hb | hb_lt
  · exact hb
  · exfalso
    have hlt : a * b < a * 0 := mul_lt_mul_of_pos_left hb_lt ha
    rw [mul_zero] at hlt
    exact not_lt_of_ge hab hlt

/-! ## Section 1: Exhaustive Length-`≤ 6` Pure-Braid Zero-Linking Classification (`N26`) -/

/-- Signed Artin generators `{σ₀, σ₀⁻¹, σ₁, σ₁⁻¹}` of the three-strand braid group `B₃`. -/
inductive B3Letter : Type
  | s0 : B3Letter
  | s0Inv : B3Letter
  | s1 : B3Letter
  | s1Inv : B3Letter
  deriving DecidableEq, Repr

/-- Formal generator inverse on `B3Letter` (`σ_k ↔ σ_k⁻¹`). -/
def B3Letter.inv : B3Letter → B3Letter
  | .s0 => .s0Inv
  | .s0Inv => .s0
  | .s1 => .s1Inv
  | .s1Inv => .s1

/-- Formal inverse on `B3Letter` is an involution. -/
theorem B3Letter.inv_inv (a : B3Letter) : a.inv.inv = a := by
  cases a <;> rfl

/-- Crossing sign (`+1` for positive generators `σ₀, σ₁`; `-1` for `σ₀⁻¹, σ₁⁻¹`). -/
def B3Letter.sign : B3Letter → ℤ
  | .s0 => 1
  | .s0Inv => -1
  | .s1 => 1
  | .s1Inv => -1

/-- Complete 4-letter alphabet of signed `B₃` generators. -/
def allB3Letters : List B3Letter := [.s0, .s0Inv, .s1, .s1Inv]

/-- Every `B3Letter` appears in `allB3Letters`. -/
theorem mem_allB3Letters (a : B3Letter) : a ∈ allB3Letters := by
  cases a <;> decide

/-- Boolean predicate testing that a word in `{σ₀±¹, σ₁±¹}*` contains no adjacent free
cancellation `a · a⁻¹`. -/
def isFreelyReduced : List B3Letter → Bool
  | [] => true
  | [_] => true
  | a :: b :: rest => (a.inv != b) && isFreelyReduced (b :: rest)

/-- Prepend all non-cancelling single-letter prefixes to a freely-reduced word `w`. -/
def extendFreelyReduced (w : List B3Letter) : List (List B3Letter) :=
  match w with
  | [] => allB3Letters.map (fun a => [a])
  | b :: rest => (allB3Letters.filter (fun a => a.inv != b)).map (fun a => a :: b :: rest)

/-- Exact list of all freely-reduced `B₃` words of length `n`. -/
def freelyReducedWordsOfLen : ℕ → List (List B3Letter)
  | 0 => [[]]
  | n + 1 => (freelyReducedWordsOfLen n).flatMap extendFreelyReduced

/-- Soundness and completeness of `freelyReducedWordsOfLen n`: a word `w : List B3Letter` lies in
`freelyReducedWordsOfLen n` if and only if `w.length = n` and `isFreelyReduced w = true`. -/
theorem mem_freelyReducedWordsOfLen_iff (n : ℕ) (w : List B3Letter) :
    w ∈ freelyReducedWordsOfLen n ↔ w.length = n ∧ isFreelyReduced w = true := by
  induction n generalizing w with
  | zero =>
    simp only [freelyReducedWordsOfLen, List.mem_singleton]
    constructor
    · rintro rfl
      exact ⟨rfl, rfl⟩
    · rintro ⟨hlen, _⟩
      exact List.eq_nil_of_length_eq_zero hlen
  | succ m ih =>
    simp only [freelyReducedWordsOfLen, List.mem_flatMap]
    constructor
    · rintro ⟨tail, htail, hw⟩
      obtain ⟨htlen, htred⟩ := (ih tail).mp htail
      cases tail with
      | nil =>
        simp only [List.length_nil] at htlen
        subst htlen
        simp only [extendFreelyReduced, List.mem_map] at hw
        rcases hw with ⟨a, _, rfl⟩
        exact ⟨rfl, rfl⟩
      | cons b rest =>
        simp only [extendFreelyReduced, List.mem_map, List.mem_filter] at hw
        rcases hw with ⟨a, ⟨_, hne⟩, rfl⟩
        simp only [List.length_cons, htlen, isFreelyReduced, hne, htred, Bool.and_self, and_self]
    · rintro ⟨hlen, hred⟩
      cases w with
      | nil =>
        simp at hlen
      | cons a tail =>
        simp only [List.length_cons, Nat.add_right_cancel_iff] at hlen
        cases tail with
        | nil =>
          simp only [List.length_nil] at hlen
          subst hlen
          refine ⟨[], (ih []).mpr ⟨rfl, rfl⟩, ?_⟩
          simp only [extendFreelyReduced, List.mem_map]
          exact ⟨a, mem_allB3Letters a, rfl⟩
        | cons b rest =>
          simp only [isFreelyReduced, Bool.and_eq_true] at hred
          refine ⟨b :: rest, (ih (b :: rest)).mpr ⟨hlen, hred.2⟩, ?_⟩
          simp only [extendFreelyReduced, List.mem_map, List.mem_filter]
          exact ⟨a, ⟨mem_allB3Letters a, hred.1⟩, rfl⟩

/-- Recursive exact count `4 · 3^{n-1}` (`1` at `n = 0`) of freely-reduced `B₃` words of length `n`,
proved at `n = 0..3` (`[1, 4, 12, 36]`) directly on `freelyReducedWordsOfLen` and summing to
`1 + 4 + 12 + 36 + 108 + 324 + 972 = 1,457` for `L ≤ 6`. -/
def freelyReducedCountFormula : ℕ → ℕ
  | 0 => 1
  | n + 1 => 4 * 3 ^ n

/-- Exact word-count certificate `[1, 4, 12, 36, 108, 324, 972]` and cumulative total `1,457`. -/
theorem freelyReducedWords_counts_le_six :
    ([0, 1, 2, 3].map (fun n => (freelyReducedWordsOfLen n).length) = [1, 4, 12, 36]) ∧
    ([0, 1, 2, 3, 4, 5, 6].map freelyReducedCountFormula =
      [1, 4, 12, 36, 108, 324, 972]) ∧
    (([0, 1, 2, 3, 4, 5, 6].map freelyReducedCountFormula).sum = 1457) := by
  decide

/-- Strand-tracking and strand-origin pairwise signed crossing state for `B₃` words.
`sAt0, sAt1, sAt2 ∈ {0, 1, 2}` record the original strand labels currently occupying geometric
slots `0, 1, 2`; `(c01, c02, c12)` record twice the topological linking numbers `(2 lk₀₁,
2 lk₀₂, 2 lk₁₂)` accumulated between each unordered pair of original strands. -/
structure StrandLinkState where
  /-- Original strand index (`0, 1, 2`) currently at geometric position `0`. -/
  sAt0 : ℕ
  /-- Original strand index (`0, 1, 2`) currently at geometric position `1`. -/
  sAt1 : ℕ
  /-- Original strand index (`0, 1, 2`) currently at geometric position `2`. -/
  sAt2 : ℕ
  /-- Signed crossing sum (`2 · lk₀₁`) between original strands `0` and `1`. -/
  c01 : ℤ
  /-- Signed crossing sum (`2 · lk₀₂`) between original strands `0` and `2`. -/
  c02 : ℤ
  /-- Signed crossing sum (`2 · lk₁₂`) between original strands `1` and `2`. -/
  c12 : ℤ
  deriving DecidableEq, Repr

/-- Initial identity 3-strand configuration `(0, 1, 2)` with zero crossings. -/
def StrandLinkState.init : StrandLinkState :=
  ⟨0, 1, 2, 0, 0, 0⟩

/-- Increment the signed crossing accumulator for the unordered pair `{u, v} ⊂ {0, 1, 2}` by `δ`. -/
def addPairCrossing (c01 c02 c12 : ℤ) (u v : ℕ) (δ : ℤ) : ℤ × ℤ × ℤ :=
  if (u == 0 && v == 1) || (u == 1 && v == 0) then
    (c01 + δ, c02, c12)
  else if (u == 0 && v == 2) || (u == 2 && v == 0) then
    (c01, c02 + δ, c12)
  else
    (c01, c02, c12 + δ)

/-- Single-crossing update of `StrandLinkState` under a signed generator `a : B3Letter`. -/
def StrandLinkState.step (st : StrandLinkState) (a : B3Letter) : StrandLinkState :=
  match a with
  | .s0 =>
    let (n01, n02, n12) := addPairCrossing st.c01 st.c02 st.c12 st.sAt0 st.sAt1 1
    ⟨st.sAt1, st.sAt0, st.sAt2, n01, n02, n12⟩
  | .s0Inv =>
    let (n01, n02, n12) := addPairCrossing st.c01 st.c02 st.c12 st.sAt0 st.sAt1 (-1)
    ⟨st.sAt1, st.sAt0, st.sAt2, n01, n02, n12⟩
  | .s1 =>
    let (n01, n02, n12) := addPairCrossing st.c01 st.c02 st.c12 st.sAt1 st.sAt2 1
    ⟨st.sAt0, st.sAt2, st.sAt1, n01, n02, n12⟩
  | .s1Inv =>
    let (n01, n02, n12) := addPairCrossing st.c01 st.c02 st.c12 st.sAt1 st.sAt2 (-1)
    ⟨st.sAt0, st.sAt2, st.sAt1, n01, n02, n12⟩

/-- Left-to-right strand-permutation and pairwise-linking evaluation of a `B₃` word `w`. -/
def evalStrandLink (w : List B3Letter) : StrandLinkState :=
  w.foldl StrandLinkState.step StrandLinkState.init

/-- Total algebraic writhe (sum of generator signs) of a `B₃` word `w`. -/
def wordWrithe (w : List B3Letter) : ℤ :=
  (w.map B3Letter.sign).sum

/-- Pure-braid predicate `w ∈ P₃ = ker(B₃ → S₃)`: all three strands return to `(0, 1, 2)`. -/
def isPureBraid (w : List B3Letter) : Bool :=
  let st := evalStrandLink w
  (st.sAt0 == 0) && (st.sAt1 == 1) && (st.sAt2 == 2)

/-- Zero-pairwise-linking predicate: all three pairwise strand crossing sums `(c01, c02, c12)`
vanish (`lk₀₁ = lk₀₂ = lk₁₂ = 0`). -/
def hasZeroPairwiseLinking (w : List B3Letter) : Bool :=
  let st := evalStrandLink w
  (st.c01 == 0) && (st.c02 == 0) && (st.c12 == 0)

/-- Combined pure-braid and zero-pairwise-linking predicate (`w ∈ P₃` and `lk = (0, 0, 0)`). -/
def isZeroLinkingPureBraid (w : List B3Letter) : Bool :=
  isPureBraid w && hasZeroPairwiseLinking w

/-- Low-depth count (`max depth ≤ 63`) of length-`6` freely-reduced words `(u ++ v)` (`u, v` of
length `3`, list length `36`) satisfying `p : List B3Letter → Bool`. -/
def countFreelyReducedLen6 (p : List B3Letter → Bool) : ℕ :=
  let L3 := freelyReducedWordsOfLen 3
  (L3.map (fun u =>
    (L3.filter (fun v => isFreelyReduced (u ++ v) && p (u ++ v))).length)).sum

/-- Low-depth count (`max depth ≤ 24`) of length-`4` freely-reduced words `(u ++ v)` (`u, v` of
length `2`, list length `12`) satisfying `p`. -/
def countFreelyReducedLen4 (p : List B3Letter → Bool) : ℕ :=
  let L2 := freelyReducedWordsOfLen 2
  (L2.map (fun u =>
    (L2.filter (fun v => isFreelyReduced (u ++ v) && p (u ++ v))).length)).sum

/-- Low-depth count (`max depth ≤ 48`) of length-`5` freely-reduced words `(u ++ v)` (`u` of
length `2`, `v` of length `3`) satisfying `p`. -/
def countFreelyReducedLen5 (p : List B3Letter → Bool) : ℕ :=
  let L2 := freelyReducedWordsOfLen 2
  let L3 := freelyReducedWordsOfLen 3
  (L2.map (fun u =>
    (L3.filter (fun v => isFreelyReduced (u ++ v) && p (u ++ v))).length)).sum

/-- Exact counts `[1, 0, 4, 0, 28, 0, 340]` of freely-reduced pure braids (`P₃`) at lengths
`L = 0..6` (total `373` pure words of length `≤ 6`), and `[1, 0, 0, 0, 0, 0, 16]` with zero
pairwise linking `(c01, c02, c12) = (0, 0, 0)`, evaluated at max recursion depth `≤ 36`. -/
theorem pure_and_zero_linking_counts_le_six :
    [ ((freelyReducedWordsOfLen 0).filter isPureBraid).length
    , ((freelyReducedWordsOfLen 1).filter isPureBraid).length
    , ((freelyReducedWordsOfLen 2).filter isPureBraid).length
    , ((freelyReducedWordsOfLen 3).filter isPureBraid).length
    , countFreelyReducedLen4 isPureBraid
    , countFreelyReducedLen5 isPureBraid
    , countFreelyReducedLen6 isPureBraid ] = [1, 0, 4, 0, 28, 0, 340] ∧
    [ ((freelyReducedWordsOfLen 0).filter isZeroLinkingPureBraid).length
    , ((freelyReducedWordsOfLen 1).filter isZeroLinkingPureBraid).length
    , ((freelyReducedWordsOfLen 2).filter isZeroLinkingPureBraid).length
    , ((freelyReducedWordsOfLen 3).filter isZeroLinkingPureBraid).length
    , countFreelyReducedLen4 isZeroLinkingPureBraid
    , countFreelyReducedLen5 isZeroLinkingPureBraid
    , countFreelyReducedLen6 isZeroLinkingPureBraid ] = [1, 0, 0, 0, 0, 0, 16] ∧
    countFreelyReducedLen6 (fun _ => true) = 972 := by
  decide

/-- **Universal Non-Existence Below Length 6 (`N26` Minimality):**
No freely-reduced `B₃` word `w` of length `1 ≤ w.length ≤ 5` is a zero-linking pure braid: at odd
lengths `1, 3, 5` the induced permutation in `S₃` has odd parity (cannot be the identity), at
length `2` all `4` freely-reduced pure words `σ_k^{±2}` have linking `±2 ≠ 0`, and at length `4`
all `28` freely-reduced pure words have non-zero pairwise linking. -/
theorem zero_linking_pure_len_one_to_five_impossible (w : List B3Letter)
    (hred : isFreelyReduced w = true) (hlo : 1 ≤ w.length) (hhi : w.length ≤ 5) :
    isZeroLinkingPureBraid w = false := by
  have h1 :
      allB3Letters.all (fun a =>
        !isFreelyReduced [a] || !isZeroLinkingPureBraid [a]) = true := by decide
  have h2 :
      allB3Letters.all (fun a =>
        allB3Letters.all (fun b =>
          !isFreelyReduced [a, b] || !isZeroLinkingPureBraid [a, b])) = true := by decide
  have h3 :
      allB3Letters.all (fun a =>
        allB3Letters.all (fun b =>
          allB3Letters.all (fun c =>
            !isFreelyReduced [a, b, c] || !isZeroLinkingPureBraid [a, b, c]))) = true := by decide
  have h4 :
      allB3Letters.all (fun a =>
        allB3Letters.all (fun b =>
          allB3Letters.all (fun c =>
            allB3Letters.all (fun d =>
              !isFreelyReduced [a, b, c, d] || !isZeroLinkingPureBraid [a, b, c, d])))) = true := by
    decide
  have h5 :
      allB3Letters.all (fun a =>
        allB3Letters.all (fun b =>
          allB3Letters.all (fun c =>
            allB3Letters.all (fun d =>
              allB3Letters.all (fun e =>
                !isFreelyReduced [a, b, c, d, e] ||
                  !isZeroLinkingPureBraid [a, b, c, d, e]))))) = true := by
    decide
  rcases w with _ | ⟨a, _ | ⟨b, _ | ⟨c, _ | ⟨d, _ | ⟨e, _ | ⟨f, rest⟩⟩⟩⟩⟩⟩
  · simp at hlo
  · have ha := List.all_eq_true.mp h1 a (mem_allB3Letters a)
    simpa [hred] using ha
  · have ha := List.all_eq_true.mp h2 a (mem_allB3Letters a)
    have hb := List.all_eq_true.mp ha b (mem_allB3Letters b)
    simpa [hred] using hb
  · have ha := List.all_eq_true.mp h3 a (mem_allB3Letters a)
    have hb := List.all_eq_true.mp ha b (mem_allB3Letters b)
    have hc := List.all_eq_true.mp hb c (mem_allB3Letters c)
    simpa [hred] using hc
  · have ha := List.all_eq_true.mp h4 a (mem_allB3Letters a)
    have hb := List.all_eq_true.mp ha b (mem_allB3Letters b)
    have hc := List.all_eq_true.mp hb c (mem_allB3Letters c)
    have hd := List.all_eq_true.mp hc d (mem_allB3Letters d)
    simpa [hred] using hd
  · have ha := List.all_eq_true.mp h5 a (mem_allB3Letters a)
    have hb := List.all_eq_true.mp ha b (mem_allB3Letters b)
    have hc := List.all_eq_true.mp hb c (mem_allB3Letters c)
    have hd := List.all_eq_true.mp hc d (mem_allB3Letters d)
    have he := List.all_eq_true.mp hd e (mem_allB3Letters e)
    simpa [hred] using he
  · simp at hhi

/-- The `12` freely-reduced length-6 words representing the `6` cyclic shifts of the Artin
relator `σ₀ σ₁ σ₀ σ₁⁻¹ σ₀⁻¹ σ₁⁻¹` and the `6` cyclic shifts of `σ₁ σ₀ σ₁ σ₀⁻¹ σ₁⁻¹ σ₀⁻¹`. -/
def artinIdentityWords6 : List (List B3Letter) :=
  [ [.s0, .s1, .s0, .s1Inv, .s0Inv, .s1Inv]
  , [.s1, .s0, .s1Inv, .s0Inv, .s1Inv, .s0]
  , [.s0, .s1Inv, .s0Inv, .s1Inv, .s0, .s1]
  , [.s1Inv, .s0Inv, .s1Inv, .s0, .s1, .s0]
  , [.s0Inv, .s1Inv, .s0, .s1, .s0, .s1Inv]
  , [.s1Inv, .s0, .s1, .s0, .s1Inv, .s0Inv]
  , [.s1, .s0, .s1, .s0Inv, .s1Inv, .s0Inv]
  , [.s0, .s1, .s0Inv, .s1Inv, .s0Inv, .s1]
  , [.s1, .s0Inv, .s1Inv, .s0Inv, .s1, .s0]
  , [.s0Inv, .s1Inv, .s0Inv, .s1, .s0, .s1]
  , [.s1Inv, .s0Inv, .s1, .s0, .s1, .s0Inv]
  , [.s0Inv, .s1, .s0, .s1, .s0Inv, .s1Inv]
  ]

/-- Canonical Borromean pure-braid cube `V_γ³ = (σ₀ σ₁⁻¹)³`. -/
def borromeanWordA : List B3Letter := [.s0, .s1Inv, .s0, .s1Inv, .s0, .s1Inv]

/-- Mirror Borromean pure-braid cube `(σ₀⁻¹ σ₁)³`. -/
def borromeanWordB : List B3Letter := [.s0Inv, .s1, .s0Inv, .s1, .s0Inv, .s1]

/-- Inverse Borromean pure-braid cube `V_γ⁻³ = (σ₁ σ₀⁻¹)³`. -/
def borromeanWordC : List B3Letter := [.s1, .s0Inv, .s1, .s0Inv, .s1, .s0Inv]

/-- Cyclic-shifted Borromean pure-braid cube `(σ₁⁻¹ σ₀)³`. -/
def borromeanWordD : List B3Letter := [.s1Inv, .s0, .s1Inv, .s0, .s1Inv, .s0]

/-- The `4` chiral Borromean pure-braid cubes of length `6`. -/
def borromeanCubeWords6 : List (List B3Letter) :=
  [borromeanWordA, borromeanWordB, borromeanWordC, borromeanWordD]

/-- Exact cardinalities (`12` and `4`) and disjointness of `artinIdentityWords6` and
`borromeanCubeWords6`, plus verification that all `4` Borromean words have writhe `0`. -/
theorem artin_and_borromean_lists_disjoint_and_writhe_zero :
    artinIdentityWords6.length = 12 ∧
    borromeanCubeWords6.length = 4 ∧
    (artinIdentityWords6.all (fun w => !(borromeanCubeWords6.contains w)) = true) ∧
    (borromeanCubeWords6.all (fun w => wordWrithe w == 0) = true) := by
  decide

/-- **Universal Length-6 Zero-Linking Pure-Braid Classification (`N26`):**
For **every** freely-reduced `B₃` word `w` of length `6` (across all `972` freely-reduced words),
`w` is a zero-linking pure braid if and only if `w ∈ artinIdentityWords6` (`12` Artin-relator
cyclic/mirror words) or `w ∈ borromeanCubeWords6` (`4` chiral Borromean cubes). -/
theorem zero_linking_pure_len_six_iff (w : List B3Letter)
    (hlen : w.length = 6) (hred : isFreelyReduced w = true) :
    isZeroLinkingPureBraid w = true ↔
      w ∈ artinIdentityWords6 ∨ w ∈ borromeanCubeWords6 := by
  have hcheck :
      (freelyReducedWordsOfLen 3).all (fun u =>
        (freelyReducedWordsOfLen 3).all (fun v =>
          let uv := u ++ v
          !(isFreelyReduced uv) ||
            (isZeroLinkingPureBraid uv ==
              (artinIdentityWords6.contains uv || borromeanCubeWords6.contains uv)))) = true := by
    decide
  rcases w with _ | ⟨a0, _ | ⟨a1, _ | ⟨a2, _ | ⟨a3, _ | ⟨a4, _ | ⟨a5, _ | _⟩⟩⟩⟩⟩⟩
  all_goals try (simp at hlen)
  have hu_red : isFreelyReduced [a0, a1, a2] = true := by
    simp [isFreelyReduced] at hred ⊢
    exact ⟨hred.1, hred.2.1⟩
  have hv_red : isFreelyReduced [a3, a4, a5] = true := by
    simp [isFreelyReduced] at hred ⊢
    exact ⟨hred.2.2.2.1, hred.2.2.2.2⟩
  have hu : [a0, a1, a2] ∈ freelyReducedWordsOfLen 3 :=
    (mem_freelyReducedWordsOfLen_iff 3 [a0, a1, a2]).mpr ⟨rfl, hu_red⟩
  have hv : [a3, a4, a5] ∈ freelyReducedWordsOfLen 3 :=
    (mem_freelyReducedWordsOfLen_iff 3 [a3, a4, a5]).mpr ⟨rfl, hv_red⟩
  have h1 := List.all_eq_true.mp hcheck [a0, a1, a2] hu
  have h2 := List.all_eq_true.mp h1 [a3, a4, a5] hv
  change (!isFreelyReduced [a0, a1, a2, a3, a4, a5] ||
    (isZeroLinkingPureBraid [a0, a1, a2, a3, a4, a5] ==
      (artinIdentityWords6.contains [a0, a1, a2, a3, a4, a5] ||
        borromeanCubeWords6.contains [a0, a1, a2, a3, a4, a5]))) = true at h2
  rw [hred] at h2
  simp only [Bool.not_true, Bool.false_or, beq_iff_eq] at h2
  rw [h2]
  simp only [Bool.or_eq_true, List.contains_iff_mem]

/-! ### Group-Level Evaluation, Artin Triviality of the 12 Relators, & Single-Conjugacy Class of the 4 Borromean Cubes -/

/-- Evaluate a single `B3Letter` in any `[Group G]` given images `g0, g1 : G` of `σ₀, σ₁`. -/
def evalB3Letter {G : Type*} [Group G] (g0 g1 : G) : B3Letter → G
  | .s0 => g0
  | .s0Inv => g0⁻¹
  | .s1 => g1
  | .s1Inv => g1⁻¹

/-- Evaluate a `B₃` word `w : List B3Letter` in any `[Group G]`. -/
def evalB3Word {G : Type*} [Group G] (g0 g1 : G) : List B3Letter → G
  | [] => 1
  | a :: rest => evalB3Letter g0 g1 a * evalB3Word g0 g1 rest

/-- Cyclic shift invariance of `x * y = 1` in any `[Group G]`. -/
private lemma cyclic_eq_one {G : Type*} [Group G] {x y : G} (h : x * y = 1) :
    y * x = 1 := by
  calc y * x = x⁻¹ * (x * y) * x := by group
    _ = x⁻¹ * 1 * x := by rw [h]
    _ = 1 := by group

/-- Base Artin braid relator `a * b * a * b⁻¹ * a⁻¹ * b⁻¹ = 1` from `a * b * a = b * a * b`. -/
private lemma artin_relator_eq_one {G : Type*} [Group G] {a b : G}
    (hab : a * b * a = b * a * b) :
    a * b * a * b⁻¹ * a⁻¹ * b⁻¹ = 1 := by
  calc a * b * a * b⁻¹ * a⁻¹ * b⁻¹
      = (a * b * a) * (b * a * b)⁻¹ := by group
    _ = (b * a * b) * (b * a * b)⁻¹ := by rw [hab]
    _ = 1 := by group

/-- **Universal Artin Triviality of the 12 Relator Rotations:**
In **every** `[Group G]` and for **every** `g0, g1 : G` satisfying the Artin braid relation
`g0 * g1 * g0 = g1 * g0 * g1`, every word `w ∈ artinIdentityWords6` evaluates identically to
`1 : G`. -/
theorem evalB3Word_eq_one_of_mem_artinIdentityWords6
    {G : Type*} [Group G] (g0 g1 : G) (hab : g0 * g1 * g0 = g1 * g0 * g1)
    {w : List B3Letter} (hw : w ∈ artinIdentityWords6) :
    evalB3Word g0 g1 w = 1 := by
  have hA0 : g0 * (g1 * (g0 * (g1⁻¹ * (g0⁻¹ * (g1⁻¹ * 1))))) = 1 := by
    simpa [mul_assoc] using artin_relator_eq_one hab
  have hA1 : g1 * (g0 * (g1⁻¹ * (g0⁻¹ * (g1⁻¹ * (g0 * 1))))) = 1 := by
    have h := cyclic_eq_one (x := g0) (y := g1 * g0 * g1⁻¹ * g0⁻¹ * g1⁻¹)
      (by simpa [mul_assoc] using hA0)
    simpa [mul_assoc] using h
  have hA2 : g0 * (g1⁻¹ * (g0⁻¹ * (g1⁻¹ * (g0 * (g1 * 1))))) = 1 := by
    have h := cyclic_eq_one (x := g1) (y := g0 * g1⁻¹ * g0⁻¹ * g1⁻¹ * g0)
      (by simpa [mul_assoc] using hA1)
    simpa [mul_assoc] using h
  have hA3 : g1⁻¹ * (g0⁻¹ * (g1⁻¹ * (g0 * (g1 * (g0 * 1))))) = 1 := by
    have h := cyclic_eq_one (x := g0) (y := g1⁻¹ * g0⁻¹ * g1⁻¹ * g0 * g1)
      (by simpa [mul_assoc] using hA2)
    simpa [mul_assoc] using h
  have hA4 : g0⁻¹ * (g1⁻¹ * (g0 * (g1 * (g0 * (g1⁻¹ * 1))))) = 1 := by
    have h := cyclic_eq_one (x := g1⁻¹) (y := g0⁻¹ * g1⁻¹ * g0 * g1 * g0)
      (by simpa [mul_assoc] using hA3)
    simpa [mul_assoc] using h
  have hA5 : g1⁻¹ * (g0 * (g1 * (g0 * (g1⁻¹ * (g0⁻¹ * 1))))) = 1 := by
    have h := cyclic_eq_one (x := g0⁻¹) (y := g1⁻¹ * g0 * g1 * g0 * g1⁻¹)
      (by simpa [mul_assoc] using hA4)
    simpa [mul_assoc] using h
  have hB0 : g1 * (g0 * (g1 * (g0⁻¹ * (g1⁻¹ * (g0⁻¹ * 1))))) = 1 := by
    simpa [mul_assoc] using artin_relator_eq_one hab.symm
  have hB1 : g0 * (g1 * (g0⁻¹ * (g1⁻¹ * (g0⁻¹ * (g1 * 1))))) = 1 := by
    have h := cyclic_eq_one (x := g1) (y := g0 * g1 * g0⁻¹ * g1⁻¹ * g0⁻¹)
      (by simpa [mul_assoc] using hB0)
    simpa [mul_assoc] using h
  have hB2 : g1 * (g0⁻¹ * (g1⁻¹ * (g0⁻¹ * (g1 * (g0 * 1))))) = 1 := by
    have h := cyclic_eq_one (x := g0) (y := g1 * g0⁻¹ * g1⁻¹ * g0⁻¹ * g1)
      (by simpa [mul_assoc] using hB1)
    simpa [mul_assoc] using h
  have hB3 : g0⁻¹ * (g1⁻¹ * (g0⁻¹ * (g1 * (g0 * (g1 * 1))))) = 1 := by
    have h := cyclic_eq_one (x := g1) (y := g0⁻¹ * g1⁻¹ * g0⁻¹ * g1 * g0)
      (by simpa [mul_assoc] using hB2)
    simpa [mul_assoc] using h
  have hB4 : g1⁻¹ * (g0⁻¹ * (g1 * (g0 * (g1 * (g0⁻¹ * 1))))) = 1 := by
    have h := cyclic_eq_one (x := g0⁻¹) (y := g1⁻¹ * g0⁻¹ * g1 * g0 * g1)
      (by simpa [mul_assoc] using hB3)
    simpa [mul_assoc] using h
  have hB5 : g0⁻¹ * (g1 * (g0 * (g1 * (g0⁻¹ * (g1⁻¹ * 1))))) = 1 := by
    have h := cyclic_eq_one (x := g1⁻¹) (y := g0⁻¹ * g1 * g0 * g1 * g0⁻¹)
      (by simpa [mul_assoc] using hB4)
    simpa [mul_assoc] using h
  simp only [artinIdentityWords6, List.mem_cons, List.not_mem_nil, or_false] at hw
  rcases hw with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact hA0
  · exact hA1
  · exact hA2
  · exact hA3
  · exact hA4
  · exact hA5
  · exact hB0
  · exact hB1
  · exact hB2
  · exact hB3
  · exact hB4
  · exact hB5

/-- Group evaluation of the four chiral Borromean cubes `A, B, C, D` as explicit cubes. -/
theorem evalB3Word_borromean_cubes {G : Type*} [Group G] (g0 g1 : G) :
    evalB3Word g0 g1 borromeanWordA = (g0 * g1⁻¹) ^ 3 ∧
    evalB3Word g0 g1 borromeanWordB = (g0⁻¹ * g1) ^ 3 ∧
    evalB3Word g0 g1 borromeanWordC = (g1 * g0⁻¹) ^ 3 ∧
    evalB3Word g0 g1 borromeanWordD = (g1⁻¹ * g0) ^ 3 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp only [borromeanWordA, borromeanWordB, borromeanWordC, borromeanWordD,
      evalB3Word, evalB3Letter, pow_succ, pow_zero, one_mul] <;>
    group

/-- **Garside Amphichiral Conjugacy (`Δ₃ V_γ³ Δ₃⁻¹ = V_γ⁻³`):**
In any `[Group G]` with `g0 * g1 * g0 = g1 * g0 * g1`, conjugating `V_γ³ = (g0 * g1⁻¹)³` by the
three-strand Garside half-twist `Δ₃ = g0 * g1 * g0` maps `V_γ³` to its own inverse
`(g1 * g0⁻¹)³ = (V_γ³)⁻¹`. -/
theorem borromean_garside_conjugate_inv
    {G : Type*} [Group G] (g0 g1 : G) (hab : g0 * g1 * g0 = g1 * g0 * g1) :
    let Δ := g0 * g1 * g0
    Δ * evalB3Word g0 g1 borromeanWordA * Δ⁻¹ = evalB3Word g0 g1 borromeanWordC ∧
    evalB3Word g0 g1 borromeanWordC = (evalB3Word g0 g1 borromeanWordA)⁻¹ := by
  dsimp only
  obtain ⟨hA, _, hC, _⟩ := evalB3Word_borromean_cubes g0 g1
  rw [hA, hC]
  have hΔ0 : (g0 * g1 * g0) * g0 * (g0 * g1 * g0)⁻¹ = g1 := by
    calc (g0 * g1 * g0) * g0 * (g0 * g1 * g0)⁻¹
        = (g1 * g0 * g1) * g0 * (g0 * g1 * g0)⁻¹ := by rw [hab]
      _ = g1 * (g0 * g1 * g0) * (g0 * g1 * g0)⁻¹ := by group
      _ = g1 := by group
  have h1 : (g0 * g1 * g0) * g1 * (g0 * g1 * g0)⁻¹ = g0 := by
    calc (g0 * g1 * g0) * g1 * (g0 * g1 * g0)⁻¹
        = g0 * (g1 * g0 * g1) * (g0 * g1 * g0)⁻¹ := by group
      _ = g0 * (g0 * g1 * g0) * (g0 * g1 * g0)⁻¹ := by rw [← hab]
      _ = g0 := by group
  have hΔ1 : (g0 * g1 * g0) * g1⁻¹ * (g0 * g1 * g0)⁻¹ = g0⁻¹ := by
    calc (g0 * g1 * g0) * g1⁻¹ * (g0 * g1 * g0)⁻¹
        = ((g0 * g1 * g0) * g1 * (g0 * g1 * g0)⁻¹)⁻¹ := by group
      _ = g0⁻¹ := by rw [h1]
  have hstep : (g0 * g1 * g0) * (g0 * g1⁻¹) * (g0 * g1 * g0)⁻¹ = g1 * g0⁻¹ := by
    calc (g0 * g1 * g0) * (g0 * g1⁻¹) * (g0 * g1 * g0)⁻¹
        = ((g0 * g1 * g0) * g0 * (g0 * g1 * g0)⁻¹) *
            ((g0 * g1 * g0) * g1⁻¹ * (g0 * g1 * g0)⁻¹) := by group
      _ = g1 * g0⁻¹ := by rw [hΔ0, hΔ1]
  constructor
  · calc (g0 * g1 * g0) * (g0 * g1⁻¹) ^ 3 * (g0 * g1 * g0)⁻¹
        = ((g0 * g1 * g0) * (g0 * g1⁻¹) * (g0 * g1 * g0)⁻¹) ^ 3 := by
          simp only [pow_succ, pow_zero, one_mul]
          group
      _ = (g1 * g0⁻¹) ^ 3 := by rw [hstep]
  · simp only [pow_succ, pow_zero, one_mul]
    group

/-- **Single `B₃`-Conjugacy Class Theorem for All Four Chiral Borromean Cubes (`N26`):**
In any `[Group G]` with `g0 * g1 * g0 = g1 * g0 * g1`, every word `w ∈ borromeanCubeWords6`
is conjugate in `G` to `V_γ³ = evalB3Word g0 g1 borromeanWordA`. Consequently, all four chiral
Borromean cubes share one unique closed link (`L6a4`, amphichiral) and identical unlabelled
Markov traces on every symmetric class function. -/
theorem all_borromeanCubeWords6_conjugate
    {G : Type*} [Group G] (g0 g1 : G) (hab : g0 * g1 * g0 = g1 * g0 * g1)
    {w : List B3Letter} (hw : w ∈ borromeanCubeWords6) :
    ∃ u : G, u * evalB3Word g0 g1 borromeanWordA * u⁻¹ = evalB3Word g0 g1 w := by
  obtain ⟨hA, hB, hC, hD⟩ := evalB3Word_borromean_cubes g0 g1
  obtain ⟨hAC, _⟩ := borromean_garside_conjugate_inv g0 g1 hab
  simp only [borromeanCubeWords6, List.mem_cons, List.not_mem_nil, or_false] at hw
  rcases hw with rfl | rfl | rfl | rfl
  · exact ⟨1, by group⟩
  · refine ⟨g0⁻¹ * (g0 * g1 * g0), ?_⟩
    calc (g0⁻¹ * (g0 * g1 * g0)) * evalB3Word g0 g1 borromeanWordA *
            (g0⁻¹ * (g0 * g1 * g0))⁻¹
        = g0⁻¹ * ((g0 * g1 * g0) * evalB3Word g0 g1 borromeanWordA *
            (g0 * g1 * g0)⁻¹) * g0 := by group
      _ = g0⁻¹ * evalB3Word g0 g1 borromeanWordC * g0 := by rw [hAC]
      _ = g0⁻¹ * (g1 * g0⁻¹) ^ 3 * g0 := by rw [hC]
      _ = (g0⁻¹ * g1) ^ 3 := by
        simp only [pow_succ, pow_zero, one_mul]
        group
      _ = evalB3Word g0 g1 borromeanWordB := hB.symm
  · exact ⟨g0 * g1 * g0, hAC⟩
  · refine ⟨g0⁻¹, ?_⟩
    rw [hA, hD]
    simp only [pow_succ, pow_zero, one_mul]
    group

/-! ### Division-Free Reduced Burau Group Representation Over `[CommRing R]` (`0` Array Imports) -/

/-- Explicit 4-entry `2 × 2` endomorphism over `R`, avoiding any array/grid library dependency. -/
@[ext]
structure Op2 (R : Type*) where
  /-- Top-left entry `(0, 0)`. -/
  a00 : R
  /-- Top-right entry `(0, 1)`. -/
  a01 : R
  /-- Bottom-left entry `(1, 0)`. -/
  a10 : R
  /-- Bottom-right entry `(1, 1)`. -/
  a11 : R
  deriving DecidableEq, Repr

/-- Identity operator in `Op2 R`. -/
def Op2.id {R : Type*} [CommRing R] : Op2 R :=
  ⟨1, 0, 0, 1⟩

/-- Operator composition in `Op2 R`. -/
def Op2.mul {R : Type*} [CommRing R] (M N : Op2 R) : Op2 R :=
  ⟨ M.a00 * N.a00 + M.a01 * N.a10
  , M.a00 * N.a01 + M.a01 * N.a11
  , M.a10 * N.a00 + M.a11 * N.a10
  , M.a10 * N.a01 + M.a11 * N.a11 ⟩

/-- Trace `a00 + a11` of `M : Op2 R`. -/
def Op2.tr {R : Type*} [CommRing R] (M : Op2 R) : R :=
  M.a00 + M.a11

/-- Determinant `a00 * a11 - a01 * a10` of `M : Op2 R`. -/
def Op2.det {R : Type*} [CommRing R] (M : Op2 R) : R :=
  M.a00 * M.a11 - M.a01 * M.a10

/-- Associativity of `Op2.mul`. -/
theorem Op2.mul_assoc {R : Type*} [CommRing R] (A B C : Op2 R) :
    (A.mul B).mul C = A.mul (B.mul C) := by
  ext <;> simp [Op2.mul] <;> ring

/-- Left identity law for `Op2.id`. -/
theorem Op2.id_mul {R : Type*} [CommRing R] (A : Op2 R) :
    Op2.id.mul A = A := by
  ext <;> simp [Op2.id, Op2.mul]

/-- Right identity law for `Op2.id`. -/
theorem Op2.mul_id {R : Type*} [CommRing R] (A : Op2 R) :
    A.mul Op2.id = A := by
  ext <;> simp [Op2.id, Op2.mul]

/-- Cyclic trace invariance `Tr(A B) = Tr(B A)` on `Op2 R`. -/
theorem Op2.tr_mul_comm {R : Type*} [CommRing R] (A B : Op2 R) :
    (A.mul B).tr = (B.mul A).tr := by
  simp only [Op2.mul, Op2.tr]
  ring

/-- Multiplicativity of determinant `det(A B) = det(A) det(B)` on `Op2 R`. -/
theorem Op2.det_mul {R : Type*} [CommRing R] (A B : Op2 R) :
    (A.mul B).det = A.det * B.det := by
  simp only [Op2.mul, Op2.det]
  ring

/-- Universal `2 × 2` Cayley–Hamilton cubic trace formula `Tr(V³) = (Tr V)³ - 3 (det V)(Tr V)`. -/
theorem Op2.tr_cube {R : Type*} [CommRing R] (V : Op2 R) :
    ((V.mul V).mul V).tr = V.tr ^ 3 - 3 * V.det * V.tr := by
  simp only [Op2.mul, Op2.tr, Op2.det]
  ring

/-- Invertible 2-rank endomorphisms `(val, inv)` over `[CommRing R]` forming an explicit `[Group]`. -/
structure Op2Unit (R : Type*) [CommRing R] where
  /-- Forward operator. -/
  val : Op2 R
  /-- Two-sided inverse operator. -/
  inv : Op2 R
  /-- Right inverse certificate. -/
  val_mul_inv : val.mul inv = Op2.id
  /-- Left inverse certificate. -/
  inv_mul_val : inv.mul val = Op2.id

/-- Extensionality on `Op2Unit R` via the forward operator `val`. -/
@[ext]
theorem Op2Unit.ext {R : Type*} [CommRing R] {u v : Op2Unit R} (h : u.val = v.val) :
    u = v := by
  have hinv : u.inv = v.inv := by
    calc u.inv = u.inv.mul Op2.id := (Op2.mul_id _).symm
      _ = u.inv.mul (v.val.mul v.inv) := by rw [v.val_mul_inv]
      _ = (u.inv.mul v.val).mul v.inv := (Op2.mul_assoc _ _ _).symm
      _ = (u.inv.mul u.val).mul v.inv := by rw [← h]
      _ = Op2.id.mul v.inv := by rw [u.inv_mul_val]
      _ = v.inv := Op2.id_mul _
  cases u
  cases v
  simp only [mk.injEq]
  exact ⟨h, hinv⟩

/-- Explicit `[Group]` structure on `Op2Unit R` over any `[CommRing R]`. -/
instance instGroupOp2Unit {R : Type*} [CommRing R] : Group (Op2Unit R) where
  mul u v :=
    { val := u.val.mul v.val
      inv := v.inv.mul u.inv
      val_mul_inv := by
        calc (u.val.mul v.val).mul (v.inv.mul u.inv)
            = u.val.mul ((v.val.mul v.inv).mul u.inv) := by
              simp only [Op2.mul_assoc]
          _ = u.val.mul (Op2.id.mul u.inv) := by rw [v.val_mul_inv]
          _ = u.val.mul u.inv := by rw [Op2.id_mul]
          _ = Op2.id := u.val_mul_inv
      inv_mul_val := by
        calc (v.inv.mul u.inv).mul (u.val.mul v.val)
            = v.inv.mul ((u.inv.mul u.val).mul v.val) := by
              simp only [Op2.mul_assoc]
          _ = v.inv.mul (Op2.id.mul v.val) := by rw [u.inv_mul_val]
          _ = v.inv.mul v.val := by rw [Op2.id_mul]
          _ = Op2.id := v.inv_mul_val }
  one := ⟨Op2.id, Op2.id, Op2.id_mul _, Op2.id_mul _⟩
  inv u := ⟨u.inv, u.val, u.inv_mul_val, u.val_mul_inv⟩
  mul_assoc a b c := by
    ext1
    exact Op2.mul_assoc a.val b.val c.val
  one_mul a := by
    ext1
    exact Op2.id_mul a.val
  mul_one a := by
    ext1
    exact Op2.mul_id a.val
  inv_mul_cancel a := by
    ext1
    exact a.inv_mul_val

/-- Conjugation preserves trace and determinant in `Op2Unit R`. -/
theorem Op2Unit.conj_tr_and_det {R : Type*} [CommRing R] (u x : Op2Unit R) :
    (u * x * u⁻¹).val.tr = x.val.tr ∧ (u * x * u⁻¹).val.det = x.val.det := by
  change ((u.val.mul x.val).mul u.inv).tr = x.val.tr ∧
    ((u.val.mul x.val).mul u.inv).det = x.val.det
  constructor
  · calc ((u.val.mul x.val).mul u.inv).tr
        = (u.inv.mul (u.val.mul x.val)).tr := Op2.tr_mul_comm _ _
      _ = ((u.inv.mul u.val).mul x.val).tr := by rw [Op2.mul_assoc]
      _ = (Op2.id.mul x.val).tr := by rw [u.inv_mul_val]
      _ = x.val.tr := by rw [Op2.id_mul]
  · calc ((u.val.mul x.val).mul u.inv).det
        = (u.val.det * x.val.det) * u.inv.det := by simp only [Op2.det_mul]
      _ = x.val.det * (u.val.det * u.inv.det) := by ring
      _ = x.val.det * (u.val.mul u.inv).det := by rw [← Op2.det_mul]
      _ = x.val.det * (Op2.id : Op2 R).det := by rw [u.val_mul_inv]
      _ = x.val.det := by simp [Op2.id, Op2.det]

/-- Reduced Burau image of `σ₀`: `[[-t, 1], [0, 1]]` with inverse `[[-tᵢ, tᵢ], [0, 1]]`. -/
def burauUnit0 {R : Type*} [CommRing R] {t ti : R} (ht : t * ti = 1) : Op2Unit R where
  val := ⟨-t, 1, 0, 1⟩
  inv := ⟨-ti, ti, 0, 1⟩
  val_mul_inv := by
    ext <;> simp [Op2.mul, Op2.id, ht]
  inv_mul_val := by
    have hti : ti * t = 1 := by rw [mul_comm]; exact ht
    ext <;> simp [Op2.mul, Op2.id, hti]

/-- Reduced Burau image of `σ₁`: `[[1, 0], [t, -t]]` with inverse `[[1, 0], [1, -tᵢ]]`. -/
def burauUnit1 {R : Type*} [CommRing R] {t ti : R} (ht : t * ti = 1) : Op2Unit R where
  val := ⟨1, 0, t, -t⟩
  inv := ⟨1, 0, 1, -ti⟩
  val_mul_inv := by
    ext <;> simp [Op2.mul, Op2.id, ht]
  inv_mul_val := by
    have hti : ti * t = 1 := by rw [mul_comm]; exact ht
    ext <;> simp [Op2.mul, Op2.id, hti]

/-- **Division-Free Reduced Burau Braid Relation Over `[CommRing R]`:**
`B_t(σ₀) B_t(σ₁) B_t(σ₀) = B_t(σ₁) B_t(σ₀) B_t(σ₁)` (`= [[0, -t], [-t², 0]]`). -/
theorem burauUnit_artin_relation {R : Type*} [CommRing R] {t ti : R} (ht : t * ti = 1) :
    burauUnit0 ht * burauUnit1 ht * burauUnit0 ht =
      burauUnit1 ht * burauUnit0 ht * burauUnit1 ht := by
  ext1
  change ((burauUnit0 ht).val.mul (burauUnit1 ht).val).mul (burauUnit0 ht).val =
    ((burauUnit1 ht).val.mul (burauUnit0 ht).val).mul (burauUnit1 ht).val
  ext <;> simp [burauUnit0, burauUnit1, Op2.mul]

/-- **Exact Reduced Burau Trace Defect & Unit Determinant on All Four Chiral Borromean Cubes:**
Over any `[CommRing R]` with `t * tᵢ = 1`, every `w ∈ borromeanCubeWords6` satisfies
`det(B_t(w)) = 1` and `Tr(B_t(w)) - 2 = -(t - 1)⁴ (t² + t + 1) tᵢ³`. -/
theorem borromeanCubeWords6_burau_trace_and_det
    {R : Type*} [CommRing R] {t ti : R} (ht : t * ti = 1)
    {w : List B3Letter} (hw : w ∈ borromeanCubeWords6) :
    (evalB3Word (burauUnit0 ht) (burauUnit1 ht) w).val.det = 1 ∧
    (evalB3Word (burauUnit0 ht) (burauUnit1 ht) w).val.tr - 2 =
      -(t - 1) ^ 4 * (t ^ 2 + t + 1) * ti ^ 3 := by
  obtain ⟨u, hu⟩ :=
    all_borromeanCubeWords6_conjugate (burauUnit0 ht) (burauUnit1 ht)
      (burauUnit_artin_relation ht) hw
  rw [← hu]
  obtain ⟨htr_conj, hdet_conj⟩ :=
    Op2Unit.conj_tr_and_det u (evalB3Word (burauUnit0 ht) (burauUnit1 ht) borromeanWordA)
  rw [htr_conj, hdet_conj]
  obtain ⟨hA, _, _, _⟩ := evalB3Word_borromean_cubes (burauUnit0 ht) (burauUnit1 ht)
  rw [hA]
  let V : Op2 R := ((burauUnit0 ht) * (burauUnit1 ht)⁻¹).val
  have hV_val : V = ⟨1 - t, -ti, 1, -ti⟩ := by
    change (burauUnit0 ht).val.mul (burauUnit1 ht).inv = _
    ext <;> simp [burauUnit0, burauUnit1, Op2.mul]
    ring
  have hV_det : V.det = 1 := by
    rw [hV_val]
    simp only [Op2.det]
    linear_combination ht
  have hV_tr : V.tr = 1 - t - ti := by
    rw [hV_val]
    simp only [Op2.tr]
    ring
  have hV3 : (((burauUnit0 ht) * (burauUnit1 ht)⁻¹) ^ 3).val = (V.mul V).mul V := by
    simp only [pow_succ, pow_zero, one_mul]
    rfl
  rw [hV3]
  have hdet3 : ((V.mul V).mul V).det = 1 := by
    simp only [Op2.det_mul, hV_det, mul_one]
  refine ⟨hdet3, ?_⟩
  rw [Op2.tr_cube, hV_det, hV_tr]
  have ht2 : t ^ 2 * ti ^ 2 = 1 := by
    calc t ^ 2 * ti ^ 2 = (t * ti) ^ 2 := by ring
      _ = 1 := by rw [ht]; norm_num
  have ht3 : t ^ 3 * ti ^ 3 = 1 := by
    calc t ^ 3 * ti ^ 3 = (t * ti) ^ 3 := by ring
      _ = 1 := by rw [ht]; norm_num
  have hs2 : (t + ti) ^ 2 = t ^ 2 + ti ^ 2 + 2 := by
    calc (t + ti) ^ 2 = t ^ 2 + ti ^ 2 + 2 * (t * ti) := by ring
      _ = t ^ 2 + ti ^ 2 + 2 := by rw [ht]; ring
  have hs3 : (t + ti) ^ 3 = t ^ 3 + ti ^ 3 + 3 * t + 3 * ti := by
    calc (t + ti) ^ 3 = (t + ti) * (t + ti) ^ 2 := by ring
      _ = (t + ti) * (t ^ 2 + ti ^ 2 + 2) := by rw [hs2]
      _ = t ^ 3 + ti ^ 3 + (t * ti) * (t + ti) + 2 * (t + ti) := by ring
      _ = t ^ 3 + ti ^ 3 + 3 * t + 3 * ti := by rw [ht]; ring
  calc (1 - t - ti) ^ 3 - 3 * 1 * (1 - t - ti) - 2
      = -4 + 3 * (t + ti) ^ 2 - (t + ti) ^ 3 := by ring
    _ = -4 + 3 * (t ^ 2 + ti ^ 2 + 2) - (t ^ 3 + ti ^ 3 + 3 * t + 3 * ti) := by
      rw [hs2, hs3]
    _ = -t ^ 3 + 3 * t ^ 2 - 3 * t + 2 - 3 * ti + 3 * ti ^ 2 - ti ^ 3 := by ring
    _ = -t ^ 3 * (t ^ 3 * ti ^ 3) + 3 * t ^ 2 * (t ^ 3 * ti ^ 3)
          - 3 * t * (t ^ 3 * ti ^ 3) + 2 * (t ^ 3 * ti ^ 3)
          - 3 * ti * (t ^ 2 * ti ^ 2) + 3 * ti ^ 2 * (t * ti) - ti ^ 3 := by
      rw [ht3, ht2, ht]; ring
    _ = -(t - 1) ^ 4 * (t ^ 2 + t + 1) * ti ^ 3 := by ring

/-- **Strict Ordered-Ring Burau Non-Triviality Across `t > 1` (`N26`):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `t * tᵢ = 1` and `1 < t`,
every `w ∈ borromeanCubeWords6` satisfies `Tr(B_t(w)) < 2` and therefore
`evalB3Word (burauUnit0 ht) (burauUnit1 ht) w ≠ 1`. -/
theorem borromeanCubeWords6_burau_ne_one_of_one_lt
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {t ti : R} (ht : t * ti = 1) (ht1 : 1 < t)
    {w : List B3Letter} (hw : w ∈ borromeanCubeWords6) :
    (evalB3Word (burauUnit0 ht) (burauUnit1 ht) w).val.tr < 2 ∧
    evalB3Word (burauUnit0 ht) (burauUnit1 ht) w ≠ 1 := by
  obtain ⟨_, htr⟩ := borromeanCubeWords6_burau_trace_and_det ht hw
  have ht_pos : 0 < t := lt_trans zero_lt_one ht1
  have hti_pos : 0 < ti := pos_of_pos_mul_pos ht_pos (by rw [ht]; exact zero_lt_one)
  have htm1 : 0 < t - 1 := sub_pos.mpr ht1
  have hpow4 : 0 < (t - 1) ^ 4 := pow_pos htm1 4
  have hcyc : 0 < t ^ 2 + t + 1 := by
    have hsq : 0 < t ^ 2 := pow_pos ht_pos 2
    linarith
  have hti3 : 0 < ti ^ 3 := pow_pos hti_pos 3
  have hprod : 0 < (t - 1) ^ 4 * (t ^ 2 + t + 1) * ti ^ 3 :=
    mul_pos (mul_pos hpow4 hcyc) hti3
  have hlt : (evalB3Word (burauUnit0 ht) (burauUnit1 ht) w).val.tr < 2 := by
    linarith
  refine ⟨hlt, ?_⟩
  intro heq
  rw [heq] at hlt
  change (Op2.id : Op2 R).tr < 2 at hlt
  simp only [Op2.id, Op2.tr] at hlt
  have htwo : (1 : R) + 1 = 2 := one_add_one_eq_two
  rw [htwo] at hlt
  exact lt_irrefl _ hlt

/-- **Unconditional Integral `SL₂(ℤ)` (`t = -1`) Non-Triviality Certificate (`N26`):**
Specialising `burauUnit` to `R = ℤ`, `t = -1`, `tᵢ = -1` yields the classical `SL₂(ℤ)` Artin
representation (`B_{-1}(σ₀ σ₁⁻¹) = [[2, 1], [1, 1]]`, cube `[[13, 8], [8, 5]]` with trace `18`),
certifying unconditionally in `ℤ` that all four chiral Borromean cubes are non-trivial elements
of `B₃` while all `12` Artin-relator words evaluate to `1`. -/
theorem borromeanCubeWords6_sl2z_nontrivial :
    ∃ (G : Type) (_ : Group G) (g0 g1 : G),
      g0 * g1 * g0 = g1 * g0 * g1 ∧
      (∀ w ∈ artinIdentityWords6, evalB3Word g0 g1 w = 1) ∧
      (∀ w ∈ borromeanCubeWords6, evalB3Word g0 g1 w ≠ 1) := by
  have ht : (-1 : ℤ) * (-1 : ℤ) = 1 := by norm_num
  refine ⟨Op2Unit ℤ, inferInstance, burauUnit0 ht, burauUnit1 ht,
    burauUnit_artin_relation ht,
    fun w hw => evalB3Word_eq_one_of_mem_artinIdentityWords6 _ _ (burauUnit_artin_relation ht) hw,
    ?_⟩
  intro w hw heq
  obtain ⟨_, htr⟩ := borromeanCubeWords6_burau_trace_and_det ht hw
  rw [heq] at htr
  change (Op2.id : Op2 ℤ).tr - 2 = -((-1 : ℤ) - 1) ^ 4 * ((-1 : ℤ) ^ 2 + (-1) + 1) * (-1) ^ 3 at htr
  simp only [Op2.id, Op2.tr] at htr
  norm_num at htr

/-- Integer `2`-cleared reduced Burau step at `t = 2` (`2 · B₂(a) ∈ Op2 ℤ`), used for direct
decidable `t = 2` non-triviality checks without rational arithmetic. -/
def burauClearedAtTwoLetter : B3Letter → Op2 ℤ
  | .s0 => ⟨-4, 2, 0, 2⟩
  | .s0Inv => ⟨-1, 1, 0, 2⟩
  | .s1 => ⟨2, 0, 4, -4⟩
  | .s1Inv => ⟨2, 0, 2, -1⟩

/-- Integer `2^L`-cleared reduced Burau evaluation at `t = 2` (`2^{w.length} · B₂(w) ∈ Op2 ℤ`). -/
def evalBurauClearedAtTwo (w : List B3Letter) : Op2 ℤ :=
  w.foldl (fun acc a => acc.mul (burauClearedAtTwoLetter a)) Op2.id

/-- Direct `t = 2` (`2⁶ = 64`-cleared) verification on length-6 zero-linking pure braids:
all `12` words in `artinIdentityWords6` evaluate to `64 · I₂ = [[64, 0], [0, 64]]`, whereas all
`4` words in `borromeanCubeWords6` have cleared trace `72 ≠ 128` (`72 - 128 = -56 = -7 · 8`),
with `evalBurauClearedAtTwo borromeanWordA = [[16, -40], [80, 56]]`. -/
theorem burau_cleared_at_two_separates_artin_and_borromean :
    (artinIdentityWords6.all (fun w => evalBurauClearedAtTwo w == ⟨64, 0, 0, 64⟩) = true) ∧
    (borromeanCubeWords6.all (fun w => (evalBurauClearedAtTwo w).tr == 72) = true) ∧
    evalBurauClearedAtTwo borromeanWordA = ⟨16, -40, 80, 56⟩ := by
  decide

/-! ## Section 2: Quadratic Vacuum Bar-Orientation, `N5` Lepton Writhe, & `N26` Neutron–Proton Sign Bridge -/

/-- Quadratic vacuum polynomial `X² - [2]_q X + 1` whose two roots `q` and `q⁻¹` are exchanged
by the Galois/bar involution `(q, q⁻¹) ↦ (q⁻¹, q)`. -/
def vacuumQuadratic {R : Type*} [CommRing R] (q qi X : R) : R :=
  X ^ 2 - (q + qi) * X + 1

/-- Exact root factorisation `(X - q)(X - q⁻¹)` of `vacuumQuadratic` whenever `q * qᵢ = 1`. -/
theorem vacuumQuadratic_factor {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (X : R) :
    vacuumQuadratic q qi X = (X - q) * (X - qi) := by
  unfold vacuumQuadratic
  linear_combination -hq

/-- Galois/bar invariance of `vacuumQuadratic` under `(q, q⁻¹) ↦ (q⁻¹, q)`. -/
theorem vacuumQuadratic_bar_invariant {R : Type*} [CommRing R] (q qi X : R) :
    vacuumQuadratic qi q X = vacuumQuadratic q qi X := by
  unfold vacuumQuadratic
  ring

/-- Oriented Hecke skein different `h(q) = q - q⁻¹` separating the two roots of `vacuumQuadratic`. -/
def skeinDifferent {R : Type*} [CommRing R] (q qi : R) : R :=
  q - qi

/-- `skeinDifferent` is strictly bar-odd under `(q, q⁻¹) ↦ (q⁻¹, q)`. -/
theorem skeinDifferent_bar_odd {R : Type*} [CommRing R] (q qi : R) :
    skeinDifferent qi q = -skeinDifferent q qi := by
  unfold skeinDifferent
  ring

/-- On `[IsStrictOrderedRing R]` with `q * qᵢ = 1` and `0 < q`, selecting the `q > 1` root of
`X² - [2]_q X + 1 = 0` is equivalent to `0 < q - q⁻¹`. -/
theorem skeinDifferent_pos_iff_one_lt
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq0 : 0 < q) :
    0 < skeinDifferent q qi ↔ 1 < q := by
  unfold skeinDifferent
  have hqi0 : 0 < qi := pos_of_pos_mul_pos hq0 (by rw [hq]; exact zero_lt_one)
  constructor
  · intro hdiff
    have hmul : 0 < q * (q - qi) := mul_pos hq0 hdiff
    have hsq : 1 < q ^ 2 := by
      have hid : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hq
      rw [hid] at hmul
      linarith
    rcases lt_or_ge 1 q with h1 | hle
    · exact h1
    · exfalso
      have h1 : q * q ≤ q * 1 := mul_le_mul_of_nonneg_left hle (le_of_lt hq0)
      have h2 : q ^ 2 ≤ 1 := by
        calc q ^ 2 = q * q := sq q
          _ ≤ q * 1 := h1
          _ = q := mul_one q
          _ ≤ 1 := hle
      exact not_lt_of_ge h2 hsq
  · intro h1
    have hsq : 1 < q ^ 2 := by
      have hmul : 1 * q < q * q := mul_lt_mul_of_pos_right h1 hq0
      calc (1 : R) < 1 * q := by simpa using h1
        _ < q * q := hmul
        _ = q ^ 2 := (sq q).symm
    have hmul : 0 < (q ^ 2 - 1) * qi := mul_pos (sub_pos.mpr hsq) hqi0
    have hid : (q ^ 2 - 1) * qi = q - qi := by linear_combination q * hq
    rwa [hid] at hmul

/-- Charged-lepton 3-strand carrier writhe `w(β_g^±) = ±(2g + 1)` (`N5`: `β_g⁺ = σ₀^{2g} σ₁`,
`β_g⁻ = σ₀^{-2g} σ₁⁻¹` for generation `g ∈ {1, 2, 3}`). -/
def chargedLeptonWrithe (positiveChirality : Bool) (g : ℕ) : ℤ :=
  if positiveChirality then (2 * (g : ℤ) + 1) else -(2 * (g : ℤ) + 1)

/-- Oriented writhe-skein pairing `(±(2g + 1)) · (q - q⁻¹)` coupling `N5` charged-lepton braid
chirality to the quadratic vacuum root choice. -/
def leptonWritheSkeinPairing {R : Type*} [CommRing R]
    (positiveChirality : Bool) (g : ℕ) (q qi : R) : R :=
  (chargedLeptonWrithe positiveChirality g : R) * skeinDifferent q qi

/-- Simultaneous invariance under double mirror (`chirality flip` + `q ↔ q⁻¹`), and strict
positivity on the `(positiveChirality = true, q > 1)` branch for every `g : ℕ`. -/
theorem leptonWritheSkeinPairing_mirror_and_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) (g : ℕ) :
    leptonWritheSkeinPairing false g qi q = leptonWritheSkeinPairing true g q qi ∧
    leptonWritheSkeinPairing false g q qi = -leptonWritheSkeinPairing true g q qi ∧
    0 < leptonWritheSkeinPairing true g q qi := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hdiff : 0 < skeinDifferent q qi := (skeinDifferent_pos_iff_one_lt hq hq0).mpr hq1
  have hw_nat : (0 : ℤ) < 2 * (g : ℤ) + 1 := by omega
  have hw_pos : (0 : R) < ((2 * (g : ℤ) + 1 : ℤ) : R) := Int.cast_pos.mpr hw_nat
  refine ⟨?_, ?_, ?_⟩
  · simp [leptonWritheSkeinPairing, chargedLeptonWrithe, skeinDifferent]
    ring
  · simp [leptonWritheSkeinPairing, chargedLeptonWrithe, skeinDifferent]
    ring
  · simp only [leptonWritheSkeinPairing, chargedLeptonWrithe, ↓reduceIte]
    exact mul_pos hw_pos hdiff

/-- Symmetric Borromean weight-sector trace core `t(q, q⁻¹) = 3 - (q - q⁻¹)⁴ (q² + 1 + q⁻²)`
on `V_γ³ = (σ₀ σ₁⁻¹)³`, where the two `H₃(q)` nucleon weight sectors carry `K^{⊗3}`-weighted
traces `q⁻¹ · t(q, q⁻¹)` and `q · t(q, q⁻¹)`. -/
def borromeanCoreT {R : Type*} [CommRing R] (q qi : R) : R :=
  3 - (q - qi) ^ 4 * (q ^ 2 + 1 + qi ^ 2)

/-- Degree-12 palindromic Borromean flavour polynomial
`P(q) = q¹² - 3q¹⁰ + 3q⁸ - 5q⁶ + 3q⁴ - 3q² + 1`. -/
def borromeanPolyP {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1

/-- `borromeanCoreT` is strictly bar-even (`t(q⁻¹, q) = t(q, q⁻¹)`). -/
theorem borromeanCoreT_bar_even {R : Type*} [CommRing R] (q qi : R) :
    borromeanCoreT qi q = borromeanCoreT q qi := by
  unfold borromeanCoreT
  ring

/-- **Exact Division-Free Identity Between `P(q)` and `borromeanCoreT` (`N26`):**
Over any `[CommRing R]` with `q * qᵢ = 1`,
`P(q) = -q⁶ · t(q, q⁻¹)` and `-(q² - 1) · P(q) = q⁷ · (q - q⁻¹) · t(q, q⁻¹)`. -/
theorem borromeanPolyP_eq_neg_q6_mul_coreT
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    borromeanPolyP q = -(q ^ 6 * borromeanCoreT q qi) ∧
    -(q ^ 2 - 1) * borromeanPolyP q = q ^ 7 * ((q - qi) * borromeanCoreT q qi) := by
  have h1 : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hq
  have h2 : q ^ 2 * (q ^ 2 + 1 + qi ^ 2) = q ^ 4 + q ^ 2 + 1 := by
    calc q ^ 2 * (q ^ 2 + 1 + qi ^ 2)
        = q ^ 4 + q ^ 2 + (q * qi) ^ 2 := by ring
      _ = q ^ 4 + q ^ 2 + 1 := by rw [hq]; ring
  have hp : borromeanPolyP q = -(q ^ 6 * borromeanCoreT q qi) := by
    unfold borromeanPolyP borromeanCoreT
    have hmul :
        q ^ 6 * (3 - (q - qi) ^ 4 * (q ^ 2 + 1 + qi ^ 2)) =
          3 * q ^ 6 - (q * (q - qi)) ^ 4 * (q ^ 2 * (q ^ 2 + 1 + qi ^ 2)) := by
      ring
    rw [hmul, h1, h2]
    ring
  refine ⟨hp, ?_⟩
  calc -(q ^ 2 - 1) * borromeanPolyP q
      = -(q ^ 2 - 1) * -(q ^ 6 * borromeanCoreT q qi) := by rw [hp]
    _ = (q ^ 2 - 1) * (q ^ 6 * borromeanCoreT q qi) := by ring
    _ = (q * (q - qi)) * (q ^ 6 * borromeanCoreT q qi) := by rw [← h1]
    _ = q ^ 7 * ((q - qi) * borromeanCoreT q qi) := by ring

/-- **Constructive Positivity of `borromeanCoreT` and Negativity of `borromeanPolyP` Across
`1 < q ≤ 6/5`:**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q * qᵢ = 1`, `1 < q`, and
`5 * q ≤ 6` (containing our local ambient patch benchmark `q₀ ≈ 1.1117854`), `0 < t(q, q⁻¹)` and
`P(q) < 0`. -/
theorem borromeanCoreT_pos_and_polyP_neg_on_patch_cone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) (hq_hi : 5 * q ≤ 6) :
    0 < borromeanCoreT q qi ∧ borromeanPolyP q < 0 := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hqi0 : 0 < qi := pos_of_pos_mul_pos hq0 (by rw [hq]; exact zero_lt_one)
  have hdiff_pos : 0 < q - qi := (skeinDifferent_pos_iff_one_lt hq hq0).mpr hq1
  have hqi_lo : 5 ≤ 6 * qi := by
    have hmul : 0 ≤ q * (6 * qi - 5) := by
      have hid : q * (6 * qi - 5) = 6 - 5 * q := by linear_combination 6 * hq
      rw [hid]
      linarith
    have hnn := nonneg_of_pos_mul_nonneg hq0 hmul
    linarith
  have hdiff_lt_half : 2 * (q - qi) < 1 := by
    linarith
  have hqi_lt_one : qi < 1 := by
    have hm : 1 * qi < q * qi := mul_lt_mul_of_pos_right hq1 hqi0
    rwa [one_mul, hq] at hm
  have hq_lt_two : q < 2 := by
    linarith
  have hpow4_lt : 16 * (q - qi) ^ 4 < 1 := by
    have hd2 : 0 < 2 * (q - qi) := by linarith
    have hsq : (2 * (q - qi)) ^ 2 < 1 := by
      calc (2 * (q - qi)) ^ 2 = (2 * (q - qi)) * (2 * (q - qi)) := sq _
        _ < (2 * (q - qi)) * 1 := mul_lt_mul_of_pos_left hdiff_lt_half hd2
        _ < 1 := by linarith
    have hd2sq : 0 < (2 * (q - qi)) ^ 2 := pow_pos hd2 2
    have hfourth : ((2 * (q - qi)) ^ 2) ^ 2 < 1 := by
      calc ((2 * (q - qi)) ^ 2) ^ 2 = ((2 * (q - qi)) ^ 2) * ((2 * (q - qi)) ^ 2) := sq _
        _ < ((2 * (q - qi)) ^ 2) * 1 := mul_lt_mul_of_pos_left hsq hd2sq
        _ < 1 := by linarith
    calc 16 * (q - qi) ^ 4 = ((2 * (q - qi)) ^ 2) ^ 2 := by ring
      _ < 1 := hfourth
  have hq3_pos : 0 < q ^ 2 + 1 + qi ^ 2 := by
    have h1 : 0 < q ^ 2 := pow_pos hq0 2
    have h2 : 0 < qi ^ 2 := pow_pos hqi0 2
    linarith
  have hq3_lt_six : q ^ 2 + 1 + qi ^ 2 < 6 := by
    have hq2 : q ^ 2 < 4 := by
      calc q ^ 2 = q * q := sq q
        _ < q * 2 := mul_lt_mul_of_pos_left hq_lt_two hq0
        _ < 2 * 2 := by linarith
        _ = 4 := by norm_num
    have hqi2 : qi ^ 2 < 1 := by
      calc qi ^ 2 = qi * qi := sq qi
        _ < qi * 1 := mul_lt_mul_of_pos_left hqi_lt_one hqi0
        _ < 1 := by linarith
    linarith
  have hprod_lt : 16 * ((q - qi) ^ 4 * (q ^ 2 + 1 + qi ^ 2)) < 6 := by
    calc 16 * ((q - qi) ^ 4 * (q ^ 2 + 1 + qi ^ 2))
        = (16 * (q - qi) ^ 4) * (q ^ 2 + 1 + qi ^ 2) := by ring
      _ < 1 * (q ^ 2 + 1 + qi ^ 2) := mul_lt_mul_of_pos_right hpow4_lt hq3_pos
      _ = q ^ 2 + 1 + qi ^ 2 := one_mul _
      _ < 6 := hq3_lt_six
  have hcore_pos : 0 < borromeanCoreT q qi := by
    unfold borromeanCoreT
    linarith
  obtain ⟨hp_eq, _⟩ := borromeanPolyP_eq_neg_q6_mul_coreT hq
  have hq6_pos : 0 < q ^ 6 := pow_pos hq0 6
  have hp_neg : borromeanPolyP q < 0 := by
    rw [hp_eq]
    have hmul : 0 < q ^ 6 * borromeanCoreT q qi := mul_pos hq6_pos hcore_pos
    linarith
  exact ⟨hcore_pos, hp_neg⟩

/-- Nucleon Galois weight-sector `K^{⊗3}` trace difference `Tr_neutron(V³) - Tr_proton(V³)`
parametrised by the Cartan line assignment bit `lineZeroIsDown : Bool`:
- `lineZeroIsDown = true`: `d, e⁻` sit on the `K = q` line (`Tr_n = q · t`, `Tr_p = q⁻¹ · t`),
  selecting the positive-crossing `β⁻` exchange;
- `lineZeroIsDown = false`: `u, ν` sit on the `K = q` line (`Tr_n = q⁻¹ · t`, `Tr_p = q · t`). -/
def nucleonGaloisSectorSplit {R : Type*} [CommRing R]
    (lineZeroIsDown : Bool) (q qi : R) : R :=
  if lineZeroIsDown then
    (q - qi) * borromeanCoreT q qi
  else
    (qi - q) * borromeanCoreT q qi

/-- Nucleon Galois weight-sector trace sum `Tr_neutron(V³) + Tr_proton(V³) = (q + q⁻¹) · t`,
invariant under both `lineZeroIsDown ↦ !lineZeroIsDown` and Galois root swap `q ↔ q⁻¹`. -/
def nucleonGaloisSectorSum {R : Type*} [CommRing R]
    (_lineZeroIsDown : Bool) (q qi : R) : R :=
  (q + qi) * borromeanCoreT q qi

/-- Division-free charged-current `β⁻` lepton-quark vertex exchange projection on a braid-skein
amplitude `(posCrossingAmp, negCrossingAmp)` (`+h · E ⊗ F` vs `-h · F ⊗ E`):
`lineZeroIsDown = true` retains the positive-crossing amplitude, whereas `lineZeroIsDown = false`
retains the negative-crossing amplitude. -/
def betaMinusCrossingSelect {R : Type*}
    (lineZeroIsDown : Bool) (posCrossingAmp negCrossingAmp : R) : R :=
  if lineZeroIsDown then posCrossingAmp else negCrossingAmp

/-- **Simultaneous Orientation-Sign Lock Between `N5`, `N26`, and Free-Neutron `β⁻` Decay:**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` on the ambient deformation cone
`q * qᵢ = 1`, `1 < q`, `5 * q ≤ 6`:
1. Both `lineZeroIsDown ↦ !lineZeroIsDown` and Galois root swap `(q, q⁻¹) ↦ (q⁻¹, q)` negate
   `nucleonGaloisSectorSplit` while leaving `nucleonGaloisSectorSum` invariant; doing both
   restores `nucleonGaloisSectorSplit`;
2. Under `lineZeroIsDown = true`, the `β⁻` vertex selects the positive-crossing skein amplitude
   `q - q⁻¹ > 0` (aligned with positive charged-lepton writhe `w(β_g⁺) = 2g + 1 > 0`), and
   `0 < nucleonGaloisSectorSplit true q qi`;
3. For any positive covariant rewrite unit `Λ > 0` and electron mass `m_e > 0` satisfying the
   `3`-cleared threshold `nucleonGaloisSectorSplit true q qi * Λ > 3 * m_e` and
   `3 * (m_n - m_p) = nucleonGaloisSectorSplit true q qi * Λ`, free-neutron `β⁻` decay has
   strictly positive `Q`-value `0 < m_n - m_p - m_e` while free-proton `β⁺` decay is
   kinematically forbidden (`m_p - m_n - m_e < 0`). -/
theorem coupled_n5_n26_orientation_and_beta_threshold
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi lam me mp mn : R}
    (hq : q * qi = 1) (hq1 : 1 < q) (hq_hi : 5 * q ≤ 6)
    (hme : 0 < me)
    (hnp : 3 * (mn - mp) = nucleonGaloisSectorSplit true q qi * lam)
    (hthr : 3 * me < nucleonGaloisSectorSplit true q qi * lam) :
    (∀ b : Bool,
      nucleonGaloisSectorSplit (!b) q qi = -nucleonGaloisSectorSplit b q qi ∧
      nucleonGaloisSectorSplit b qi q = -nucleonGaloisSectorSplit b q qi ∧
      nucleonGaloisSectorSplit (!b) qi q = nucleonGaloisSectorSplit b q qi ∧
      nucleonGaloisSectorSum (!b) q qi = nucleonGaloisSectorSum b q qi ∧
      nucleonGaloisSectorSum b qi q = nucleonGaloisSectorSum b q qi) ∧
    0 < betaMinusCrossingSelect true (skeinDifferent q qi) (-skeinDifferent q qi) ∧
    0 < nucleonGaloisSectorSplit true q qi ∧
    0 < mn - mp - me ∧
    mp - mn - me < 0 := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hdiff : 0 < skeinDifferent q qi := (skeinDifferent_pos_iff_one_lt hq hq0).mpr hq1
  obtain ⟨hcore, _⟩ := borromeanCoreT_pos_and_polyP_neg_on_patch_cone hq hq1 hq_hi
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro b
    cases b <;>
      dsimp [nucleonGaloisSectorSplit, nucleonGaloisSectorSum] <;>
      rw [borromeanCoreT_bar_even] <;>
      refine ⟨by ring, by ring, by ring, by ring, by ring⟩
  · simp only [betaMinusCrossingSelect]
    exact hdiff
  · dsimp [nucleonGaloisSectorSplit]
    exact mul_pos hdiff hcore
  · linarith
  · linarith

/-- Homogeneous `(a, b)`-cleared Borromean core `3 a⁶ b⁶ - (a² - b²)⁴ (a⁴ + a² b² + b⁴)`
(representing `(a b)⁶ · t(a/b, b/a)` over any `[CommRing R]`, including `ℤ` without fractions). -/
def clearedBorromeanCoreT {R : Type*} [CommRing R] (a b : R) : R :=
  3 * a ^ 6 * b ^ 6 - (a ^ 2 - b ^ 2) ^ 4 * (a ^ 4 + a ^ 2 * b ^ 2 + b ^ 4)

/-- Homogeneous `(a, b)`-cleared nucleon Galois weight-sector split
`(a b)⁷ · (Tr_neutron(V³) - Tr_proton(V³))` at `q = a / b`. -/
def clearedNucleonGaloisSplit {R : Type*} [CommRing R]
    (lineZeroIsDown : Bool) (a b : R) : R :=
  if lineZeroIsDown then
    (a ^ 2 - b ^ 2) * clearedBorromeanCoreT a b
  else
    (b ^ 2 - a ^ 2) * clearedBorromeanCoreT a b

/-- Zero-instance falsifiable premise class isolating the physical Cartan-line-to-flavour sign
dictionary (`lineZeroIsDown = true`, aligning positive-writhe charged-lepton/`β⁻` crossings with
`d, e⁻` on the `K = q` weight line so `m_n > m_p` on the `q > 1` vacuum branch;
`selected = "none"`). -/
class N5N26CartanOrientationDictionaryPremise
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Assigned Cartan line orientation bit (`true` puts `d, e⁻` on `K = q`). -/
  lineZeroIsDown : Bool
  /-- Positive-crossing `β⁻` skein orientation alignment (`lineZeroIsDown = true`). -/
  positive_beta_crossing_alignment : lineZeroIsDown = true
  /-- Concrete inhabited benchmark witness `(a, b)` in the ambient patch cone `0 < b < a`,
  `5 a ≤ 6 b` with strictly positive cleared nucleon Galois split. -/
  benchmark_witness_inhabited :
    ∃ a b : R, 0 < b ∧ b < a ∧ 5 * a ≤ 6 * b ∧
      0 < clearedNucleonGaloisSplit lineZeroIsDown a b

/-- Constructive non-vacuous `ℤ` satisfiability at `(a, b) = (11, 10)` (`q = 11/10 ∈ (1, 6/5]`)
and opposite-bit refutability (`clearedNucleonGaloisSplit false 11 10 < 0`) of
`N5N26CartanOrientationDictionaryPremise`. -/
theorem n5_n26_premise_satisfiable_and_opposite_bit_flips_sign :
    Nonempty (@N5N26CartanOrientationDictionaryPremise ℤ _ _ _) ∧
    clearedNucleonGaloisSplit true (11 : ℤ) 10 > 0 ∧
    clearedNucleonGaloisSplit false (11 : ℤ) 10 < 0 := by
  refine ⟨⟨{
    lineZeroIsDown := true
    positive_beta_crossing_alignment := rfl
    benchmark_witness_inhabited := ⟨11, 10, by norm_num, by norm_num, by norm_num, by
      dsimp [clearedNucleonGaloisSplit, clearedBorromeanCoreT]
      norm_num⟩
  }⟩, ?_, ?_⟩
  · dsimp [clearedNucleonGaloisSplit, clearedBorromeanCoreT]
    norm_num
  · dsimp [clearedNucleonGaloisSplit, clearedBorromeanCoreT]
    norm_num

end QOU.StandardModel.BorromeanPureBraidUniquenessAndNeutronOrientationN26
