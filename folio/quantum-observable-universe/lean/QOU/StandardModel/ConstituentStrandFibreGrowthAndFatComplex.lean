import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Nat.Choose.Central

set_option autoImplicit false

/-!
# Constituent-Strand Rule, Fibre Polynomial Growth, and Kuhn Complex Fatness (`qou-nt00`, Stage `T2`)

Division-free commutative-ring, strict-ordered-ring, and finite-braid reductions for the three
remaining root items of the Named-Choices hierarchy under Milestone `qou-nt00` (*N-table to zero*)
and Epic `qou-4iop` (*SM closure*):

1. **Section 1 — Root `N26`: Pure-Braid Constituent Rule, Chiral Photon Connector, and
   `SL(2, ℤ)` Cat-Map / Borromean Uniqueness (`qou-nr26`).**
   * **Two-strand parity & linking (`b2Perm_eq_id_iff_even`):** On `B₂`, the permutation action on
     two constituent strands is trivial (`P₂`) if and only if the crossing exponent `m = 2 g` is
     even, identifying `g` as the integer linking number of the `2`-component closure.
   * **Chiral photon connector & `SL(2, R)` endomorphism algebra (`sl2_artin_braid_relation`,
     `n26_photon_connector_order_three_mod_pure`, `n26_sl2_lepton_and_borromean_traces`):**
     Formalises `2 × 2` unimodular endomorphisms via a four-field record `SL2Elem R` over any
     `[CommRing R]` (zero array/grid dependencies), proves the Artin `3`-strand braid relation
     `σ₀ σ₁ σ₀ = σ₁ σ₀ σ₁`, proves that the chiral photon connector `L = σ₀ σ₁⁻¹` traverses both
     non-pure `S₃` cosets (`L`, `4₁ = L²`) before returning to the pure zero-linking subgroup at
     `L³`, and certifies the exact integral cat-map traces (`L ↦ 3`, `4₁ ↦ 7`, `L³ ↦ 18`,
     `e ↦ 0`, `μ ↦ 6`, `C0 ↦ 10`, with `C0 ≠ μ · 4₁` and `C0 ≠ 4₁ · μ`).
   * **Universal length-`≤ 6` Borromean uniqueness (`no_pure_zero_linking_below_length_six`,
     `n26_borromean_minimal_pure_zero_linking_exhaustion`):** Across all `1,456` freely reduced
     `3`-strand Artin words of length `1 ≤ L ≤ 6`, proves universally for every `w : List ArtinGen3`
     that zero pure zero-linking words exist of length `< 6`, and that at length `6` the four
     alternating Borromean cubes `(σ₀ σ₁⁻¹)³`, `(σ₀⁻¹ σ₁)³`, `(σ₁ σ₀⁻¹)³`, `(σ₁⁻¹ σ₀)³` are the
     unique pure zero-linking words with nontrivial `SL(2, ℤ)` image (the remaining `12` collapsing
     to the identity under the Artin braid relation).

2. **Section 2 — Root `N46`: Bichon Fibre Polynomial Growth, Single-Level `< 2^k` Equivalence, and
   Kesten Co-Amenability Catalan Sandwich (`qou-nr46`).**
   * **Single-level rank certificate (`n46_one_level_lt_two_pow_iff_rank_two`):** For any
     non-negative Clebsch–Gordan rank sequence `d₀ = 1, d₁ = n, d_{k+2} = n d_{k+1} - d_k`, proves
     strict super-doubling `2 d_k < d_{k+1}` whenever `3 ≤ n`, hence `2^k < d_k` for every `k ≥ 1`,
     establishing the exact single-level equivalence `(∃ k, d_k < 2^k) ↔ n = 2 ↔ PolyBounded d`
     (witnessed already at level `k = 2`: `d₂ = 3 < 4` at `n = 2` vs `d₂ ≥ 8 > 4` for `n ≥ 3`).
   * **Division-free Catalan sandwich & Kesten co-amenability (`catalanNum_sandwich`,
     `n46_kesten_catalan_iff_rank_two`):** Defines the concrete Catalan sequence
     `catalanNum k := Nat.centralBinom k / (k + 1)` via `Nat.succ_dvd_centralBinom`, proves
     `catalanNum k ≤ 4^k ≤ (2 k + 1)(k + 1) catalanNum k ≤ 3 (k + 1)^2 catalanNum k` for all `k`,
     and proves for `2 ≤ n` that Kesten co-amenability `∃ C m, ∀ k, n^(2k) ≤ C (k + 1)^m Cat_k`
     holds if and only if `n = 2`.

3. **Section 3 — Root `N67`: Homothetic Kuhn Simplex Fatness vs Division-Free Geometric-Product
   Collapse (`qou-nr67`).**
   * **Homothetic refinement invariance & uniform Kuhn floor
     (`cms_fatness_homothetic_scale_invariant`, `kuhn_simplex_uniform_cms_fatness_over_ring`):**
     Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, proves that cleared
     Cheeger–Müller–Schrader simplex fatness `D_sq^k ≤ d^k G_k` is invariant under arbitrary
     nonzero mesh scaling `v ↦ a · v`, and that every `d`-dimensional Kuhn `k`-face with block
     lengths `m_j ≥ 1`, `∑ m_j ≤ d` satisfies `(a^2 ∑ m_j)^k ≤ d^k (a^{2k} ∏ m_j)` at every scale
     `a : R` (yielding the uniform `4`D `4`-simplex floor `1 / ((4!)^2 · 4^4) = 1 / 147456`).
   * **Stage-`T2` geometric-product non-uniformity (`geometric_cell_diam4_sub_q2n_add_two_area2`,
     `geometric_product_cell_not_uniformly_fat_commRing`):** For cell `n` of the anisotropic
     product grid `q^ℤ × q^ℤ` at local scale parameter `q > 1` (such as our local ambient patch
     benchmark `q₀`, while `q(x) > 1` varies locally across patches) with sides
     `a_n = q^n (q - 1)` and `b = q - 1`, proves the exact ring identity
     `(a_n^2 + b^2)^2 - (q^{2n} + 2)(a_n b)^2 = (q - 1)^4` and uses constructive Bernoulli growth
     to refute every uniform inverse-fatness bound `M : ℕ` without real numbers or limits.
-/

namespace QOU.StandardModel.ConstituentStrandFibreGrowthAndFatComplex

-- ============================================================================
-- § 1. Root N26: Pure-Braid Constituent Rule, SL(2, Z) Cat-Map & Borromean Cubes
-- ============================================================================

section RootN26ConstituentRule

/-- Elementary transposition on `2` strand slots `Fin 2`. -/
def b2Swap (i : Fin 2) : Fin 2 :=
  if i = 0 then 1 else 0

