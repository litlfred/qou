import QOU.Transcendental.Confinement.SU3OneNeighbour

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# How much several neighbours move the mean over an `SU(3)` link

The Wilson weight of one link `g` is `exp ((β / 3) ∑ i ∈ I, Re tr (g sᵢ))`, with `sᵢ` in `SU(3)`
and `#I ≤ 6`. If the `sᵢ` with `i ∈ J` change, then for `0 ≤ β ≤ 1/5` the mean of a function of `g`
that varies by at most `D` moves by at most `#J (5 β / 18) D` (`su3_one_link`). The neighbours are
changed one at a time.

Archimedean step: T3 `su3_one_link`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Finset ExponentialTilt

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- The Wilson weight of one link with neighbours `s i`, `i ∈ I`. -/
noncomputable def linkWeight {ι : Type*} (β : ℝ) (I : Finset ι) (s : ι → SU V) : C(SU V, ℝ) :=
  expC ((β / 3) • reTrMul V (∑ i ∈ I, op (s i)))

/-- **The influence of `#J` neighbours on the mean over one link.** -/
theorem su3_one_link (h3 : Module.finrank ℂ V = 3) {m : C(SU V, ℝ) →+ ℝ} (hm : GroupMean m)
    {β : ℝ} (hβ : 0 ≤ β) (hβ' : β ≤ 1 / 5) {ι : Type*} [DecidableEq ι] {I J : Finset ι}
    (hI : I.card ≤ 6) (hJ : J ⊆ I) {s s' : ι → SU V} (hs : ∀ i ∈ I, i ∉ J → s i = s' i)
    {u : C(SU V, ℝ)} {D : ℝ} (hu : ∀ x y, u x - u y ≤ D) :
    |m (linkWeight β I s * u) / m (linkWeight β I s) -
        m (linkWeight β I s' * u) / m (linkWeight β I s')| ≤ J.card * (5 * β / 18) * D := by
  induction J using Finset.induction_on generalizing s with
  | empty =>
    have : linkWeight β I s = linkWeight β I s' := by
      rw [linkWeight, linkWeight, sum_congr rfl fun i hi => by rw [hs i hi (notMem_empty i)]]
    rw [this, sub_self, abs_zero, card_empty, Nat.cast_zero, zero_mul, zero_mul]
  | insert j J hj ih =>
    have hjI : j ∈ I := hJ (mem_insert_self _ _)
    have h1 := ih ((subset_insert _ _).trans hJ) (s := Function.update s j (s' j))
      fun i hi hiJ => by
        by_cases hij : i = j
        · subst hij; rw [Function.update_self]
        · rw [Function.update_of_ne hij]
          exact hs i hi fun h => (mem_insert.1 h).elim hij hiJ
    have h2 := su3_one_neighbour h3 hm hβ hβ' (K := I.erase j)
      (by rw [card_erase_of_mem hjI]; omega) s (s' j) (s j) hu
    have e1 : ∑ i ∈ I.erase j, op (s i) + op (s j) = ∑ i ∈ I, op (s i) := sum_erase_add _ _ hjI
    have e2 : ∑ i ∈ I.erase j, op (s i) + op (s' j) =
        ∑ i ∈ I, op (Function.update s j (s' j) i) := by
      rw [← sum_erase_add _ _ hjI, Function.update_self]
      congr 1
      exact sum_congr rfl fun i hi => by rw [Function.update_of_ne (ne_of_mem_erase hi)]
    rw [e1, e2] at h2
    refine (abs_sub_le _ _ _).trans ((add_le_add h2 h1).trans (le_of_eq ?_))
    rw [card_insert_of_notMem hj]; push_cast; ring

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
