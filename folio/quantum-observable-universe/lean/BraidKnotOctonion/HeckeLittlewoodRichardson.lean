import BraidKnotOctonion.HeckeCharacterTable
import BraidKnotOctonion.HeckeParabolicCharacter
import BraidKnotOctonion.SchurProduct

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
* `pairMult_eq_lrCoeff`: over a field of characteristic zero, `c^λ_{μν}` is the multiplicity of
  `V_μ ⊗ V_ν` in the restriction of `V_λ`.

Proof. By the Frobenius formula, `∑_λ χ^λ(w) s_λ` is a product with one factor for each block of
the word `w`. So for words `w₁`, `w₂` placed side by side it is
`(∑_μ χ^μ(w₁) s_μ)(∑_ν χ^ν(w₂) s_ν)`. Expand `s_μ s_ν` by the Littlewood–Richardson rule for Schur
polynomials and compare coefficients of `s_λ`. The multiplicities satisfy the same identity, and the
character tables on such words are invertible, so the multiplicities are the `c^λ_{μν}`.

-- Ref: [macdonald1995] I.9; [ram1991-frobenius-formula] Thm. 4.14; [geckpfeiffer2000] Ch. 9.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HeckeLR

open Finset QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.HeckeFrobenius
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
      (character qi hqi hq m (partitionShape_card_succ mu) (cycleWord qi m α) *
        character qi hqi hq m' (partitionShape_card_succ nu) (cycleWord qi m' β)) = 0) :
    ∀ mu nu, d mu nu = 0 := by
  have h1 : ∀ (n : ℕ) (y : Nat.Partition (n + 1) → R), (∀ α, ∑ lam, y lam *
      character qi hqi hq n (partitionShape_card_succ lam) (cycleWord qi n α) = 0) → y = 0 :=
    fun n y hy => (existsUnique_weights qi hqi hq n fun _ => 0).unique hy (by simp)
  have h2 : ∀ β mu, ∑ nu, d mu nu *
      character qi hqi hq m' (partitionShape_card_succ nu) (cycleWord qi m' β) = 0 := fun β =>
    congrFun (h1 m _ fun α => by
      rw [← h α β]
      refine sum_congr rfl fun mu _ => ?_
      rw [sum_mul]
      exact sum_congr rfl fun nu _ => by ring)
  exact fun mu => congrFun (h1 m' (d mu) fun β => h2 β mu)

end Ring

section Field

variable {K : Type*} [Field K] (q : K) (hq : q ≠ 0) (hq2 : NotRootOfUnity q) (m m' : ℕ)

theorem heckeChar_eq (n : ℕ) (lam : Nat.Partition (n + 1)) (x : Hecke K q q⁻¹ n) :
    heckeChar q hq hq2 n lam x = character q⁻¹ (mul_inv_cancel₀ hq)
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
    heckeChar q hq hq2 (m + 1 + m') lam
        (blockIncl q q⁻¹ 0 (by omega) a * blockIncl q q⁻¹ (m + 1) le_rfl b) =
      ∑ mu, ∑ nu, (pairMult q hq hq2 m m' lam mu nu : K) *
        (heckeChar q hq hq2 m mu a * heckeChar q hq hq2 m' nu b) := by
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
  have h1 := heckeChar_pair_mult q hq hq2 m m' lam (cycleWord q⁻¹ m α) (cycleWord q⁻¹ m' β)
  have h2 := character_word_append q⁻¹ (mul_inv_cancel₀ hq) (notRootOfUnity_iff_genericUnits.mp hq2)
    (blockList α) (blockList β) m m' (size_blockList α) (size_blockList β) lam
  rw [cycleWord, cycleWord, blockIncl_word_mul _ _ _ _ _ (size_blockList α) (size_blockList β),
    heckeChar_eq, h2] at h1
  simp only [sub_mul, sum_sub_distrib]
  rw [sub_eq_zero]
  simp only [heckeChar_eq] at h1
  exact h1.symm

/-- **The Littlewood–Richardson rule for characters of Hecke algebras**, for all `a`, `b`. -/
theorem heckeChar_pair (lam : Nat.Partition (m + 1 + m' + 1)) (a : Hecke K q q⁻¹ m)
    (b : Hecke K q q⁻¹ m') :
    heckeChar q hq hq2 (m + 1 + m') lam
        (blockIncl q q⁻¹ 0 (by omega) a * blockIncl q q⁻¹ (m + 1) le_rfl b) =
      ∑ mu, ∑ nu, (lrCoeff (partitionShape mu) (partitionShape nu) (partitionShape lam) : K) *
        (heckeChar q hq hq2 m mu a * heckeChar q hq hq2 m' nu b) := by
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

end Field

end QOU.SchurWeyl.HeckeLR