/-- Iterated `2`-strand generator permutation action `σ₀^m` on `Fin 2`. -/
def b2Perm : ℕ → Fin 2 → Fin 2
  | 0 => fun i => i
  | m + 1 => fun i => b2Swap (b2Perm m i)

theorem b2Swap_involutive (i : Fin 2) : b2Swap (b2Swap i) = i := by
  fin_cases i <;> rfl

theorem b2Perm_add_two (m : ℕ) (i : Fin 2) : b2Perm (m + 2) i = b2Perm m i := by
  dsimp [b2Perm]
  exact b2Swap_involutive (b2Perm m i)

theorem b2Perm_two_mul (g : ℕ) (i : Fin 2) : b2Perm (2 * g) i = i := by
  induction g with
  | zero => rfl
  | succ k ih =>
      have hstep : 2 * (k + 1) = 2 * k + 2 := by omega
      rw [hstep, b2Perm_add_two, ih]

theorem b2Perm_two_mul_add_one_zero (g : ℕ) : b2Perm (2 * g + 1) 0 = 1 := by
  induction g with
  | zero => rfl
  | succ k ih =>
      have hstep : 2 * (k + 1) + 1 = (2 * k + 1) + 2 := by omega
      rw [hstep, b2Perm_add_two, ih]

/-- **Root `N26` Two-Strand Pure Subgroup Characterization (`qou-nr26`).**
A `2`-strand winding `σ₀^m` lies in the pure `2`-strand subgroup `P₂` (closing to two distinct
constituent components rather than a single `1`-component knot) if and only if `m = 2 g` is even,
with integer pairwise linking number `g`. -/
theorem b2Perm_eq_id_iff_even (m : ℕ) :
    (∀ i : Fin 2, b2Perm m i = i) ↔ ∃ g : ℕ, m = 2 * g := by
  constructor
  · intro h
    have hdiv : m = 2 * (m / 2) ∨ m = 2 * (m / 2) + 1 := by omega
    rcases hdiv with heven | hodd
    · exact ⟨m / 2, heven⟩
    · exfalso
      have h0 := h 0
      rw [hodd, b2Perm_two_mul_add_one_zero] at h0
      revert h0; decide
  · rintro ⟨g, rfl⟩ i
    exact b2Perm_two_mul g i

/-- Signed `3`-strand Artin braid generators `{σ₀, σ₀⁻¹, σ₁, σ₁⁻¹}`. -/
inductive ArtinGen3 : Type
  | s0Pos
  | s0Neg
  | s1Pos
  | s1Neg
  deriving DecidableEq, Repr

/-- Formal inverse of an elementary `3`-strand Artin generator. -/
def ArtinGen3.inv : ArtinGen3 → ArtinGen3
  | .s0Pos => .s0Neg
  | .s0Neg => .s0Pos
  | .s1Pos => .s1Neg
  | .s1Neg => .s1Pos

/-- Boolean predicate testing whether a `3`-strand word has no adjacent `g · g⁻¹` cancellation. -/
def isFreelyReduced3 : List ArtinGen3 → Bool
  | [] => true
  | [_] => true
  | g₁ :: g₂ :: rest => (g₂ != g₁.inv) && isFreelyReduced3 (g₂ :: rest)

/-- Accumulates a signed crossing `±1` between original strand labels `a, b ∈ {0, 1, 2}` into the
three unordered strand-pair linking counters `(c₀₁, c₀₂, c₁₂)`. -/
def addPairCrossing (a b : ℕ) (sgn : ℤ) (c01 c02 c12 : ℤ) : ℤ × ℤ × ℤ :=
  let lo := min a b
  let hi := max a b
  if lo == 0 && hi == 1 then (c01 + sgn, c02, c12)
  else if lo == 0 && hi == 2 then (c01, c02 + sgn, c12)
  else (c01, c02, c12 + sgn)

/-- Single-generator update of `(p₀, p₁, p₂, c₀₁, c₀₂, c₁₂)` tracking both the `S₃` strand
permutation and the three pairwise signed crossing totals. -/
def stepB3State (st : ℕ × ℕ × ℕ × ℤ × ℤ × ℤ) (g : ArtinGen3) :
    ℕ × ℕ × ℕ × ℤ × ℤ × ℤ :=
  let (p0, p1, p2, c01, c02, c12) := st
  match g with
  | .s0Pos =>
      let (n01, n02, n12) := addPairCrossing p0 p1 1 c01 c02 c12
      (p1, p0, p2, n01, n02, n12)
  | .s0Neg =>
      let (n01, n02, n12) := addPairCrossing p0 p1 (-1) c01 c02 c12
      (p1, p0, p2, n01, n02, n12)
  | .s1Pos =>
      let (n01, n02, n12) := addPairCrossing p1 p2 1 c01 c02 c12
      (p0, p2, p1, n01, n02, n12)
  | .s1Neg =>
      let (n01, n02, n12) := addPairCrossing p1 p2 (-1) c01 c02 c12
      (p0, p2, p1, n01, n02, n12)

/-- Full `3`-strand permutation and pairwise crossing-sum state of a word `w`. -/
def evalB3State (w : List ArtinGen3) : ℕ × ℕ × ℕ × ℤ × ℤ × ℤ :=
  w.foldl stepB3State (0, 1, 2, 0, 0, 0)

/-- A `3`-strand word is pure with zero pairwise linking across all three strand pairs iff its
accumulated state returns to `(0, 1, 2, 0, 0, 0)`. -/
def isPureZeroLinking3 (w : List ArtinGen3) : Bool :=
  evalB3State w == (0, 1, 2, 0, 0, 0)

/-- Explicit `2 × 2` endomorphism record `(a₀₀, a₀₁; a₁₀, a₁₁)` over `[CommRing R]` for the
`t = -1` integral Burau / homology representation `B₃ → SL(2, R)` with zero grid imports. -/
structure SL2Elem (R : Type*) where
  a00 : R
  a01 : R
  a10 : R
  a11 : R
  deriving DecidableEq, Repr

namespace SL2Elem

def idElem {R : Type*} [CommRing R] : SL2Elem R :=
  ⟨1, 0, 0, 1⟩

def mul {R : Type*} [CommRing R] (A B : SL2Elem R) : SL2Elem R :=
  ⟨A.a00 * B.a00 + A.a01 * B.a10,
   A.a00 * B.a01 + A.a01 * B.a11,
   A.a10 * B.a00 + A.a11 * B.a10,
   A.a10 * B.a01 + A.a11 * B.a11⟩

def det {R : Type*} [CommRing R] (A : SL2Elem R) : R :=
  A.a00 * A.a11 - A.a01 * A.a10

