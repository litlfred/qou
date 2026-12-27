import Mathlib.Tactic
import Mathlib.Logic.Equiv.Fintype
import QOU.Nuclear.ChargePlacementMirrorLaw

/-!
# The charge distribution of an isospin level

`ChargePlacementMirrorLaw` takes a state as a weight `μ c` on each placement `c` of `Z` protons on the
sites `ι`, and shows that the packed-charge law needs equal one-site occupations. Here that premise is
traced to a symmetry. The sites and the pair potential `V` are arbitrary, everything is over a
commutative ring, and no measured value appears.

* `eq_of_card_eq`: a weight that does not change when the sites are renumbered is equal on all
  placements of the same number of protons.
* `card_mul_occ`, `mirrorLaw`: then every site holds a proton with weight `Z/A`, and the mirror law
  holds for every symmetric potential.
* `pair_law`: the mean Coulomb energy of `Z` protons is `Z(Z−1)/(A(A−1))` times the sum over all pairs
  of sites, cleared of denominators.
* `Inv.mul`, `exchange_inv`, `diag_inv`: at `q = 1` the total isospin of filled sites is a function of
  the sum of all exchanges. That sum does not see the numbering, nor does anything built from it by
  sums and products, so the diagonal of such an operator is a weight of this kind. The projector on an
  isospin level is one.
* `pair_level_iff`: for two sites at general `q` the isospin-zero level has the weights `q` and `q⁻¹`.
  They are free of the numbering exactly when `q² = 1`.

Not claimed: that a nucleus is the even mixture over its level. A single state of the level can have
unequal occupations.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.Nuclear.LevelAverageCharge

open Finset QOU.Nuclear.ChargePlacementMirrorLaw

variable {ι R : Type*} [Fintype ι] [DecidableEq ι] [CommRing R]

/-- Renumber the sites of a placement. -/
def move (σ : Equiv.Perm ι) : Finset ι ≃ Finset ι := σ.finsetCongr

theorem mem_move (σ : Equiv.Perm ι) (c : Finset ι) (i : ι) : σ i ∈ move σ c ↔ i ∈ c := by
  simp [move]

theorem card_move (σ : Equiv.Perm ι) (c : Finset ι) : (move σ c).card = c.card := by
  simp [move]

/-- The weight does not depend on how the sites are numbered. -/
def Free (μ : Finset ι → R) : Prop := ∀ σ c, μ (move σ c) = μ c

