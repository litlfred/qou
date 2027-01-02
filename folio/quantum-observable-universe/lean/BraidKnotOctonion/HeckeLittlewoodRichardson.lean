import BraidKnotOctonion.HeckeCharacterBaseChange
import BraidKnotOctonion.HeckeCharacterTable
import BraidKnotOctonion.HeckeParabolicCharacter
import BraidKnotOctonion.SchurProduct
import Mathlib.RingTheory.TensorProduct.Basic
import MathlibExt.CommutingUnitFamilies
import MathlibExt.EndSemisimpleGeneral

set_option backward.isDefEq.respectTransparency false

/-!
# The Littlewood–Richardson rule for Hecke algebras

LaTeX label: `prop:lr-coefficient-hecke`.

Place `H_{n₁}(q)` on the first `n₁` strands and `H_{n₂}(q)` on the last `n₂` strands of `H_n(q)`,
`n = n₁ + n₂`. Then

`χ^λ(a ⊗ b) = ∑_{μ ⊢ n₁, ν ⊢ n₂} c^λ_{μν} χ^μ(a) χ^ν(b)`,

where `c^λ_{μν}` is the number of Littlewood–Richardson tableaux of shape `λ/μ` and content `ν`.

* `character_word_append`: the identity for products of distinct generators, over any commutative
  ring in which `q` and the `1 − q^m`, `m ≠ 0`, are units.
* `heckeChar_pair`: the identity for all `a`, `b`, over any field, `q` not a root of unity.
* `pairMult_eq_lrCoeff`: over a field of characteristic zero (`q` not a root of unity,
  `n₁, n₂ ≥ 1`), `c^λ_{μν}` is the multiplicity of `V_μ ⊗ V_ν` in the restriction of `V_λ`.
* `lr_coefficient_hecke`: full bundled proposition `prop:lr-coefficient-hecke` over any field of
  characteristic zero for `q = 1 ∨ NotRootOfUnity q`, general `n₁, n₂ : ℕ`, including
  semisimplicity, `H_{n₁}(q) ⊗ H_{n₂}(q)`-equivariant module restriction, character restriction,
  multiplicity equality, Yamanouchi skew-tableau characterization, and both vanishing clauses.

Proof. By the Frobenius formula, `∑_λ χ^λ(w) s_λ` is a product with one factor for each block of
the word `w`. So for words `w₁`, `w₂` placed side by side it is
`(∑_μ χ^μ(w₁) s_μ)(∑_ν χ^ν(w₂) s_ν)`. Expand `s_μ s_ν` by the Littlewood–Richardson rule for Schur
polynomials and compare coefficients of `s_λ`. The multiplicities satisfy the same identity, and the
character tables on such words are invertible, so the multiplicities are the `c^λ_{μν}`.

-- Ref: [macdonald1995] I.9; [ram1991] Thm. 4.14; [geckpfeiffer2000] Ch. 9.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HeckeLR

open scoped TensorProduct
open Finset QOU.Mathlib QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.HeckeFrobenius
open QOU.SchurWeyl hiding cycleWord heckeChar
open QOU.SchurWeyl.HeckeDeltaQ QOU.SchurWeyl.HeckeParabolic QOU.Mathlib.RSSYTSchur
open QOU.Mathlib.SchurProduct LittlewoodRichardson QOU.SchurWeyl.Hecke
open QOU.SchurWeyl.HeckeInclusion

section Ring

variable {R : Type*} [CommRing R] {q : R} (qi : R)

theorem hom_ext {m : ℕ} {B : Type*} [Ring B] [Algebra R B] (φ ψ : Hecke R q qi m →ₐ[R] B)
    (h : ∀ i, φ (Hecke.σ R q qi m i) = ψ (Hecke.σ R q qi m i)) : φ = ψ := by
  refine RingQuot.ringQuot_ext' _ _ _ (FreeAlgebra.hom_ext (funext fun i => ?_))
  exact h i

theorem heckeIncl_blockIncl {m M : ℕ} (o : ℕ) (h : o + m ≤ M) (a : Hecke R q qi m) :
    heckeIncl R q qi M (blockIncl q qi o h a) = blockIncl q qi o (h.trans (Nat.le_succ M)) a := by
  refine congrArg (fun φ : Hecke R q qi m →ₐ[R] _ => φ a)
    (hom_ext qi ((heckeIncl R q qi M).comp (blockIncl q qi o h)) _ fun i => ?_)
  rw [AlgHom.comp_apply, blockIncl_σ, blockIncl_σ, heckeIncl_σ]
  rfl

theorem blockIncl_heckeIncl {m M : ℕ} (o : ℕ) (h : o + (m + 1) ≤ M) (a : Hecke R q qi m) :
    blockIncl q qi o h (heckeIncl R q qi m a) = blockIncl q qi o (by omega) a := by
  refine congrArg (fun φ : Hecke R q qi m →ₐ[R] _ => φ a)
    (hom_ext qi ((blockIncl q qi o h).comp (heckeIncl R q qi m)) _ fun i => ?_)
  rw [AlgHom.comp_apply, heckeIncl_σ, blockIncl_σ, blockIncl_σ]
  rfl

theorem blockIncl_self {m : ℕ} (a : Hecke R q qi m) : blockIncl q qi 0 (by omega) a = a := by
  refine congrArg (fun φ : Hecke R q qi m →ₐ[R] _ => φ a)
    (hom_ext qi (blockIncl q qi 0 (by omega)) (AlgHom.id R _) fun i => ?_)
  rw [blockIncl_σ]
  simp

/-- A product of generators that leaves out `σ_m` splits into the factors on either side. -/
theorem word_split (b : ℕ → Bool) (m : ℕ) (hb : b m = false) (j : ℕ) :
    word q qi (fun _ => false) b (m + 1 + j) =
      blockIncl q qi 0 (by omega) (word q qi (fun _ => false) b m) *
        blockIncl q qi (m + 1) le_rfl (word q qi (fun _ => false) (fun i => b (m + 1 + i)) j) := by
  induction j with
  | zero =>
    show heckeIncl R q qi m _ * nextGen qi m (b m) = _
    rw [hb]
    simp only [nextGen, word, map_one, mul_one, Bool.false_eq_true, if_false]
    conv_lhs => rw [← blockIncl_self qi (word q qi (fun _ => false) b m), heckeIncl_blockIncl]
  | succ j ih =>
    show heckeIncl R q qi (m + 1 + j) (word q qi (fun _ => false) b (m + 1 + j)) *
      nextGen qi (m + 1 + j) (b (m + 1 + j)) = _ * blockIncl q qi (m + 1) _
        (heckeIncl R q qi j (word q qi (fun _ => false) (fun i => b (m + 1 + i)) j) *
          nextGen qi j (b (m + 1 + j)))
    rw [ih, map_mul, map_mul, heckeIncl_blockIncl, heckeIncl_blockIncl, blockIncl_heckeIncl, mul_assoc]
    congr 2
    unfold nextGen
    split_ifs
    · rw [blockIncl_σ]; rfl
    · rw [map_one]

theorem word_congr {b b' : ℕ → Bool} (n : ℕ) (h : ∀ i < n, b i = b' i) :
    word q qi (fun _ => false) b n = word q qi (fun _ => false) b' n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [word, h n (by omega), ih fun i hi => h i (by omega)]

theorem size_append (l l' : List ℕ) : size (l ++ l') = size l + size l' := by simp [size]

theorem size_cons (m : ℕ) (l : List ℕ) : size (m :: l) = m + 1 + size l := by simp [size]