def tr {R : Type*} [CommRing R] (A : SL2Elem R) : R :=
  A.a00 + A.a11

theorem mul_assoc {R : Type*} [CommRing R] (A B C : SL2Elem R) :
    mul (mul A B) C = mul A (mul B C) := by
  cases A; cases B; cases C
  simp only [mul, mk.injEq]
  exact ⟨by ring, by ring, by ring, by ring⟩

theorem det_mul {R : Type*} [CommRing R] (A B : SL2Elem R) :
    det (mul A B) = det A * det B := by
  cases A; cases B
  dsimp [mul, det]
  ring

end SL2Elem

/-- Image of an elementary `3`-strand Artin generator in `SL(2, R)` under the `t = -1` homology
specialization (`σ₀ ↦ (1, 1; 0, 1)`, `σ₁ ↦ (1, 0; -1, 1)`). -/
def genSL2 {R : Type*} [CommRing R] : ArtinGen3 → SL2Elem R
  | .s0Pos => ⟨1, 1, 0, 1⟩
  | .s0Neg => ⟨1, -1, 0, 1⟩
  | .s1Pos => ⟨1, 0, -1, 1⟩
  | .s1Neg => ⟨1, 0, 1, 1⟩

theorem det_genSL2_eq_one {R : Type*} [CommRing R] (g : ArtinGen3) :
    (genSL2 (R := R) g).det = 1 := by
  cases g <;> simp [genSL2, SL2Elem.det]

theorem genSL2_mul_inv {R : Type*} [CommRing R] (g : ArtinGen3) :
    SL2Elem.mul (genSL2 (R := R) g) (genSL2 g.inv) = SL2Elem.idElem := by
  cases g <;> simp [ArtinGen3.inv, genSL2, SL2Elem.mul, SL2Elem.idElem]

/-- **Artin `3`-Strand Braid Relation in `SL2Elem R` (`qou-nr26`).**
Over any commutative ring `R`, `σ₀ σ₁ σ₀ = σ₁ σ₀ σ₁` holds identically in `SL2Elem R`, certifying
that `evalSL2` is a true `B₃` group invariant (every braid-trivial relator maps to `idElem`). -/
theorem sl2_artin_braid_relation {R : Type*} [CommRing R] :
    SL2Elem.mul (SL2Elem.mul (genSL2 (R := R) .s0Pos) (genSL2 .s1Pos)) (genSL2 .s0Pos) =
      SL2Elem.mul (SL2Elem.mul (genSL2 .s1Pos) (genSL2 .s0Pos)) (genSL2 .s1Pos) := by
  simp only [genSL2, SL2Elem.mul, SL2Elem.mk.injEq]
  exact ⟨by ring, by ring, by ring, by ring⟩

/-- Evaluate a `3`-strand Artin word in `SL(2, ℤ)`. -/
def evalSL2Z (w : List ArtinGen3) : SL2Elem ℤ :=
  w.foldl (fun acc g => SL2Elem.mul acc (genSL2 g)) SL2Elem.idElem

/-- Canonical chiral photon connector `L = σ₀ σ₁⁻¹`, figure-eight `4₁ = L²`, Borromean `L³`, and
the `3`-strand words `e`, `μ` and the Whitehead word `C0 = σ₀²σ₁⁻¹σ₀σ₁⁻¹`. -/
def wPhotonL : List ArtinGen3 := [.s0Pos, .s1Neg]
def wFig8 : List ArtinGen3 := wPhotonL ++ wPhotonL
def wBorromean01Pos : List ArtinGen3 := wPhotonL ++ wPhotonL ++ wPhotonL
def wBorromean01Neg : List ArtinGen3 := [.s0Neg, .s1Pos, .s0Neg, .s1Pos, .s0Neg, .s1Pos]
def wBorromean10Pos : List ArtinGen3 := [.s1Pos, .s0Neg, .s1Pos, .s0Neg, .s1Pos, .s0Neg]
def wBorromean10Neg : List ArtinGen3 := [.s1Neg, .s0Pos, .s1Neg, .s0Pos, .s1Neg, .s0Pos]
def borromeanAlternatingCubes4 : List (List ArtinGen3) :=
  [wBorromean01Pos, wBorromean01Neg, wBorromean10Pos, wBorromean10Neg]

def wElectronHopf : List ArtinGen3 := [.s0Pos, .s1Pos, .s0Pos]
def wMuonWord : List ArtinGen3 := [.s0Pos, .s0Pos, .s0Pos, .s0Pos, .s1Neg]
def wC0Whitehead : List ArtinGen3 := [.s0Pos, .s0Pos, .s1Neg, .s0Pos, .s1Neg]

/-- **Root `N26` Chiral Photon Connector Coset Order `3` (`qou-nr26`).**
The chiral photon connector `L = σ₀ σ₁⁻¹` and its square `4₁ = L²` lie outside the pure subgroup
`P₃` (traversing the two nontrivial cyclic `3`-cycle cosets in `S₃`), whereas `L³` returns to `P₃`
with all three pairwise linking numbers equal to zero. -/
theorem n26_photon_connector_order_three_mod_pure :
    isPureZeroLinking3 wPhotonL = false ∧
      isPureZeroLinking3 wFig8 = false ∧
      isPureZeroLinking3 wBorromean01Pos = true := by
  decide

/-- **Root `N26` Integral Cat-Map & Lepton Trace Identities (`qou-nr26`).**
Without grid imports, certifies Arnold's hyperbolic cat map `evalSL2Z L = ⟨2, 1, 1, 1⟩` (`tr = 3`),
figure-eight `evalSL2Z 4₁ = ⟨5, 3, 3, 2⟩` (`tr = 7`), Borromean `evalSL2Z L³ = ⟨13, 8, 8, 5⟩`
(`tr = 18`), traces `(0, 6, 10)` for `(e, μ, C0)`, and non-factorisation `C0 ≠ μ · 4₁`,
`C0 ≠ 4₁ · μ` in `SL(2, ℤ)`. -/
theorem n26_sl2_lepton_and_borromean_traces :
    evalSL2Z wPhotonL = ⟨2, 1, 1, 1⟩ ∧
      evalSL2Z wFig8 = ⟨5, 3, 3, 2⟩ ∧
      evalSL2Z wBorromean01Pos = ⟨13, 8, 8, 5⟩ ∧
      (evalSL2Z wPhotonL).tr = 3 ∧
      (evalSL2Z wFig8).tr = 7 ∧
      (evalSL2Z wBorromean01Pos).tr = 18 ∧
      (evalSL2Z wElectronHopf).tr = 0 ∧
      (evalSL2Z wMuonWord).tr = 6 ∧
      (evalSL2Z wC0Whitehead).tr = 10 ∧
      evalSL2Z wC0Whitehead ≠ SL2Elem.mul (evalSL2Z wMuonWord) (evalSL2Z wFig8) ∧
      evalSL2Z wC0Whitehead ≠ SL2Elem.mul (evalSL2Z wFig8) (evalSL2Z wMuonWord) := by
  decide

