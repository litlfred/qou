import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Shell filling: aufbau and Hund from an exchange argument

Supports `prop:shell-filling-exchange`, `conj:shell-filling-cost-separation` and
`conj:shell-filling-pairing-gap`.

The electron-assignment problem of `prop:shell-filling-rule` is read here with one electron
per site: an occupation `x : S → R` is *feasible* for `Z` electrons when `0 ≤ x s ≤ 1` at every
site and `∑ s, x s = Z`, and it is *optimal* for the site costs `c` when no feasible occupation
has a smaller total `∑ s, c s * x s`.

**Exchange lemma** (`full_of_cheaper`). At an optimum, a site strictly cheaper than an occupied
site is full. Otherwise move `e = min (1 - x s) (x t) > 0` from the dearer site `t` to the cheaper
site `s`: the occupation stays feasible and the total drops by `e * (c t - c s) > 0`.

The two physical readings are corollaries, each under a hypothesis on the costs that is stated
as a `Prop` and **not** assumed anywhere as an instance:

* `CostSeparation` (aufbau): shells are indexed by an ordered set (the characters of the
  site module, in fill order), and every site of an inner shell is cheaper than every
  valence site.
  Then, once any valence site is occupied, every inner site is full (`inner_full`).
* `PairingGap` (Hund): with sites `(orbital, slot)`, slot `1` being the second electron of an
  orbital, every paired valence slot costs more than every unpaired valence slot. Then, once
  any valence orbital holds a second electron, every valence orbital holds a first one
  (`singles_before_pairs`).

Whether the `Φ₁` site costs satisfy `CostSeparation` and `PairingGap` is the open part; the
conjecture blocks track it.

Ring-first: an ordered commutative ring, no division, no `ℝ`, no `Matrix`.
-/

set_option autoImplicit false

namespace QOU.Molecular.ShellFillingExchange

open Finset

