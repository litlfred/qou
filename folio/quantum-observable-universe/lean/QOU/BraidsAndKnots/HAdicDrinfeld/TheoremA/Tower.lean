import Mathlib.Algebra.Algebra.Hom.Rat
import QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA.BaseChange

/-!
# Drinfeld's Theorem A along a tower of nilpotent parameters

Bean `qou-0klr`. A formal parameter is a compatible family of nilpotent ones. For every `n` let `k n` be a commutative
`ℚ`-algebra, `c n ∈ k n` with `c n ^ n = 0`, `L n` a Lie algebra over `k n` and `t n ∈ L n ⊗ L n` symmetric and invariant,
with transition maps `k (n+1) → k n` and `L (n+1) → L n` that carry `c (n+1)` to `c n` and `t (n+1)` to `t n`. The case
`k n = K[h]/(h^n)`, `L n = 𝔤 ⊗ K[h]/(h^n)`, `c n = h` is Drinfeld's: a compatible family of elements of the `U(L n)^{⊗3}` is an
element of the `h`-adic completion of `U(𝔤)^{⊗3}[h]`.

* `exists_compatible_isAssociator`: one compatible family `Φ` satisfies the conditions of Theorem A at every level, for
  `R = exp(c t / 2)`;
* `compatible_isAssociator_unique`: two compatible families of solutions differ by a compatible family of twists.

Base ring (§7c): arbitrary commutative `ℚ`-algebras. Sorry-free.

-- Ref: [drinfeld1991] Leningrad Math. J. 2 (1991) 829–860, Theorem A
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA

open scoped TensorProduct
open QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon
open QOU.BraidsAndKnots.RationalAssociator

/-! ## One level -/

section Words

variable {k B : Type*} [CommRing k] [Ring B] [Algebra k B] [Algebra ℚ B]