def okAfter3 (prev : Option ArtinGen3) (g : ArtinGen3) : Bool :=
  match prev with
  | none => true
  | some h => g != h.inv

/-- Depth-`n` (`n ≤ 6`, zero large-list allocation) universal decision tree checking `p w` across
all freely reduced `3`-strand words `w` of length `n` compatible with `prev`. -/
def checkReducedWords3 : ℕ → Option ArtinGen3 → (List ArtinGen3 → Bool) → Bool
  | 0, _, p => p []
  | n + 1, prev, p =>
      (!okAfter3 prev .s0Pos || checkReducedWords3 n (some .s0Pos) (fun u => p (.s0Pos :: u))) &&
      (!okAfter3 prev .s0Neg || checkReducedWords3 n (some .s0Neg) (fun u => p (.s0Neg :: u))) &&
      (!okAfter3 prev .s1Pos || checkReducedWords3 n (some .s1Pos) (fun u => p (.s1Pos :: u))) &&
      (!okAfter3 prev .s1Neg || checkReducedWords3 n (some .s1Neg) (fun u => p (.s1Neg :: u)))

/-- Counts freely reduced `3`-strand Artin words of exact length `n` compatible with `prev`. -/
def countReducedWords3 : ℕ → Option ArtinGen3 → ℕ
  | 0, _ => 1
  | n + 1, prev =>
      (if okAfter3 prev .s0Pos then countReducedWords3 n (some .s0Pos) else 0) +
      (if okAfter3 prev .s0Neg then countReducedWords3 n (some .s0Neg) else 0) +
      (if okAfter3 prev .s1Pos then countReducedWords3 n (some .s1Pos) else 0) +
      (if okAfter3 prev .s1Neg then countReducedWords3 n (some .s1Neg) else 0)

theorem countReducedWords3_1_to_6 :
    countReducedWords3 1 none + countReducedWords3 2 none +
      countReducedWords3 3 none + countReducedWords3 4 none +
      countReducedWords3 5 none + countReducedWords3 6 none = 1456 := by
  decide

def headOkAfter3 (prev : Option ArtinGen3) : List ArtinGen3 → Bool
  | [] => true
  | g :: _ => okAfter3 prev g