variable {S R : Type*} [Fintype S] [DecidableEq S]
  [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- A feasible occupation for `Z` electrons: between `0` and `1` at each site, `Z` in total. -/
structure Feasible (Z : R) (x : S → R) : Prop where
  nonneg : ∀ s, 0 ≤ x s
  le_one : ∀ s, x s ≤ 1
  total : ∑ s, x s = Z

/-- The total cost `∑ s, c s * x s` of an occupation. -/
def cost (c x : S → R) : R := ∑ s, c s * x s

/-- An optimal occupation: feasible, and no feasible occupation costs less. -/
def IsOptimal (c : S → R) (Z : R) (x : S → R) : Prop :=
  Feasible Z x ∧ ∀ y, Feasible Z y → cost c x ≤ cost c y

/-- Move `e` from site `t` to site `s`. -/
def shift (x : S → R) (s t : S) (e : R) : S → R :=
  fun u => x u + (if u = s then e else 0) - (if u = t then e else 0)

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem sum_shift (x : S → R) (s t : S) (e : R) :
    ∑ u, shift x s t e u = ∑ u, x u := by
  simp only [shift, sum_sub_distrib, sum_add_distrib, sum_ite_eq', mem_univ, if_true]
  ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem cost_shift (c x : S → R) (s t : S) (e : R) :
    cost c (shift x s t e) = cost c x + e * (c s - c t) := by
  simp only [cost, shift, mul_sub, mul_add, sum_sub_distrib, sum_add_distrib, mul_ite,
    mul_zero, sum_ite_eq', mem_univ, if_true]
  ring

theorem feasible_shift {Z : R} {x : S → R} (hx : Feasible Z x) {s t : S} (hst : s ≠ t)
    {e : R} (he0 : 0 ≤ e) (hes : e ≤ 1 - x s) (het : e ≤ x t) :
    Feasible Z (shift x s t e) where
  nonneg u := by
    simp only [shift]
    by_cases hus : u = s
    · subst hus; simp [hst, add_nonneg (hx.nonneg u) he0]
    · by_cases hut : u = t
      · subst hut; simp [hus]; linarith
      · simp [hus, hut, hx.nonneg u]
  le_one u := by
    simp only [shift]
    by_cases hus : u = s
    · subst hus; simp [hst]; linarith
    · by_cases hut : u = t
      · subst hut; simp [hus]; linarith [hx.le_one u]
      · simp [hus, hut, hx.le_one u]
  total := by rw [sum_shift, hx.total]

/-- **Exchange lemma.** At an optimum, a site strictly cheaper than an occupied site is full. -/
theorem full_of_cheaper {c : S → R} {Z : R} {x : S → R} (hx : IsOptimal c Z x)
    {s t : S} (hc : c s < c t) (ht : 0 < x t) : x s = 1 := by
  by_contra hne
  have hst : s ≠ t := by rintro rfl; exact lt_irrefl _ hc
  have hs1 : x s < 1 := lt_of_le_of_ne (hx.1.le_one s) hne
  set e := min (1 - x s) (x t) with he
  have he0 : 0 < e := lt_min (by linarith) ht
  have hfeas := feasible_shift hx.1 hst he0.le (min_le_left _ _) (min_le_right _ _)
  have hle := hx.2 _ hfeas
  rw [cost_shift] at hle
  have : e * (c s - c t) < 0 := mul_neg_of_pos_of_neg he0 (by linarith)
  linarith

/-- **Cost separation** (the aufbau hypothesis on the costs): shells are indexed by any
partially ordered set `ι` (in the corpus: the irreducible characters of the site module, in
fill order); every site of a shell below `nval` is strictly cheaper than every site of shell
`nval`. A hypothesis, never an instance. -/
def CostSeparation {ι : Type*} [Preorder ι] (c : S → R) (shell : S → ι) (nval : ι) : Prop :=
  ∀ s t, shell s < nval → shell t = nval → c s < c t

/-- **Carrier of `conj:shell-filling-cost-separation`** (§3b-cond item 1): the costs
separate the shells. No instance; an open input. -/
class CostSeparates {ι : Type*} [Preorder ι] (c : S → R) (shell : S → ι) (nval : ι) : Prop where
  holds : CostSeparation c shell nval

/-- **Aufbau from cost separation.** If the costs separate the shells and some site of the
valence shell is occupied at an optimum, then every site of every inner shell is full. -/
theorem inner_full {ι : Type*} [Preorder ι] {c : S → R} {Z : R} {x : S → R}
    {shell : S → ι} {nval : ι}
    (hsep : CostSeparation c shell nval) (hx : IsOptimal c Z x)
    {t : S} (ht : shell t = nval) (hocc : 0 < x t) :
    ∀ s, shell s < nval → x s = 1 :=
  fun s hs => full_of_cheaper hx (hsep s t hs ht) hocc

/-- **Pairing gap** (the Hund hypothesis on the costs): on sites `(orbital, slot)`, every
second-electron slot `(o, 1)` of a valence orbital costs strictly more than every
first-electron slot `(o', 0)` of a valence orbital. A hypothesis, never an instance. -/
def PairingGap {O : Type*} (c : O × Fin 2 → R) (valence : O → Prop) : Prop :=
  ∀ o o', valence o → valence o' → c (o', 0) < c (o, 1)

/-- **Carrier of `conj:shell-filling-pairing-gap`** (§3b-cond item 1): a second electron
in a valence orbital costs more than any first one. No instance; an open input. -/
class HasPairingGap {O : Type*} (c : O × Fin 2 → R) (valence : O → Prop) : Prop where
  holds : PairingGap c valence

/-- **Hund from the pairing gap.** If some valence orbital holds a second electron at an
optimum, every valence orbital holds a full first electron: no valence orbital is paired
while another is not singly occupied. -/
theorem singles_before_pairs {O : Type*} [Fintype O] [DecidableEq O]
    {c : O × Fin 2 → R} {Z : R} {x : O × Fin 2 → R} {valence : O → Prop}
    (hgap : PairingGap c valence) (hx : IsOptimal c Z x)
    {o : O} (ho : valence o) (hpair : 0 < x (o, 1)) :
    ∀ o', valence o' → x (o', 0) = 1 :=
  fun o' ho' => full_of_cheaper hx (hgap o o' ho ho') hpair

/-- **`prop:shell-filling-exchange`**, the three clauses together: (1) exchange,
(2) aufbau under cost separation, (3) Hund under the pairing gap. -/
theorem shell_filling_exchange :
    (∀ {S : Type} [Fintype S] [DecidableEq S] {c : S → R} {Z : R} {x : S → R},
      IsOptimal c Z x → ∀ s t, c s < c t → 0 < x t → x s = 1) ∧
    (∀ {S ι : Type} [Fintype S] [DecidableEq S] [Preorder ι] {c : S → R} {Z : R}
      {x : S → R} {shell : S → ι} {nval : ι}, CostSeparation c shell nval → IsOptimal c Z x →
      ∀ t, shell t = nval → 0 < x t → ∀ s, shell s < nval → x s = 1) ∧
    (∀ {O : Type} [Fintype O] [DecidableEq O] {c : O × Fin 2 → R} {Z : R}
      {x : O × Fin 2 → R} {valence : O → Prop}, PairingGap c valence → IsOptimal c Z x →
      ∀ o, valence o → 0 < x (o, 1) → ∀ o', valence o' → x (o', 0) = 1) :=
  ⟨fun hx _ _ hc ht => full_of_cheaper hx hc ht,
   fun hsep hx _ ht hocc => inner_full hsep hx ht hocc,
   fun hgap hx _ ho hp => singles_before_pairs hgap hx ho hp⟩

end QOU.Molecular.ShellFillingExchange