theorem eval_word_mem_Lev (c : k) (a b : B) (w : List (Fin 2)) :
    eval (c • a) (c • b) (word w) ∈ Lev c w.length B := by
  induction w with
  | nil => exact mem_Lev.2 ⟨eval (c • a) (c • b) (word []), by simp⟩
  | cons i w ih =>
    obtain ⟨y, hy⟩ := mem_Lev.1 ih
    have h : eval (c • a) (c • b) (word (i :: w)) =
        eval (c • a) (c • b) (FreeAlgebra.ι ℚ i) * eval (c • a) (c • b) (word w) := by
      rw [← map_mul]; simp [word]
    have h' : ∃ z, eval (c • a) (c • b) (FreeAlgebra.ι ℚ i) = c • z := by
      fin_cases i
      · exact ⟨a, by simp [eval]⟩
      · exact ⟨b, by simp [eval]⟩
    obtain ⟨z, hz⟩ := h'
    refine mem_Lev.2 ⟨z * y, ?_⟩
    rw [h, hz, ← hy, smul_mul_smul_comm, List.length_cons, pow_succ']

/-- At multiples of `c` with `c ^ N = 0` the words of length `N` do not contribute. -/
theorem eval_seriesTrunc_succ (φ : List (Fin 2) → ℚ) {c : k} {N : ℕ} (hc : c ^ N = 0) (a b : B) :
    eval (c • a) (c • b) (seriesTrunc φ (N + 1)) = eval (c • a) (c • b) (seriesTrunc φ N) := by
  rw [seriesTrunc, seriesTrunc, map_sum, map_sum]
  refine (Finset.sum_subset (fun w hw => ?_) fun w hw hw' => ?_).symm
  · rw [mem_wordsBelow] at hw ⊢; omega
  · have hl : w.length = N := by rw [mem_wordsBelow] at hw hw'; omega
    obtain ⟨y, hy⟩ := mem_Lev.1 (eval_word_mem_Lev c a b w)
    rw [map_smul, ← hy, hl, hc, zero_smul, smul_zero]

end Words

section Semi

variable {k k' B B' : Type*} [CommRing k] [CommRing k'] {ρ : k →+* k'} [Ring B] [Algebra k B]
  [Ring B'] [Algebra k' B'] [Algebra ℚ B] [Algebra ℚ B']

theorem SemiAlgHom.map_eval (f : SemiAlgHom ρ B B') (a b : B) (p : FreeAlgebra ℚ (Fin 2)) :
    f (eval a b p) = eval (f a) (f b) p := by
  exact QOU.BraidsAndKnots.RationalAssociator.map_eval (f.toRingHom.toRatAlgHom) a b p

theorem SemiAlgHom.map_eval_smul (f : SemiAlgHom ρ B B') (c : k) (a b : B)
    (p : FreeAlgebra ℚ (Fin 2)) :
    f (eval (c • a) (c • b) p) = eval (ρ c • f a) (ρ c • f b) p := by
  rw [f.map_eval, f.map_smul, f.map_smul]

end Semi

/-! ## One transition -/

section Step

variable {k k' : Type*} [CommRing k] [CommRing k'] [Algebra ℚ k] [Algebra ℚ k'] {ρ : k →+* k'}
  {L L' : Type*} [LieRing L] [LieAlgebra k L] [LieRing L'] [LieAlgebra k' L'] (π : SemiLieHom ρ L L')
  {t : L ⊗[k] L} {t' : L' ⊗[k'] L'} {c : k} {c' : k'} {N : ℕ}

local notation "U" => UniversalEnvelopingAlgebra k L
local notation "U'" => UniversalEnvelopingAlgebra k' L'
local notation "ιt" => envelopeTensor (k := k) (L := L)
local notation "ιt'" => envelopeTensor (k := k') (L := L')

theorem envMap2_rHalf (hT : envMap2 π (ιt t) = ιt' t') (hρ : ρ c = c') (hc : c' ^ N = 0) :
    envMap2 π (rHalf t (N + 1) c) = rHalf t' N c' := by
  have h : ∀ j, envMap2 π ((algebraMap ℚ k ((2 ^ j * j.factorial : ℕ) : ℚ)⁻¹ * c ^ j) • ιt t ^ j) =
      (algebraMap ℚ k' ((2 ^ j * j.factorial : ℕ) : ℚ)⁻¹ * c' ^ j) • ιt' t' ^ j := fun j => by
    rw [SemiAlgHom.map_smul, map_mul, map_pow, map_pow, hT, hρ, ρ.map_rat_algebraMap]
  rw [rHalf, map_sum, Finset.sum_congr rfl fun j _ => h j, Finset.sum_range_succ, hc, mul_zero, zero_smul,
    add_zero, rHalf]

omit [Algebra ℚ k] [Algebra ℚ k'] in
theorem envMap3_eval_seriesTrunc [Algebra ℚ (T3 k U)] [Algebra ℚ (T3 k' U')]
    (hT : envMap2 π (ιt t) = ιt' t') (hρ : ρ c = c') (hc : c' ^ N = 0) (φ : List (Fin 2) → ℚ) :
    envMap3 π (eval (c • (cof3 (ιt t) : T3 k U)) (c • leg23 (ιt t)) (seriesTrunc φ (N + 1))) =
      eval (c' • (cof3 (ιt' t') : T3 k' U')) (c' • leg23 (ιt' t')) (seriesTrunc φ N) := by
  rw [SemiAlgHom.map_eval_smul, envMap3_cof3, envMap3_leg23, hT, hρ]
  exact eval_seriesTrunc_succ φ hc _ _

end Step

/-! ## One level, with the value of the associator -/

section Level

variable {k L : Type*} [CommRing k] [Algebra ℚ k] [LieRing L] [LieAlgebra k L]

local notation "U" => UniversalEnvelopingAlgebra k L

/-- The solution of `exists_isAssociator` made from a formal associator `φ`, with its value. -/
theorem exists_isAssociator_of_formal {φ : List (Fin 2) → ℚ} (hφ : IsFormalAssociator φ) (t : L ⊗[k] L)
    (hs : TensorProduct.comm k L L t = t) (ht : ∀ x : L, ⁅x, t⁆ = 0) {N : ℕ} (hN : 2 ≤ N) {c : k}
    (hc : c ^ N = 0) [Algebra ℚ U] [IsScalarTower ℚ k U] {R : (U ⊗[k] U)ˣ}
    (hR : (R : U ⊗[k] U) = rHalf t N c) :
    ∃ Φ : (T3 k U)ˣ, IsAssociator (ofLie t hs ht) (counit k L) R Φ ∧
      (Φ : T3 k U) - 1 ∈ Lev c 1 (T3 k U) ∧
      (Φ : T3 k U) = eval (c • cof3 (envelopeTensor (k := k) (L := L) t))
        (c • leg23 (envelopeTensor (k := k) (L := L) t)) (seriesTrunc φ N) := by
  have hA := (hφ N hN).1
  have hv : (((ofLie t hs ht).assoc3Unit c hc hA.inv : (T3 k U)ˣ) : T3 k U) =
      eval (c • cof3 (ofLie t hs ht).t) (c • leg23 (ofLie t hs ht).t) (seriesTrunc φ N) :=
    assoc3_eq' (ofLie t hs ht) hc _
  refine ⟨(ofLie t hs ht).assoc3Unit c hc hA.inv, isAssociator_assoc3 (ofLie t hs ht)
    (ofLieCounit t hs ht) hc hA ?_, ?_, hv⟩
  · rw [hR, ← eval_expHalfTrunc]; rfl
  · have := eval_smul_sub_one (c := c) (cof3 (ofLie t hs ht).t : T3 k U) (leg23 (ofLie t hs ht).t) hA.const
    rwa [← hv] at this

end Level

/-! ## The tower -/

section Tower

variable {k L : ℕ → Type*} [∀ n, CommRing (k n)] [∀ n, Algebra ℚ (k n)] [∀ n, LieRing (L n)]
  [∀ n, LieAlgebra (k n) (L n)] {ρ : ∀ n, k (n + 1) →+* k n}
  (π : ∀ n, SemiLieHom (ρ n) (L (n + 1)) (L n)) (t : ∀ n, L n ⊗[k n] L n)
  (hs : ∀ n, TensorProduct.comm (k n) (L n) (L n) (t n) = t n) (ht : ∀ n, ∀ x : L n, ⁅x, t n⁆ = 0)
  {c : ∀ n, k n}

local notation "U" n => UniversalEnvelopingAlgebra (k n) (L n)

/-- The image of `t (n+1)` in `U(L n)^{⊗2}` is that of `t n`. -/
def CompatibleCasimir : Prop :=
  ∀ n, envMap2 (π n) (envelopeTensor (k := k (n + 1)) (L := L (n + 1)) (t (n + 1))) =
    envelopeTensor (k := k n) (L := L n) (t n)

variable {t}

include hs ht in
/-- **Theorem A along a tower, existence.** There is one compatible family `Φ ≡ 1` modulo `c` that, at every level,
commutes with the iterated coproduct and satisfies the pentagon, the counit condition and both hexagons for
`R = exp(c t / 2)`. This is the existence half of Drinfeld's Theorem A, for any Lie algebra over a `ℚ`-algebra. -/
theorem exists_compatible_isAssociator (hT : CompatibleCasimir π t)
    (hρ : ∀ n, ρ n (c (n + 1)) = c n) (hc : ∀ n, c n ^ n = 0) {R : ∀ n, ((U n) ⊗[k n] (U n))ˣ}
    (hR : ∀ n, (R n : (U n) ⊗[k n] (U n)) = rHalf (t n) (n + 2) (c n)) :
    ∃ Φ : ∀ n, (T3 (k n) (U n))ˣ,
      (∀ n, IsAssociator (ofLie (t n) (hs n) (ht n)) (counit (k n) (L n)) (R n) (Φ n) ∧
        (Φ n : T3 (k n) (U n)) - 1 ∈ Lev (c n) 1 (T3 (k n) (U n))) ∧
      ∀ n, (envMap3 (π n)).units (Φ (n + 1)) = Φ n := by
  letI : ∀ m, Algebra ℚ (U m) := fun m => Algebra.compHom (U m) (algebraMap ℚ (k m))
  haveI : ∀ m, IsScalarTower ℚ (k m) (U m) := fun m => IsScalarTower.of_algebraMap_eq fun _ => rfl
  obtain ⟨φ, hφ⟩ := exists_formal_rational_associator
  have h0 : ∀ n, c n ^ (n + 2) = 0 := fun n => by rw [pow_add, hc, zero_mul]
  choose Φ hΦ h1 hv using fun n =>
    exists_isAssociator_of_formal hφ (t n) (hs n) (ht n) (Nat.le_add_left 2 n) (h0 n) (hR n)
  refine ⟨Φ, fun n => ⟨hΦ n, h1 n⟩, fun n => Units.ext ?_⟩
  refine Eq.trans (congrArg (envMap3 (π n)) (hv (n + 1))) (Eq.trans ?_ (hv n).symm)
  exact envMap3_eval_seriesTrunc (π n) (hT n) (hρ n) (h0 n) φ

/-- **Theorem A along a tower, uniqueness.** Two compatible families of solutions for the same `R = exp(c t / 2)`, both
`≡ 1` modulo `c`, differ by a compatible family of twists by symmetric invariants `≡ 1` modulo `c`. The hypotheses `h1`, `h1'` (`Φ, Φ' ≡ 1`
modulo `c`) are not in Drinfeld's Theorem A. There they follow from the counit condition, because the units of an
enveloping algebra over a field are scalars; that step is `sub_one_mem_Lev`, and the statement with no such hypothesis is
`theoremA_tower`, both in the package that proves the Poincaré–Birkhoff–Witt theorem
(`Leitner2005/HAdic/AssociatorNormalised.lean`). -/
theorem compatible_isAssociator_unique (hc : ∀ n, c n ^ n = 0)
    {R : ∀ n, ((U n) ⊗[k n] (U n))ˣ}
    (hR : ∀ n, (R n : (U n) ⊗[k n] (U n)) = rHalf (t n) (n + 2) (c n))
    {Φ Φ' : ∀ n, (T3 (k n) (U n))ˣ}
    (h : ∀ n, IsAssociator (ofLie (t n) (hs n) (ht n)) (counit (k n) (L n)) (R n) (Φ n))
    (h' : ∀ n, IsAssociator (ofLie (t n) (hs n) (ht n)) (counit (k n) (L n)) (R n) (Φ' n))
    (h1 : ∀ n, (Φ n : T3 (k n) (U n)) - 1 ∈ Lev (c n) 1 (T3 (k n) (U n)))
    (h1' : ∀ n, (Φ' n : T3 (k n) (U n)) - 1 ∈ Lev (c n) 1 (T3 (k n) (U n)))
    (hΦ : ∀ n, (envMap3 (π n)).units (Φ (n + 1)) = Φ n)
    (hΦ' : ∀ n, (envMap3 (π n)).units (Φ' (n + 1)) = Φ' n) :
    ∃ F : ∀ n, ((U n) ⊗[k n] (U n))ˣ,
      (∀ n, IsTwist (ofLie (t n) (hs n) (ht n)) (counit (k n) (L n)) (F n) ∧
        (F n : (U n) ⊗[k n] (U n)) - 1 ∈ Lev (c n) 1 ((U n) ⊗[k n] (U n)) ∧
        twist (comul (k n) (L n)) (F n) (Φ n) = Φ' n) ∧
      ∀ n, (envMap2 (π n)).units (F (n + 1)) = F n := by
  have h0 : ∀ n, c n ^ (n + 2) = 0 := fun n => by rw [pow_add, hc, zero_mul]
  have key := fun n => twistSeq_spec (envelopeData (t n) (hs n) (ht n)) (h0 n) comul_coassoc
    (ofLieCounit (t n) (hs n) (ht n)).counit_left
    (hR n ▸ rHalf_sub_one (t n) (Nat.le_add_left 1 (n + 1)) (c n))
    (fun a => hR n ▸ rHalf_commute_comul (t n) (hs n) (ht n) (n + 2) (c n) a)
    (fun _ hX => hR n ▸ rHalf_commute (t n) (hs n) (ht n) hX (n + 2) (c n)) (h n) (h' n) (h1 n) (h1' n)
  refine ⟨fun n => (twistSeq (envelopeData (t n) (hs n) (ht n)) (h0 n) ⟨Φ n, h1 n⟩ ⟨Φ' n, h1' n⟩ (n + 2) :
    ((U n) ⊗[k n] (U n))ˣ), key, fun n => ?_⟩
  refine (envMap2_twistSeq (π n) (t (n + 1)) (hs (n + 1)) (ht (n + 1)) (t n) (hs n) (ht n) (h0 (n + 1)) (h0 n)
    ⟨Φ (n + 1), h1 (n + 1)⟩ ⟨Φ' (n + 1), h1' (n + 1)⟩ ⟨Φ n, h1 n⟩ ⟨Φ' n, h1' n⟩ (hΦ n) (hΦ' n) (n + 3)).trans ?_
  -- the step after the last one is trivial, because the twist already carries `Φ` to `Φ'`
  refine (congrArg (· * _) (Units.ext ?_)).trans (one_mul _)
  refine (stepTwist_val _ _ _ _).trans ?_
  have hT := congrArg (Units.val (α := T3 (k n) (U n))) (key n).2.2
  refine (congrArg (fun x => 1 - (envelopeData (t n) (hs n) (ht n)).s ((envelopeData (t n) (hs n) (ht n)).winv x))
    (sub_eq_zero.2 hT.symm)).trans ?_
  rw [map_zero, map_zero, sub_zero]; rfl

end Tower

end QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA
