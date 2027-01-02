import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.AbsoluteValue.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Data.Finset.Powerset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Local weights on sets of cells: a volume-uniform bound without positivity

`φ S` is a weight for each finite set `S` of cells, with values in a commutative ring `R` that has
an absolute value `v`. Three things are assumed.

* It is small: `v (φ S) ≤ x ^ #S`.
* It is local: `φ (K ∪ S) = φ K * φ S` when no cell of `S` is a neighbour of a cell of `K`.
* Every cell has at most `Δ` neighbours.

`ψ` is a second weight with an observable inserted. It is local in the same sense, away from the
cells `B₀` that touch the observable, and `v (ψ S) ≤ D * x ^ #S`.

`total_erase_le`: removing one cell from `U` changes `Z U = ∑ φ S` over `S ⊆ U` by a bounded factor,
`(1 - u) * v (Z (U \ b)) ≤ v (Z U)`. In particular `Z U ≠ 0` when `φ ∅ = 1`.

`inserted_le`: `v (∑ ψ S) ≤ D * β ^ #B₀ * v (Z U)`. The size of `U` does not enter.

`area_le`: if `ψ S = 0` for every `S` with fewer than `A₀` cells, and `x = ρ x₀`, the bound gains
the factor `ρ ^ A₀`.

The constants satisfy `x β ^ Δ ≤ u < 1` and `1 + u ≤ β (1 - u)`. No order on `R` and no positivity
of the weights is used, so the weights may be complex.

## Proof

Explore the set `S` from the observable. Take a cell `b` next to what has been explored. Either
`b ∉ S`, and `b` is removed, or `b ∈ S`, which costs `x` and adds at most `Δ` cells to be looked at.
Each cell to be looked at is given the factor `β`. When none is left, the rest of `S` is
independent of the explored part, and the sum over it is `Z` of the remaining cells. Since `Z` of
fewer cells is compared with `Z` of all cells one cell at a time, both bounds are proved together
by induction on the number of cells.
-/

namespace PeelingAreaBound

open Finset

