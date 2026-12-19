import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.LinearAlgebra.SymplecticGroup

/-!
# The diagonal tori of `SLₙ` and `Sp₂ₗ` are self-centralizing, hence maximal

Ring-level lemma (`offDiag_eq_zero_of_commute`): over any commutative ring, a matrix commuting
with `diagonal d`, where every difference `dᵢ - dⱼ` (`i ≠ j`) is a unit, is diagonal.

Consequences over a field of characteristic zero:
* `exists_regular_sl` / `exists_regular_sp`: the diagonal torus contains a regular element
  (`diag(2^{k₀}, …)` with distinct exponents summing to `0`; `diag(t, t⁻¹)` with `tᵢ = 2^{σ(i)+1}`).
* `sl_commuting_subgroup_le_torus`, `sp_commuting_subgroup_le_torus`: every commutative subset
  of `SLₙ(F)` (resp. `Sp₂ₗ(F)`) containing the diagonal torus consists of diagonal matrices, so
  it is the torus. The diagonal torus is a maximal commutative subgroup, in particular a maximal
  torus. This discharges the assumption used in `AtomicityRankGroupLie` that the rank datum is
  read off a maximal torus.

-- Ref: [leitner2026] T4 (rank G = rank Lie G); Milne, *Algebraic Groups*, §17, §21.
Tier: proved.
-/

namespace QOU.Atomicity.TorusMaximal

open Matrix

/-- **Ring-level lemma.** A matrix commuting with `diagonal d`, whose off-diagonal differences
`dᵢ - dⱼ` are units, is diagonal. -/
theorem offDiag_eq_zero_of_commute {m R : Type*} [Fintype m] [DecidableEq m] [CommRing R]
    (d : m → R) (hd : ∀ i j, i ≠ j → IsUnit (d i - d j)) (g : Matrix m m R)
    (hg : g * diagonal d = diagonal d * g) : ∀ i j, i ≠ j → g i j = 0 := by
  intro i j hij
  have h := congrFun (congrFun hg i) j
  rw [mul_diagonal, diagonal_mul] at h
  have : (d i - d j) * g i j = 0 := by linear_combination -h
  exact (hd i j hij).mul_right_eq_zero.mp this

variable {F : Type*} [Field F] [CharZero F]

theorem two_zpow_injective : Function.Injective (fun k : ℤ => (2 : F) ^ k) := by
  intro a b h
  have h' : ((2 : ℚ) ^ a : ℚ) = (2 : ℚ) ^ b := by
    apply (Rat.cast_injective (α := F))
    simpa using h
  exact zpow_right_injective₀ (by norm_num : (0 : ℚ) < 2) (by norm_num : (2 : ℚ) ≠ 1) h'

section SL

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- The diagonal torus of `SLₙ(F)`. -/
def slTorus (n F : Type*) [Fintype n] [DecidableEq n] [Field F] :
    Set (SpecialLinearGroup n F) :=
  {g | ∀ i j, i ≠ j → (g : Matrix n n F) i j = 0}

