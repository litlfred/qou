import HeckeTemperleyLieb.PresTwBasis
import QOU.Confinement.SeparatedSupportCount

/-!
# Separated supports: every item in one theorem

`separated_support_every_item` collects, for a ring `H` with a standard basis `T_w` and a cut
between two adjacent positions: the lengths of a left word, the joining crossing and a right word
add; the triple is recovered from the product; and the product `f g h` has the expected
coefficients, at most `|f| |g| |h|` basis words, and exactly that many when the ring of scalars has
no zero divisors. The group ring of the symmetric group is an example, and so is the algebra with
generators `σᵢ` and the relations `σᵢ² = a σᵢ + b`, braid and far commutation, for every `a`, `b`
(`heckeBasisPres`); the Hecke algebra is the case `a = q - q⁻¹`, `b = 1`.
-/

namespace QOU.Interactions.SeparatedSupportCount

open Equiv Finset
open QOU.IwahoriHecke.PresTwBasis QOU.IwahoriHecke.JonesNormalForm QOU.SchurWeyl.HeckeCoset

variable {n : ℕ} {R H : Type*} [CommRing R] [Ring H]

/-- The standard words of the algebra `σᵢ² = a σᵢ + b` with the braid relations multiply as in the
symmetric group when the lengths add, and no relation holds between them. -/
noncomputable def heckeBasisPres (N : ℕ) (a b : R) : HeckeBasis R (Pres N a b) (N + 1) where
  ι := algebraMap R (Pres N a b)
  T := Tw N a b
  central r x := Algebra.commutes r x
  T_one := by
    rcases subsingleton_or_nontrivial R with hR | hR
    · haveI := (algebraMap R (Pres N a b)).codomain_trivial
      exact Subsingleton.elim _ _
    exact Tw_one N a b
  T_mul x y h := by
    rcases subsingleton_or_nontrivial R with hR | hR
    · haveI := (algebraMap R (Pres N a b)).codomain_trivial
      exact Subsingleton.elim _ _
    have hx := stdWord_prod_eq N x
    have hy := stdWord_prod_eq N y
    have hxy : ((stdWord N x ++ stdWord N y).map adjT).prod = x * y := by
      rw [List.map_append, List.prod_append, hx, hy]
    have := prod_pgen_of_reduced N a b (stdWord N x ++ stdWord N y) (by
      rw [hxy, List.length_append, stdWord_length, stdWord_length]
      exact h.symm)
    rw [hxy, List.map_append, List.prod_append] at this
    exact this
  indep F h := by
    rcases subsingleton_or_nontrivial R with hR | hR
    · exact Subsingleton.elim _ _
    refine linearIndependent_iff.1 (Tw_linearIndependent N a b) F ?_
    rw [Finsupp.linearCombination_apply, ← h]
    exact Finsupp.sum_congr fun w _ => Algebra.smul_def _ _

/-- **Separated supports.** -/
theorem separated_support_every_item (c : Cut n) (B : HeckeBasis R H n) :
    (∀ u x v : Perm (Fin n), IsLeft c u → (x = 1 ∨ x = c.s) → IsRight c v →
      len (u * x * v) = len u + len x + len v ∧
        B.T u * B.T x * B.T v = B.T (u * x * v)) ∧
    (∀ u u' x x' v v' : Perm (Fin n), IsLeft c u → IsLeft c u' → (x = 1 ∨ x = c.s) →
      (x' = 1 ∨ x' = c.s) → IsRight c v → IsRight c v' → u * x * v = u' * x' * v' →
        u = u' ∧ x = x' ∧ v = v') ∧
    (∀ f g h : Perm (Fin n) →₀ R, Separated c f g h →
      elt B f * elt B g * elt B h =
        ∑ p ∈ f.support ×ˢ g.support ×ˢ h.support,
          B.ι (f p.1 * g p.2.1 * h p.2.2) * B.T (p.1 * p.2.1 * p.2.2) ∧
      ∃ F : Perm (Fin n) →₀ R, elt B F = elt B f * elt B g * elt B h ∧
        (∀ F', elt B F' = elt B f * elt B g * elt B h → F' = F) ∧
        F.support ⊆ (f.support ×ˢ g.support ×ˢ h.support).image
          (fun p => p.1 * p.2.1 * p.2.2) ∧
        F.support.card ≤ f.support.card * g.support.card * h.support.card ∧
        (NoZeroDivisors R →
          F.support.card = f.support.card * g.support.card * h.support.card)) ∧
    (∃ G : HeckeBasis R (MonoidAlgebra R (Perm (Fin n))) n,
      ∀ w, G.T w = MonoidAlgebra.of R (Perm (Fin n)) w) ∧
    (∀ (N : ℕ) (a b : R), ∃ G : HeckeBasis R (Pres N a b) (N + 1),
      (∀ r, G.ι r = algebraMap R (Pres N a b) r) ∧ G.T = Tw N a b) := by
  refine ⟨fun u x v hu hx hv => ⟨?_, T_mul_T_mul_T c B hu hx hv⟩,
    fun u u' x x' v v' hu hu' hx hx' hv hv' he => word_injOn c hu hu' hx hx' hv hv' he,
    fun f g h hs => ?_, ⟨groupAlgebra R n, fun _ => rfl⟩,
    fun N a b => ⟨heckeBasisPres N a b, fun _ => rfl, rfl⟩⟩
  · rcases hx with rfl | rfl
    · have h1 : len (1 : Perm (Fin n)) = 0 := by
        have := len_mul_of_preserves (1 : Perm (Fin n)) 1 fun i j hij h =>
          absurd h (not_lt.2 hij.le)
        rw [one_mul] at this
        omega
      rw [mul_one, len_left_right c hu hv, h1, add_zero]
    · rw [len_left_swap_right c hu hv, len_left_swap c hu]
  · have he := elt_mul_elt_mul_elt c B hs
    refine ⟨?_, prod3 f g h, he.symm, fun F' h' => elt_injective B (h'.trans he),
      support_subset_image f g h, card_support_le f g h, fun hR => ?_⟩
    · rw [he, prod3, elt_sum]
      refine sum_congr rfl fun p _ => ?_
      rw [elt, Finsupp.sum_single_index (by rw [map_zero, zero_mul])]
      rfl
    · haveI := hR
      exact card_support_eq c hs

end QOU.Interactions.SeparatedSupportCount