theorem bits_append_lt (l l' : List ℕ) (i : ℕ) (h : i + 1 < size l') :
    bits (l ++ l') i = bits l' i := by
  induction l with
  | nil => rfl
  | cons m l ih => rw [List.cons_append, bits, size_append, if_pos (by omega), ih]

theorem bits_append_ge (l l' : List ℕ) (i : ℕ) (h : l ≠ []) :
    bits (l ++ l') (size l' + i) = bits l i := by
  induction l with
  | nil => exact absurd rfl h
  | cons m l ih =>
    rw [List.cons_append, bits, bits, size_append]
    by_cases hi : i + 1 < size l
    · rw [if_pos (by omega), if_pos hi, ih (by rintro rfl; simp [size] at hi)]
    · rw [if_neg (by omega), if_neg hi]
      exact decide_eq_decide.2 (by omega)

theorem bits_append_eq (l l' : List ℕ) (i : ℕ) (h : l ≠ []) (hi : i + 1 = size l') :
    bits (l ++ l') i = false := by
  induction l with
  | nil => exact absurd rfl h
  | cons m l ih =>
    rw [List.cons_append, bits, size_append]
    cases l with
    | nil =>
      have h0 : size [] = 0 := rfl
      rw [h0, if_neg (by omega)]
      exact decide_eq_false (by omega)
    | cons m' l => rw [if_pos (by rw [size_cons]; omega), ih (by simp)]

/-- Words side by side are the word of the joined block list. -/
theorem blockIncl_word_mul (l l' : List ℕ) (m m' : ℕ) (hl : size l = m + 1) (hl' : size l' = m' + 1) :
    blockIncl q qi 0 (by omega) (word q qi (fun _ => false) (bits l) m) *
        blockIncl q qi (m + 1) le_rfl (word q qi (fun _ => false) (bits l') m') =
      word q qi (fun _ => false) (bits (l' ++ l)) (m + 1 + m') := by
  have h0 : l' ≠ [] := by rintro rfl; simp [size] at hl'
  rw [word_split qi _ m (bits_append_eq l' l m h0 hl.symm),
    word_congr qi (b := bits (l' ++ l)) m fun i hi => bits_append_lt l' l i (by omega),
    word_congr qi (b := fun i => bits (l' ++ l) (m + 1 + i)) (b' := bits l') m' fun i _ => by
      simp only [← hl]; exact bits_append_ge l' l i h0]

variable (hqi : q * qi = 1) (hq : GenericUnits q)

/-- The Frobenius formula in `N` variables, summed over partitions. -/
theorem frobenius_partition (N n : ℕ) (l : List ℕ) (hl : size l = n + 1) :
    ∑ lam : Nat.Partition (n + 1), MvPolynomial.C (character qi hqi hq n (partitionShape_card_succ lam)
        (word q qi (fun _ => false) (bits l) n)) *
          bsum (partitionShape lam) N (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) =
      (l.map (ramX q qi N)).prod := by
  have h := frobenius_formula_X qi hqi hq N (fun _ => false) (bits l) n
  rw [runProd_blocks _ _ _ l n hl, ← Equiv.sum_comp (partitionShapeEquiv (n + 1))] at h
  exact h

/-- **Characters of words side by side**: `χ^λ(w ⊗ w') = ∑ c^λ_{μν} χ^μ(w) χ^ν(w')`. -/
theorem character_word_append (l l' : List ℕ) (m m' : ℕ) (hl : size l = m + 1)
    (hl' : size l' = m' + 1) (lam : Nat.Partition (m + 1 + m' + 1)) :
    character qi hqi hq (m + 1 + m') (partitionShape_card_succ lam)
        (word q qi (fun _ => false) (bits (l' ++ l)) (m + 1 + m')) =
      ∑ mu : Nat.Partition (m + 1), ∑ nu : Nat.Partition (m' + 1),
        (lrCoeff (partitionShape mu) (partitionShape nu) (partitionShape lam) : R) *
          (character qi hqi hq m (partitionShape_card_succ mu) (word q qi (fun _ => false) (bits l) m) *
            character qi hqi hq m' (partitionShape_card_succ nu)
              (word q qi (fun _ => false) (bits l') m')) := by
  have h1 := frobenius_partition qi hqi hq (m + 1 + m' + 1) (m + 1 + m') (l' ++ l) (by rw [size_append]; omega)
  rw [List.map_append, List.prod_append, ← frobenius_partition qi hqi hq (m + 1 + m' + 1) m l hl,
    ← frobenius_partition qi hqi hq (m + 1 + m' + 1) m' l' hl', mul_comm, sum_mul_sum] at h1
  refine congrFun (a := lam) (schurMap_injective (m + 1 + m')
    (a₁ := fun lam => character qi hqi hq (m + 1 + m') (partitionShape_card_succ lam)
      (word q qi (fun _ => false) (bits (l' ++ l)) (m + 1 + m')))
    (a₂ := fun lam => ∑ mu : Nat.Partition (m + 1), ∑ nu : Nat.Partition (m' + 1),
        (lrCoeff (partitionShape mu) (partitionShape nu) (partitionShape lam) : R) *
          (character qi hqi hq m (partitionShape_card_succ mu) (word q qi (fun _ => false) (bits l) m) *
            character qi hqi hq m' (partitionShape_card_succ nu)
              (word q qi (fun _ => false) (bits l') m'))) ?_)
  rw [schurMap, Fintype.linearCombination_apply, Fintype.linearCombination_apply]
  simp only [MvPolynomial.smul_eq_C_mul]
  rw [h1]
  simp only [map_sum, sum_mul]
  symm
  rw [sum_comm]
  refine sum_congr rfl fun mu _ => ?_
  rw [sum_comm]
  refine sum_congr rfl fun nu _ => ?_
  have h2 := bsum_mul_bsum (MvPolynomial.X : Fin (m + 1 + m' + 1) → MvPolynomial (Fin (m + 1 + m' + 1)) R) (partitionShape mu)
    (partitionShape nu) ((partitionShape_card_succ mu).le.trans (by omega))
    ((partitionShape_card_succ nu).le.trans (by omega))
  rw [mul_mul_mul_comm, h2, mul_sum]
  have h3 : (partitionShape mu).cells.card + (partitionShape nu).cells.card = (m + 1 + m' + 1) := by
    rw [partitionShape_card_succ, partitionShape_card_succ]; omega
  rw [h3, ← Equiv.sum_comp (partitionShapeEquiv (m + 1 + m' + 1))]
  refine sum_congr rfl fun lam _ => ?_
  show _ = _ * ((lrCoeff _ _ (partitionShape lam) : MvPolynomial (Fin (m + 1 + m' + 1)) R) *
    bsum (partitionShape lam) (m + 1 + m' + 1) _)
  simp only [map_mul, map_natCast]
  ring

/-- Coefficients of products of characters are determined by the values on cycle-type words. -/
theorem weights_pair_eq_zero (m m' : ℕ) (d : Nat.Partition (m + 1) → Nat.Partition (m' + 1) → R)
    (h : ∀ α β, ∑ mu, ∑ nu, d mu nu *
      (character qi hqi hq m (partitionShape_card_succ mu) (HeckeDeltaQ.cycleWord qi m α) *
        character qi hqi hq m' (partitionShape_card_succ nu) (HeckeDeltaQ.cycleWord qi m' β)) = 0) :
    ∀ mu nu, d mu nu = 0 := by
  have h1 : ∀ (n : ℕ) (y : Nat.Partition (n + 1) → R), (∀ α, ∑ lam, y lam *
      character qi hqi hq n (partitionShape_card_succ lam) (HeckeDeltaQ.cycleWord qi n α) = 0) → y = 0 :=
    fun n y hy => (existsUnique_weights qi hqi hq n fun _ => 0).unique hy (by simp)
  have h2 : ∀ β mu, ∑ nu, d mu nu *
      character qi hqi hq m' (partitionShape_card_succ nu) (HeckeDeltaQ.cycleWord qi m' β) = 0 := fun β =>
    congrFun (h1 m _ fun α => by
      rw [← h α β]
      refine sum_congr rfl fun mu _ => ?_
      rw [sum_mul]
      exact sum_congr rfl fun nu _ => by ring)
  exact fun mu => congrFun (h1 m' (d mu) fun β => h2 β mu)

end Ring

section GeneralN

/-- When `μ ≤ λ`, `lrCoeff μ ν λ` counts the Littlewood–Richardson skew tableaux `IsLRTableau μ ν λ`
of shape `λ / μ` and content `ν` whose reverse-reading word is Yamanouchi. -/
theorem lrCoeff_eq_card_of_le {mu nu lam : YoungDiagram} (h : mu ≤ lam) :
    lrCoeff mu nu lam = (Finset.univ.filter (IsLRTableau mu nu lam)).card := by
  simp [lrCoeff, YoungDiagram.cells_subset_iff.mpr h]

/-- `c^λ_{μν} = 0` if `μ ⊄ λ` or `|λ| - |μ| ≠ |ν|`. -/
theorem lrCoeff_eq_zero_of_not_le_or_sub_ne (mu nu lam : YoungDiagram)
    (h : ¬ mu ≤ lam ∨ (lam.card : ℤ) - (mu.card : ℤ) ≠ (nu.card : ℤ)) :
    lrCoeff mu nu lam = 0 := by
  rcases h with hle | hcard
  · exact lrCoeff_eq_zero_of_not_le hle
  · by_contra hne
    have hc := card_eq_of_lrCoeff_ne_zero hne
    omega

/-- `c^λ_{μν} = 0` if `|λ| ≠ |μ| + |ν|`. -/
theorem lrCoeff_eq_zero_of_card_ne (mu nu lam : YoungDiagram)
    (h : lam.card ≠ mu.card + nu.card) : lrCoeff mu nu lam = 0 := by
  by_contra hne
  exact h (card_eq_of_lrCoeff_ne_zero hne)

/-- `c^μ_{μ ∅} = 1`. -/
theorem lrCoeff_empty_right_self (mu : YoungDiagram) : lrCoeff mu ⊥ mu = 1 := by
  let _ : DecidableEq YoungDiagram :=
    fun a b => decidable_of_iff (a.cells = b.cells) YoungDiagram.ext_iff.symm
  simpa using lrCoeff_bot_right mu mu

/-- `c^λ_{μ ∅} = 0` for `λ ≠ μ`. -/
theorem lrCoeff_empty_right_of_ne {mu lam : YoungDiagram} (h : lam ≠ mu) :
    lrCoeff mu ⊥ lam = 0 := by
  let _ : DecidableEq YoungDiagram :=
    fun a b => decidable_of_iff (a.cells = b.cells) YoungDiagram.ext_iff.symm
  simpa [h] using lrCoeff_bot_right mu lam

/-- The unique empty partition `∅ ⊢ 0`. -/
def partZero : Nat.Partition 0 := ⟨0, fun {_} h => by simp at h, by simp⟩

/-- Every partition of `0` has empty Young diagram `⊥`. -/
theorem partitionShape_zero (p : Nat.Partition 0) : partitionShape p = ⊥ := by
  apply YoungDiagram.ext
  rw [Finset.card_eq_zero.mp (QOU.Mathlib.partitionShape_card p), YoungDiagram.cells_bot]

instance instUniquePartitionZero : Unique (Nat.Partition 0) where
  default := partZero
  uniq a := QOU.Mathlib.partitionShape_injective
    ((partitionShape_zero a).trans (partitionShape_zero partZero).symm)

/-- The unique empty standard Young tableau of a partition of `0`. -/
def baseTabZero (p : Nat.Partition 0) : StandardYoungTableau (partitionShape p) :=
  ⟨SemistandardYoungTableau.highestWeight (partitionShape p), by
    have hc : (partitionShape p).cells = ∅ :=
      Finset.card_eq_zero.mp (QOU.Mathlib.partitionShape_card p)
    rw [QOU.Mathlib.partitionShape_card p, hc, Finset.coe_empty, Set.Icc_eq_empty (by decide)]
    exact Set.bijOn_empty _⟩

instance instUniqueSYTZero (p : Nat.Partition 0) :
    Unique (StandardYoungTableau (partitionShape p)) where
  default := baseTabZero p
  uniq T := StandardYoungTableau.encode_injective (funext fun c => by
    have hpos : 0 < (partitionShape p).cells.card := Finset.card_pos.mpr ⟨c.1, c.2⟩
    have hzero : (partitionShape p).cells.card = 0 := QOU.Mathlib.partitionShape_card p
    omega)

/-- The `n`-strand Iwahori–Hecke algebra `H_n(R, q)`: `R` for `n = 0` (`S_0 = {1}`), and
`Hecke R q qi m` (generated by `σ_0, …, σ_{m-1}` on `m + 1` strands) for `n = m + 1`. -/
def HeckeN (R : Type*) [CommRing R] (q qi : R) : ℕ → Type _
  | 0 => R
  | m + 1 => Hecke R q qi m

instance instRingHeckeN (R : Type*) [CommRing R] (q qi : R) : ∀ n, Ring (HeckeN R q qi n)
  | 0 => inferInstanceAs (Ring R)
  | _ + 1 => inferInstanceAs (Ring (Hecke R q qi _))

instance instAlgebraHeckeN (R : Type*) [CommRing R] (q qi : R) : ∀ n, Algebra R (HeckeN R q qi n)
  | 0 => Algebra.id R
  | _ + 1 => inferInstanceAs (Algebra R (Hecke R q qi _))

/-- The free module `V_λ` on standard Young tableaux of shape `λ ⊢ n`. -/
abbrev TableauVec (R : Type*) (n : ℕ) (lam : Nat.Partition n) : Type _ :=
  StandardYoungTableau (partitionShape lam) → R

/-- A Wedderburn splitting `H_n(R, q) ≃ₐ[R] ∏_{λ ⊢ n} End_R(V_λ)` for general `n : ℕ`. -/
abbrev SplittingN (R : Type*) [CommRing R] (q qi : R) (n : ℕ) : Type _ :=
  HeckeN R q qi n ≃ₐ[R] ∀ lam : Nat.Partition n, Module.End R (TableauVec R n lam)

/-- Jucys–Murphy content compatibility of a general-`n` Wedderburn splitting. -/
def ByContentsN {R : Type*} [CommRing R] {q qi : R} :
    ∀ {n : ℕ}, SplittingN R q qi n → Prop
  | 0, _ => True
  | _ + 1, e => CharTableRing.ByContents e

/-- Chosen base standard Young tableau for every `n : ℕ` and `λ ⊢ n`. -/
noncomputable def baseTabN : ∀ (n : ℕ) (lam : Nat.Partition n),
    StandardYoungTableau (partitionShape lam)
  | 0, lam => baseTabZero lam
  | m + 1, lam => QuantumGL.baseTab m lam

/-- Canonical Wedderburn splitting of `H_0(R, q) = R` on the unique partition `∅ ⊢ 0`. -/
def splitZero (R : Type*) [CommRing R] (q qi : R) : SplittingN R q qi 0 where
  toFun := algebraMap R (∀ lam : Nat.Partition 0, Module.End R (TableauVec R 0 lam))
  invFun X := X partZero (fun _ => 1) (baseTabZero partZero)
  left_inv (r : R) := by
    change (r • (1 : Module.End R (TableauVec R 0 partZero)))
      (fun _ => 1) (baseTabZero partZero) = r
    simp
  right_inv X := by
    funext lam
    obtain rfl : lam = partZero := Subsingleton.elim _ _
    refine LinearMap.ext fun v => funext fun t => ?_
    obtain rfl : t = baseTabZero partZero := Subsingleton.elim _ _
    have hv : v = v (baseTabZero partZero) • (fun _ => (1 : R)) := by
      funext s
      obtain rfl : s = baseTabZero partZero := Subsingleton.elim _ _
      simp
    change (X partZero (fun _ => 1) (baseTabZero partZero) •
      (1 : Module.End R (TableauVec R 0 partZero))) v (baseTabZero partZero) =
      X partZero v (baseTabZero partZero)
    conv_rhs => rw [hv]
    rw [map_smul]
    simp [mul_comm]
  map_mul' := map_mul _
  map_add' := map_add _
  commutes' _ := rfl

/-- Over any commutative ring where `q * qi = 1` and `[1]_q, …, [n]_q` are units, `H_n(R, q)`
admits a content-compatible Wedderburn splitting for every `n : ℕ` (including `n = 0`). -/
theorem exists_splittingN_ring {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1) (n : ℕ)
    (hN : ∀ k, 1 ≤ k → k ≤ n → IsUnit (∑ i ∈ range k, q ^ (2 * i))) :
    ∃ e : SplittingN R q qi n, ByContentsN e := by
  cases n with
  | zero => exact ⟨splitZero R q qi, trivial⟩
  | succ m => exact HeckeSplit.exists_split_quantum_integers q qi hqi m hN

/-- Left parabolic subalgebra inclusion `H_{n₁}(R, q) →ₐ[R] H_N(R, q)` (`N = n₁ + n₂`),
acting on the first `n₁` strands. -/
def leftInclN {R : Type*} [CommRing R] (q qi : R) :
    ∀ (n₁ n₂ N : ℕ), N = n₁ + n₂ → (HeckeN R q qi n₁ →ₐ[R] HeckeN R q qi N)
  | 0, _, N, _ => Algebra.ofId R (HeckeN R q qi N)
  | _ + 1, _, 0, hN => absurd hN (by omega)
  | m + 1, _, M + 1, hN => blockIncl q qi 0 (show 0 + m ≤ M by omega)

/-- Right parabolic subalgebra inclusion `H_{n₂}(R, q) →ₐ[R] H_N(R, q)` (`N = n₁ + n₂`),
acting on the last `n₂` strands. -/
def rightInclN {R : Type*} [CommRing R] (q qi : R) :
    ∀ (n₁ n₂ N : ℕ), N = n₁ + n₂ → (HeckeN R q qi n₂ →ₐ[R] HeckeN R q qi N)
  | _, 0, N, _ => Algebra.ofId R (HeckeN R q qi N)
  | _, _ + 1, 0, hN => absurd hN (by omega)
  | n₁, m' + 1, M + 1, hN => blockIncl q qi n₁ (show n₁ + m' ≤ M by omega)

/-- The left and right parabolic subalgebras commute elementwise in `H_N(R, q)` (`N = n₁ + n₂`). -/
theorem commute_leftInclN_rightInclN {R : Type*} [CommRing R] (q qi : R)
    (n₁ n₂ N : ℕ) (hN : N = n₁ + n₂)
    (a : HeckeN R q qi n₁) (b : HeckeN R q qi n₂) :
    Commute (leftInclN q qi n₁ n₂ N hN a) (rightInclN q qi n₁ n₂ N hN b) := by
  cases n₁ with
  | zero =>
    let a₀ : R := a
    exact Algebra.commutes a₀ _
  | succ m =>
    cases n₂ with
    | zero =>
      let b₀ : R := b
      exact (Algebra.commutes b₀ _).symm
    | succ m' =>
      cases N with
      | zero => omega
      | succ M =>
        exact commute_blockIncl q qi (show 0 + m ≤ M by omega)
          (show m + 1 + m' ≤ M by omega) (by omega) a b

/-- The parabolic tensor-product inclusion `H_{n₁}(R, q) ⊗_R H_{n₂}(R, q) →ₐ[R] H_N(R, q)`
(`N = n₁ + n₂`). -/
def parabolicTensorInclN {R : Type*} [CommRing R] (q qi : R)
    (n₁ n₂ N : ℕ) (hN : N = n₁ + n₂) :
    HeckeN R q qi n₁ ⊗[R] HeckeN R q qi n₂ →ₐ[R] HeckeN R q qi N :=
  Algebra.TensorProduct.lift (leftInclN q qi n₁ n₂ N hN) (rightInclN q qi n₁ n₂ N hN)
    (commute_leftInclN_rightInclN q qi n₁ n₂ N hN)

/-- The character `χ^λ(x) = Tr(x | V_λ)` of block `λ ⊢ n` of a splitting of `H_n(R, q)`. -/
noncomputable def blockCharN {R : Type*} [CommRing R] {q qi : R} {n : ℕ}
    (e : SplittingN R q qi n) (lam : Nat.Partition n) : HeckeN R q qi n →ₗ[R] R :=
  LinearMap.trace R (TableauVec R n lam) ∘ₗ LinearMap.proj lam ∘ₗ e.toLinearMap

theorem blockCharN_apply {R : Type*} [CommRing R] {q qi : R} {n : ℕ}
    (e : SplittingN R q qi n) (lam : Nat.Partition n) (x : HeckeN R q qi n) :
    blockCharN e lam x = LinearMap.trace R (TableauVec R n lam) (e x lam) := rfl

theorem blockCharN_zero {R : Type*} [CommRing R] {q qi : R}
    (e : SplittingN R q qi 0) (lam : Nat.Partition 0) (r : HeckeN R q qi 0) :
    blockCharN e lam r = r := by
  have he : e r = algebraMap R _ r := e.commutes r
  rw [blockCharN_apply, he, Pi.algebraMap_apply, Algebra.algebraMap_eq_smul_one,
    map_smul, LinearMap.trace_one]
  rcases subsingleton_or_nontrivial R with _ | _
  · exact Subsingleton.elim _ _
  · rw [Module.finrank_fintype_fun_eq_card, Fintype.card_unique, Nat.cast_one, smul_eq_mul, mul_one]

theorem blockCharN_unit {R : Type*} [CommRing R] {q qi : R} {n : ℕ}
    (e : SplittingN R q qi n) (lam mu : Nat.Partition n)
    (s t : StandardYoungTableau (partitionShape mu)) :
    blockCharN e lam (MathlibExt.SymmetricCasimir.unit e mu s t) =
      if lam = mu ∧ s = t then 1 else 0 := by
  rw [blockCharN_apply, MathlibExt.SymmetricCasimir.unit, e.apply_symm_apply]
  rcases eq_or_ne lam mu with rfl | h
  · rw [Pi.single_eq_same, CharTableRing.trace_elem]; simp
  · rw [Pi.single_eq_of_ne h, map_zero]
    simp [h]

/-- The block representation `H_n(R, q) →ₐ[R] End_R(V_λ)` of a splitting at `λ ⊢ n`. -/
def repN {R : Type*} [CommRing R] {q qi : R} {n : ℕ}
    (e : SplittingN R q qi n) (lam : Nat.Partition n) :
    HeckeN R q qi n →ₐ[R] Module.End R (TableauVec R n lam) :=
  (Pi.evalAlgHom R _ lam).comp e.toAlgHom

/-- Left factor action of `H_{n₁}(R, q)` on `V_λ` (`λ ⊢ N`, `N = n₁ + n₂`). -/
def leftRepN {R : Type*} [CommRing R] {q qi : R} {n₁ n₂ N : ℕ}
    (e : SplittingN R q qi N) (hN : N = n₁ + n₂) (lam : Nat.Partition N) :
    HeckeN R q qi n₁ →ₐ[R] Module.End R (TableauVec R N lam) :=
  (repN e lam).comp (leftInclN q qi n₁ n₂ N hN)

/-- Right factor action of `H_{n₂}(R, q)` on `V_λ` (`λ ⊢ N`, `N = n₁ + n₂`). -/
def rightRepN {R : Type*} [CommRing R] {q qi : R} {n₁ n₂ N : ℕ}
    (e : SplittingN R q qi N) (hN : N = n₁ + n₂) (lam : Nat.Partition N) :
    HeckeN R q qi n₂ →ₐ[R] Module.End R (TableauVec R N lam) :=
  (repN e lam).comp (rightInclN q qi n₁ n₂ N hN)

/-- Restricted action of `H_{n₁}(R, q) ⊗_R H_{n₂}(R, q)` on `V_λ` (`λ ⊢ N`, `N = n₁ + n₂`). -/
def restrictedRepN {R : Type*} [CommRing R] {q qi : R} {n₁ n₂ N : ℕ}
    (e : SplittingN R q qi N) (hN : N = n₁ + n₂) (lam : Nat.Partition N) :
    HeckeN R q qi n₁ ⊗[R] HeckeN R q qi n₂ →ₐ[R] Module.End R (TableauVec R N lam) :=
  (repN e lam).comp (parabolicTensorInclN q qi n₁ n₂ N hN)

theorem commute_leftRepN_rightRepN {R : Type*} [CommRing R] {q qi : R} {n₁ n₂ N : ℕ}
    (e : SplittingN R q qi N) (hN : N = n₁ + n₂) (lam : Nat.Partition N)
    (a : HeckeN R q qi n₁) (b : HeckeN R q qi n₂) :
    Commute (leftRepN e hN lam a) (rightRepN e hN lam b) :=
  (commute_leftInclN_rightInclN q qi n₁ n₂ N hN a b).map (repN e lam)

/-- Matrix units of a split algebra `H_n(R, q)` pushed into `End_R(V)` along an algebra map `φ`. -/
noncomputable def pushedUnitsN {R : Type*} [CommRing R] {q qi : R} {n : ℕ}
    {V : Type*} [AddCommGroup V] [Module R V]
    (e : SplittingN R q qi n) (φ : HeckeN R q qi n →ₐ[R] Module.End R V)
    (mu : Nat.Partition n) (s t : StandardYoungTableau (partitionShape mu)) :
    Module.End R V :=
  φ (MathlibExt.SymmetricCasimir.unit e mu s t)

theorem isUnitFamily_pushedUnitsN {R : Type*} [CommRing R] {q qi : R} {n : ℕ}
    {V : Type*} [AddCommGroup V] [Module R V]
    (e : SplittingN R q qi n) (φ : HeckeN R q qi n →ₐ[R] Module.End R V) :
    Module.CommutingUnits.IsUnitFamily (pushedUnitsN e φ) where
  same mu k l p v := by
    simp only [pushedUnitsN, ← Module.End.mul_apply, ← map_mul,
      MathlibExt.SymmetricCasimir.unit_mul_unit]
  of_ne mu k l l' p h v := by
    have h0 : MathlibExt.SymmetricCasimir.unit e mu k l *
        MathlibExt.SymmetricCasimir.unit e mu l' p = 0 := by
      have hm := MathlibExt.SymmetricCasimir.unit_mul_mul e mu k l l' p 1
      rw [mul_one, map_one] at hm
      rw [hm]
      change ((Pi.single l' (1 : R) : TableauVec R n mu) l) •
        MathlibExt.SymmetricCasimir.unit e mu k p = 0
      rw [Pi.single_eq_of_ne h, zero_smul]
    simp only [pushedUnitsN, ← Module.End.mul_apply, ← map_mul, h0, map_zero,
      LinearMap.zero_apply]
  of_ne_block h k l k' l' v := by
    have h0 : MathlibExt.SymmetricCasimir.unit e _ k l *
        MathlibExt.SymmetricCasimir.unit e _ k' l' = 0 := by
      have hm := MathlibExt.SymmetricCasimir.unit_mul_mul_ne e h k l k' l' 1
      rwa [mul_one] at hm
    simp only [pushedUnitsN, ← Module.End.mul_apply, ← map_mul, h0, map_zero,
      LinearMap.zero_apply]
  sum_apply v := by
    have hs := congrArg (fun T : Module.End R V => T v)
      (congrArg φ (MathlibExt.SymmetricCasimir.sum_unit e))
    simpa [pushedUnitsN, map_sum, LinearMap.sum_apply] using hs

theorem mul_pushedUnitsN {R : Type*} [CommRing R] {q qi : R} {n : ℕ}
    {V : Type*} [AddCommGroup V] [Module R V]
    (e : SplittingN R q qi n) (φ : HeckeN R q qi n →ₐ[R] Module.End R V)
    (x : HeckeN R q qi n) (mu : Nat.Partition n)
    (k' p : StandardYoungTableau (partitionShape mu)) :
    φ x * pushedUnitsN e φ mu k' p =
      ∑ k, (e x mu (Pi.single k' 1) k) • pushedUnitsN e φ mu k p := by
  have hx : x * MathlibExt.SymmetricCasimir.unit e mu k' p =
      ∑ k, (e x mu (Pi.single k' 1) k) • MathlibExt.SymmetricCasimir.unit e mu k p := by
    conv_lhs => rw [← one_mul x, ← MathlibExt.SymmetricCasimir.sum_unit e]
    simp only [sum_mul]
    rw [sum_eq_single mu]
    · exact sum_congr rfl fun k _ => MathlibExt.SymmetricCasimir.unit_mul_mul e mu k k k' p x
    · intro nu _ hnu
      exact sum_eq_zero fun k _ =>
        MathlibExt.SymmetricCasimir.unit_mul_mul_ne e hnu k k k' p x
    · exact fun h => absurd (mem_univ mu) h
  simp only [pushedUnitsN, ← map_mul, hx, map_sum, map_smul]

/-- The multiplicity space `M^λ_{μν}` of `V_μ ⊠ V_ν` in `V_λ` (`N = n₁ + n₂`). -/
noncomputable def multSpaceN {R : Type*} [CommRing R] {q qi : R} {n₁ n₂ N : ℕ}
    (e : SplittingN R q qi N) (e₁ : SplittingN R q qi n₁) (e₂ : SplittingN R q qi n₂)
    (hN : N = n₁ + n₂) (lam : Nat.Partition N)
    (mu : Nat.Partition n₁) (nu : Nat.Partition n₂) :
    Submodule R (TableauVec R N lam) :=
  Module.CommutingUnits.M
    (pushedUnitsN e₁ (leftRepN e hN lam))
    (pushedUnitsN e₂ (rightRepN e hN lam))
    (baseTabN n₁) (baseTabN n₂) mu nu

/-- Explicit `R`-linear direct-sum isomorphism
`⨁_{μ ⊢ n₁, ν ⊢ n₂} (V_μ ⊠ V_ν ⊗ M^λ_{μν}) ≃ₗ[R] V_λ` for every `n₁, n₂ : ℕ` (`N = n₁ + n₂`). -/
noncomputable def branchedEquivN {R : Type*} [CommRing R] {q qi : R} {n₁ n₂ N : ℕ}
    (e : SplittingN R q qi N) (e₁ : SplittingN R q qi n₁) (e₂ : SplittingN R q qi n₂)
    (hN : N = n₁ + n₂) (lam : Nat.Partition N) :
    (∀ (mu : Nat.Partition n₁) (nu : Nat.Partition n₂),
      StandardYoungTableau (partitionShape mu) →
      StandardYoungTableau (partitionShape nu) →
      multSpaceN e e₁ e₂ hN lam mu nu) ≃ₗ[R] TableauVec R N lam :=
  Module.CommutingUnits.pairEquiv (baseTabN n₁) (baseTabN n₂)
    (isUnitFamily_pushedUnitsN e₁ _) (isUnitFamily_pushedUnitsN e₂ _)
    (fun _ _ _ _ _ _ => commute_leftRepN_rightRepN e hN lam _ _)

/-- The left factor `H_{n₁}(R, q)` acts on the `(μ, ν)` summand via `ρ_μ(a) ⊗ 1 ⊗ 1`. -/
theorem branchedEquivN_left {R : Type*} [CommRing R] {q qi : R} {n₁ n₂ N : ℕ}
    (e : SplittingN R q qi N) (e₁ : SplittingN R q qi n₁) (e₂ : SplittingN R q qi n₂)
    (hN : N = n₁ + n₂) (lam : Nat.Partition N) (a : HeckeN R q qi n₁)
    (f : ∀ (mu : Nat.Partition n₁) (nu : Nat.Partition n₂),
      StandardYoungTableau (partitionShape mu) →
      StandardYoungTableau (partitionShape nu) →
      multSpaceN e e₁ e₂ hN lam mu nu) :
    leftRepN e hN lam a (branchedEquivN e e₁ e₂ hN lam f) =
      branchedEquivN e e₁ e₂ hN lam (fun mu nu k l =>
        ∑ k', (e₁ a mu (Pi.single k' 1) k) • f mu nu k' l) :=
  Module.CommutingUnits.pairEquiv_left (baseTabN n₁) (baseTabN n₂) _ _ _ _ _
    (fun mu k' p => mul_pushedUnitsN e₁ _ a mu k' p) f

/-- The right factor `H_{n₂}(R, q)` acts on the `(μ, ν)` summand via `1 ⊗ ρ_ν(b) ⊗ 1`. -/
theorem branchedEquivN_right {R : Type*} [CommRing R] {q qi : R} {n₁ n₂ N : ℕ}
    (e : SplittingN R q qi N) (e₁ : SplittingN R q qi n₁) (e₂ : SplittingN R q qi n₂)
    (hN : N = n₁ + n₂) (lam : Nat.Partition N) (b : HeckeN R q qi n₂)
    (f : ∀ (mu : Nat.Partition n₁) (nu : Nat.Partition n₂),
      StandardYoungTableau (partitionShape mu) →
      StandardYoungTableau (partitionShape nu) →
      multSpaceN e e₁ e₂ hN lam mu nu) :
    rightRepN e hN lam b (branchedEquivN e e₁ e₂ hN lam f) =
      branchedEquivN e e₁ e₂ hN lam (fun mu nu k l =>
        ∑ l', (e₂ b nu (Pi.single l' 1) l) • f mu nu k l') :=
  Module.CommutingUnits.pairEquiv_right (baseTabN n₁) (baseTabN n₂) _ _ _ _ _
    (fun nu l' p => mul_pushedUnitsN e₂ _ b nu l' p)
    (fun _ _ _ => (commute_leftRepN_rightRepN e hN lam _ b).symm) f

/-- Pure tensors `a ⊗ b ∈ H_{n₁}(R, q) ⊗_R H_{n₂}(R, q)` act on the `(μ, ν)` summand via
`ρ_μ(a) ⊗ ρ_ν(b) ⊗ 1`. -/
theorem branchedEquivN_tmul {R : Type*} [CommRing R] {q qi : R} {n₁ n₂ N : ℕ}
    (e : SplittingN R q qi N) (e₁ : SplittingN R q qi n₁) (e₂ : SplittingN R q qi n₂)
    (hN : N = n₁ + n₂) (lam : Nat.Partition N)
    (a : HeckeN R q qi n₁) (b : HeckeN R q qi n₂)
    (f : ∀ (mu : Nat.Partition n₁) (nu : Nat.Partition n₂),
      StandardYoungTableau (partitionShape mu) →
      StandardYoungTableau (partitionShape nu) →
      multSpaceN e e₁ e₂ hN lam mu nu) :
    restrictedRepN e hN lam (a ⊗ₜ[R] b) (branchedEquivN e e₁ e₂ hN lam f) =
      branchedEquivN e e₁ e₂ hN lam (fun mu nu k l =>
        ∑ k', ∑ l', (e₁ a mu (Pi.single k' 1) k * e₂ b nu (Pi.single l' 1) l) •
          f mu nu k' l') := by
  have h1 : restrictedRepN e hN lam (a ⊗ₜ[R] b) =
      leftRepN e hN lam a * rightRepN e hN lam b := by
    simp [restrictedRepN, parabolicTensorInclN, leftRepN, rightRepN, map_mul]
  rw [h1, Module.End.mul_apply, branchedEquivN_right, branchedEquivN_left]
  congr 1
  funext mu nu k l
  refine Finset.sum_congr rfl fun k' _ => ?_
  rw [Finset.smul_sum]
  exact Finset.sum_congr rfl fun l' _ => (mul_smul _ _ _).symm

end GeneralN

section Field

variable {K : Type*} [Field K]

section Generic

variable (q : K) (hq : q ≠ 0) (hq2 : NotRootOfUnity q) (m m' : ℕ)

theorem heckeChar_eq (n : ℕ) (lam : Nat.Partition (n + 1)) (x : Hecke K q q⁻¹ n) :
    HeckeParabolic.heckeChar q hq hq2 n lam x = character q⁻¹ (mul_inv_cancel₀ hq)
      (notRootOfUnity_iff_genericUnits.mp hq2) n (partitionShape_card_succ lam) x :=
  (character_eq _ _ _ n _ x).symm

/-- The numbers of generators in the two blocks. -/
def gens : Fin 2 → ℕ := ![m, m']

/-- The first strands of the two blocks. -/
def offs : Fin 2 → ℕ := ![0, m + 1]

theorem offs_add_gens (i : Fin 2) : offs m i + gens m m' i ≤ m + 1 + m' := by
  fin_cases i <;> simp [offs, gens]; omega

theorem offs_lt (i j : Fin 2) (h : i < j) : offs m i + gens m m' i + 1 ≤ offs m j := by
  fin_cases i <;> fin_cases j <;> simp_all [offs, gens]

/-- The pair `(μ, ν)` as a family over the two blocks. -/
def pair (mu : Nat.Partition (m + 1)) (nu : Nat.Partition (m' + 1)) :
    ∀ i, Nat.Partition (gens m m' i + 1) :=
  Fin.cons (α := fun i => Nat.Partition (gens m m' i + 1)) mu
    (Fin.cons (α := fun i : Fin 1 => Nat.Partition (gens m m' i.succ + 1)) nu fun i => i.elim0)

/-- The multiplicity of `V_μ ⊗ V_ν` in the restriction of `V_λ` to the first `m + 1` and the last
`m' + 1` strands. -/
noncomputable def pairMult (lam : Nat.Partition (m + 1 + m' + 1)) (mu : Nat.Partition (m + 1))
    (nu : Nat.Partition (m' + 1)) : ℕ :=
  lrMult q hq hq2 (gens m m') (offs m) (m + 1 + m') (offs_add_gens m m') lam (pair m m' mu nu)

/-- Restriction of characters to two blocks, with the multiplicities. -/
theorem heckeChar_pair_mult (lam : Nat.Partition (m + 1 + m' + 1)) (a : Hecke K q q⁻¹ m)
    (b : Hecke K q q⁻¹ m') :
    HeckeParabolic.heckeChar q hq hq2 (m + 1 + m') lam
        (blockIncl q q⁻¹ 0 (by omega) a * blockIncl q q⁻¹ (m + 1) le_rfl b) =
      ∑ mu, ∑ nu, (pairMult q hq hq2 m m' lam mu nu : K) *
        (HeckeParabolic.heckeChar q hq hq2 m mu a * HeckeParabolic.heckeChar q hq hq2 m' nu b) := by
  have h := hecke_char_parabolic q hq hq2 (gens m m') (offs m) (m + 1 + m') (offs_add_gens m m')
    (offs_lt m m') lam (Fin.cons (α := fun i => Hecke K q q⁻¹ (gens m m' i)) a
      (Fin.cons (α := fun i : Fin 1 => Hecke K q q⁻¹ (gens m m' i.succ)) b fun i => i.elim0))
  have e1 : blockProd q (gens m m') (offs m) (m + 1 + m') (offs_add_gens m m')
      (Fin.cons (α := fun i => Hecke K q q⁻¹ (gens m m' i)) a
        (Fin.cons (α := fun i : Fin 1 => Hecke K q q⁻¹ (gens m m' i.succ)) b fun i => i.elim0)) =
      blockIncl q q⁻¹ 0 (by omega) a * blockIncl q q⁻¹ (m + 1) le_rfl b := by
    simp only [blockProd, Module.SplitRestriction.prodMap, List.ofFn_succ, List.ofFn_zero,
      List.prod_cons, List.prod_nil, mul_one]
    rfl
  rw [e1] at h
  rw [h, ← Fintype.sum_prod_type']
  refine Fintype.sum_equiv (piFinTwoEquiv fun i => Nat.Partition (gens m m' i + 1)) _ _ fun lam' => ?_
  rw [Fin.prod_univ_two, pairMult]
  congr 3
  funext i
  fin_cases i <;> rfl

/-- **The multiplicities are the Littlewood–Richardson numbers**, in the field `K`. -/
theorem pairMult_cast (lam : Nat.Partition (m + 1 + m' + 1)) (mu : Nat.Partition (m + 1))
    (nu : Nat.Partition (m' + 1)) :
    (pairMult q hq hq2 m m' lam mu nu : K) =
      lrCoeff (partitionShape mu) (partitionShape nu) (partitionShape lam) := by
  refine sub_eq_zero.1 (weights_pair_eq_zero q⁻¹ (mul_inv_cancel₀ hq)
    (notRootOfUnity_iff_genericUnits.mp hq2) m m' (fun mu nu => (pairMult q hq hq2 m m' lam mu nu : K) -
      lrCoeff (partitionShape mu) (partitionShape nu) (partitionShape lam)) (fun α β => ?_) mu nu)
  have h1 := heckeChar_pair_mult q hq hq2 m m' lam
    (HeckeDeltaQ.cycleWord q⁻¹ m α) (HeckeDeltaQ.cycleWord q⁻¹ m' β)
  have h2 := character_word_append q⁻¹ (mul_inv_cancel₀ hq) (notRootOfUnity_iff_genericUnits.mp hq2)
    (blockList α) (blockList β) m m' (size_blockList α) (size_blockList β) lam
  rw [HeckeDeltaQ.cycleWord, HeckeDeltaQ.cycleWord,
    blockIncl_word_mul _ _ _ _ _ (size_blockList α) (size_blockList β),
    heckeChar_eq, h2] at h1
  simp only [sub_mul, sum_sub_distrib]
  rw [sub_eq_zero]
  simp only [heckeChar_eq] at h1
  exact h1.symm

/-- **The Littlewood–Richardson rule for characters of Hecke algebras**, for all `a`, `b`. -/
theorem heckeChar_pair (lam : Nat.Partition (m + 1 + m' + 1)) (a : Hecke K q q⁻¹ m)
    (b : Hecke K q q⁻¹ m') :
    HeckeParabolic.heckeChar q hq hq2 (m + 1 + m') lam
        (blockIncl q q⁻¹ 0 (by omega) a * blockIncl q q⁻¹ (m + 1) le_rfl b) =
      ∑ mu, ∑ nu, (lrCoeff (partitionShape mu) (partitionShape nu) (partitionShape lam) : K) *
        (HeckeParabolic.heckeChar q hq hq2 m mu a * HeckeParabolic.heckeChar q hq hq2 m' nu b) := by
  rw [heckeChar_pair_mult]
  simp only [pairMult_cast]

/-- **The Littlewood–Richardson rule for Hecke algebras.** The multiplicity of `V_μ ⊗ V_ν` in the
restriction of `V_λ` is the number of Littlewood–Richardson tableaux of shape `λ/μ` and content
`ν`. -/
theorem pairMult_eq_lrCoeff [CharZero K] (lam : Nat.Partition (m + 1 + m' + 1))
    (mu : Nat.Partition (m + 1)) (nu : Nat.Partition (m' + 1)) :
    pairMult q hq hq2 m m' lam mu nu =
      lrCoeff (partitionShape mu) (partitionShape nu) (partitionShape lam) :=
  Nat.cast_injective (pairMult_cast q hq hq2 m m' lam mu nu)

end Generic

private theorem heckeMap_blockIncl' {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S)
    {q qi : R} {m M : ℕ} (o : ℕ) (h : o + m ≤ M) (x : Hecke R q qi m) :
    HeckeSpecialization.heckeMap φ q qi M (blockIncl q qi o h x) =
      blockIncl (φ q) (φ qi) o h (HeckeSpecialization.heckeMap φ q qi m x) := by
  let _ : Algebra R (Hecke S (φ q) (φ qi) M) := Algebra.compHom _ φ
  let f : Hecke R q qi m →ₐ[R] Hecke S (φ q) (φ qi) M :=
    { (HeckeSpecialization.heckeMap φ q qi M).comp (blockIncl q qi o h).toRingHom with
      commutes' := fun r => by
        rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one]
        change HeckeSpecialization.heckeMap φ q qi M (blockIncl q qi o h (r • 1)) = φ r • 1
        rw [map_smul, HeckeSpecialization.heckeMap_smul, map_one, map_one] }
  let g : Hecke R q qi m →ₐ[R] Hecke S (φ q) (φ qi) M :=
    { (blockIncl (φ q) (φ qi) o h).toRingHom.comp (HeckeSpecialization.heckeMap φ q qi m) with
      commutes' := fun r => by
        rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one]
        change blockIncl (φ q) (φ qi) o h (HeckeSpecialization.heckeMap φ q qi m (r • 1)) = φ r • 1
        rw [HeckeSpecialization.heckeMap_smul, map_smul, map_one, map_one] }
  have hfg : f = g := Hecke.hom_ext _ _ _ _ fun i => by
    change HeckeSpecialization.heckeMap φ q qi M (blockIncl q qi o h _) =
      blockIncl (φ q) (φ qi) o h (HeckeSpecialization.heckeMap φ q qi m _)
    rw [blockIncl_σ, HeckeSpecialization.heckeMap_σ, HeckeSpecialization.heckeMap_σ, blockIncl_σ]
  exact AlgHom.congr_fun hfg x

private theorem blockChar_eq_character' [CharZero K] {n : ℕ} {q qi : K} (hqi : q * qi = 1)
    (hu : GenericUnits q)
    {e : Hecke K q qi n ≃ₐ[K] ∀ lam : Nat.Partition (n + 1),
      Module.End K (StandardYoungTableau (partitionShape lam) → K)}
    (he : CharTableRing.ByContents e)
    (lam : Nat.Partition (n + 1)) (x : Hecke K q qi n) :
    CharTableRing.blockChar e lam x =
      character qi hqi hu n (partitionShape_card_succ lam) x := by
  refine CharTableRing.blockChar_eq_character_of_sep hqi hu (fun lam lam' h => by
    obtain ⟨m, hm⟩ := contentPowSum_separates q (left_ne_zero_of_mul_eq_one hqi)
      (notRootOfUnity_iff_genericUnits.2 hu) n lam lam' h
    refine ⟨m, isUnit_iff_ne_zero.2 (sub_ne_zero.2 ?_)⟩
    simpa only [contentPowSumR, rzpow_eq_zpow] using hm) ?_ he lam x
  intro k _ _
  refine isUnit_iff_ne_zero.2 fun h0 =>
    notRootOfUnity_iff_genericUnits.2 hu (2 * k) (by omega) ?_
  have h2 := mul_geom_sum (q ^ 2) k
  simp only [← pow_mul] at h2
  rw [h0, mul_zero] at h2
  exact sub_eq_zero.1 h2.symm

private theorem blockChar_eq_heckeChar' [CharZero K] {q : K} (hq : q ≠ 0)
    (hq2 : NotRootOfUnity q) {n : ℕ}
    {e : Hecke K q q⁻¹ n ≃ₐ[K] ∀ lam : Nat.Partition (n + 1),
      Module.End K (StandardYoungTableau (partitionShape lam) → K)}
    (he : CharTableRing.ByContents e) (lam : Nat.Partition (n + 1)) (x : Hecke K q q⁻¹ n) :
    CharTableRing.blockChar e lam x = HeckeParabolic.heckeChar q hq hq2 n lam x := by
  rw [heckeChar_eq, blockChar_eq_character' (mul_inv_cancel₀ hq) _ he]

private theorem field_pair' [CharZero K] {q qi : K} (hqi : q * qi = 1) (hq : q ≠ 0)
    (hq2 : NotRootOfUnity q) (m m' M : ℕ) (hM : M = m + 1 + m')
    {e : Hecke K q qi M ≃ₐ[K] ∀ lam : Nat.Partition (M + 1),
      Module.End K (StandardYoungTableau (partitionShape lam) → K)}
    (he : CharTableRing.ByContents e)
    {e₁ : Hecke K q qi m ≃ₐ[K] ∀ lam : Nat.Partition (m + 1),
      Module.End K (StandardYoungTableau (partitionShape lam) → K)}
    (he₁ : CharTableRing.ByContents e₁)
    {e₂ : Hecke K q qi m' ≃ₐ[K] ∀ lam : Nat.Partition (m' + 1),
      Module.End K (StandardYoungTableau (partitionShape lam) → K)}
    (he₂ : CharTableRing.ByContents e₂)
    (lam : Nat.Partition (M + 1)) (a : Hecke K q qi m) (b : Hecke K q qi m') :
    CharTableRing.blockChar e lam
        (blockIncl q qi 0 (by omega) a * blockIncl q qi (m + 1) (by omega) b) =
      ∑ mu, ∑ nu, (lrCoeff (partitionShape mu) (partitionShape nu) (partitionShape lam) : K) *
        (CharTableRing.blockChar e₁ mu a * CharTableRing.blockChar e₂ nu b) := by
  subst hM
  obtain rfl : qi = q⁻¹ := (inv_eq_of_mul_eq_one_right hqi).symm
  simp only [blockChar_eq_heckeChar' hq hq2 he, blockChar_eq_heckeChar' hq hq2 he₁,
    blockChar_eq_heckeChar' hq hq2 he₂]
  exact heckeChar_pair q hq hq2 m m' lam a b

private noncomputable def tFrac' (M : ℕ) : FractionRing (HeckeSplit.Univ M) :=
  algebraMap (HeckeSplit.Univ M) _ (HeckeSplit.tUnit M)

private theorem tFrac'_notRoot (M : ℕ) : NotRootOfUnity (tFrac' M) :=
  notRootOfUnity_iff_genericUnits.2 (HeckeSplit.genericUnits_tUnit M)

private theorem tFrac'_mul (M : ℕ) :
    tFrac' M * algebraMap (HeckeSplit.Univ M) _ ↑(HeckeSplit.tUnit M)⁻¹ = 1 := by
  rw [tFrac', ← map_mul, Units.mul_inv, map_one]

private theorem tFrac'_ne_zero (M : ℕ) : tFrac' M ≠ 0 :=
  left_ne_zero_of_mul_eq_one (tFrac'_mul M)

private theorem tFrac'_units (M : ℕ) : ∀ j, 1 ≤ j → j ≤ M + 1 →
    IsUnit (∑ i ∈ range j, tFrac' M ^ (2 * i)) := fun j h1 h2 => by
  have h := (HeckeSplit.isUnit_tUnit M j h1 h2).map
    (algebraMap (HeckeSplit.Univ M) (FractionRing (HeckeSplit.Univ M)))
  simpa only [tFrac', map_sum, map_pow] using h

private theorem char_pair_univ' {R : Type*} [CommRing R] (m m' M : ℕ) (hM : M = m + 1 + m')
    (ψ : HeckeSplit.Univ M →+* R)
    {e : Hecke R (ψ (HeckeSplit.tUnit M)) (ψ ↑(HeckeSplit.tUnit M)⁻¹) M ≃ₐ[R]
      ∀ lam : Nat.Partition (M + 1), Module.End R (StandardYoungTableau (partitionShape lam) → R)}
    (he : CharTableRing.ByContents e)
    {e₁ : Hecke R (ψ (HeckeSplit.tUnit M)) (ψ ↑(HeckeSplit.tUnit M)⁻¹) m ≃ₐ[R]
      ∀ lam : Nat.Partition (m + 1), Module.End R (StandardYoungTableau (partitionShape lam) → R)}
    (he₁ : CharTableRing.ByContents e₁)
    {e₂ : Hecke R (ψ (HeckeSplit.tUnit M)) (ψ ↑(HeckeSplit.tUnit M)⁻¹) m' ≃ₐ[R]
      ∀ lam : Nat.Partition (m' + 1), Module.End R (StandardYoungTableau (partitionShape lam) → R)}
    (he₂ : CharTableRing.ByContents e₂)
    (lam : Nat.Partition (M + 1))
    (a : Hecke R (ψ (HeckeSplit.tUnit M)) (ψ ↑(HeckeSplit.tUnit M)⁻¹) m)
    (b : Hecke R (ψ (HeckeSplit.tUnit M)) (ψ ↑(HeckeSplit.tUnit M)⁻¹) m') :
    CharTableRing.blockChar e lam
        (blockIncl _ _ 0 (by omega) a * blockIncl _ _ (m + 1) (by omega) b) =
      ∑ mu, ∑ nu, (lrCoeff (partitionShape mu) (partitionShape nu) (partitionShape lam) : R) *
        (CharTableRing.blockChar e₁ mu a * CharTableRing.blockChar e₂ nu b) := by
  let ι := algebraMap (HeckeSplit.Univ M) (FractionRing (HeckeSplit.Univ M))
  have hU := HeckeSplit.isUnit_tUnit M
  have hU1 : ∀ j, 1 ≤ j → j ≤ m + 1 →
      IsUnit (∑ i ∈ range j, (HeckeSplit.tUnit M : HeckeSplit.Univ M) ^ (2 * i)) :=
    fun j hj1 hj2 => hU j hj1 (by omega)
  have hU2 : ∀ j, 1 ≤ j → j ≤ m' + 1 →
      IsUnit (∑ i ∈ range j, (HeckeSplit.tUnit M : HeckeSplit.Univ M) ^ (2 * i)) :=
    fun j hj1 hj2 => hU j hj1 (by omega)
  have ht := (HeckeSplit.tUnit M).mul_inv
  obtain ⟨eU, heU⟩ := HeckeSplit.exists_split_quantum_integers _ _ ht M hU
  obtain ⟨eU₁, heU₁⟩ := HeckeSplit.exists_split_quantum_integers _ _ ht m hU1
  obtain ⟨eU₂, heU₂⟩ := HeckeSplit.exists_split_quantum_integers _ _ ht m' hU2
  obtain ⟨eK, heK⟩ := HeckeSplit.exists_split_quantum_integers _ _ (tFrac'_mul M) M (tFrac'_units M)
  obtain ⟨eK₁, heK₁⟩ := HeckeSplit.exists_split_quantum_integers _ _ (tFrac'_mul M) m
    (fun j hj1 hj2 => tFrac'_units M j hj1 (by omega))
  obtain ⟨eK₂, heK₂⟩ := HeckeSplit.exists_split_quantum_integers _ _ (tFrac'_mul M) m'
    (fun j hj1 hj2 => tFrac'_units M j hj1 (by omega))
  have key : ∀ x y, CharTableRing.blockChar eU lam
      (blockIncl _ _ 0 (show 0 + m ≤ M by omega) x *
        blockIncl _ _ (m + 1) (show m + 1 + m' ≤ M by omega) y) =
      ∑ mu, ∑ nu, (lrCoeff (partitionShape mu) (partitionShape nu) (partitionShape lam) :
        HeckeSplit.Univ M) *
        (CharTableRing.blockChar eU₁ mu x * CharTableRing.blockChar eU₂ nu y) := by
    intro x y
    apply IsFractionRing.injective (HeckeSplit.Univ M) (FractionRing (HeckeSplit.Univ M))
    refine (CharTableRing.blockChar_heckeMap ι ht hU heU heK lam _).symm.trans ?_
    rw [map_mul, heckeMap_blockIncl', heckeMap_blockIncl']
    refine (field_pair' (tFrac'_mul M) (tFrac'_ne_zero M) (tFrac'_notRoot M) m m' M hM
      heK heK₁ heK₂ lam _ _).trans ?_
    simp only [map_sum, map_mul, map_natCast]
    refine sum_congr rfl fun mu _ => sum_congr rfl fun nu _ => ?_
    exact congrArg _ (congrArg₂ _ (CharTableRing.blockChar_heckeMap ι ht hU1 heU₁ heK₁ mu x)
      (CharTableRing.blockChar_heckeMap ι ht hU2 heU₂ heK₂ nu y))
  let F : Hecke R _ _ m →ₗ[R] Hecke R _ _ m' →ₗ[R] R := LinearMap.mk₂ R
    (fun a b => CharTableRing.blockChar e lam
      (blockIncl (ψ (HeckeSplit.tUnit M)) (ψ ↑(HeckeSplit.tUnit M)⁻¹) 0 (show 0 + m ≤ M by omega) a *
        blockIncl (ψ (HeckeSplit.tUnit M)) (ψ ↑(HeckeSplit.tUnit M)⁻¹) (m + 1)
          (show m + 1 + m' ≤ M by omega) b))
    (fun a a' b => by simp only [map_add, add_mul])
    (fun c a b => by simp only [map_smul, smul_mul_assoc])
    (fun a b b' => by simp only [map_add, mul_add])
    (fun c a b => by simp only [map_smul, mul_smul_comm])
  let G : Hecke R _ _ m →ₗ[R] Hecke R _ _ m' →ₗ[R] R := LinearMap.mk₂ R
    (fun a b => ∑ mu, ∑ nu,
      (lrCoeff (partitionShape mu) (partitionShape nu) (partitionShape lam) : R) *
        (CharTableRing.blockChar e₁ mu a * CharTableRing.blockChar e₂ nu b))
    (fun a a' b => by simp only [map_add, add_mul, mul_add, sum_add_distrib])
    (fun c a b => by
      simp only [map_smul, smul_eq_mul, mul_sum]
      exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring)
    (fun a b b' => by simp only [map_add, mul_add, sum_add_distrib])
    (fun c a b => by
      simp only [map_smul, smul_eq_mul, mul_sum]
      exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring)
  have hFG : F = G := by
    refine CharTableRing.ext_heckeMap ψ fun x => CharTableRing.ext_heckeMap ψ fun y => ?_
    change CharTableRing.blockChar e lam
        (blockIncl _ _ 0 _ (HeckeSpecialization.heckeMap ψ _ _ m x) *
          blockIncl _ _ (m + 1) _ (HeckeSpecialization.heckeMap ψ _ _ m' y)) =
      ∑ mu, ∑ nu,
        (lrCoeff (partitionShape mu) (partitionShape nu) (partitionShape lam) : R) *
          (CharTableRing.blockChar e₁ mu (HeckeSpecialization.heckeMap ψ _ _ m x) *
            CharTableRing.blockChar e₂ nu (HeckeSpecialization.heckeMap ψ _ _ m' y))
    rw [← heckeMap_blockIncl', ← heckeMap_blockIncl', ← map_mul,
      CharTableRing.blockChar_heckeMap ψ ht hU heU he, key]
    simp only [map_sum, map_mul, map_natCast]
    refine sum_congr rfl fun mu _ => sum_congr rfl fun nu _ => ?_
    exact (congrArg _ (congrArg₂ _ (CharTableRing.blockChar_heckeMap ψ ht hU1 heU₁ he₁ mu x)
      (CharTableRing.blockChar_heckeMap ψ ht hU2 heU₂ he₂ nu y))).symm
  exact LinearMap.congr_fun (LinearMap.congr_fun hFG a) b

private theorem char_pair_pos {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)
    (m m' : ℕ) (hUnits : ∀ j, 1 ≤ j → j ≤ m + 1 + m' + 1 → IsUnit (∑ i ∈ range j, q ^ (2 * i)))
    {e : SplittingN R q qi (m + 1 + m' + 1)} (he : CharTableRing.ByContents e)
    {e₁ : SplittingN R q qi (m + 1)} (he₁ : CharTableRing.ByContents e₁)
    {e₂ : SplittingN R q qi (m' + 1)} (he₂ : CharTableRing.ByContents e₂)
    (lam : Nat.Partition (m + 1 + m' + 1)) (a : Hecke R q qi m) (b : Hecke R q qi m') :
    CharTableRing.blockChar e lam
        (blockIncl q qi 0 (by omega) a * blockIncl q qi (m + 1) le_rfl b) =
      ∑ mu, ∑ nu, (lrCoeff (partitionShape mu) (partitionShape nu) (partitionShape lam) : R) *
        (CharTableRing.blockChar e₁ mu a * CharTableRing.blockChar e₂ nu b) := by
  obtain ⟨ψ, h1, h2⟩ := CharTableRing.exists_univ_hom q qi hqi (m + 1 + m') hUnits
  subst h1 h2
  exact char_pair_univ' m m' (m + 1 + m') rfl ψ he he₁ he₂ lam a b

/-- **Character restriction rule for general `n₁, n₂ : ℕ` over any commutative ring** in which
`q * qi = 1` and `[1]_q, …, [N]_q` (`N = n₁ + n₂`) are units (including `q = 1` when `N!` is a
unit). -/
theorem blockCharN_pair {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)
    (n₁ n₂ N : ℕ) (hN : N = n₁ + n₂)
    (hUnits : ∀ j, 1 ≤ j → j ≤ N → IsUnit (∑ i ∈ range j, q ^ (2 * i)))
    {e : SplittingN R q qi N} (he : ByContentsN e)
    {e₁ : SplittingN R q qi n₁} (he₁ : ByContentsN e₁)
    {e₂ : SplittingN R q qi n₂} (he₂ : ByContentsN e₂)
    (lam : Nat.Partition N) (a : HeckeN R q qi n₁) (b : HeckeN R q qi n₂) :
    blockCharN e lam (parabolicTensorInclN q qi n₁ n₂ N hN (a ⊗ₜ[R] b)) =
      ∑ mu : Nat.Partition n₁, ∑ nu : Nat.Partition n₂,
        (lrCoeff (partitionShape mu) (partitionShape nu) (partitionShape lam) : R) *
          (blockCharN e₁ mu a * blockCharN e₂ nu b) := by
  rw [parabolicTensorInclN, Algebra.TensorProduct.lift_tmul]
  cases n₁ with
  | zero =>
    cases n₂ with
    | zero =>
      cases N with
      | zero =>
        rw [Fintype.sum_unique, Fintype.sum_unique]
        obtain rfl : lam = partZero := Subsingleton.elim _ _
        simp only [blockCharN_zero, default, partitionShape_zero,
          lrCoeff_empty_right_self, Nat.cast_one, one_mul]
        rfl
      | succ M => omega
    | succ m' =>
      cases N with
      | zero => omega
      | succ M =>
        obtain rfl : m' = M := by omega
        let a₀ : R := a
        let b₀ : Hecke R q qi m' := b
        rw [Fintype.sum_unique]
        simp only [default, blockCharN_zero, partitionShape_zero]
        have hprod : leftInclN q qi 0 (m' + 1) (m' + 1) hN a *
            rightInclN q qi 0 (m' + 1) (m' + 1) hN b = a₀ • b₀ := by
          change algebraMap R (Hecke R q qi m') a₀ *
            blockIncl q qi 0 (by omega) b₀ = a₀ • b₀
          rw [blockIncl_self qi b₀, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
        change CharTableRing.blockChar e lam
          (leftInclN q qi 0 (m' + 1) (m' + 1) hN a * rightInclN q qi 0 (m' + 1) (m' + 1) hN b) = _
        rw [hprod, map_smul, smul_eq_mul, sum_eq_single lam]
        · rw [lrCoeff_comm, lrCoeff_empty_right_self, Nat.cast_one, one_mul]
          exact congrArg (a₀ * ·)
            (LinearMap.congr_fun (CharTableRing.blockChar_eq hqi hUnits he₂ he lam) b₀)
        · intro nu _ hnu
          have hsh : partitionShape lam ≠ partitionShape nu :=
            fun h => hnu (QOU.Mathlib.partitionShape_injective h.symm)
          rw [lrCoeff_comm, lrCoeff_empty_right_of_ne hsh, Nat.cast_zero, zero_mul]
        · exact fun h => absurd (mem_univ lam) h
  | succ m =>
    cases n₂ with
    | zero =>
      cases N with
      | zero => omega
      | succ M =>
        obtain rfl : m = M := by omega
        let a₀ : Hecke R q qi m := a
        let b₀ : R := b
        have hprod : leftInclN q qi (m + 1) 0 (m + 1) hN a *
            rightInclN q qi (m + 1) 0 (m + 1) hN b = b₀ • a₀ := by
          change blockIncl q qi 0 (by omega) a₀ *
            algebraMap R (Hecke R q qi m) b₀ = b₀ • a₀
          rw [blockIncl_self qi a₀, ← (Algebra.commutes b₀ a₀),
            Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
        change CharTableRing.blockChar e lam
          (leftInclN q qi (m + 1) 0 (m + 1) hN a * rightInclN q qi (m + 1) 0 (m + 1) hN b) = _
        rw [hprod, map_smul, smul_eq_mul, sum_eq_single lam]
        · rw [Fintype.sum_unique]
          simp only [default, blockCharN_zero, partitionShape_zero]
          rw [lrCoeff_empty_right_self, Nat.cast_one, one_mul, mul_comm]
          exact congrArg (· * b₀)
            (LinearMap.congr_fun (CharTableRing.blockChar_eq hqi hUnits he₁ he lam) a₀)
        · intro mu _ hmu
          rw [Fintype.sum_unique]
          simp only [default, blockCharN_zero, partitionShape_zero]
          have hsh : partitionShape lam ≠ partitionShape mu :=
            fun h => hmu (QOU.Mathlib.partitionShape_injective h.symm)
          rw [lrCoeff_empty_right_of_ne hsh, Nat.cast_zero, zero_mul]
        · exact fun h => absurd (mem_univ lam) h
    | succ m' =>
      cases N with
      | zero => omega
      | succ M =>
        obtain rfl : M = m + 1 + m' := by omega
        exact char_pair_pos hqi m m' hUnits he he₁ he₂ lam a b

/-- Any positive element of an ordered field is either `1` or not a root of unity. -/
theorem eq_one_or_notRootOfUnity_of_pos [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 0 < q) : q = 1 ∨ NotRootOfUnity q := by
  rcases lt_trichotomy q 1 with hlt | rfl | hgt
  · exact Or.inr fun m hm => (pow_lt_one₀ hq.le hlt hm.ne').ne
  · exact Or.inl rfl
  · exact Or.inr fun m hm => (one_lt_pow₀ hgt hm.ne').ne'

/-- In characteristic zero, if `q = 1` or `q` is not a root of unity, then every quantum integer
`1 + q² + ⋯ + q^{2(j-1)}` (`1 ≤ j ≤ n`) is invertible. -/
theorem qIntUnits_of_eq_one_or_notRootOfUnity [CharZero K] {q : K}
    (hqr : q = 1 ∨ NotRootOfUnity q) (n : ℕ) :
    ∀ j, 1 ≤ j → j ≤ n → IsUnit (∑ i ∈ range j, q ^ (2 * i)) := by
  intro j hj _
  rcases hqr with rfl | hnr
  · simp only [one_pow, sum_const, card_range, nsmul_eq_mul, mul_one]
    exact isUnit_iff_ne_zero.2 (Nat.cast_ne_zero.2 (by omega))
  · refine isUnit_iff_ne_zero.2 fun h0 => hnr (2 * j) (by omega) ?_
    have h2 := mul_geom_sum (q ^ 2) j
    simp only [← pow_mul] at h2
    rw [h0, mul_zero] at h2
    exact sub_eq_zero.1 h2.symm

/-- Over a field, any `H_n(K, q)` admitting a Wedderburn splitting `SplittingN` is semisimple. -/
theorem isSemisimpleRing_of_splittingN {q qi : K} {n : ℕ} (e : SplittingN K q qi n) :
    IsSemisimpleRing (HeckeN K q qi n) := by
  have : ∀ lam : Nat.Partition n, IsSemisimpleRing (Module.End K (TableauVec K n lam)) :=
    fun _ => inferInstance
  exact e.symm.toRingEquiv.isSemisimpleRing

/-- **Multiplicity equality for general `n₁, n₂ : ℕ` and `q = 1 ∨ NotRootOfUnity q`:** over any
characteristic-zero field, the dimension of the multiplicity space `M^λ_{μν}` in `V_λ` equals the
Littlewood–Richardson coefficient `c^λ_{μν}`. -/
theorem finrank_multSpaceN_eq_lrCoeff [CharZero K] {q : K} (hq : q ≠ 0)
    (hqr : q = 1 ∨ NotRootOfUnity q) (n₁ n₂ N : ℕ) (hN : N = n₁ + n₂)
    {e : SplittingN K q q⁻¹ N} (he : ByContentsN e)
    {e₁ : SplittingN K q q⁻¹ n₁} (he₁ : ByContentsN e₁)
    {e₂ : SplittingN K q q⁻¹ n₂} (he₂ : ByContentsN e₂)
    (lam : Nat.Partition N) (mu : Nat.Partition n₁) (nu : Nat.Partition n₂) :
    Module.finrank K (multSpaceN e e₁ e₂ hN lam mu nu) =
      lrCoeff (partitionShape mu) (partitionShape nu) (partitionShape lam) := by
  apply Nat.cast_injective (R := K)
  let b₁ := baseTabN n₁ mu
  let b₂ := baseTabN n₂ nu
  let u₁ := MathlibExt.SymmetricCasimir.unit e₁ mu b₁ b₁
  let u₂ := MathlibExt.SymmetricCasimir.unit e₂ nu b₂ b₂
  let P : Module.End K (TableauVec K N lam) :=
    pushedUnitsN e₁ (leftRepN e hN lam) mu b₁ b₁ *
      pushedUnitsN e₂ (rightRepN e hN lam) nu b₂ b₂
  have hE₁ : pushedUnitsN e₁ (leftRepN e hN lam) mu b₁ b₁ *
      pushedUnitsN e₁ (leftRepN e hN lam) mu b₁ b₁ =
      pushedUnitsN e₁ (leftRepN e hN lam) mu b₁ b₁ := by
    simp only [pushedUnitsN, ← map_mul, MathlibExt.SymmetricCasimir.unit_mul_unit]
  have hE₂ : pushedUnitsN e₂ (rightRepN e hN lam) nu b₂ b₂ *
      pushedUnitsN e₂ (rightRepN e hN lam) nu b₂ b₂ =
      pushedUnitsN e₂ (rightRepN e hN lam) nu b₂ b₂ := by
    simp only [pushedUnitsN, ← map_mul, MathlibExt.SymmetricCasimir.unit_mul_unit]
  have hc : Commute (pushedUnitsN e₁ (leftRepN e hN lam) mu b₁ b₁)
      (pushedUnitsN e₂ (rightRepN e hN lam) nu b₂ b₂) :=
    commute_leftRepN_rightRepN e hN lam u₁ u₂
  have hP : P * P = P := by
    calc P * P
        = (pushedUnitsN e₁ (leftRepN e hN lam) mu b₁ b₁ *
            pushedUnitsN e₁ (leftRepN e hN lam) mu b₁ b₁) *
          (pushedUnitsN e₂ (rightRepN e hN lam) nu b₂ b₂ *
            pushedUnitsN e₂ (rightRepN e hN lam) nu b₂ b₂) := by
          simp only [P, mul_assoc]
          rw [← mul_assoc (pushedUnitsN e₂ _ nu b₂ b₂), hc.symm.eq, mul_assoc]
      _ = P := by
          rw [hE₁, hE₂]
  have hProj : LinearMap.IsProj (LinearMap.range P) P :=
    ⟨fun v => ⟨v, rfl⟩, fun _ ⟨w, hw⟩ => by
      rw [← hw]
      exact LinearMap.congr_fun hP w⟩
  have htr : (Module.finrank K (multSpaceN e e₁ e₂ hN lam mu nu) : K) =
      blockCharN e lam (parabolicTensorInclN q q⁻¹ n₁ n₂ N hN (u₁ ⊗ₜ[K] u₂)) := by
    change (Module.finrank K (LinearMap.range P) : K) = _
    rw [hProj.trace.symm, blockCharN_apply]
    congr 1
    simp [P, u₁, u₂, pushedUnitsN, leftRepN, rightRepN, repN, parabolicTensorInclN, map_mul]
  rw [htr, blockCharN_pair (mul_inv_cancel₀ hq) n₁ n₂ N hN
    (qIntUnits_of_eq_one_or_notRootOfUnity hqr N) he he₁ he₂ lam u₁ u₂]
  rw [sum_eq_single mu]
  · rw [sum_eq_single nu]
    · simp [u₁, u₂, blockCharN_unit]
    · intro nu' _ hnu'
      simp [u₂, blockCharN_unit, hnu']
    · exact fun h => absurd (mem_univ nu) h
  · intro mu' _ hmu'
    refine sum_eq_zero fun nu' _ => ?_
    simp [u₁, blockCharN_unit, hmu']
  · exact fun h => absurd (mem_univ mu) h

/-- **`prop:lr-coefficient-hecke` — Littlewood–Richardson coefficient `c^λ_{μν}` for
Iwahori–Hecke branching.**

Over any field `K` of characteristic zero, let `q ∈ Kˣ` (`hq : q ≠ 0`) be either `1` or not a root
of unity (`hqr : q = 1 ∨ NotRootOfUnity q`), and let `n₁, n₂ : ℕ`:
1. The Iwahori–Hecke algebras `H_{n₁}(q)`, `H_{n₂}(q)`, and `H_{n₁ + n₂}(q)` are semisimple and
   admit Jucys–Murphy content-compatible Wedderburn splittings `(e₁, e₂, e)` onto the products of
   endomorphism algebras of the irreducible tableau modules `V_μ` (`μ ⊢ n₁`), `V_ν` (`ν ⊢ n₂`),
   and `V_λ` (`λ ⊢ n₁ + n₂`).
2. Along the parabolic subalgebra inclusion `H_{n₁}(q) ⊗_K H_{n₂}(q) →ₐ[K] H_{n₁ + n₂}(q)`
   (`parabolicTensorInclN`, whose left and right factors commute elementwise), every `V_λ`
   (`λ ⊢ n₁ + n₂`) decomposes via an explicit `H_{n₁}(q) ⊗_K H_{n₂}(q)`-equivariant `K`-linear
   isomorphism (`branchedEquivN`) as `⨁_{μ ⊢ n₁, ν ⊢ n₂} (V_μ ⊠ V_ν ⊗ M^λ_{μν})`, its character
   restricts as `χ^λ(a ⊗ b) = ∑_{μ ⊢ n₁, ν ⊢ n₂} c^λ_{μν} χ^μ(a) χ^ν(b)`, and the multiplicity
   `dim_K M^λ_{μν}` equals `c^λ_{μν}` (`lrCoeff (partitionShape μ) (partitionShape ν)
   (partitionShape λ)`).
3. Combinatorially, for all Young diagrams `μ, ν, λ`, `c^λ_{μν}` (`lrCoeff μ ν λ : ℕ`) counts the
   Littlewood–Richardson skew tableaux `IsLRTableau μ ν λ` of shape `λ / μ` and content `ν` with
   Yamanouchi reverse-reading word when `μ ≤ λ`, satisfies `c^μ_{μ ∅} = 1` (and `c^λ_{μ ∅} = 0`
   for `λ ≠ μ`), and vanishes whenever `μ ⊄ λ` or `|λ| - |μ| ≠ |ν|` (equivalently
   `|λ| ≠ |μ| + |ν|`). -/
theorem lr_coefficient_hecke [CharZero K] (q : K) (hq : q ≠ 0)
    (hqr : q = 1 ∨ NotRootOfUnity q) (n₁ n₂ : ℕ) :
    (IsSemisimpleRing (HeckeN K q q⁻¹ n₁) ∧
      IsSemisimpleRing (HeckeN K q q⁻¹ n₂) ∧
      IsSemisimpleRing (HeckeN K q q⁻¹ (n₁ + n₂))) ∧
    (∀ (a : HeckeN K q q⁻¹ n₁) (b : HeckeN K q q⁻¹ n₂),
      Commute (leftInclN q q⁻¹ n₁ n₂ (n₁ + n₂) rfl a)
        (rightInclN q q⁻¹ n₁ n₂ (n₁ + n₂) rfl b)) ∧
    (∃ (e₁ : SplittingN K q q⁻¹ n₁) (e₂ : SplittingN K q q⁻¹ n₂)
        (e : SplittingN K q q⁻¹ (n₁ + n₂)),
      ByContentsN e₁ ∧ ByContentsN e₂ ∧ ByContentsN e ∧
      ∀ lam : Nat.Partition (n₁ + n₂),
        (∀ (a : HeckeN K q q⁻¹ n₁) (b : HeckeN K q q⁻¹ n₂)
            (f : ∀ (mu : Nat.Partition n₁) (nu : Nat.Partition n₂),
              StandardYoungTableau (partitionShape mu) →
              StandardYoungTableau (partitionShape nu) →
              multSpaceN e e₁ e₂ rfl lam mu nu),
          restrictedRepN e rfl lam (a ⊗ₜ[K] b) (branchedEquivN e e₁ e₂ rfl lam f) =
            branchedEquivN e e₁ e₂ rfl lam (fun mu nu k l =>
              ∑ k', ∑ l', (e₁ a mu (Pi.single k' 1) k * e₂ b nu (Pi.single l' 1) l) •
                f mu nu k' l')) ∧
        (∀ (a : HeckeN K q q⁻¹ n₁) (b : HeckeN K q q⁻¹ n₂),
          blockCharN e lam (parabolicTensorInclN q q⁻¹ n₁ n₂ (n₁ + n₂) rfl (a ⊗ₜ[K] b)) =
            ∑ mu : Nat.Partition n₁, ∑ nu : Nat.Partition n₂,
              (lrCoeff (partitionShape mu) (partitionShape nu) (partitionShape lam) : K) *
                (blockCharN e₁ mu a * blockCharN e₂ nu b)) ∧
        (∀ (mu : Nat.Partition n₁) (nu : Nat.Partition n₂),
          Module.finrank K (multSpaceN e e₁ e₂ rfl lam mu nu) =
            lrCoeff (partitionShape mu) (partitionShape nu) (partitionShape lam))) ∧
    (∀ mu nu lam : YoungDiagram,
      (mu ≤ lam → lrCoeff mu nu lam = (Finset.univ.filter (IsLRTableau mu nu lam)).card) ∧
      ((¬ mu ≤ lam ∨ (lam.card : ℤ) - (mu.card : ℤ) ≠ (nu.card : ℤ)) →
        lrCoeff mu nu lam = 0) ∧
      (lam.card ≠ mu.card + nu.card → lrCoeff mu nu lam = 0) ∧
      lrCoeff mu ⊥ mu = 1 ∧
      (lam ≠ mu → lrCoeff mu ⊥ lam = 0)) := by
  have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  have hU := qIntUnits_of_eq_one_or_notRootOfUnity hqr (n₁ + n₂)
  obtain ⟨e₁, he₁⟩ := exists_splittingN_ring q q⁻¹ hqi n₁ (fun k hk1 hk2 => hU k hk1 (by omega))
  obtain ⟨e₂, he₂⟩ := exists_splittingN_ring q q⁻¹ hqi n₂ (fun k hk1 hk2 => hU k hk1 (by omega))
  obtain ⟨e, he⟩ := exists_splittingN_ring q q⁻¹ hqi (n₁ + n₂) hU
  refine ⟨⟨isSemisimpleRing_of_splittingN e₁, isSemisimpleRing_of_splittingN e₂,
      isSemisimpleRing_of_splittingN e⟩,
    commute_leftInclN_rightInclN q q⁻¹ n₁ n₂ (n₁ + n₂) rfl,
    ⟨e₁, e₂, e, he₁, he₂, he, fun lam =>
      ⟨branchedEquivN_tmul e e₁ e₂ rfl lam,
       blockCharN_pair hqi n₁ n₂ (n₁ + n₂) rfl hU he he₁ he₂ lam,
       finrank_multSpaceN_eq_lrCoeff hq hqr n₁ n₂ (n₁ + n₂) rfl he he₁ he₂ lam⟩⟩,
    fun mu nu lam =>
      ⟨lrCoeff_eq_card_of_le,
       lrCoeff_eq_zero_of_not_le_or_sub_ne mu nu lam,
       lrCoeff_eq_zero_of_card_ne mu nu lam,
       lrCoeff_empty_right_self mu,
       lrCoeff_empty_right_of_ne⟩⟩

end Field

end QOU.SchurWeyl.HeckeLR