variable {P R K : Type*} [DecidableEq P] [CommRing R]
variable [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `ψ` is a weight on sets of cells with something inserted that touches only the cells `B₀`.
Away from it `ψ` splits off factors of `φ`. -/
structure Inserted (v : AbsoluteValue R K) (nb : P → Finset P) (φ : Finset P → R) (x : K)
    (B₀ : Finset P) (D : K) (ψ : Finset P → R) : Prop where
  small : ∀ S, v (ψ S) ≤ D * x ^ S.card
  local_ : ∀ T S, Disjoint T S → (∀ k ∈ T, Disjoint (nb k) S) → Disjoint B₀ S →
    ψ (T ∪ S) = ψ T * φ S

/-- The numbers in the bound. -/
structure Rates (Δ : ℕ) (x u β : K) : Prop where
  x_nonneg : 0 ≤ x
  u_lt_one : u < 1
  one_le_β : 1 ≤ β
  pay : x * β ^ Δ ≤ u
  close : 1 + u ≤ β * (1 - u)

/-- The sum of `φ` over the subsets of `U`. -/
def total (φ : Finset P → R) (U : Finset P) : R := ∑ S ∈ U.powerset, φ S

variable {v : AbsoluteValue R K} {nb : P → Finset P} {φ : Finset P → R} {Δ : ℕ} {x u β : K}

/-- Exploring from `B`: the sum over `S ⊆ U` of a weight with `T` already chosen. -/
theorem explore (h : Rates Δ x u β) (hdeg : ∀ q, (nb q).card ≤ Δ)
    {B₀ : Finset P} {D : K} {ψ : Finset P → R} (hD : 0 ≤ D) (hψ : Inserted v nb φ x B₀ D ψ)
    (U : Finset P)
    (hZ : ∀ V ⊆ U, ∀ b ∈ V, (1 - u) * v (total φ (V.erase b)) ≤ v (total φ V)) :
    ∀ T B : Finset P, Disjoint T U → (∀ k ∈ T, nb k ∩ U ⊆ B) → B₀ ∩ U ⊆ B →
      v (∑ S ∈ U.powerset, ψ (T ∪ S)) ≤
        D * x ^ T.card * β ^ (B ∩ U).card * v (total φ U) := by
  have hβ : (0 : K) ≤ β := zero_le_one.trans h.one_le_β
  induction U using Finset.strongInduction with
  | H U ih =>
  intro T B hTU hnb hB₀
  have hz := v.nonneg (total φ U)
  rcases (B ∩ U).eq_empty_or_nonempty with h0 | ⟨b, hb⟩
  · have hsplit : ∀ S ∈ U.powerset, ψ (T ∪ S) = ψ T * φ S := by
      intro S hS
      have hSU := mem_powerset.1 hS
      have hkey : ∀ N : Finset P, N ∩ U ⊆ B → Disjoint N S := by
        intro N hN
        rw [disjoint_left]
        intro q hq hqS
        have : q ∈ B ∩ U := mem_inter.2 ⟨hN (mem_inter.2 ⟨hq, hSU hqS⟩), hSU hqS⟩
        rw [h0] at this
        exact notMem_empty _ this
      exact hψ.local_ T S (hTU.mono_right hSU) (fun k hk => hkey _ (hnb k hk)) (hkey _ hB₀)
    rw [sum_congr rfl hsplit, ← mul_sum, v.map_mul, h0, card_empty, pow_zero, mul_one]
    exact mul_le_mul_of_nonneg_right (hψ.small T) hz
  · obtain ⟨hbB, hbU⟩ := mem_inter.1 hb
    set U' := U.erase b with hU'
    have hlt : U' ⊂ U := erase_ssubset hbU
    have hins : insert b U' = U := insert_erase hbU
    have hbU' : b ∉ U' := notMem_erase b U
    have hZ' : ∀ V ⊆ U', ∀ c ∈ V, (1 - u) * v (total φ (V.erase c)) ≤ v (total φ V) :=
      fun V hV => hZ V (hV.trans hlt.subset)
    have hmono : ∀ {N M : Finset P}, N ∩ U ⊆ M → N ∩ U' ⊆ M := fun hN =>
      (inter_subset_inter_left hlt.subset).trans hN
    have h1 := ih U' hlt hZ' T B (hTU.mono_right hlt.subset) (fun k hk => hmono (hnb k hk))
      (hmono hB₀)
    have h2 := ih U' hlt hZ' (insert b T) (B ∪ nb b)
      (disjoint_insert_left.2 ⟨hbU', hTU.mono_right hlt.subset⟩)
      (fun k hk => by
        rcases mem_insert.1 hk with rfl | hk
        · exact inter_subset_left.trans subset_union_right
        · exact (hmono (hnb k hk)).trans subset_union_left)
      ((hmono hB₀).trans subset_union_left)
    have hbT : b ∉ T := fun hh => disjoint_left.1 hTU hh hbU
    have hcard : (B ∩ U).card = (B ∩ U').card + 1 := by
      rw [hU', inter_erase, card_erase_add_one hb]
    have hcard' : ((B ∪ nb b) ∩ U').card ≤ (B ∩ U').card + Δ := by
      rw [union_inter_distrib_right]
      exact (card_union_le _ _).trans
        (Nat.add_le_add_left ((card_le_card inter_subset_left).trans (hdeg b)) _)
    have hsum : ∑ S ∈ U.powerset, ψ (T ∪ S) =
        ∑ S ∈ U'.powerset, ψ (T ∪ S) + ∑ S ∈ U'.powerset, ψ (insert b T ∪ S) := by
      rw [← hins, sum_powerset_insert hbU']
      congr 1
      exact sum_congr rfl fun S _ => by rw [union_insert, insert_union]
    set m := (B ∩ U').card
    set z' := v (total φ U')
    have hz' : 0 ≤ z' := v.nonneg _
    have hzz : (1 - u) * z' ≤ v (total φ U) := hZ U subset_rfl b hbU
    have hc : 0 ≤ D * x ^ T.card * β ^ m :=
      mul_nonneg (mul_nonneg hD (pow_nonneg h.x_nonneg _)) (pow_nonneg hβ _)
    have h2' : v (∑ S ∈ U'.powerset, ψ (insert b T ∪ S)) ≤ D * x ^ T.card * β ^ m * (u * z') := by
      refine h2.trans ?_
      rw [card_insert_of_notMem hbT]
      have hp : β ^ ((B ∪ nb b) ∩ U').card ≤ β ^ (m + Δ) := pow_le_pow_right₀ h.one_le_β hcard'
      have hx1 : 0 ≤ D * x ^ (T.card + 1) := mul_nonneg hD (pow_nonneg h.x_nonneg _)
      calc _ ≤ D * x ^ (T.card + 1) * β ^ (m + Δ) * z' :=
            mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hp hx1) hz'
        _ = D * x ^ T.card * β ^ m * ((x * β ^ Δ) * z') := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right h.pay hz') hc
    rw [hsum, hcard]
    calc _ ≤ D * x ^ T.card * β ^ m * z' + D * x ^ T.card * β ^ m * (u * z') :=
          (v.add_le _ _).trans (add_le_add h1 h2')
      _ = D * x ^ T.card * β ^ m * ((1 + u) * z') := by ring
      _ ≤ D * x ^ T.card * β ^ m * (β * (1 - u) * z') :=
          mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right h.close hz') hc
      _ = D * x ^ T.card * β ^ m * β * ((1 - u) * z') := by ring
      _ ≤ D * x ^ T.card * β ^ m * β * v (total φ U) :=
          mul_le_mul_of_nonneg_left hzz (mul_nonneg hc hβ)
      _ = _ := by ring

/-- **Removing one cell.** -/
theorem total_erase_le (h : Rates Δ x u β) (hdeg : ∀ q, (nb q).card ≤ Δ)
    (hφ : Inserted v nb φ x ∅ 1 φ) (U : Finset P) :
    ∀ b ∈ U, (1 - u) * v (total φ (U.erase b)) ≤ v (total φ U) := by
  induction U using Finset.strongInduction with
  | H U ih =>
  intro b hb
  set U' := U.erase b with hU'
  have hlt : U' ⊂ U := erase_ssubset hb
  have hbU' : b ∉ U' := notMem_erase b U
  have h1 := explore h hdeg zero_le_one hφ U' (fun V hV => ih V (hV.trans_ssubset hlt)) {b} (nb b)
    (disjoint_singleton_left.2 hbU') (fun k hk => by
      rw [mem_singleton.1 hk]; exact inter_subset_left) (by simp)
  have hsum : total φ U = total φ U' + ∑ S ∈ U'.powerset, φ ({b} ∪ S) := by
    rw [total, ← insert_erase hb, sum_powerset_insert hbU']
    rfl
  have hz' := v.nonneg (total φ U')
  have h2 : v (∑ S ∈ U'.powerset, φ ({b} ∪ S)) ≤ u * v (total φ U') := by
    refine h1.trans (mul_le_mul_of_nonneg_right (le_trans ?_ h.pay) hz')
    rw [card_singleton, pow_one, one_mul]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ h.one_le_β
      ((card_le_card inter_subset_left).trans (hdeg b))) h.x_nonneg
  have h3 : v (total φ U') ≤ v (total φ U) + v (∑ S ∈ U'.powerset, φ ({b} ∪ S)) := by
    have : total φ U' = total φ U - ∑ S ∈ U'.powerset, φ ({b} ∪ S) := by rw [hsum]; ring
    rw [this]
    exact v.sub_le_add _ _
  linarith

/-- The total never vanishes: it is at least `(1 - u) ^ #U` in absolute value. -/
theorem pow_le_total [Nontrivial R] (h : Rates Δ x u β) (hdeg : ∀ q, (nb q).card ≤ Δ)
    (hφ : Inserted v nb φ x ∅ 1 φ) (h1 : φ ∅ = 1) (U : Finset P) :
    (1 - u) ^ U.card ≤ v (total φ U) := by
  induction U using Finset.induction_on with
  | empty =>
    have : IsDomain K := inferInstance
    simp [total, h1, v.map_one]
  | insert b U hb ih =>
    have := total_erase_le h hdeg hφ (insert b U) b (mem_insert_self _ _)
    rw [erase_insert hb] at this
    rw [card_insert_of_notMem hb, pow_succ']
    exact (mul_le_mul_of_nonneg_left ih (sub_nonneg.2 h.u_lt_one.le)).trans this

/-- **Inserting an observable** costs a factor for each cell that touches it. -/
theorem inserted_le (h : Rates Δ x u β) (hdeg : ∀ q, (nb q).card ≤ Δ)
    (hφ : Inserted v nb φ x ∅ 1 φ) {B₀ : Finset P} {D : K} {ψ : Finset P → R} (hD : 0 ≤ D)
    (hψ : Inserted v nb φ x B₀ D ψ) (U : Finset P) :
    v (total ψ U) ≤ D * β ^ B₀.card * v (total φ U) := by
  have h1 := explore h hdeg hD hψ U (fun V _ => total_erase_le h hdeg hφ V) ∅ B₀
    (disjoint_empty_left _) (by simp) inter_subset_left
  simp only [empty_union, card_empty, pow_zero, mul_one] at h1
  exact h1.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
    (pow_le_pow_right₀ h.one_le_β (card_le_card inter_subset_left)) hD) (v.nonneg _))

omit [DecidableEq P] in
/-- A bound at rate `ρ x₀` on sets of at least `A₀` cells is a bound at rate `x₀` with `ρ ^ A₀`. -/
theorem split_rate {ρ x₀ D : K} (hx : 0 ≤ x₀) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1) (hD : 0 ≤ D) {n A₀ : ℕ}
    (hn : A₀ ≤ n) : D * (ρ * x₀) ^ n ≤ D * ρ ^ A₀ * x₀ ^ n := by
  rw [mul_pow, ← mul_assoc]
  exact mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left (pow_le_pow_of_le_one h0 h1 hn) hD) (pow_nonneg hx _)

/-- **Area bound for local weights.** -/
theorem area_le {x₀ ρ : K} (h : Rates Δ x₀ u β) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1)
    (hdeg : ∀ q, (nb q).card ≤ Δ) (hφ : Inserted v nb φ (ρ * x₀) ∅ 1 φ) {B₀ : Finset P} {D : K}
    {ψ : Finset P → R} (hD : 0 ≤ D) (hψ : Inserted v nb φ (ρ * x₀) B₀ D ψ) {A₀ : ℕ}
    (harea : ∀ S, ψ S ≠ 0 → A₀ ≤ S.card) (U : Finset P) :
    v (total ψ U) ≤ D * β ^ B₀.card * ρ ^ A₀ * v (total φ U) := by
  have hφ' : Inserted v nb φ x₀ ∅ 1 φ :=
    ⟨fun S => (hφ.small S).trans
      (by simpa using split_rate h.x_nonneg h0 h1 zero_le_one (Nat.zero_le S.card)), hφ.local_⟩
  have hψ' : Inserted v nb φ x₀ B₀ (D * ρ ^ A₀) ψ := by
    refine ⟨fun S => ?_, hψ.local_⟩
    by_cases hS : ψ S = 0
    · rw [hS, v.map_zero]
      exact mul_nonneg (mul_nonneg hD (pow_nonneg h0 _)) (pow_nonneg h.x_nonneg _)
    · exact (hψ.small S).trans (split_rate h.x_nonneg h0 h1 hD (harea S hS))
  refine (inserted_le h hdeg hφ' (mul_nonneg hD (pow_nonneg h0 _)) hψ' U).trans (le_of_eq ?_)
  ring

end PeelingAreaBound
