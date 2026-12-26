/-
# The `S₅` equivariance test on the even lepton ladder `T(2,2k)` passes exactly `k = 1, 2, 3`

Thread "Derive generations, chirality and mixing" (stability epic, sibling S2, 2026-12-04).
Bean `qou-xtcl` ("what excludes T(2,9)?"), parent `qou-x4qm`.

**Context.** `qou-xtcl` was posed for the odd torus-knot ladder `T(2,s)`, `s ∈ {3,5,7,9}`, and found
that the corpus's filters give four, three or two survivors, never three on a geometric ground.
On 2026-12-04 Carl confirmed the lepton words `e = Hopf = T(2,2)`, `μ = T(2,4)`,
`τ = T(2,6)` class (owner rulings ledger). Linking number is the generation: `lk T(2,2k) = k`.
So the generation question is now posed on the **even** ladder `T(2,2k)`, and "what excludes
`T(2,9)`" becomes "what excludes `T(2,8)`, `T(2,10)`, …".

**The two corpus tests** (`observations/s5-equivariant-torus-knots`, block
`prop:s5-equivariant-torus-knots`), read on the even ladder:

* the **cyclic test**: `S₅ = Aut(Σ₄)` has an element of order `2k` (the rotation `ℤ_{2k}` of
  `T(2,2k)` is realised);
* the **monodromy test**: `S₅` has an element whose order is the order of the Milnor-fibre
  monodromy of `z² + w^{2k}`, which is `lcm(2, 2k) = 2k` (Milnor 1968, Brieskorn–Pham).

For odd `s` the two tests differ (`2s` versus `s`), which is why the odd ladder gave `{3,5}`
or `{3}`. On the even ladder `lcm(2,2k) = 2k`, so **the two tests coincide**, and both pass
exactly for `k ∈ {1,2,3}` (`even_ladder_S5_test_iff`). The surviving links are
`T(2,2), T(2,4), T(2,6)`: the three ruled lepton words.

**What is proved and what is not (tier).**
* Proved here, tier *standard*: the group theory. `S₅` has an element of order `2k` iff
  `k ≤ 3` (`k ≥ 1`). This uses only the cycle-type description of element orders of `S₅`.
* Proved here, arithmetic only: the Seifert-algorithm genus of the 2-strand closure of `σ^{2k}`
  is `k − 1` (`seifertGenus_even`), so the genus bound `g ≤ 4` alone admits `k ≤ 5`: five
  links. The equivariance test is strictly stronger than the genus bound here, as on the odd
  ladder.
* **Not** proved: that "carries a generation" means "passes the `S₅` equivariance test". That
  bridge is the open content of `qou-x4qm` (i). It is stated below as the named hypothesis
  `EquivariantGenerationBridge`, with no instance. Under it, the generation count is three
  (`generation_count_three_of_bridge`).
* **The bridge cannot be read as a literal equivariant embedding.** Realising the Milnor monodromy
  by an automorphism of `Σ₄` fails for `k = 2, 3` (`EvenLadderMonodromyFixedPoints`), so the order
  test is a numerical agreement, not a second derivation of the count.
