import Mathlib.Tactic

/-!
# Which placements of charge give the mirror law of `SitePackedCharge`

Bean `qou-ii93`. `CoulombSiteSum.SitePackedCharge` assumes `A(A−1)·ΔE = 2Z·S(A)` for the Coulomb
displacement of a mirror pair, on the ground that every placement of the protons is equally likely.
Here the sites `ι` are arbitrary, the pair potential `V` is any symmetric function, and a state is a
weight `μ c` on each placement `c` of `Z` protons. The mirror partner of a placement is its
complement. Everything is over a commutative ring; no measured value appears.

* `mirror_split`: exchanging protons and neutrons changes the energy by a sum over single sites. Pair
  correlations of the protons cancel.
* `meanMirror_eq`: so the mean displacement reads only the one-site occupations `occ μ Z i`.
* `mirrorLaw_iff`: on `2Z + 1` sites the law holds exactly when
  `2·∑ i, (Z·N − A·occ i)·siteSum V i = 0`, with `N` the total weight.
* `mirrorLaw_of_uniform_occ`: equal one-site occupations suffice; equal likelihood of all placements
  is not needed.
* `mirrorLaw_of_const_siteSum`: if every site sees the same total potential (two, three or four
  mutually touching sites), the law holds for **every** state, so there it is not a premise.
* `mirrorLaw_forall_iff_uniform`: on three or more sites the law holds for every symmetric potential
  if and only if the occupations are equal. So no weaker condition on the state will do.
* `exists_state_not_mirrorLaw`: on every `2Z + 1 ≥ 3` sites with `Z ≥ 1` some state breaks it: the
  law does not follow from the sites, the potential and the proton number.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ChargePlacementMirrorLaw

open Finset

variable {ι R : Type*} [Fintype ι] [DecidableEq ι] [CommRing R]

/-- Coulomb energy of protons on `P`, summed over ordered pairs (twice the energy when `V i i = 0`). -/
def ordE (V : ι → ι → R) (P : Finset ι) : R := ∑ i ∈ P, ∑ j ∈ P, V i j

/-- Total potential seen by the site `i`. -/
def siteSum (V : ι → ι → R) (i : ι) : R := ∑ j, V i j

/-- **The mirror split is a one-site sum.** -/
theorem mirror_split (V : ι → ι → R) (hV : ∀ i j, V i j = V j i) (P : Finset ι) :
    ordE V Pᶜ - ordE V P = ∑ i ∈ Pᶜ, siteSum V i - ∑ i ∈ P, siteSum V i := by
  have hs : ∀ i, siteSum V i = ∑ j ∈ P, V i j + ∑ j ∈ Pᶜ, V i j :=
    fun i => (sum_add_sum_compl P _).symm
  have hc : ∑ i ∈ Pᶜ, ∑ j ∈ P, V i j = ∑ i ∈ P, ∑ j ∈ Pᶜ, V i j := by
    rw [sum_comm]
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => hV j i
  simp only [hs, sum_add_distrib, ordE, hc]
  ring

/-- Total weight of a state on the placements of `Z` protons. -/
def total (μ : Finset ι → R) (Z : ℕ) : R := ∑ c ∈ powersetCard Z univ, μ c

/-- Weight with which the site `i` holds a proton. -/
def occ (μ : Finset ι → R) (Z : ℕ) (i : ι) : R :=
  ∑ c ∈ powersetCard Z univ, if i ∈ c then μ c else 0

/-- Mean of `ordE` on the complement minus `ordE` on the placement. -/
def meanMirror (μ : Finset ι → R) (Z : ℕ) (V : ι → ι → R) : R :=
  ∑ c ∈ powersetCard Z univ, μ c * (ordE V cᶜ - ordE V c)

/-- The occupations add up to `Z` times the total weight. -/
theorem sum_occ (μ : Finset ι → R) (Z : ℕ) : ∑ i, occ μ Z i = Z * total μ Z := by
  unfold occ total
  rw [sum_comm, mul_sum]
  refine sum_congr rfl fun c hc => ?_
  rw [← sum_filter, sum_const, filter_mem_eq_inter, univ_inter, (mem_powersetCard.mp hc).2,
    nsmul_eq_mul]

/-- **The mean displacement reads only the one-site occupations.** -/
theorem meanMirror_eq (μ : Finset ι → R) (Z : ℕ) (V : ι → ι → R) (hV : ∀ i j, V i j = V j i) :
    meanMirror μ Z V = ∑ i, (total μ Z - 2 * occ μ Z i) * siteSum V i := by
  have key : ∀ c : Finset ι, μ c * (ordE V cᶜ - ordE V c) =
      ∑ i, (μ c - 2 * (if i ∈ c then μ c else 0)) * siteSum V i := by
    intro c
    rw [mirror_split V hV, mul_sub, mul_sum, mul_sum, ← sum_add_sum_compl c, sub_eq_neg_add,
      ← sum_neg_distrib]
    congr 1
    · refine sum_congr rfl fun i hi => ?_
      rw [if_pos hi]; ring
    · refine sum_congr rfl fun i hi => ?_
      rw [if_neg (mem_compl.mp hi)]; ring
  unfold meanMirror
  rw [sum_congr rfl fun c _ => key c, sum_comm]
  refine sum_congr rfl fun i _ => ?_
  rw [← sum_mul, sum_sub_distrib, ← mul_sum]
  rfl

