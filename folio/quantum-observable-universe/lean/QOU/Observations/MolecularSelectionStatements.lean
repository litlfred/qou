import QOU.Observations.RingOfElectrons
import Mathlib.Algebra.BigOperators.Fin

/-!
# What the ordering of strands selects in H₂, CH₄, CO₂ and benzene: the statements of the paper

One theorem for each block of the chapter on molecules, assembled from
`QOU.Observations.MolecularOrderingSelection` and `QOU.Observations.RingOfElectrons`. Least `Φ₁`, a sum
of logarithms, is least product of the traced letter values, so no logarithm occurs.

* `h2_interleaved_least`: `prop:h2-lp-dual-binding`.
* `ch4_no_symmetric_ordering`: `prop:ch4-lp-dual-binding`.
* `co2_bond_orders_and_tie`: `prop:co2-lp-dual-binding`.
* `benzene_ring_below_pairs`: `prop:benzene-threading-emergence`.
-/

set_option autoImplicit false

namespace QOU.Molecular.SelectionStatements

open QOU.Molecular.OrderingSelection QOU.Molecular.OrderingSelection.Strand
open QOU.Molecular.RingOfElectrons

section Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q p z : R}

/-- **H₂.** Let `q > 1`, `p = q⁻¹`, and let `z` be the trace of `σ` and `tr 5` that of `σ⁵`. Among the
orderings with an electron between two protons, `[p₁, e₂, p₂, e₁]` is least. Its value is `z² tr 5`, less
than the value `(tr 5)²` of two separate atoms. Without the condition `[e₁, p₂, p₁, e₂]` lies lower. -/
theorem h2_interleaved_least (hqp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (hq : 1 < q)
    (pp ee : R) :
    (∀ a b c d : Strand, [a, b, c, d].Nodup → Linked a b c d →
        value z (tr (q - p) z 5) pp ee p1 e2 p2 e1 ≤ value z (tr (q - p) z 5) pp ee a b c d) ∧
      value z (tr (q - p) z 5) pp ee p1 e2 p2 e1 = z ^ 2 * tr (q - p) z 5 ∧
      0 < z ^ 2 * tr (q - p) z 5 ∧
      z ^ 2 * tr (q - p) z 5 < tr (q - p) z 5 ^ 2 ∧
      value z (tr (q - p) z 5) z ee e1 p2 p1 e2 < value z (tr (q - p) z 5) z ee p1 e2 p2 e1 := by
  have hv : value z (tr (q - p) z 5) pp ee p1 e2 p2 e1 = z ^ 2 * tr (q - p) z 5 := by
    simp only [value, letter]
    ring
  have h0 := trace_pos hz hq
  have hs := interleaved_lt_separated hqp hz hq (pp := pp) (ee := ee)
  rw [hv, ← pow_two] at hs
  exact ⟨fun a b c d hn hl => interleaved_least hqp hz hq a b c d hn hl, hv,
    mul_pos (pow_pos h0 2) (h0.trans (letters_lt hqp hz hq).2.2), hs, constraint_needed hqp hz hq⟩

/-- **Benzene.** For the crossing `σ⁻¹` and `q > 1`, the ring `T(2,6)` has a smaller Markov trace than
three separate pairs, however a braid `g` moves them, and than every chain of one to five bonds. The
word with one crossing for each neighbouring pair has a smaller trace than the ring. -/
theorem benzene_ring_below_pairs (hq : 1 < q) (hqp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3)
    {A : Type*} [Ring A] [Algebra R A] {a b c d e : A} {t : A → R}
    (T : MarkovTrace (-(q - p)) (z - (q - p)) a b c d e t) :
    (∀ g g' : A, g' * g = 1 → t (g * (a ^ 2 * c ^ 2 * e ^ 2) * g') = t (a ^ 2 * c ^ 2 * e ^ 2)) ∧
      t ((a * b * c * d * e) * (a * b * c * d * e)) < t (a ^ 2 * c ^ 2 * e ^ 2) ∧
      t ((a * b * c * d * e) * (a * b * c * d * e)) < t (a ^ 2) ∧
      t ((a * b * c * d * e) * (a * b * c * d * e)) < t (a ^ 2 * b ^ 2) ∧
      t ((a * b * c * d * e) * (a * b * c * d * e)) < t (a ^ 2 * b ^ 2 * c ^ 2) ∧
      t ((a * b * c * d * e) * (a * b * c * d * e)) < t (a ^ 2 * b ^ 2 * c ^ 2 * d ^ 2) ∧
      t ((a * b * c * d * e) * (a * b * c * d * e)) < t (a ^ 2 * b ^ 2 * c ^ 2 * d ^ 2 * e ^ 2) ∧
      t (a * b * c * d * e) < t ((a * b * c * d * e) * (a * b * c * d * e)) := by
  have g : ∀ {S : Set A} {y : A}, y ∈ S → y ^ 2 ∈ Algebra.adjoin R S := fun hy =>
    Subalgebra.pow_mem _ (Algebra.subset_adjoin hy) 2
  have hb := fun {m : ℕ} (hm : m ≤ 5) => ring_lt_bonds_inv hq hqp hz hm
  have l1 := trace_pow T.sq_a T.linear T.one T.markov_a 2
  have l2 : t (a ^ 2 * b ^ 2) = tr (-(q - p)) (z - (q - p)) 2 ^ 2 := by
    rw [bond T T.sq_b (T.markov_b _ (g (by simp))), l1, pow_two]
  have l3 : t (a ^ 2 * b ^ 2 * c ^ 2) = tr (-(q - p)) (z - (q - p)) 2 ^ 3 := by
    rw [bond T T.sq_c (T.markov_c _ (Subalgebra.mul_mem _ (g (by simp)) (g (by simp)))), l2]
    ring
  have l4 : t (a ^ 2 * b ^ 2 * c ^ 2 * d ^ 2) = tr (-(q - p)) (z - (q - p)) 2 ^ 4 := by
    rw [bond T T.sq_d (T.markov_d _ (Subalgebra.mul_mem _ (Subalgebra.mul_mem _ (g (by simp))
      (g (by simp))) (g (by simp)))), l3]
    ring
  refine ⟨fun _ _ h => trace_conj T h _, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [trace_ring T, trace_pairs T]; exact hb (by norm_num)
  · rw [trace_ring T, l1]; simpa using hb (m := 1) (by norm_num)
  · rw [trace_ring T, l2]; exact hb (by norm_num)
  · rw [trace_ring T, l3]; exact hb (by norm_num)
  · rw [trace_ring T, l4]; exact hb (by norm_num)
  · rw [trace_ring T, trace_links T]; exact hb le_rfl
  · rw [trace_ring T, trace_chain T]; exact chain_lt_ring_inv hq hqp hz

/-- **CH₄.** Let `Φ` be a function on the orderings `π` of the strands `X` that does not change under an
exchange `s` of two hydrogens. No ordering is fixed by `s`, and none is a strict minimum of `Φ`. No three
points of a line are at equal distances. Four equal bond energies add up to four times one of them. -/
theorem ch4_no_symmetric_ordering {X P V : Type*} [Preorder V] (Φ : (P ≃ X) → V)
    {s : Equiv.Perm X} (hs : s ≠ 1) (hΦ : ∀ π, Φ (π.trans s) = Φ π) :
    (∀ π : P ≃ X, π.trans s ≠ π) ∧
      (¬ ∃ π, ∀ π', π' ≠ π → Φ π < Φ π') ∧
      (∀ x y w : R, x ≠ y → |x - y| = |y - w| → |x - y| ≠ |x - w|) ∧
      ∀ (E : Fin 4 → R) (E₀ : R), (∀ i, E i = E₀) → ∑ i, E i = 4 * E₀ := by
  refine ⟨fun π => relabel_ne π hs, no_strict_minimiser Φ hs hΦ,
    fun x y w h h1 h2 => no_equidistant_triple h h1 h2, fun E E₀ h => ?_⟩
  simp only [h, Fin.sum_univ_four]
  ring

end Order

/-- **CO₂.** With capacity `2` for each oxygen and `4` for carbon, the only bond orders that fill
carbon are `(2, 2)`, and they are the only optimum of any value that increases with each bond
order. Let `w` be the letter values. If every atom's block of strands begins with a strand of one
species and ends with a strand of one species, so that the letters between blocks have one value `v`,
the orders `O C O` and `C O O` have the same value. -/
theorem co2_bond_orders_and_tie {R S : Type*} [CommRing R] (w : S → S → R) {v : R}
    (o c o' : List S) (a₁ a₂ a₃ b₁ b₂ b₃ : S)
    (h12 : w b₁ a₂ = v) (h23 : w b₂ a₃ = v) (h21 : w b₂ a₁ = v) (h13 : w b₁ a₃ = v) :
    (∀ k₁ k₂ : ℕ, k₁ ≤ 2 → k₂ ≤ 2 →
        k₁ + k₂ ≤ 4 ∧ (k₁ + k₂ = 4 → k₁ = 2 ∧ k₂ = 2)) ∧
      (∀ {V : Type*} [Preorder V] (f : ℕ × ℕ → V), StrictMono f →
        ∀ k : ℕ × ℕ, k ≤ (2, 2) → k ≠ (2, 2) → f k < f (2, 2)) ∧
      chain w ((a₁ :: o ++ [b₁]) ++ (a₂ :: c ++ [b₂]) ++ (a₃ :: o' ++ [b₃])) =
        chain w ((a₂ :: c ++ [b₂]) ++ (a₁ :: o ++ [b₁]) ++ (a₃ :: o' ++ [b₃])) :=
  ⟨fun _ _ _ _ => ⟨by omega, fun _ => ⟨by omega, by omega⟩⟩,
    fun _ hf _ hk hne => hf (lt_of_le_of_ne hk hne),
    block_order_tie w o c o' a₁ a₂ a₃ b₁ b₂ b₃ h12 h23 h21 h13⟩

end QOU.Molecular.SelectionStatements
