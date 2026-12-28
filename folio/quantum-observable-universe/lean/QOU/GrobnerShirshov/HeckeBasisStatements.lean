/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.GrobnerShirshov.HeckeCommRing

/-!
# The Gröbner–Shirshov basis of the Hecke algebra: the full statement

`hecke_groebner_shirshov_basis` states every item of the page of the same name, and that the two
systems of rules present the same algebra.
-/

set_option autoImplicit false

namespace QOU.GrobnerShirshov.HeckeCommRing

open UGB.GrobnerShirshov UGB.GrobnerShirshov.NFBasis QOU.SchurWeyl.HeckeGS

variable {K : Type*} [CommRing K] (s t : K) {m : ℕ}

/-- **The two systems present the same algebra.** A family of elements of an algebra satisfies the
completed rules if and only if it satisfies the defining rules. -/
theorem eval_completed_iff (hm : 0 < m) {A : Type*} [Ring A] [Algebra K A] (φ : Fin m → A) :
    (∀ r ∈ (completed s t hm).rules, evalAlg φ r.relation = 0) ↔
      ∀ r ∈ (defining s t hm).rules, evalAlg φ r.relation = 0 := by
  constructor
  · rintro h r (hr | hr | ⟨x, y, l, h1, -, h3⟩)
    · exact h r (Or.inl hr)
    · exact h r (Or.inr (Or.inl hr))
    · exact h r (Or.inr (Or.inr ⟨x, y, l, h1, trivial, h3⟩))
  · intro h
    have hq : ∀ a, φ a * φ a = s • φ a + t • 1 := fun a => by
      have e := h _ (Or.inl ⟨a, rfl⟩)
      rw [quadRule, evalAlg_ofTerms] at e
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, one_smul, neg_smul,
        add_zero, List.prod_cons, List.prod_nil, mul_one] at e
      rw [← sub_eq_zero, ← e]; abel
    have hf : ∀ a b : Fin m, (b : ℕ) + 1 < a → φ a * φ b = φ b * φ a := fun a b hab => by
      have e := h _ (Or.inr (Or.inl ⟨a, b, hab, rfl⟩))
      rw [farRule, evalAlg_ofTerms] at e
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, one_smul, neg_smul,
        add_zero, List.prod_cons, List.prod_nil, mul_one] at e
      rw [← sub_eq_zero, ← e]; abel
    have hb : ∀ x y : Fin m, (x : ℕ) = y + 1 → φ x * (φ y * φ x) = φ y * (φ x * φ y) :=
      fun x y hxy => by
      have e := h _ (Or.inr (Or.inr ⟨x, y, [], by simp [Step, hxy], rfl, rfl⟩))
      rw [runRule, evalAlg_ofTerms] at e
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, one_smul, neg_smul,
        add_zero, List.cons_append, List.nil_append, List.prod_cons, List.prod_nil, mul_one] at e
      rw [← sub_eq_zero, ← e]; abel
    refine system_eval s t φ hq hf fun x y r hxy hr => ?_
    have hc : (r.map φ).prod * φ x = φ x * (r.map φ).prod := by
      induction r with
      | nil => simp
      | cons z r ih =>
        have hz := hr z List.mem_cons_self
        rw [List.map_cons, List.prod_cons, mul_assoc, ih fun w hw => hr w (List.mem_cons_of_mem _ hw),
          ← mul_assoc, ← mul_assoc, hf x z (by omega)]
    simp only [List.cons_append, List.map_cons, List.map_append, List.map_nil, List.prod_cons,
      List.prod_append, List.prod_nil, mul_one]
    rw [hc]
    simp only [← mul_assoc]
    rw [mul_assoc (φ x), hb x y hxy, ← mul_assoc]

/-- **The Gröbner–Shirshov basis of the Hecke algebra on `m + 1` strands**, over any commutative
ring and for all parameters `s`, `t`. The leading words of the rules. (1) The completed rules form a
Gröbner–Shirshov basis: normal forms are unique, and the irreducible words are a basis of the algebra
that the rules present. (2) The defining rules form one exactly when there are at most three strands;
from four strands on their irreducible words are linearly dependent. Both systems present the same
algebra. -/
theorem hecke_groebner_shirshov_basis [DecidableEq K] (hm : 0 < m) :
    ((∀ a : Fin m, (quadRule s t a).lm (wordOrder m) = [a, a]) ∧
      (∀ a b : Fin m, (b : ℕ) + 1 < a → (farRule a b : ReductionRule (Fin m) K).lm (wordOrder m) = [a, b]) ∧
      ∀ (x y : Fin m) (r : List (Fin m)), (x : ℕ) = y + 1 →
        (runRule x y r : ReductionRule (Fin m) K).lm (wordOrder m) = x :: y :: r ++ [x]) ∧
    (IsGrobnerShirshovBasis (Fin m) K (wordOrder m) (completed s t hm) ∧
      (∀ f n₁ n₂ : AlgElement (Fin m) K, ReducesToNF (wordOrder m) (completed s t hm) f n₁ →
        ReducesToNF (wordOrder m) (completed s t hm) f n₂ → AlgElement.CoeffEq n₁ n₂) ∧
      NormalFormBasis (wordOrder m) (completed s t hm)) ∧
    (Nontrivial K →
      (IsGrobnerShirshovBasis (Fin m) K (wordOrder m) (defining s t hm) ↔ m + 1 ≤ 3) ∧
      (4 ≤ m + 1 → ¬ LinearIndependent K (nfVec (ord := wordOrder m) (sys := defining s t hm)))) ∧
    ∀ {A : Type*} [Ring A] [Algebra K A] (φ : Fin m → A),
      (∀ r ∈ (completed s t hm).rules, evalAlg φ r.relation = 0) ↔
        ∀ r ∈ (defining s t hm).rules, evalAlg φ r.relation = 0 :=
  ⟨⟨quadRule_lm s t, fun _ _ h => farRule_lm h, fun _ _ r h => runRule_lm r h⟩,
    ⟨completed_isGrobnerShirshovBasis s t hm, fun _ _ _ => completed_normalForm_unique s t hm,
      completed_normalFormBasis s t hm⟩,
    fun _ => ⟨(defining_isGrobnerShirshovBasis_iff s t hm).trans (by omega),
      fun h => defining_not_linearIndependent s t (by omega)⟩, eval_completed_iff s t hm⟩

end QOU.GrobnerShirshov.HeckeCommRing