/-- The mirror law on `A` sites: `A · (mean displacement) = N · (sum over ordered site pairs)`. For
`A = 2Z + 1` and `N = 1`, multiplying by `2Z` gives `A(A−1)·ΔE = 2Z·S`. -/
def MirrorLaw (μ : Finset ι → R) (Z : ℕ) (V : ι → ι → R) : Prop :=
  (Fintype.card ι : R) * meanMirror μ Z V = total μ Z * ∑ i, siteSum V i

/-- The form used in `SitePackedCharge.mirror_eq`. -/
theorem MirrorLaw.mirror_eq {μ : Finset ι → R} {Z : ℕ} {V : ι → ι → R} (h : MirrorLaw μ Z V)
    (hA : Fintype.card ι = 2 * Z + 1) (hN : total μ Z = 1) :
    (Fintype.card ι * (Fintype.card ι - 1 : R)) * meanMirror μ Z V =
      2 * Z * ∑ i, siteSum V i := by
  unfold MirrorLaw at h
  rw [hN] at h
  have h1 : (Fintype.card ι : R) - 1 = 2 * Z := by rw [hA]; push_cast; ring
  rw [h1]
  linear_combination (2 * (Z : R)) * h

/-- **Exact condition for the law.** -/
theorem mirrorLaw_iff (μ : Finset ι → R) (Z : ℕ) (V : ι → ι → R) (hV : ∀ i j, V i j = V j i)
    (hA : Fintype.card ι = 2 * Z + 1) :
    MirrorLaw μ Z V ↔
      2 * ∑ i, (Z * total μ Z - Fintype.card ι * occ μ Z i) * siteSum V i = 0 := by
  have hc : (Fintype.card ι : R) = 2 * Z + 1 := by rw [hA]; push_cast; ring
  have key : (Fintype.card ι : R) * meanMirror μ Z V - total μ Z * ∑ i, siteSum V i =
      2 * ∑ i, (Z * total μ Z - Fintype.card ι * occ μ Z i) * siteSum V i := by
    rw [meanMirror_eq μ Z V hV, mul_sum, mul_sum, mul_sum, ← sum_sub_distrib]
    refine sum_congr rfl fun i _ => ?_
    rw [hc]; ring
  unfold MirrorLaw
  rw [← sub_eq_zero, key]

/-- Equal one-site occupations give the law. -/
theorem mirrorLaw_of_uniform_occ (μ : Finset ι → R) (Z : ℕ) (V : ι → ι → R)
    (hV : ∀ i j, V i j = V j i) (hA : Fintype.card ι = 2 * Z + 1)
    (h : ∀ i, Fintype.card ι * occ μ Z i = Z * total μ Z) : MirrorLaw μ Z V := by
  rw [mirrorLaw_iff μ Z V hV hA]
  simp [h]

/-- **If every site sees the same potential, every state gives the law.** -/
theorem mirrorLaw_of_const_siteSum (μ : Finset ι → R) (Z : ℕ) (V : ι → ι → R)
    (hV : ∀ i j, V i j = V j i) (hA : Fintype.card ι = 2 * Z + 1) (D : R)
    (h : ∀ i, siteSum V i = D) : MirrorLaw μ Z V := by
  rw [mirrorLaw_iff μ Z V hV hA]
  simp only [h]
  rw [← sum_mul, sum_sub_distrib, sum_const, card_univ, nsmul_eq_mul, ← mul_sum, sum_occ]
  ring

/-- Mutually touching sites: `V = v` off the diagonal and no self term. The law holds for every
state. For three nucleons this is the triangle. -/
theorem mirrorLaw_of_touching (μ : Finset ι → R) (Z : ℕ) (v : R)
    (hA : Fintype.card ι = 2 * Z + 1) : MirrorLaw μ Z (fun i j => if i = j then 0 else v) := by
  refine mirrorLaw_of_const_siteSum μ Z _ (fun i j => by simp only [eq_comm]) hA
    ((Fintype.card ι : R) * v - v) fun i => ?_
  have : ∀ j, (if i = j then 0 else v) = v - if i = j then v else 0 := by
    intro j; split_ifs <;> ring
  simp [siteSum, this, sum_sub_distrib]

/-- The potential that is `1` between the sites `a` and `b` and `0` elsewhere. -/
def onePair (a b i j : ι) : R :=
  (if i = a ∧ j = b then 1 else 0) + if i = b ∧ j = a then 1 else 0