* No measured value enters. The ladder and the test were fixed before this count was made
  (the test since 2026-10-10, the words by Carl's tap on 2026-12-04), so nothing is fitted.

Side remark (not a ruling): the Higgs candidate `T(2,8)` (Carl left `4₁` and `T(2,8)` both open,
2026-12-04) fails the same test, since `S₅` has no element of order 8. If the equivariance test
were applied to every carrier and not only to generations, it would exclude `T(2,8)`.
-/
import Mathlib.Tactic
import Mathlib.GroupTheory.Perm.Cycle.Type
import MathlibExt.GermStabiliserCyclic

namespace QOU.StandardModel.EvenLeptonLadderS5Equivariance

open Equiv Equiv.Perm

/-- An element of order 2 in `S₅`. -/
theorem s5_has_order_two : ∃ σ : Perm (Fin 5), orderOf σ = 2 :=
  ⟨swap 0 1, orderOf_eq_prime (by decide) (by decide)⟩

/-- An element of order 4 in `S₅` (a 4-cycle). -/
theorem s5_has_order_four : ∃ σ : Perm (Fin 5), orderOf σ = 4 := by
  refine ⟨swap 0 1 * swap 1 2 * swap 2 3, ?_⟩
  have h := orderOf_eq_prime_pow (p := 2) (n := 1)
    (x := swap (0 : Fin 5) 1 * swap 1 2 * swap 2 3) (by decide) (by decide)
  simpa using h

/-- An element of order 6 in `S₅` (a transposition times a disjoint 3-cycle). -/
theorem s5_has_order_six : ∃ σ : Perm (Fin 5), orderOf σ = 6 := by
  set σ : Perm (Fin 5) := swap 0 1 * (swap 2 3 * swap 3 4) with hσ
  refine ⟨σ, ?_⟩
  have hd : orderOf σ ∣ 6 := orderOf_dvd_of_pow_eq_one (by rw [hσ]; decide)
  have h1 : σ ^ 1 ≠ 1 := by rw [hσ]; decide
  have h2 : σ ^ 2 ≠ 1 := by rw [hσ]; decide
  have h3 : σ ^ 3 ≠ 1 := by rw [hσ]; decide
  have hle := Nat.le_of_dvd (by norm_num) hd
  have hpos := orderOf_pos σ
  interval_cases h : orderOf σ
  · exact absurd (h ▸ pow_orderOf_eq_one σ) h1
  · exact absurd (h ▸ pow_orderOf_eq_one σ) h2
  · exact absurd (h ▸ pow_orderOf_eq_one σ) h3
  · norm_num at hd
  · norm_num at hd
  · rfl

/-- **Cyclic test on the even ladder.** For `k ≥ 1`, `S₅` has an element of order `2k`
iff `k ∈ {1, 2, 3}`. -/
theorem s5_has_order_two_mul_iff_even (k : ℕ) (hk : 1 ≤ k) :
    (∃ σ : Perm (Fin 5), orderOf σ = 2 * k) ↔ (k = 1 ∨ k = 2 ∨ k = 3) := by
  constructor
  · rintro ⟨σ, hσ⟩
    have hmem := GermStabiliserCyclic.perm_five_orderOf σ
    rw [hσ] at hmem
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hmem
    omega
  · rintro (rfl | rfl | rfl)
    · simpa using s5_has_order_two
    · simpa using s5_has_order_four
    · simpa using s5_has_order_six

/-- The monodromy order of the Milnor fibre of `z^a + w^b`: `lcm(a, b)`. On the even ladder
`a = 2`, `b = 2k` it is `2k`. -/
theorem monodromy_order_even (k : ℕ) : Nat.lcm 2 (2 * k) = 2 * k :=
  Nat.lcm_eq_right (Dvd.intro k rfl)

/-- **The two corpus tests coincide on the even ladder, and both pass exactly for
`k = 1, 2, 3`.** -/
theorem even_ladder_S5_test_iff (k : ℕ) (hk : 1 ≤ k) :
    ((∃ σ : Perm (Fin 5), orderOf σ = 2 * k) ↔ (k = 1 ∨ k = 2 ∨ k = 3)) ∧
    ((∃ σ : Perm (Fin 5), orderOf σ = Nat.lcm 2 (2 * k)) ↔ (k = 1 ∨ k = 2 ∨ k = 3)) := by
  refine ⟨s5_has_order_two_mul_iff_even k hk, ?_⟩
  rw [monodromy_order_even]
  exact s5_has_order_two_mul_iff_even k hk

/-- `T(2,8)` (`k = 4`) fails the test: `S₅` has no element of order 8. -/
theorem no_order_eight : ¬ ∃ σ : Perm (Fin 5), orderOf σ = 8 := by
  intro h
  have := (s5_has_order_two_mul_iff_even 4 (by norm_num)).1 (by simpa using h)
  omega

/-- Seifert-algorithm genus of the closure of `σ^{2k}` on two strands: two Seifert circles,
`2k` bands, two components, so `χ = 2 − 2k` and `g = (2 − χ − 2)/2 = k − 1`. Recorded as
arithmetic on the Seifert data; the topological statement (Seifert's algorithm gives a
minimal-genus surface for positive braids) is classical and is not formalised here. -/
def seifertGenus_even (k : ℕ) : ℕ := k - 1

/-- The genus bound `g ≤ 4` (Bring's surface has genus 4) admits `k ≤ 5`: five links,
`T(2,2)`, …, `T(2,10)`. -/
theorem genus_bound_admits (k : ℕ) (hk : 1 ≤ k) : seifertGenus_even k ≤ 4 ↔ k ≤ 5 := by
  unfold seifertGenus_even; omega

/-- The equivariance test is strictly stronger than the genus bound on the even ladder:
`k = 4, 5` pass the genus bound and fail the test. -/
theorem equivariance_strictly_stronger :
    seifertGenus_even 4 ≤ 4 ∧ seifertGenus_even 5 ≤ 4 ∧
    ¬ (∃ σ : Perm (Fin 5), orderOf σ = 2 * 4) ∧ ¬ (∃ σ : Perm (Fin 5), orderOf σ = 2 * 5) := by
  refine ⟨by decide, by decide, ?_, ?_⟩
  · rw [s5_has_order_two_mul_iff_even 4 (by norm_num)]; omega
  · rw [s5_has_order_two_mul_iff_even 5 (by norm_num)]; omega

/-- **Open bridge (`qou-x4qm` (i)), no instance.** A generation is carried by `T(2,2k)` exactly
when the `S₅` equivariance test passes. -/
class EquivariantGenerationBridge (carriesGeneration : ℕ → Prop) : Prop where
  iff_test : ∀ k, 1 ≤ k → (carriesGeneration k ↔ ∃ σ : Perm (Fin 5), orderOf σ = 2 * k)

/-- **Under the bridge, there are exactly three generations**, carried by `k = 1, 2, 3`. -/
theorem generation_count_three_of_bridge (carriesGeneration : ℕ → Prop)
    [h : EquivariantGenerationBridge carriesGeneration] (k : ℕ) (hk : 1 ≤ k) :
    carriesGeneration k ↔ (k = 1 ∨ k = 2 ∨ k = 3) := by
  rw [h.iff_test k hk]
  exact s5_has_order_two_mul_iff_even k hk

end QOU.StandardModel.EvenLeptonLadderS5Equivariance