/-- A regular element of the diagonal torus of `SLₙ`. -/
theorem exists_regular_sl :
    ∃ (g : SpecialLinearGroup n F) (d : n → F), (g : Matrix n n F) = diagonal d ∧
      ∀ i j, i ≠ j → IsUnit (d i - d j) := by
  let σ := Fintype.equivFin n
  let k : n → ℤ := fun i => 2 * (σ i : ℤ) - (Fintype.card n - 1)
  let d : n → F := fun i => (2 : F) ^ k i
  have hsum : ∑ i, k i = 0 := by
    have h1 : ∑ i, (σ i : ℤ) = ∑ j : Fin (Fintype.card n), (j : ℤ) :=
      Equiv.sum_comp σ (fun j : Fin (Fintype.card n) => (j : ℤ))
    have h2 : (∑ j : Fin (Fintype.card n), (j : ℤ)) * 2 =
        (Fintype.card n : ℤ) * (Fintype.card n - 1) := by
      rw [Fin.sum_univ_eq_sum_range (fun j => (j : ℤ))]
      have := Finset.sum_range_id_mul_two (Fintype.card n)
      rcases Nat.eq_zero_or_pos (Fintype.card n) with h0 | hpos
      · simp [h0]
      · have : ((∑ i ∈ Finset.range (Fintype.card n), i : ℕ) : ℤ) * 2 =
            ((Fintype.card n * (Fintype.card n - 1) : ℕ) : ℤ) := by exact_mod_cast this
        push_cast [Nat.cast_sub (Nat.one_le_iff_ne_zero.mpr hpos.ne')] at this
        simpa using this
    simp only [k, Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ,
      nsmul_eq_mul, h1]
    linarith
  have hdet : (diagonal d).det = 1 := by
    rw [det_diagonal]
    simp only [d]
    have hp : ∀ s : Finset n, ∏ i ∈ s, (2 : F) ^ k i = (2 : F) ^ (∑ i ∈ s, k i) := by
      intro s
      induction s using Finset.cons_induction with
      | empty => simp
      | cons a s ha ih =>
        rw [Finset.prod_cons, Finset.sum_cons, ih, zpow_add₀ (two_ne_zero)]
    rw [hp, hsum, zpow_zero]
  refine ⟨⟨diagonal d, hdet⟩, d, rfl, fun i j hij => ?_⟩
  refine isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr fun h => hij ?_)
  have hk := two_zpow_injective (F := F) h
  simp only [k] at hk
  exact σ.injective (Fin.ext (by omega))

/-- **The diagonal torus of `SLₙ(F)` is maximal commutative:** any set of pairwise commuting
elements containing it consists of diagonal elements. -/
theorem sl_commuting_le_torus (S : Set (SpecialLinearGroup n F)) (hT : slTorus n F ⊆ S)
    (hS : ∀ a ∈ S, ∀ b ∈ S, a * b = b * a) : S ⊆ slTorus n F := by
  obtain ⟨h, d, hd, hreg⟩ := exists_regular_sl (n := n) (F := F)
  have hhT : h ∈ slTorus n F := by
    intro i j hij; rw [hd]; simp [hij]
  intro g hg i j hij
  have hc := congrArg (fun x : SpecialLinearGroup n F => (x : Matrix n n F)) (hS g hg h (hT hhT))
  simp only [SpecialLinearGroup.coe_mul, hd] at hc
  exact offDiag_eq_zero_of_commute d hreg _ hc i j hij

end SL

section Sp

variable {l : Type*} [Fintype l] [DecidableEq l]

/-- The diagonal torus of `Sp₂ₗ(F)`. -/
def spTorus (l F : Type*) [Fintype l] [DecidableEq l] [Field F] :
    Set (Matrix.symplecticGroup l F) :=
  {g | ∀ a b, a ≠ b → (g : Matrix (l ⊕ l) (l ⊕ l) F) a b = 0}

/-- A regular element `diag(t, t⁻¹)`, `tᵢ = 2^{σ(i)+1}`, of the diagonal torus of `Sp₂ₗ`. -/
theorem exists_regular_sp :
    ∃ (g : Matrix.symplecticGroup l F) (d : (l ⊕ l) → F),
      (g : Matrix (l ⊕ l) (l ⊕ l) F) = diagonal d ∧ ∀ a b, a ≠ b → IsUnit (d a - d b) := by
  let σ := Fintype.equivFin l
  let e : (l ⊕ l) → ℤ := Sum.elim (fun i => (σ i : ℤ) + 1) (fun i => -((σ i : ℤ) + 1))
  let d : (l ⊕ l) → F := fun a => (2 : F) ^ e a
  have he : Function.Injective e := by
    intro a b hab
    rcases a with i | i <;> rcases b with j | j <;> simp only [e, Sum.elim_inl, Sum.elim_inr] at hab
    · exact congrArg _ (σ.injective (Fin.ext (by omega)))
    · exact absurd hab (by omega)
    · exact absurd hab (by omega)
    · exact congrArg _ (σ.injective (Fin.ext (by omega)))
  have hmem : diagonal d ∈ Matrix.symplecticGroup l F := by
    rw [SymplecticGroup.mem_iff', diagonal_transpose]
    ext a b
    rw [mul_diagonal, diagonal_mul]
    rcases a with i | i <;> rcases b with j | j <;>
      simp only [Matrix.J, fromBlocks_apply₁₁, fromBlocks_apply₁₂, fromBlocks_apply₂₁,
        fromBlocks_apply₂₂, zero_apply, mul_zero, zero_mul, neg_apply, one_apply] <;>
      split_ifs with h <;> simp only [d, e, Sum.elim_inl, Sum.elim_inr, h, mul_zero, zero_mul,
        mul_neg, neg_mul, mul_one, one_mul, neg_neg] <;>
      rw [← zpow_add₀ two_ne_zero] <;> ring_nf <;> simp
  refine ⟨⟨diagonal d, hmem⟩, d, rfl, fun a b hab => ?_⟩
  refine isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr fun h => hab (he ?_))
  exact two_zpow_injective (F := F) h

/-- **The diagonal torus of `Sp₂ₗ(F)` is maximal commutative.** -/
theorem sp_commuting_le_torus (S : Set (Matrix.symplecticGroup l F)) (hT : spTorus l F ⊆ S)
    (hS : ∀ a ∈ S, ∀ b ∈ S, a * b = b * a) : S ⊆ spTorus l F := by
  obtain ⟨h, d, hd, hreg⟩ := exists_regular_sp (l := l) (F := F)
  have hhT : h ∈ spTorus l F := by
    intro a b hab; rw [hd]; simp [hab]
  intro g hg a b hab
  have hc := congrArg (fun x : Matrix.symplecticGroup l F => (x : Matrix (l ⊕ l) (l ⊕ l) F))
    (hS g hg h (hT hhT))
  simp only [Submonoid.coe_mul, hd] at hc
  exact offDiag_eq_zero_of_commute d hreg _ hc a b hab

end Sp

end QOU.Atomicity.TorusMaximal
