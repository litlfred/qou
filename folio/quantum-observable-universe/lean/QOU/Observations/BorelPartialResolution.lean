import MathlibExt.BorelRank
import Mathlib.RingTheory.Polynomial.GaussLemma
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.NumberTheory.NumberField.InfinitePlace.Basic
import Mathlib.NumberTheory.NumberField.Units.DirichletTheorem
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.Analysis.Calculus.LocalExtr.Polynomial
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

/-!
# Borel partial resolution of the keystone sharpness target

Compiled formalisation of `prop:borel-partial-resolution`.

Borel's rank theorem is `KTheory.borel_rank_theorem`, and `borel_partial_resolution_kGroups`
(`QOU.Observations.BorelPartialResolutionKGroups`) applies it to these fields. Here it
enters as the formula
`borelRankPredicted n r₁ r₂` (`r₂` for even `n`, `r₁ + r₂` for odd `n`) of
`MathlibExt.BorelRank`, evaluated at the numbers of real and complex places of each field.
What is proved here is the arithmetic of the four Bring-natural fields of Table 1: their
signatures `(r₁, r₂)`, the values of the formula on those fields at depth `2` (`K₃`) and
depth `3` (`K₅`), and, by Dirichlet's unit theorem, the ranks of their unit groups.

* `ℚ(ζ₆) = ℚ(ζ₃)` and `ℚ(i) = ℚ(ζ₄)` have signature `(0, 1)`, `ℚ(ζ₅)` has `(0, 2)`
  (Mathlib's cyclotomic place counts, on `CyclotomicField n ℚ`).
* The Bring quintic `x⁵ − 5x − 1` is irreducible over `ℚ` (Gauss's lemma, and a
  monic factor of degree `1` or `2` over `ℤ` is excluded by its values at
  `0, ±1, ±2`); its root field has degree `5` and exactly three real places
  (three sign changes and at most three real roots by Rolle, since the derivative
  `5x⁴ − 5` has the two real roots `±1`), hence signature `(3, 1)`.
-/

namespace QOU.AppendixSurreals.BorelPartialResolution

open BorelRank Polynomial NumberField NumberField.InfinitePlace

/-- For even `n` the rank formula counts the complex places. -/
theorem borelRankPredicted_of_even {n : ℕ} (hn : Even n) (r1 r2 : ℕ) :
    borelRankPredicted n r1 r2 = r2 :=
  if_pos (Nat.even_iff.mp hn)

/-- For odd `n` the rank formula counts all infinite places. -/
theorem borelRankPredicted_of_odd {n : ℕ} (hn : Odd n) (r1 r2 : ℕ) :
    borelRankPredicted n r1 r2 = r1 + r2 :=
  if_neg (by rw [Nat.odd_iff.mp hn]; decide)

/-! ## The Bring quintic over `ℤ` and `ℚ` -/

noncomputable def bringZ : ℤ[X] := X ^ 5 - C 5 * X - 1

lemma bringZ_monic : bringZ.Monic := by
  unfold bringZ; monicity!

lemma bringZ_natDegree : bringZ.natDegree = 5 := by
  unfold bringZ; compute_degree!

lemma bringZ_eval (x : ℤ) : bringZ.eval x = x ^ 5 - 5 * x - 1 := by
  simp [bringZ]

lemma dvd_of_mul_eq {f g : ℤ[X]} (h : f * g = bringZ) (x : ℤ) :
    g.eval x ∣ x ^ 5 - 5 * x - 1 := by
  rw [← bringZ_eval, ← h, eval_mul]; exact dvd_mul_left _ _

lemma int_bound {a n : ℤ} (h : a ∣ n) (hn : n ≠ 0) : -|n| ≤ a ∧ a ≤ |n| := by
  have := Int.le_of_dvd (abs_pos.mpr hn) ((dvd_abs a n).mpr h)
  have h2 : -a ∣ n := (neg_dvd).mpr h
  have := Int.le_of_dvd (abs_pos.mpr hn) ((dvd_abs (-a) n).mpr h2)
  constructor <;> linarith

theorem bringZ_irreducible : Irreducible bringZ := by
  rw [bringZ_monic.irreducible_iff_natDegree']
  refine ⟨?_, ?_⟩
  · intro h
    have := congrArg natDegree h
    rw [bringZ_natDegree, natDegree_one] at this
    omega
  intro f g _ hg hfg hdeg
  rw [bringZ_natDegree] at hdeg
  simp only [Finset.mem_Ioc] at hdeg
  have h0 := dvd_of_mul_eq hfg 0
  have h1 := dvd_of_mul_eq hfg 1
  have hm1 := dvd_of_mul_eq hfg (-1)
  have h2 := dvd_of_mul_eq hfg 2
  have hm2 := dvd_of_mul_eq hfg (-2)
  norm_num at h0 h1 hm1 h2 hm2
  rcases (show g.natDegree = 1 ∨ g.natDegree = 2 by omega) with hd | hd
  · rw [hg.as_sum, hd] at h0 h1
    simp [Finset.sum_range_succ] at h0 h1
    set a := g.coeff 0
    obtain ⟨ha1, ha2⟩ := int_bound h0 (by norm_num)
    norm_num at ha1 ha2
    interval_cases a <;> revert h0 h1 <;> decide
  · rw [hg.as_sum, hd] at h0 h1 hm1 h2 hm2
    simp [Finset.sum_range_succ] at h0 h1 hm1 h2 hm2
    set c := g.coeff 0
    set b := g.coeff 1
    obtain ⟨hc1, hc2⟩ := int_bound h0 (by norm_num)
    obtain ⟨hb1, hb2⟩ := int_bound h1 (by norm_num)
    norm_num at hc1 hc2 hb1 hb2
    have hb3 : -8 ≤ b := by linarith
    have hb4 : b ≤ 6 := by linarith
    interval_cases c <;> interval_cases b <;> revert h0 h1 hm1 h2 hm2 <;> decide

/-! ## Real roots of the Bring quintic -/

noncomputable def bringR : ℝ[X] := X ^ 5 - C 5 * X - 1

lemma bringR_eval (x : ℝ) : bringR.eval x = x ^ 5 - 5 * x - 1 := by simp [bringR]

lemma bringR_ne_zero : bringR ≠ 0 := by
  intro h; have := congrArg (eval 0) h; simp [bringR] at this

lemma exists_root_Ioo {a b : ℝ} (hab : a ≤ b) (ha : 0 < bringR.eval a ∨ bringR.eval a < 0)
    (hs : bringR.eval a * bringR.eval b < 0) : ∃ r ∈ Set.Ioo a b, bringR.IsRoot r := by
  have hc : ContinuousOn (fun x => bringR.eval x) (Set.Icc a b) :=
    bringR.continuous.continuousOn
  rcases lt_or_gt_of_ne (show bringR.eval a ≠ 0 by rcases ha with h | h <;> linarith) with h | h
  · have hb : 0 < bringR.eval b := by nlinarith
    obtain ⟨r, hr, hr0⟩ := intermediate_value_Ioo hab hc ⟨h, hb⟩
    exact ⟨r, hr, hr0⟩
  · have hb : bringR.eval b < 0 := by nlinarith
    obtain ⟨r, hr, hr0⟩ := intermediate_value_Ioo' hab hc ⟨hb, h⟩
    exact ⟨r, hr, hr0⟩

lemma three_le_card_roots : 3 ≤ bringR.roots.toFinset.card := by
  obtain ⟨r1, ⟨h1a, h1b⟩, hr1⟩ := exists_root_Ioo (a := -2) (b := -1) (by norm_num)
    (by right; rw [bringR_eval]; norm_num) (by rw [bringR_eval, bringR_eval]; norm_num)
  obtain ⟨r2, ⟨h2a, h2b⟩, hr2⟩ := exists_root_Ioo (a := -1) (b := 0) (by norm_num)
    (by left; rw [bringR_eval]; norm_num) (by rw [bringR_eval, bringR_eval]; norm_num)
  obtain ⟨r3, ⟨h3a, h3b⟩, hr3⟩ := exists_root_Ioo (a := 1) (b := 2) (by norm_num)
    (by right; rw [bringR_eval]; norm_num) (by rw [bringR_eval, bringR_eval]; norm_num)
  have hsub : ({r1, r2, r3} : Finset ℝ) ⊆ bringR.roots.toFinset := by
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rw [Multiset.mem_toFinset, mem_roots bringR_ne_zero]
    rcases hx with rfl | rfl | rfl <;> assumption
  have hcard : ({r1, r2, r3} : Finset ℝ).card = 3 := by
    rw [Finset.card_insert_of_notMem, Finset.card_pair]
    · intro h; linarith [h ▸ h2a]
    · simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
      constructor <;> intro h <;> linarith
  exact hcard ▸ Finset.card_le_card hsub

lemma derivative_bringR_eval (x : ℝ) : (derivative bringR).eval x = 5 * x ^ 4 - 5 := by
  simp [bringR]; norm_num

lemma card_roots_le_three : bringR.roots.toFinset.card ≤ 3 := by
  have h := card_roots_toFinset_le_derivative bringR
  have hd : (derivative bringR).roots.toFinset ⊆ ({1, -1} : Finset ℝ) := by
    intro x hx
    have hne : derivative bringR ≠ 0 := by
      intro h0; have := congrArg (eval 0) h0; rw [derivative_bringR_eval] at this; norm_num at this
    rw [Multiset.mem_toFinset, mem_roots hne, IsRoot, derivative_bringR_eval] at hx
    have h4 : (x ^ 2 - 1) * (x ^ 2 + 1) = 0 := by linear_combination hx / 5
    have hx2 : x ^ 2 - 1 = 0 := by
      rcases mul_eq_zero.mp h4 with h | h
      · exact h
      · nlinarith [sq_nonneg x]
    have : (x - 1) * (x + 1) = 0 := by linear_combination hx2
    simp only [Finset.mem_insert, Finset.mem_singleton]
    rcases mul_eq_zero.mp this with h | h
    · left; linarith
    · right; linarith
  have := (Finset.card_le_card hd).trans (Finset.card_le_two)
  omega

lemma card_roots_eq_three : bringR.roots.toFinset.card = 3 :=
  le_antisymm card_roots_le_three three_le_card_roots

noncomputable def bringQ : ℚ[X] := X ^ 5 - C 5 * X - 1

lemma bringQ_eq_map : bringQ = bringZ.map (algebraMap ℤ ℚ) := by
  simp [bringQ, bringZ, Polynomial.map_sub, Polynomial.map_mul, Polynomial.map_pow]
  rfl

lemma bringQ_irreducible : Irreducible bringQ := by
  rw [bringQ_eq_map]
  exact (bringZ_monic.irreducible_iff_irreducible_map_fraction_map (K := ℚ)).mp bringZ_irreducible

lemma bringQ_ne_zero : bringQ ≠ 0 := bringQ_irreducible.ne_zero

lemma bringQ_natDegree : bringQ.natDegree = 5 := by
  unfold bringQ; compute_degree!

lemma bringQ_map_real : bringQ.map (algebraMap ℚ ℝ) = bringR := by
  simp [bringQ, bringR]

/-- The field generated over `ℚ` by a root of the Bring quintic `x⁵ − 5x − 1`. -/
abbrev BringField : Type := AdjoinRoot bringQ

instance : Fact (Irreducible bringQ) := ⟨bringQ_irreducible⟩

noncomputable instance : Field BringField := AdjoinRoot.instField

instance : FiniteDimensional ℚ BringField :=
  (AdjoinRoot.powerBasis bringQ_ne_zero).finite

instance : NumberField BringField := ⟨⟩

lemma bringField_finrank : Module.finrank ℚ BringField = 5 := by
  rw [(AdjoinRoot.powerBasis bringQ_ne_zero).finrank, AdjoinRoot.powerBasis_dim, bringQ_natDegree]

/-- The real embeddings of `BringField` are its ring maps to `ℝ`. -/
noncomputable def realEmbeddingsEquiv :
    {φ : BringField →+* ℂ // ComplexEmbedding.IsReal φ} ≃ (BringField →+* ℝ) where
  toFun φ := φ.2.embedding
  invFun ψ := ⟨Complex.ofRealHom.comp ψ, by
    rw [ComplexEmbedding.isReal_iff]; apply RingHom.ext; intro x
    simp [ComplexEmbedding.conjugate_coe_eq]⟩
  left_inv φ := Subtype.ext (RingHom.ext fun x => by simp)
  right_inv ψ := RingHom.ext fun x => by simp [ComplexEmbedding.IsReal.embedding]

lemma bringField_nrRealPlaces : nrRealPlaces BringField = 3 := by
  rw [← card_real_embeddings, Fintype.card_eq_nat_card,
    Nat.card_congr realEmbeddingsEquiv,
    Nat.card_congr (RingHom.equivRatAlgHom _ _)]
  erw [Nat.card_congr (AdjoinRoot.equiv ℝ ℚ bringQ bringQ_ne_zero)]
  rw [show {x // x ∈ bringQ.aroots ℝ} = {x // x ∈ bringR.roots} by
    rw [aroots, bringQ_map_real]]
  rw [← card_roots_eq_three, Nat.card_eq_fintype_card]
  simp [← Multiset.mem_toFinset, Fintype.card_coe]

lemma bringField_nrComplexPlaces : nrComplexPlaces BringField = 1 := by
  have h := card_add_two_mul_card_eq_rank BringField
  rw [bringField_nrRealPlaces, bringField_finrank] at h
  omega

/-! ## Cyclotomic signatures -/

instance : IsCyclotomicExtension {3} ℚ (CyclotomicField 3 ℚ) := CyclotomicField.isCyclotomicExtension 3 ℚ
instance : IsCyclotomicExtension {4} ℚ (CyclotomicField 4 ℚ) := CyclotomicField.isCyclotomicExtension 4 ℚ
instance : IsCyclotomicExtension {5} ℚ (CyclotomicField 5 ℚ) := CyclotomicField.isCyclotomicExtension 5 ℚ

/-- `ℚ(ζ₃) = ℚ(ζ₆) = ℚ(√−3)` has no real place and one complex place. -/
theorem cyclotomic3_signature :
    nrRealPlaces (CyclotomicField 3 ℚ) = 0 ∧ nrComplexPlaces (CyclotomicField 3 ℚ) = 1 :=
  ⟨IsCyclotomicExtension.Rat.nrRealPlaces_eq_zero (CyclotomicField 3 ℚ) (n := 3) (by norm_num),
    by rw [IsCyclotomicExtension.Rat.nrComplexPlaces_eq_totient_div_two 3]; decide⟩

/-- `ℚ(ζ₄) = ℚ(i)` has no real place and one complex place. -/
theorem cyclotomic4_signature :
    nrRealPlaces (CyclotomicField 4 ℚ) = 0 ∧ nrComplexPlaces (CyclotomicField 4 ℚ) = 1 :=
  ⟨IsCyclotomicExtension.Rat.nrRealPlaces_eq_zero (CyclotomicField 4 ℚ) (n := 4) (by norm_num),
    by rw [IsCyclotomicExtension.Rat.nrComplexPlaces_eq_totient_div_two 4]; decide⟩

/-- `ℚ(ζ₅)` has no real place and two complex places. -/
theorem cyclotomic5_signature :
    nrRealPlaces (CyclotomicField 5 ℚ) = 0 ∧ nrComplexPlaces (CyclotomicField 5 ℚ) = 2 :=
  ⟨IsCyclotomicExtension.Rat.nrRealPlaces_eq_zero (CyclotomicField 5 ℚ) (n := 5) (by norm_num),
    by rw [IsCyclotomicExtension.Rat.nrComplexPlaces_eq_totient_div_two 5]; decide⟩

-- Mathlib's own build setting; the `ℤ`-module structure below is not found without it.
set_option maxSynthPendingDepth 3 in
/-- **Dirichlet's unit theorem on the same four fields.** The unit groups modulo torsion of
    the rings of integers of `ℚ(ζ₃)`, `ℚ(ζ₅)`, `ℚ(ζ₄)` and the Bring quintic field have ranks
    `r₁ + r₂ - 1 = 0, 1, 0, 3`. This is the row below Borel's range (`n = 1`). -/
theorem unit_ranks_table :
    Module.finrank ℤ (Additive ((𝓞 (CyclotomicField 3 ℚ))ˣ ⧸ Units.torsion _)) = 0 ∧
    Module.finrank ℤ (Additive ((𝓞 (CyclotomicField 5 ℚ))ˣ ⧸ Units.torsion _)) = 1 ∧
    Module.finrank ℤ (Additive ((𝓞 (CyclotomicField 4 ℚ))ˣ ⧸ Units.torsion _)) = 0 ∧
    Module.finrank ℤ (Additive ((𝓞 BringField)ˣ ⧸ Units.torsion _)) = 3 := by
  simp only [Units.rank_modTorsion, Units.rank, card_eq_nrRealPlaces_add_nrComplexPlaces,
    cyclotomic3_signature, cyclotomic4_signature, cyclotomic5_signature,
    bringField_nrRealPlaces, bringField_nrComplexPlaces]
  decide

set_option maxSynthPendingDepth 3 in
/-- **`prop:borel-partial-resolution`, Table 1.** For each Bring-natural field, the
    signature `(r₁, r₂)` counted by real and complex places, and the values of Borel's
    formula on that field, `borelRankPredicted 2 r₁ r₂` (`K₃`, depth 2) and
    `borelRankPredicted 3 r₁ r₂` (`K₅`, depth 3):
    `ℚ(ζ₆) = ℚ(ζ₃)`: `(0, 1)`, values `1, 1`; `ℚ(ζ₅)`: `(0, 2)`, values `2, 2`;
    `ℚ(i) = ℚ(ζ₄)`: `(0, 1)`, values `1, 1`; the root field of the irreducible quintic
    `x⁵ − 5x − 1`: degree `5`, `(3, 1)`, values `1, 4`. That these values are the ranks of
    the `K`-groups is Borel's theorem (`borel_partial_resolution_kGroups`). The last clause is
    `unit_ranks_table`: the unit groups, one step below Borel's range, have ranks
    `r₁ + r₂ - 1` by Dirichlet's unit theorem. -/
theorem borel_partial_resolution_table :
    (nrRealPlaces (CyclotomicField 3 ℚ) = 0 ∧ nrComplexPlaces (CyclotomicField 3 ℚ) = 1 ∧
      borelRankPredicted 2 (nrRealPlaces (CyclotomicField 3 ℚ))
        (nrComplexPlaces (CyclotomicField 3 ℚ)) = 1 ∧
      borelRankPredicted 3 (nrRealPlaces (CyclotomicField 3 ℚ))
        (nrComplexPlaces (CyclotomicField 3 ℚ)) = 1) ∧
    (nrRealPlaces (CyclotomicField 5 ℚ) = 0 ∧ nrComplexPlaces (CyclotomicField 5 ℚ) = 2 ∧
      borelRankPredicted 2 (nrRealPlaces (CyclotomicField 5 ℚ))
        (nrComplexPlaces (CyclotomicField 5 ℚ)) = 2 ∧
      borelRankPredicted 3 (nrRealPlaces (CyclotomicField 5 ℚ))
        (nrComplexPlaces (CyclotomicField 5 ℚ)) = 2) ∧
    (nrRealPlaces (CyclotomicField 4 ℚ) = 0 ∧ nrComplexPlaces (CyclotomicField 4 ℚ) = 1 ∧
      borelRankPredicted 2 (nrRealPlaces (CyclotomicField 4 ℚ))
        (nrComplexPlaces (CyclotomicField 4 ℚ)) = 1 ∧
      borelRankPredicted 3 (nrRealPlaces (CyclotomicField 4 ℚ))
        (nrComplexPlaces (CyclotomicField 4 ℚ)) = 1) ∧
    (Irreducible bringQ ∧ Module.finrank ℚ BringField = 5 ∧
      nrRealPlaces BringField = 3 ∧ nrComplexPlaces BringField = 1 ∧
      borelRankPredicted 2 (nrRealPlaces BringField)
        (nrComplexPlaces BringField) = 1 ∧ borelRankPredicted 3 (nrRealPlaces BringField)
        (nrComplexPlaces BringField) = 4) ∧
    (Module.finrank ℤ (Additive ((𝓞 (CyclotomicField 3 ℚ))ˣ ⧸ Units.torsion _)) = 0 ∧
    Module.finrank ℤ (Additive ((𝓞 (CyclotomicField 5 ℚ))ˣ ⧸ Units.torsion _)) = 1 ∧
    Module.finrank ℤ (Additive ((𝓞 (CyclotomicField 4 ℚ))ˣ ⧸ Units.torsion _)) = 0 ∧
    Module.finrank ℤ (Additive ((𝓞 BringField)ˣ ⧸ Units.torsion _)) = 3) := by
  refine ⟨?_, ?_, ?_, ?_, unit_ranks_table⟩ <;>
  simp [borelRankPredicted, cyclotomic3_signature, cyclotomic4_signature,
    cyclotomic5_signature, bringQ_irreducible, bringField_finrank, bringField_nrRealPlaces,
    bringField_nrComplexPlaces]

end QOU.AppendixSurreals.BorelPartialResolution