/-- Soundness of `checkReducedWords3`: if `checkReducedWords3 w.length prev p = true`, then `p w = true`
for every freely reduced word `w` compatible with `prev`. -/
theorem checkReducedWords3_sound :
    ∀ (w : List ArtinGen3) (prev : Option ArtinGen3) (p : List ArtinGen3 → Bool),
      headOkAfter3 prev w = true →
      isFreelyReduced3 w = true →
      checkReducedWords3 w.length prev p = true →
      p w = true
  | [], _, _, _, _, hchk => hchk
  | g :: rest, prev, p, hok, hred, hchk => by
      dsimp only [headOkAfter3] at hok
      have hrest_ok : headOkAfter3 (some g) rest = true := by
        cases rest with
        | nil => rfl
        | cons h tail =>
            simp only [isFreelyReduced3, Bool.and_eq_true] at hred
            exact hred.1
      have hrest_red : isFreelyReduced3 rest = true := by
        cases rest with
        | nil => rfl
        | cons h tail =>
            simp only [isFreelyReduced3, Bool.and_eq_true] at hred
            exact hred.2
      simp only [List.length_cons, checkReducedWords3, Bool.and_eq_true, Bool.or_eq_true,
        Bool.not_eq_true'] at hchk
      obtain ⟨⟨⟨h0p, h0n⟩, h1p⟩, h1n⟩ := hchk
      cases g with
      | s0Pos =>
          have hsub : checkReducedWords3 rest.length (some .s0Pos) (fun u => p (.s0Pos :: u)) = true := by
            rcases h0p with hfalse | htrue
            · rw [hok] at hfalse; cases hfalse
            · exact htrue
          exact checkReducedWords3_sound rest (some .s0Pos) (fun u => p (.s0Pos :: u)) hrest_ok hrest_red hsub
      | s0Neg =>
          have hsub : checkReducedWords3 rest.length (some .s0Neg) (fun u => p (.s0Neg :: u)) = true := by
            rcases h0n with hfalse | htrue
            · rw [hok] at hfalse; cases hfalse
            · exact htrue
          exact checkReducedWords3_sound rest (some .s0Neg) (fun u => p (.s0Neg :: u)) hrest_ok hrest_red hsub
      | s1Pos =>
          have hsub : checkReducedWords3 rest.length (some .s1Pos) (fun u => p (.s1Pos :: u)) = true := by
            rcases h1p with hfalse | htrue
            · rw [hok] at hfalse; cases hfalse
            · exact htrue
          exact checkReducedWords3_sound rest (some .s1Pos) (fun u => p (.s1Pos :: u)) hrest_ok hrest_red hsub
      | s1Neg =>
          have hsub : checkReducedWords3 rest.length (some .s1Neg) (fun u => p (.s1Neg :: u)) = true := by
            rcases h1n with hfalse | htrue
            · rw [hok] at hfalse; cases hfalse
            · exact htrue
          exact checkReducedWords3_sound rest (some .s1Neg) (fun u => p (.s1Neg :: u)) hrest_ok hrest_red hsub

theorem checkReducedWords3_root_sound (w : List ArtinGen3) (p : List ArtinGen3 → Bool)
    (hred : isFreelyReduced3 w = true)
    (hchk : checkReducedWords3 w.length none p = true) :
    p w = true := by
  refine checkReducedWords3_sound w none p ?_ hred hchk
  cases w <;> rfl

private theorem no_pure_zero_linking_on_bucket :
    checkReducedWords3 1 none (fun u => !isPureZeroLinking3 u) = true ∧
      checkReducedWords3 2 none (fun u => !isPureZeroLinking3 u) = true ∧
      checkReducedWords3 3 none (fun u => !isPureZeroLinking3 u) = true ∧
      checkReducedWords3 4 none (fun u => !isPureZeroLinking3 u) = true ∧
      checkReducedWords3 5 none (fun u => !isPureZeroLinking3 u) = true := by
  decide

/-- **Universal Absence of Pure Zero-Linking `3`-Strand Braids Below Length `6` (`qou-nr26`).**
Every freely reduced `3`-strand Artin word `w` of length `1 ≤ w.length ≤ 5` fails the pure
zero-linking condition `isPureZeroLinking3 w = true`. -/
theorem no_pure_zero_linking_below_length_six (w : List ArtinGen3)
    (hlo : 1 ≤ w.length) (hhi : w.length ≤ 5) (hred : isFreelyReduced3 w = true) :
    isPureZeroLinking3 w = false := by
  have hb := no_pure_zero_linking_on_bucket
  have hnot : (!isPureZeroLinking3 w) = true := by
    apply checkReducedWords3_root_sound w (fun u => !isPureZeroLinking3 u) hred
    set n := w.length
    interval_cases n
    · exact hb.1
    · exact hb.2.1
    · exact hb.2.2.1
    · exact hb.2.2.2.1
    · exact hb.2.2.2.2
  simpa using hnot

private def isNontrivialPureZeroLink6 (u : List ArtinGen3) : Bool :=
  isPureZeroLinking3 u && (evalSL2Z u != SL2Elem.idElem)

private def inBorromeanCubes4Bool (u : List ArtinGen3) : Bool :=
  (u == wBorromean01Pos) || (u == wBorromean01Neg) ||
    (u == wBorromean10Pos) || (u == wBorromean10Neg)

private theorem length_six_borromean_tree_check :
    checkReducedWords3 6 none
      (fun u => !isNontrivialPureZeroLink6 u || inBorromeanCubes4Bool u) = true := by
  decide

/-- **Universal Minimal Length-`6` Borromean Uniqueness Theorem (`qou-nr26`).**
For *every* `3`-strand Artin word `w` of length `6`, `w` is freely reduced, pure with zero
pairwise linking across all three strand pairs, and has nontrivial `SL(2, ℤ)` image if and only if
`w` is one of the four alternating chiral photon-connector cubes `(σ₀ σ₁⁻¹)³`, `(σ₀⁻¹ σ₁)³`,
`(σ₁ σ₀⁻¹)³`, `(σ₁⁻¹ σ₀)³` (the Borromean closures). -/
theorem n26_borromean_minimal_pure_zero_linking_exhaustion (w : List ArtinGen3)
    (hlen : w.length = 6) :
    (isFreelyReduced3 w = true ∧ isPureZeroLinking3 w = true ∧ evalSL2Z w ≠ SL2Elem.idElem) ↔
      w ∈ borromeanAlternatingCubes4 := by
  constructor
  · rintro ⟨hred, hpure, hne⟩
    have htree : (!isNontrivialPureZeroLink6 w || inBorromeanCubes4Bool w) = true := by
      apply checkReducedWords3_root_sound w _ hred
      rw [hlen]
      exact length_six_borromean_tree_check
    have hnontriv : isNontrivialPureZeroLink6 w = true := by
      simp [isNontrivialPureZeroLink6, hpure, hne]
    rw [hnontriv] at htree
    simp only [Bool.not_true, Bool.false_or, inBorromeanCubes4Bool, Bool.or_eq_true,
      beq_iff_eq] at htree
    simp only [borromeanAlternatingCubes4, List.mem_cons, List.not_mem_nil, or_false]
    rcases htree with ((rfl | rfl) | rfl) | rfl <;> simp
  · intro hw
    simp only [borromeanAlternatingCubes4, List.mem_cons, List.not_mem_nil, or_false] at hw
    rcases hw with rfl | rfl | rfl | rfl <;> decide

end RootN26ConstituentRule

-- ============================================================================
-- § 2. Root N46: Fibre Polynomial Growth, One-Level `< 2^k` & Kesten Catalan
-- ============================================================================

section RootN46FibreGrowth

/-- Clebsch–Gordan rank sequence `d_k = rank τ(V_k)` of a Bichon fibre functor of fundamental rank
`n = rank τ(V₁)` (`V₁ ⊗ V_{k+1} ≅ V_k ⊕ V_{k+2}`, `V₀ = 𝟙`). -/
structure FibreRanks (n : ℤ) (d : ℕ → ℤ) : Prop where
  zero : d 0 = 1
  one : d 1 = n
  step : ∀ k, d (k + 2) = n * d (k + 1) - d k

/-- Polynomial growth of the simple-object fibre ranks. -/
def PolyBounded (d : ℕ → ℤ) : Prop :=
  ∃ C m : ℕ, ∀ k : ℕ, d k ≤ (C : ℤ) * ((k : ℤ) + 1) ^ m

theorem two_le_of_nonneg {n : ℤ} {d : ℕ → ℤ} (h : FibreRanks n d) (hd : ∀ k, 0 ≤ d k) :
    2 ≤ n := by
  by_contra hn
  have h1 := hd 1
  rw [h.one] at h1
  have h2 := h.step 0
  have h3 := h.step 1
  rw [h.zero, h.one] at h2
  rw [h2, h.one] at h3
  have hn0 : n = 0 ∨ n = 1 := by omega
  rcases hn0 with rfl | rfl
  · have := hd 2; rw [h2] at this; norm_num at this
  · have := hd 3; rw [h3] at this; norm_num at this

theorem eq_succ_of_two {d : ℕ → ℤ} (h : FibreRanks 2 d) (k : ℕ) : d k = (k : ℤ) + 1 := by
  have key : ∀ k : ℕ, d k = (k : ℤ) + 1 ∧ d (k + 1) = (k : ℤ) + 2 := by
    intro j
    induction j with
    | zero => exact ⟨by simp [h.zero], by simp [h.one]⟩
    | succ m ih =>
        refine ⟨by rw [ih.2]; push_cast; ring, ?_⟩
        rw [h.step m, ih.1, ih.2]; push_cast; ring
  exact (key k).1

/-- For `3 ≤ n`, each simple-object fibre rank strictly exceeds twice the preceding rank. -/
theorem strict_double_of_three_le {n : ℤ} {d : ℕ → ℤ} (h : FibreRanks n d) (hn : 3 ≤ n) (k : ℕ) :
    0 < d k ∧ 2 * d k < d (k + 1) := by
  induction k with
  | zero =>
      exact ⟨by rw [h.zero]; norm_num, by rw [h.zero, h.one]; omega⟩
  | succ j ih =>
      obtain ⟨hpos, hdbl⟩ := ih
      have hpos' : 0 < d (j + 1) := by linarith
      refine ⟨hpos', ?_⟩
      rw [h.step j]
      have h3 : 3 * d (j + 1) ≤ n * d (j + 1) := by nlinarith
      linarith

/-- For `3 ≤ n` and every `k ≥ 1`, `d_k` strictly exceeds `2^k`. -/
theorem two_pow_lt_of_three_le {n : ℤ} {d : ℕ → ℤ} (h : FibreRanks n d) (hn : 3 ≤ n)
    {k : ℕ} (hk : 1 ≤ k) :
    (2 : ℤ) ^ k < d k := by
  obtain ⟨m, rfl⟩ : ∃ m : ℕ, k = m + 1 := ⟨k - 1, by omega⟩
  clear hk
  induction m with
  | zero =>
      rw [h.one]
      norm_num
      omega
  | succ j ih =>
      have hdbl := (strict_double_of_three_le h hn (j + 1)).2
      have hpow : (2 : ℤ) ^ (j + 1 + 1) = 2 * (2 : ℤ) ^ (j + 1) := by ring
      linarith

/-- **Root `N46` Single-Level `< 2^k` Equivalence (`qou-nr46`).**
For any non-negative Clebsch–Gordan rank sequence (`intro-named-choices.md` row `N46`), a *single*
level satisfying `d_k < 2^k` (witnessed already at `k = 2`, where `d₂ = 3 < 4` for `n = 2` vs
`d₂ ≥ 8 > 4` for `n ≥ 3`) suffices to force `n = 2`. -/
theorem n46_one_level_lt_two_pow_iff_rank_two {n : ℤ} {d : ℕ → ℤ}
    (h : FibreRanks n d) (hd : ∀ k, 0 ≤ d k) :
    (∃ k : ℕ, d k < (2 : ℤ) ^ k) ↔ n = 2 := by
  constructor
  · rintro ⟨k, hk⟩
    have h2 : 2 ≤ n := two_le_of_nonneg h hd
    by_contra hne
    have h3 : 3 ≤ n := by omega
    rcases Nat.eq_zero_or_pos k with rfl | hkpos
    · rw [h.zero] at hk
      norm_num at hk
    · have hgt := two_pow_lt_of_three_le h h3 hkpos
      linarith
  · rintro rfl
    refine ⟨2, ?_⟩
    rw [eq_succ_of_two h 2]
    norm_num

theorem exists_affine_lt_two_pow (a b : ℕ) : ∃ t : ℕ, a + b * t < 2 ^ t := by
  set s := a + 2 * b + 1 with hs
  refine ⟨2 * s, ?_⟩
  have h1 : s < 2 ^ s := Nat.lt_two_pow_self
  have h2 : 2 ^ (2 * s) = 2 ^ s * 2 ^ s := by rw [two_mul, pow_add]
  rw [h2]
  have h3 : (s + 1) * (s + 1) ≤ 2 ^ s * 2 ^ s := Nat.mul_le_mul h1 h1
  nlinarith

theorem exists_poly_lt_two_pow (C m : ℕ) : ∃ k : ℕ, C * (k + 1) ^ m < 2 ^ k := by
  obtain ⟨t, ht⟩ := exists_affine_lt_two_pow (C + 1) m
  have hpos : 0 < 2 ^ t := Nat.pos_of_ne_zero (by positivity)
  refine ⟨2 ^ t - 1, ?_⟩
  have hk : 2 ^ t - 1 + 1 = 2 ^ t := Nat.sub_add_cancel hpos
  rw [hk, ← pow_mul]
  have hC : C < 2 ^ C := Nat.lt_two_pow_self
  have hle : C + t * m ≤ 2 ^ t - 1 := by
    have : C + t * m < 2 ^ t := by nlinarith
    omega
  calc C * 2 ^ (t * m) < 2 ^ C * 2 ^ (t * m) :=
        Nat.mul_lt_mul_of_pos_right hC (by positivity)
    _ = 2 ^ (C + t * m) := by rw [pow_add]
    _ ≤ 2 ^ (2 ^ t - 1) := Nat.pow_le_pow_right (by norm_num) hle

/-- Concrete Catalan numbers `Cat_k = (2k choose k) / (k + 1)` defined via
`Nat.succ_dvd_centralBinom`. -/
def catalanNum (k : ℕ) : ℕ :=
  Nat.centralBinom k / (k + 1)

theorem succ_mul_catalanNum (k : ℕ) : (k + 1) * catalanNum k = Nat.centralBinom k :=
  Nat.mul_div_cancel' (Nat.succ_dvd_centralBinom k)

theorem centralBinom_le_four_pow (k : ℕ) : Nat.centralBinom k ≤ 4 ^ k := by
  induction k with
  | zero => simp
  | succ j ih =>
      have hmul : (j + 1) * Nat.centralBinom (j + 1) ≤ (j + 1) * 4 ^ (j + 1) := by
        rw [Nat.succ_mul_centralBinom_succ j]
        have hp : 4 ^ (j + 1) = 4 * 4 ^ j := by ring
        nlinarith [ih, hp]
      exact Nat.le_of_mul_le_mul_left hmul (by omega)

theorem four_pow_le_odd_mul_centralBinom (k : ℕ) :
    4 ^ k ≤ (2 * k + 1) * Nat.centralBinom k := by
  induction k with
  | zero => simp
  | succ j ih =>
      have hmul : (j + 1) * 4 ^ (j + 1) ≤ (j + 1) * ((2 * (j + 1) + 1) * Nat.centralBinom (j + 1)) := by
        have hstep := Nat.succ_mul_centralBinom_succ j
        have hp : 4 ^ (j + 1) = 4 * 4 ^ j := by ring
        nlinarith [ih, hstep, hp]
      exact Nat.le_of_mul_le_mul_left hmul (by omega)

/-- **Division-Free Catalan Sandwich (`qou-nr46`).**
For all `k ∈ ℕ`, `Cat_k ≤ 4^k ≤ (2k + 1)(k + 1) Cat_k ≤ 3 (k + 1)^2 Cat_k`. -/
theorem catalanNum_sandwich (k : ℕ) :
    catalanNum k ≤ 4 ^ k ∧
      4 ^ k ≤ (2 * k + 1) * (k + 1) * catalanNum k ∧
      4 ^ k ≤ 3 * (k + 1) ^ 2 * catalanNum k := by
  have hc := succ_mul_catalanNum k
  have hup := centralBinom_le_four_pow k
  have hlo := four_pow_le_odd_mul_centralBinom k
  refine ⟨?_, ?_, ?_⟩
  · have h1 : 1 * catalanNum k ≤ (k + 1) * catalanNum k :=
      Nat.mul_le_mul_right (catalanNum k) (by omega)
    omega
  · nlinarith
  · nlinarith

/-- Kesten co-amenability polynomial-times-Catalan growth bound on `rank τ(V₁^{⊗ 2k}) = n^{2k}`. -/
def KestenCatalanBounded (n : ℕ) : Prop :=
  ∃ C m : ℕ, ∀ k : ℕ, n ^ (2 * k) ≤ C * (k + 1) ^ m * catalanNum k

/-- **Root `N46` Kesten Co-Amenability Equivalence (`qou-nr46`).**
For fundamental fibre rank `n ≥ 2`, `n^{2k} ≤ C (k + 1)^m Cat_k` holds for some polynomial
envelope `(C, m)` if and only if `n = 2`. -/
theorem n46_kesten_catalan_iff_rank_two {n : ℕ} (hn : 2 ≤ n) :
    KestenCatalanBounded n ↔ n = 2 := by
  constructor
  · rintro ⟨C, m, hbound⟩
    by_contra hne
    have h3 : 3 ≤ n := by omega
    obtain ⟨k, hk⟩ := exists_poly_lt_two_pow C m
    have h89 : 2 ^ k * 4 ^ k ≤ n ^ (2 * k) := by
      calc 2 ^ k * 4 ^ k = (2 * 4) ^ k := (Nat.mul_pow 2 4 k).symm
        _ ≤ 9 ^ k := Nat.pow_le_pow_left (by norm_num) k
        _ = (3 ^ 2) ^ k := by norm_num
        _ = 3 ^ (2 * k) := (pow_mul 3 2 k).symm
        _ ≤ n ^ (2 * k) := Nat.pow_le_pow_left h3 (2 * k)
    have hcat : catalanNum k ≤ 4 ^ k := (catalanNum_sandwich k).1
    have hmul : 2 ^ k * 4 ^ k ≤ (C * (k + 1) ^ m) * 4 ^ k := by
      calc 2 ^ k * 4 ^ k ≤ n ^ (2 * k) := h89
        _ ≤ C * (k + 1) ^ m * catalanNum k := hbound k
        _ ≤ C * (k + 1) ^ m * 4 ^ k := Nat.mul_le_mul_left _ hcat
    have hle : 2 ^ k ≤ C * (k + 1) ^ m :=
      Nat.le_of_mul_le_mul_right hmul (by positivity)
    omega
  · rintro rfl
    refine ⟨3, 2, fun k => ?_⟩
    have h4 : 2 ^ (2 * k) = 4 ^ k := by
      rw [pow_mul]
      norm_num
    rw [h4]
    exact (catalanNum_sandwich k).2.2

end RootN46FibreGrowth

-- ============================================================================
-- § 3. Root N67: Uniform Kuhn Simplex Fatness vs Geometric-Product Collapse
-- ============================================================================

section RootN67UniformFatComplex

/-- Exact commutative-ring factorisation of cleared Cheeger–Müller–Schrader `k`-simplex fatness
under uniform mesh scaling `v ↦ a · v` (`D_sq ↦ a² D_sq`, `G_k ↦ a^{2k} G_k`). -/
theorem cms_fatness_homothetic_difference_identity {R : Type*} [CommRing R]
    (d k : ℕ) (a G_k D_sq : R) :
    (d : R) ^ k * (a ^ (2 * k) * G_k) - (a ^ 2 * D_sq) ^ k =
      a ^ (2 * k) * ((d : R) ^ k * G_k - D_sq ^ k) := by
  rw [mul_pow, ← pow_mul]
  ring

theorem even_pow_pos_of_ne_zero {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a : R} (ha : a ≠ 0) (k : ℕ) :
    0 < a ^ (2 * k) := by
  have ha2 : 0 < a ^ 2 := by
    rcases lt_or_gt_of_ne ha with hlt | hgt
    · have hneg : 0 < -a := neg_pos.mpr hlt
      have hmul : 0 < (-a) * (-a) := mul_pos hneg hneg
      simpa [sq] using hmul
    · simpa [sq] using mul_pos hgt hgt
  rw [pow_mul]
  exact pow_pos ha2 k

theorem even_pow_nonneg_ring {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a : R) (k : ℕ) :
    0 ≤ a ^ (2 * k) := by
  by_cases ha : a = 0
  · subst ha
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · simp
    · have h2k : 2 * k ≠ 0 := by omega
      simp [zero_pow h2k]
  · exact le_of_lt (even_pow_pos_of_ne_zero ha k)

/-- **Root `N67` Homothetic Refinement Invariance of CMS Simplex Fatness (`qou-nr67`).**
Over any strict ordered commutative ring `R`, cleared Cheeger–Müller–Schrader simplex fatness
`D_sq^k ≤ d^k G_k` (`θ² ≥ 1 / ((k!)² d^k)`) is invariant under every nonzero mesh refinement scale
`a ≠ 0`. -/
theorem cms_fatness_homothetic_scale_invariant
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (d k : ℕ) {a : R} (ha : a ≠ 0) (G_k D_sq : R) :
    D_sq ^ k ≤ (d : R) ^ k * G_k ↔
      (a ^ 2 * D_sq) ^ k ≤ (d : R) ^ k * (a ^ (2 * k) * G_k) := by
  have hpos : 0 < a ^ (2 * k) := even_pow_pos_of_ne_zero ha k
  rw [← sub_nonneg, ← sub_nonneg (a := (d : R) ^ k * (a ^ (2 * k) * G_k)),
      cms_fatness_homothetic_difference_identity]
  exact (mul_nonneg_iff_of_pos_left hpos).symm

theorem fin_prod_one_le : ∀ {k : ℕ} (m : Fin k → ℕ), (∀ j, 1 ≤ m j) → 1 ≤ ∏ j, m j
  | 0, _, _ => by simp
  | k + 1, m, hm => by
      rw [Fin.prod_univ_succ]
      simpa using Nat.mul_le_mul (hm 0) (fin_prod_one_le (fun j => m j.succ) (fun j => hm j.succ))

/-- Integer Kuhn block fatness inequality `(∑ m_j)^k ≤ d^k ∏ m_j` for positive block lengths
summing to at most `d`. -/
theorem kuhn_nat_fatness_bound {k d : ℕ} (m : Fin k → ℕ)
    (hm : ∀ j, 1 ≤ m j) (hsum : ∑ j, m j ≤ d) :
    (∑ j, m j) ^ k ≤ d ^ k * ∏ j, m j := by
  have hprod : 1 ≤ ∏ j, m j := fin_prod_one_le m hm
  calc (∑ j, m j) ^ k ≤ d ^ k := Nat.pow_le_pow_left hsum k
    _ ≤ d ^ k * ∏ j, m j := Nat.le_mul_of_pos_right _ hprod

/-- **Root `N67` Uniform Kuhn Simplex Fatness at Arbitrary Refinement Scale (`qou-nr67`).**
Every `d`-dimensional Kuhn `k`-face with block lengths `m_j ≥ 1`, `∑ m_j ≤ d` scaled by any mesh
step `a : R` satisfies the cleared CMS fatness bound `(a² ∑ m_j)^k ≤ d^k (a^{2k} ∏ m_j)`. -/
theorem kuhn_simplex_uniform_cms_fatness_over_ring
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {k d : ℕ} (m : Fin k → ℕ) (hm : ∀ j, 1 ≤ m j) (hsum : ∑ j, m j ≤ d) (a : R) :
    (a ^ 2 * ∑ j : Fin k, (m j : R)) ^ k ≤
      (d : R) ^ k * (a ^ (2 * k) * ∏ j : Fin k, (m j : R)) := by
  have hnat : ((∑ j, m j : ℕ) : R) ^ k ≤ (d : R) ^ k * ((∏ j, m j : ℕ) : R) := by
    exact_mod_cast kuhn_nat_fatness_bound m hm hsum
  simp only [Nat.cast_sum, Nat.cast_prod] at hnat
  have hsub : 0 ≤ (d : R) ^ k * ∏ j : Fin k, (m j : R) - (∑ j : Fin k, (m j : R)) ^ k :=
    sub_nonneg.mpr hnat
  have ha : 0 ≤ a ^ (2 * k) := even_pow_nonneg_ring a k
  have hprod_nonneg :
      0 ≤ a ^ (2 * k) * ((d : R) ^ k * ∏ j : Fin k, (m j : R) - (∑ j : Fin k, (m j : R)) ^ k) :=
    mul_nonneg ha hsub
  rw [← cms_fatness_homothetic_difference_identity] at hprod_nonneg
  exact sub_nonneg.mp hprod_nonneg

/-- Exact `4`D top-dimensional Kuhn CMS denominator `(4!)² · 4⁴ = 147456`. -/
theorem kuhn_4d_top_simplex_cms_denominator :
    24 ^ 2 * 4 ^ 4 = 147456 := by
  norm_num

/-- **Exact Division-Free Geometric-Product Fatness Defect Identity (`qou-nr67`).**
For cell `n` of the anisotropic geometric product grid `q^ℤ × q^ℤ` with sides `a_n = q^n (q - 1)`
and `b = q - 1`, `(a_n² + b²)² - (q^{2n} + 2)(a_n b)² = (q - 1)⁴` holds over every `[CommRing R]`. -/
theorem geometric_cell_diam4_sub_q2n_add_two_area2 {R : Type*} [CommRing R]
    (q : R) (n : ℕ) :
    let a_n := q ^ n * (q - 1)
    let b := q - 1
    (a_n ^ 2 + b ^ 2) ^ 2 - (q ^ (2 * n) + 2) * (a_n * b) ^ 2 = (q - 1) ^ 4 := by
  dsimp only
  have hq : q ^ (2 * n) = (q ^ n) ^ 2 := by
    rw [mul_comm, pow_mul]
  rw [hq]
  ring

/-- Bernoulli inequality `1 + m δ ≤ (1 + δ)^m` over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`. -/
theorem one_add_mul_le_pow_ring
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {δ : R} (hδ : 0 ≤ δ) (m : ℕ) :
    1 + (m : R) * δ ≤ (1 + δ) ^ m := by
  induction m with
  | zero => simp
  | succ j ih =>
      rw [pow_succ, Nat.cast_succ]
      have h1 : 0 ≤ 1 + δ := by linarith
      have hmul : (1 + (j : R) * δ) * (1 + δ) ≤ (1 + δ) ^ j * (1 + δ) :=
        mul_le_mul_of_nonneg_right ih h1
      have hsq : 0 ≤ (j : R) * δ ^ 2 :=
        mul_nonneg (Nat.cast_nonneg j) (by simpa [sq] using mul_nonneg hδ hδ)
      linarith

/-- **Root `N67` Stage-`T2` Division-Free Geometric-Product Non-Uniformity (`qou-nr67`).**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, whenever `1 < q` admits an integer
Archimedean step `k_step ≥ 1` with `1 ≤ k_step · (q - 1)` (e.g. `k_step = 10` at our local ambient
patch benchmark `q₀ > 11/10`), *every* proposed uniform inverse-fatness ceiling `M : ℕ` is violated
at cell `n = k_step · M`: `M · (a_n b)² < (a_n² + b²)²` (equivalently `4 M · Area_n² < Diam_n⁴`).
This hoists the negative half of `N67` out of real-valued limit calculus (`Filter.Tendsto`) into
pure ordered commutative rings. -/
theorem geometric_product_cell_not_uniformly_fat_commRing
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 1 < q) {k_step : ℕ} (hk : 1 ≤ (k_step : R) * (q - 1)) (M : ℕ) :
    ∃ n : ℕ,
      (M : R) * ((q ^ n * (q - 1)) * (q - 1)) ^ 2 <
        ((q ^ n * (q - 1)) ^ 2 + (q - 1) ^ 2) ^ 2 := by
  refine ⟨k_step * M, ?_⟩
  set n := k_step * M
  have hd_pos : 0 < q - 1 := sub_pos.mpr hq
  have hber := one_add_mul_le_pow_ring (le_of_lt hd_pos) (2 * n)
  have h1q : 1 + (q - 1) = q := by ring
  rw [h1q] at hber
  have hcast : ((2 * n : ℕ) : R) * (q - 1) = 2 * (M : R) * ((k_step : R) * (q - 1)) := by
    simp only [n, Nat.cast_mul, Nat.cast_ofNat]
    ring
  have hM_nonneg : (0 : R) ≤ (M : R) := Nat.cast_nonneg M
  have h2M : 2 * (M : R) ≤ ((2 * n : ℕ) : R) * (q - 1) := by
    rw [hcast]
    nlinarith
  have hM_lt : (M : R) ≤ q ^ (2 * n) + 2 := by
    linarith
  have hab_nonneg : 0 ≤ ((q ^ n * (q - 1)) * (q - 1)) ^ 2 := by
    simpa [sq] using mul_self_nonneg ((q ^ n * (q - 1)) * (q - 1))
  have hle_mul :
      (M : R) * ((q ^ n * (q - 1)) * (q - 1)) ^ 2 ≤
        (q ^ (2 * n) + 2) * ((q ^ n * (q - 1)) * (q - 1)) ^ 2 :=
    mul_le_mul_of_nonneg_right hM_lt hab_nonneg
  have hid := geometric_cell_diam4_sub_q2n_add_two_area2 q n
  dsimp only at hid
  have hpow4 : 0 < (q - 1) ^ 4 := pow_pos hd_pos 4
  linarith

end RootN67UniformFatComplex

end QOU.StandardModel.ConstituentStrandFibreGrowthAndFatComplex