/-- Two placements of equally many protons differ by a renumbering. -/
theorem exists_move {c d : Finset ι} (h : c.card = d.card) : ∃ σ, move σ c = d := by
  let e : {x // x ∈ c} ≃ {x // x ∈ d} := Finset.equivOfCardEq h
  refine ⟨e.extendSubtype, eq_of_subset_of_card_le (fun y hy => ?_) (by rw [card_move, h])⟩
  obtain ⟨x, rfl⟩ := e.extendSubtype.surjective y
  exact e.extendSubtype_mem x ((mem_move _ _ _).1 hy)

/-- **All placements of the same number of protons have the same weight.** -/
theorem eq_of_card_eq {μ : Finset ι → R} (h : Free μ) {c d : Finset ι} (hcd : c.card = d.card) :
    μ c = μ d := by
  obtain ⟨σ, rfl⟩ := exists_move hcd
  exact (h σ c).symm

/-- A sum over placements may be renumbered. -/
theorem sum_move (σ : Equiv.Perm ι) (Z : ℕ) (f : Finset ι → R) :
    ∑ c ∈ powersetCard Z univ, f (move σ c) = ∑ c ∈ powersetCard Z univ, f c :=
  sum_equiv (move σ) (fun c => by simp [mem_powersetCard, card_move]) fun _ _ => rfl

theorem occ_eq {μ : Finset ι → R} (h : Free μ) (Z : ℕ) (i j : ι) : occ μ Z i = occ μ Z j := by
  unfold occ
  rw [← sum_move (Equiv.swap i j) Z fun c => if j ∈ c then μ c else 0]
  refine sum_congr rfl fun c _ => ?_
  have := mem_move (Equiv.swap i j) c i
  rw [Equiv.swap_apply_left] at this
  simp only [this, h _ c]

/-- **Every site holds a proton equally often:** `A · occ i = Z · N`. -/
theorem card_mul_occ {μ : Finset ι → R} (h : Free μ) (Z : ℕ) (i : ι) :
    Fintype.card ι * occ μ Z i = Z * total μ Z := by
  rw [← sum_occ, sum_congr rfl fun j _ => occ_eq h Z j i, sum_const, card_univ, nsmul_eq_mul]

/-- **The mirror law**, for every symmetric pair potential. -/
theorem mirrorLaw {μ : Finset ι → R} (h : Free μ) (Z : ℕ) (V : ι → ι → R)
    (hV : ∀ i j, V i j = V j i) (hA : Fintype.card ι = 2 * Z + 1) : MirrorLaw μ Z V :=
  mirrorLaw_of_uniform_occ μ Z V hV hA (card_mul_occ h Z)

/-- Weight with which the sites `i` and `j` both hold protons. -/
def pocc (μ : Finset ι → R) (Z : ℕ) (i j : ι) : R :=
  ∑ c ∈ powersetCard Z univ, if i ∈ c ∧ j ∈ c then μ c else 0

theorem pocc_move {μ : Finset ι → R} (h : Free μ) (Z : ℕ) (σ : Equiv.Perm ι) (i j : ι) :
    pocc μ Z (σ i) (σ j) = pocc μ Z i j := by
  unfold pocc
  rw [← sum_move σ Z]
  exact sum_congr rfl fun c _ => by simp only [mem_move, h σ c]

/-- Every pair of sites is charged equally often. -/
theorem pocc_eq {μ : Finset ι → R} (h : Free μ) (Z : ℕ) {i j k l : ι} (hij : i ≠ j) (hkl : k ≠ l) :
    pocc μ Z i j = pocc μ Z k l := by
  let σ : Equiv.Perm ι := (Equiv.swap i k).trans (Equiv.swap (Equiv.swap i k j) l)
  have hk : Equiv.swap i k j ≠ k := fun e => hij
    ((Equiv.swap i k).injective (by rw [Equiv.swap_apply_left, e]))
  have h1 : σ i = k := by
    simp only [σ, Equiv.trans_apply, Equiv.swap_apply_left]
    exact Equiv.swap_apply_of_ne_of_ne hk.symm hkl
  have h2 : σ j = l := by simp only [σ, Equiv.trans_apply, Equiv.swap_apply_left]
  rw [← pocc_move h Z σ i j, h1, h2]

theorem sum_pocc (μ : Finset ι → R) (Z : ℕ) (i : ι) : ∑ j, pocc μ Z i j = Z * occ μ Z i := by
  unfold pocc occ
  rw [sum_comm, mul_sum]
  refine sum_congr rfl fun c hc => ?_
  by_cases hi : i ∈ c
  · simp [hi, (mem_powersetCard.mp hc).2]
  · simp [hi]

theorem pocc_self (μ : Finset ι → R) (Z : ℕ) (i : ι) : pocc μ Z i i = occ μ Z i := by
  simp [pocc, occ]

/-- `A(A−1) · pocc i j = Z(Z−1) · N` for two different sites. -/
theorem card_mul_pocc {μ : Finset ι → R} (h : Free μ) (Z : ℕ) {i j : ι} (hij : i ≠ j) :
    (Fintype.card ι * (Fintype.card ι - 1 : R)) * pocc μ Z i j = Z * (Z - 1) * total μ Z := by
  have h1 : ∑ k ∈ univ.erase i, pocc μ Z i k = (Fintype.card ι - 1 : R) * pocc μ Z i j := by
    rw [sum_congr rfl fun k hk => pocc_eq h Z (ne_of_mem_erase hk).symm hij, sum_const,
      card_erase_of_mem (mem_univ i), card_univ, nsmul_eq_mul,
      Nat.cast_sub (Fintype.card_pos_iff.2 ⟨i⟩), Nat.cast_one]
  have h2 := sum_pocc μ Z i
  rw [← add_sum_erase _ _ (mem_univ i), h1, pocc_self] at h2
  linear_combination (Fintype.card ι : R) * h2 + (Z - 1 : R) * card_mul_occ h Z i

/-- **The packed-charge law.** Without self terms, the mean energy of `Z` protons is
`Z(Z−1)/(A(A−1))` times the sum over ordered pairs of sites. -/
theorem pair_law {μ : Finset ι → R} (h : Free μ) (Z : ℕ) (V : ι → ι → R) (hV : ∀ i, V i i = 0) :
    (Fintype.card ι * (Fintype.card ι - 1 : R)) *
        ∑ c ∈ powersetCard Z univ, μ c * ordE V c =
      Z * (Z - 1) * total μ Z * ∑ i, siteSum V i := by
  have key : ∑ c ∈ powersetCard Z univ, μ c * ordE V c = ∑ i, ∑ j, pocc μ Z i j * V i j := by
    have : ∀ c : Finset ι, μ c * ordE V c =
        ∑ i, ∑ j, (if i ∈ c ∧ j ∈ c then μ c else 0) * V i j := fun c => by
      simp only [ordE, mul_sum, ite_and, ite_mul, zero_mul, sum_ite_mem, univ_inter,
        sum_ite_irrel, sum_const_zero]
    simp only [this, pocc, sum_mul]
    rw [sum_comm]
    exact sum_congr rfl fun i _ => sum_comm
  rw [key, mul_sum, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [siteSum, mul_sum, mul_sum]
  refine sum_congr rfl fun j _ => ?_
  by_cases hij : i = j
  · rw [hij, hV]; ring
  · rw [← mul_assoc, card_mul_pocc h Z hij]

/-! ## Operators that do not see the numbering -/

/-- An operator on placements, given by its entries, that does not see the numbering. -/
def Inv (k : Finset ι → Finset ι → R) : Prop := ∀ σ a b, k (move σ a) (move σ b) = k a b

theorem Inv.add {k l : Finset ι → Finset ι → R} (hk : Inv k) (hl : Inv l) :
    Inv fun a b => k a b + l a b := fun σ a b => by simp only [hk σ a b, hl σ a b]

theorem Inv.smul {k : Finset ι → Finset ι → R} (r : R) (hk : Inv k) : Inv fun a b => r * k a b :=
  fun σ a b => by simp only [hk σ a b]

theorem Inv.one : Inv (fun a b : Finset ι => if a = b then (1 : R) else 0) := fun σ a b => by
  simp only [(move σ).injective.eq_iff]

/-- The composite of two such operators is one. -/
theorem Inv.mul {k l : Finset ι → Finset ι → R} (hk : Inv k) (hl : Inv l) :
    Inv fun a b => ∑ c, k a c * l c b := fun σ a b => by
  show ∑ c, k (move σ a) c * l c (move σ b) = ∑ c, k a c * l c b
  rw [← Equiv.sum_comp (move σ)]
  exact sum_congr rfl fun c _ => by rw [hk σ, hl σ]

/-- The sum of all exchanges of two sites. On filled sites at `q = 1` it fixes the total isospin. -/
def exchange (a b : Finset ι) : R := ∑ i, ∑ j, if move (Equiv.swap i j) a = b then 1 else 0

theorem move_move (σ τ : Equiv.Perm ι) (c : Finset ι) : move σ (move τ c) = move (τ.trans σ) c := by
  ext x
  simp only [move, Equiv.finsetCongr_apply, mem_map_equiv, Equiv.symm_trans_apply]

theorem exchange_inv : Inv (exchange : Finset ι → Finset ι → R) := fun σ a b => by
  unfold exchange
  rw [← Equiv.sum_comp σ]
  refine sum_congr rfl fun i _ => ?_
  rw [← Equiv.sum_comp σ]
  refine sum_congr rfl fun j _ => ?_
  have : move (Equiv.swap (σ i) (σ j)) (move σ a) = move σ (move (Equiv.swap i j) a) := by
    have hs : σ.trans (Equiv.swap (σ i) (σ j)) = (Equiv.swap i j).trans σ :=
      Equiv.ext fun x => σ.injective.swap_apply i j x
    rw [move_move, move_move, hs]
  rw [this]
  simp only [(move σ).injective.eq_iff]

/-- **The diagonal of such an operator is a weight free of the numbering.** -/
theorem diag_inv {k : Finset ι → Finset ι → R} (hk : Inv k) : Free fun c => k c c :=
  fun σ c => hk σ c c

/-! ## Two sites at general `q` -/

/-- The isospin-zero level of two sites is the image of the bond `[[q, −1], [−1, q⁻¹]]`: weight `q`
with the proton on the first site and `q⁻¹` with it on the second. -/
def pairLevel (q qi : R) (c : Finset (Fin 2)) : R := if 0 ∈ c then q else qi

/-- **The weights are free of the numbering exactly when `q² = 1`.** -/
theorem pair_level_iff {q qi : R} (hq : q * qi = 1) :
    pairLevel q qi {0} = pairLevel q qi {1} ↔ q ^ 2 = 1 := by
  simp only [pairLevel, mem_singleton, zero_ne_one, if_true, if_false]
  constructor
  · intro h; linear_combination q * h + hq
  · intro h; linear_combination qi * h - q * hq

end QOU.Nuclear.LevelAverageCharge