omit [Fintype ι] in
theorem onePair_symm (a b i j : ι) : (onePair a b i j : R) = onePair a b j i := by
  unfold onePair
  rw [add_comm]
  congr 1 <;> simp only [and_comm]

theorem siteSum_onePair (a b i : ι) :
    siteSum (onePair a b : ι → ι → R) i = (if i = a then 1 else 0) + if i = b then 1 else 0 := by
  unfold siteSum onePair
  rw [sum_add_distrib]
  congr 1 <;> simp [ite_and]

/-- **On three or more sites, the law for every symmetric potential without self term is the same as
equal occupations.** -/
theorem mirrorLaw_forall_iff_uniform (h2 : ∀ x : R, 2 * x = 0 → x = 0) (μ : Finset ι → R) (Z : ℕ)
    (hA : Fintype.card ι = 2 * Z + 1) (h3 : 3 ≤ Fintype.card ι) :
    (∀ V : ι → ι → R, (∀ i j, V i j = V j i) → (∀ i, V i i = 0) → MirrorLaw μ Z V) ↔
      ∀ i, Fintype.card ι * occ μ Z i = Z * total μ Z := by
  refine ⟨fun h => ?_, fun h V hV _ => mirrorLaw_of_uniform_occ μ Z V hV hA h⟩
  set e : ι → R := fun i => Z * total μ Z - Fintype.card ι * occ μ Z i with he
  have pair : ∀ a b, a ≠ b → e a + e b = 0 := by
    intro a b hab
    have h1 := h (onePair a b) (onePair_symm a b) (fun i => by
      unfold onePair
      rw [if_neg (fun hh => hab (hh.1.symm.trans hh.2)),
        if_neg (fun hh => hab (hh.2.symm.trans hh.1)), add_zero])
    rw [mirrorLaw_iff μ Z _ (onePair_symm a b) hA] at h1
    have h4 := h2 _ h1
    simp only [siteSum_onePair, mul_add, sum_add_distrib, mul_ite, mul_one, mul_zero,
      sum_ite_eq', mem_univ, if_true] at h4
    exact h4
  intro i
  obtain ⟨b, hb⟩ : ∃ b, b ∉ ({i} : Finset ι) := by
    by_contra hh
    push_neg at hh
    have := card_le_card (fun x _ => hh x : (univ : Finset ι) ⊆ {i})
    rw [card_univ, card_singleton] at this
    omega
  obtain ⟨c, hc⟩ : ∃ c, c ∉ ({i, b} : Finset ι) := by
    by_contra hh
    push_neg at hh
    have := (card_le_card (fun x _ => hh x : (univ : Finset ι) ⊆ {i, b})).trans card_le_two
    rw [card_univ] at this
    omega
  simp only [mem_singleton, mem_insert, not_or] at hb hc
  have e0 : 2 * e i = 0 := by
    linear_combination pair i b (Ne.symm hb) + pair i c (Ne.symm hc.1) - pair b c (Ne.symm hc.2)
  exact (sub_eq_zero.mp (h2 _ e0)).symm

/-- **The law does not follow from the sites, the potential and the proton number.** On `2Z + 1`
sites, `Z ≥ 1`, some state of total weight one and some symmetric potential without self term break
it (`R` of characteristic zero without zero divisors). -/
theorem exists_state_not_mirrorLaw [IsDomain R] [CharZero R] (Z : ℕ) (hZ : 1 ≤ Z)
    (hA : Fintype.card ι = 2 * Z + 1) :
    ∃ (μ : Finset ι → R) (V : ι → ι → R), total μ Z = 1 ∧ (∀ i j, V i j = V j i) ∧
      (∀ i, V i i = 0) ∧ ¬ MirrorLaw μ Z V := by
  obtain ⟨P, -, hP⟩ := exists_subset_card_eq (s := (univ : Finset ι)) (n := Z)
    (by rw [card_univ]; omega)
  have hmem : P ∈ powersetCard Z (univ : Finset ι) := mem_powersetCard.mpr ⟨subset_univ _, hP⟩
  let μ : Finset ι → R := fun c => if c = P then 1 else 0
  have ht : total μ Z = 1 := by simp [total, μ, hP]
  by_contra hcon
  push_neg at hcon
  have hall := (mirrorLaw_forall_iff_uniform (fun x hx => by simpa using hx) μ Z hA (by omega)).mp
    fun V h1 h2 => hcon μ V ht h1 h2
  obtain ⟨i, hi⟩ : P.Nonempty := card_pos.mp (by omega)
  have ho : occ μ Z i = 1 := by
    unfold occ
    rw [sum_eq_single_of_mem P hmem (fun c _ hc => by simp [μ, hc])]
    simp [μ, hi]
  have := hall i
  rw [ho, ht, mul_one, mul_one] at this
  have := Nat.cast_injective this
  omega

end QOU.Nuclear.ChargePlacementMirrorLaw
