import MathlibContrib.Data.Fintype.ShellFillingExchange

/-!
# The shell-filling hypotheses are necessary

`ShellFillingExchange` proves that cost separation gives full inner shells at every optimum, and
that the pairing gap gives Hund's rule. This file proves the converses, so each of
`conj:shell-filling-cost-separation` and `conj:shell-filling-pairing-gap` is equivalent to the
filling rule it was introduced to imply, when the rule is asked at every electron count.

The reason is one construction. If the site `s` is not strictly cheaper than `t`, fill every site
strictly cheaper than `t`, and `t` itself. That occupation is optimal for its own electron count,
it occupies `t`, and it leaves `s` empty.

The electron count in the converse is the one the construction produces, so a rule known at one
count only does not force the inequality.
-/

set_option autoImplicit false

namespace QOU.Molecular.ShellFillingExchange

open Finset

variable {S R : Type*} [Fintype S] [DecidableEq S]
  [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Fill every site strictly cheaper than `t`, and `t`. -/
def fillBelow (c : S → R) (t : S) : S → R := fun u => if c u < c t ∨ u = t then 1 else 0

theorem isOptimal_fillBelow (c : S → R) (t : S) :
    IsOptimal c (∑ u, fillBelow c t u) (fillBelow c t) := by
  refine ⟨⟨fun u => ?_, fun u => ?_, rfl⟩, fun y hy => ?_⟩
  · unfold fillBelow; split_ifs <;> simp
  · unfold fillBelow; split_ifs <;> simp
  · have key : ∀ u, 0 ≤ (c u - c t) * (y u - fillBelow c t u) := fun u => by
      unfold fillBelow
      split_ifs with h
      · refine mul_nonneg_of_nonpos_of_nonpos ?_ (by linarith [hy.le_one u])
        rcases h with h | rfl
        · linarith
        · simp
      · push Not at h
        exact mul_nonneg (by linarith [h.1]) (by linarith [hy.nonneg u])
    have hsum := Finset.sum_nonneg fun u (_ : u ∈ univ) => key u
    have hexp : ∑ u, (c u - c t) * (y u - fillBelow c t u)
        = cost c y - cost c (fillBelow c t) - c t * (∑ u, y u - ∑ u, fillBelow c t u) := by
      simp only [cost, mul_sub, sub_mul, Finset.sum_sub_distrib, Finset.mul_sum]
      ring
    rw [hexp, hy.total] at hsum
    linarith

/-- **The exchange criterion.** For two different sites, `s` is full at every optimum that
occupies `t` exactly when `s` is strictly cheaper than `t`. -/
theorem full_iff_cheaper (c : S → R) {s t : S} (hst : s ≠ t) :
    (∀ (Z : R) (x : S → R), IsOptimal c Z x → 0 < x t → x s = 1) ↔ c s < c t := by
  refine ⟨fun h => ?_, fun h Z x hx ht => full_of_cheaper hx h ht⟩
  by_contra hc
  have h1 := h _ _ (isOptimal_fillBelow c t) (by simp [fillBelow])
  simp [fillBelow, hc, hst] at h1

/-- **Aufbau is equivalent to cost separation.** -/
theorem inner_full_iff_costSeparation {ι : Type*} [Preorder ι] (c : S → R) (shell : S → ι)
    (nval : ι) :
    (∀ (Z : R) (x : S → R), IsOptimal c Z x → ∀ t, shell t = nval → 0 < x t →
      ∀ s, shell s < nval → x s = 1) ↔ CostSeparation c shell nval := by
  refine ⟨fun h s t hs ht => ?_, fun h Z x hx t ht hocc => inner_full h hx ht hocc⟩
  have hst : s ≠ t := by rintro rfl; exact absurd hs (by simp [ht])
  exact (full_iff_cheaper c hst).1 fun Z x hx hocc => h Z x hx t ht hocc s hs

/-- **Hund's rule is equivalent to the pairing gap.** -/
theorem singles_before_pairs_iff_pairingGap {O : Type*} [Fintype O] [DecidableEq O]
    (c : O × Fin 2 → R) (valence : O → Prop) :
    (∀ (Z : R) (x : O × Fin 2 → R), IsOptimal c Z x → ∀ o, valence o → 0 < x (o, 1) →
      ∀ o', valence o' → x (o', 0) = 1) ↔ PairingGap c valence := by
  refine ⟨fun h o o' ho ho' => ?_, fun h Z x hx o ho hp => singles_before_pairs h hx ho hp⟩
  exact (full_iff_cheaper c (by simp)).1 fun Z x hx hocc => h Z x hx o ho hocc o' ho'

end QOU.Molecular.ShellFillingExchange
