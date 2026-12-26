import BraidKnotOctonion.SkewHowe.DegreeAction
import BraidKnotOctonion.SkewHowe.TorusImage
import MathlibExt.QuantumExterior.Columns

/-!
# The weight spaces of the quantum group of the column index

The part of multidegree `k` of `QExt q n m` is the space on which every `L_p` acts by `q^{k_p}`
(`mem_part_iff_colK`).

**Base ring (§7c).** Every commutative ring in which `q^i - q^j` is a unit for `i ≠ j`. The inclusion
of the part in the weight space (`colK_of_mem_part`) needs no hypothesis.

-- Ref: [cautis-kamnitzer-morrison2014] Theorem 4.2.2 (4).
-/

namespace QOU.SkewHowe

open MathlibExt.QuantumExterior

variable {R : Type*} [CommRing R] {q : Rˣ} {n m : ℕ}

theorem colK_letters (c : Fin m → R) {K : ℕ} (g : Fin K → Fin n × Fin m) :
    colK q c (letters q g) = (∏ k, c (g k).2) • letters q g := by
  induction K with
  | zero => simp [letters]
  | succ K ih =>
    rw [letters_succ, map_mul, ih, colK_gen, Fin.prod_univ_succ, smul_mul_smul_comm]

/-- On the part of multidegree `k` the operator `L_p` is `q^{k_p}`. -/
theorem colK_of_mem_part {k : Fin m → ℕ} {a : QExt q n m} (ha : a ∈ part q n unitDeg k) (p : Fin m) :
    colK q (glWt q p) a = (q : R) ^ k p • a := by
  have key : ∀ a : QExt q n m, colK q (glWt q p) (comp unitDeg k a)
      = (q : R) ^ k p • comp unitDeg k a := by
    intro a
    have h : a ∈ Submodule.span R
        {a : QExt q n m | ∃ (K : ℕ) (g : Fin K → _), a = letters q g} := by
      rw [span_letters]; trivial
    induction h using Submodule.span_induction with
    | mem a ha =>
      obtain ⟨K, g, rfl⟩ := ha
      rw [comp_of_mem (letters_mem unitDeg g)]
      split_ifs with e
      · rw [colK_letters, prod_glWt q p fun k => (g k).2]
        congr 2
        rw [← e, Finset.sum_apply, count, Finset.card_filter]
        exact Finset.sum_congr rfl fun k _ => by
          rw [unitDeg, Pi.single_apply]; exact if_congr eq_comm rfl rfl
      · rw [map_zero, smul_zero]
    | zero => rw [map_zero, map_zero, smul_zero]
    | add a b _ _ ha hb => rw [map_add, map_add, ha, hb, smul_add]
    | smul r a _ ha => rw [map_smul, map_smul, ha, smul_comm]
  have h := key a
  rwa [comp_of_mem ha, if_pos rfl] at h

/-- **The part of multidegree `k` is the weight space `k` of the quantum group of the column
index.** -/
theorem mem_part_iff_colK (hq : ∀ i j : ℕ, i ≠ j → IsUnit ((q : R) ^ i - (q : R) ^ j))
    {k : Fin m → ℕ} {a : QExt q n m} :
    a ∈ part q n unitDeg k ↔ ∀ p, colK q (glWt q p) a = (q : R) ^ k p • a := by
  refine ⟨colK_of_mem_part, fun h => ?_⟩
  have comm : ∀ (g : Fin m → ℕ) (p : Fin m) (b : QExt q n m),
      comp unitDeg g (colK q (glWt q p) b) = (q : R) ^ g p • comp unitDeg g b := by
    intro g p b
    obtain ⟨A, hA⟩ := sum_comp (unitDeg (m := m)) b
    conv_lhs => rw [hA]
    conv_rhs => rw [hA]
    simp only [map_sum, Finset.smul_sum]
    refine Finset.sum_congr rfl fun g' _ => ?_
    rw [colK_of_mem_part (comp_mem unitDeg g' b), map_smul, comp_of_mem (comp_mem unitDeg g' b)]
    split_ifs with e
    · rw [e]
    · rw [smul_zero, smul_zero]
  have h0 : ∀ g, g ≠ k → comp unitDeg g a = 0 := by
    intro g hg
    obtain ⟨p, hp⟩ := Function.ne_iff.1 hg
    have h1 := comm g p a
    rw [h p, map_smul] at h1
    refine (hq _ _ hp).smul_left_cancel.1 ?_
    rw [sub_smul, ← h1, sub_self, smul_zero]
  obtain ⟨A, hA⟩ := sum_comp (unitDeg (m := m)) a
  have e : a = comp unitDeg k a := by
    by_cases hk : k ∈ A
    · conv_lhs => rw [hA]
      exact Finset.sum_eq_single_of_mem k hk fun g _ hg => h0 g hg
    · have h2 : a = 0 := by
        rw [hA]; exact Finset.sum_eq_zero fun g hg => h0 g fun h => hk (h ▸ hg)
      rw [h2, map_zero]
  rw [e]
  exact comp_mem _ _ _

end QOU.SkewHowe
