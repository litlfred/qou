import Mathlib.LinearAlgebra.ExteriorPower.Basis
import QOU.Nuclear.QuartetSingletClosure

/-!
# Only the empty cell and the full cell have an invariant antisymmetric state

Work item `qou-bpn1`. Mathematics behind `conj:closes-only-on-zero-weight`.

`Ext R n` is the exterior algebra over a commutative ring `R` on `n` generators `gen i`, one for each
one-nucleon state (`n = 4` for spin and isospin). A cell is a set `S` of distinct states; its
antisymmetric state `cell S` is the product of its generators in increasing order.

An array `g` of coefficients acts by the algebra endomorphism `gen i ↦ ∑ j, g i j • gen j`, which
exists for every `g` (`exists_hom`). `Invariant x` says that `x` is fixed by all of these with
determinant one (`leibniz g = 1`).

* `cell_ne_zero`: the antisymmetric state of a cell is not zero.
* `cell_invariant_iff`: for a nontrivial `R` in which `2` is regular, `cell S` is invariant exactly
  when `S` is empty or full. For a set in between, changing the signs of one generator inside and one
  outside reverses the sign of `cell S`. For the full set the product is multiplied by the
  determinant.
* `closesOnlyOnZeroWeight_invariant`: so for `n = 4` the class `ClosesOnlyOnZeroWeight` holds when a
  cell "closes" means that its antisymmetric state is invariant.

What is not proved here: that the bond loops of a cell are such an invariant. That is the physical
identification. No character formula is used and no measured value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.QuartetCellInvariant

open Set Equiv

variable (R : Type*) [CommRing R]

/-- The exterior algebra on `n` generators. -/
abbrev Ext (n : ℕ) := ExteriorAlgebra R (Fin n → R)

variable {R} {n : ℕ}

/-- The `i`-th standard vector. -/
def std (i : Fin n) : Fin n → R := Pi.single i 1

/-- The `i`-th generator. -/
def gen (i : Fin n) : Ext R n := ExteriorAlgebra.ι R (std i)

/-- The determinant of an array of coefficients, by the Leibniz formula. -/
def leibniz (g : Fin n → Fin n → R) : R := ∑ σ : Perm (Fin n), Perm.sign σ • ∏ i, g i (σ i)

/-- Every array of coefficients acts on the exterior algebra. -/
theorem exists_hom (g : Fin n → Fin n → R) :
    ∃ φ : Ext R n →ₐ[R] Ext R n, ∀ i, φ (gen i) = ∑ j, g i j • gen j := by
  refine ⟨ExteriorAlgebra.map (Fintype.linearCombination R fun i => ∑ j, g i j • std j),
    fun i => ?_⟩
  rw [gen, ExteriorAlgebra.map_apply_ι, std, Fintype.linearCombination_apply_single, one_smul,
    map_sum]
  simp only [map_smul, gen]

/-- Fixed by every array of coefficients of determinant one. -/
def Invariant (x : Ext R n) : Prop :=
  ∀ (g : Fin n → Fin n → R) (φ : Ext R n →ₐ[R] Ext R n),
    (∀ i, φ (gen i) = ∑ j, g i j • gen j) → leibniz g = 1 → φ x = x

/-- The antisymmetric state of a cell: the product of its generators in increasing order. -/
def cell (S : Finset (Fin n)) : Ext R n :=
  (List.ofFn fun a : Fin S.card => gen (R := R) (S.orderEmbOfFin rfl a)).prod

theorem cell_eq (S : Finset (Fin n)) :
    cell (R := R) S = ExteriorAlgebra.ιMulti R S.card fun a => std (S.orderEmbOfFin rfl a) := by
  rw [ExteriorAlgebra.ιMulti_apply]; rfl

/-- The state of a cell has no annihilator: `r • cell S = 0` only for `r = 0`. -/
theorem eq_zero_of_smul_cell {S : Finset (Fin n)} {r : R} (h : r • cell (R := R) S = 0) : r = 0 := by
  set B := (Pi.basisFun R (Fin n)).exteriorPower S.card
  have hc : ((B ⟨S, rfl⟩ : ⋀[R]^S.card (Fin n → R)) : Ext R n) = cell S := by
    rw [exteriorPower.basis_apply, exteriorPower.ιMulti_family_apply_coe, cell_eq]
    unfold ExteriorAlgebra.ιMulti_family
    congr 1
    funext a
    exact Pi.basisFun_apply R (Fin n) _
  have h0 : r • B ⟨S, rfl⟩ = 0 := Subtype.ext (by rw [← hc] at h; exact h)
  have h1 := congrArg (fun x => B.repr x ⟨S, rfl⟩) h0
  simpa [B.repr_self] using h1

theorem cell_ne_zero [Nontrivial R] (S : Finset (Fin n)) : cell (R := R) S ≠ 0 := fun h =>
  one_ne_zero (eq_zero_of_smul_cell (R := R) (r := 1) (by rw [h, smul_zero]))

/-- The coefficients that change the signs of generators `i` and `j`. -/
def flipSign (i j l : Fin n) : R := (if l = i then -1 else 1) * (if l = j then -1 else 1)

def flip (i j : Fin n) (l m : Fin n) : R := if m = l then flipSign i j l else 0

theorem prod_flipSign (i j : Fin n) (S : Finset (Fin n)) :
    ∏ l ∈ S, (flipSign i j l : R) = (if i ∈ S then -1 else 1) * (if j ∈ S then -1 else 1) := by
  unfold flipSign
  rw [Finset.prod_mul_distrib, Finset.prod_ite_eq', Finset.prod_ite_eq']

theorem leibniz_flip (i j : Fin n) : leibniz (flip (R := R) i j) = 1 := by
  unfold leibniz
  rw [Finset.sum_eq_single 1]
  · simp [flip, prod_flipSign]
  · intro σ _ hσ
    obtain ⟨l, hl⟩ : ∃ l, σ l ≠ l := by
      by_contra h
      push Not at h
      exact hσ (Equiv.ext h)
    rw [Finset.prod_eq_zero (Finset.mem_univ l) (by simp [flip, hl]), smul_zero]
  · intro h; exact absurd (Finset.mem_univ _) h

/-- An algebra map that changes two signs scales the state of a cell by the signs inside it. -/
theorem map_flip_cell (i j : Fin n) {φ : Ext R n →ₐ[R] Ext R n}
    (hφ : ∀ l, φ (gen l) = ∑ m, flip (R := R) i j l m • gen m) (S : Finset (Fin n)) :
    φ (cell S) = (∏ l ∈ S, (flipSign i j l : R)) • cell S := by
  have h1 : ∀ l, φ (gen l) = ExteriorAlgebra.ι R ((flipSign i j l : R) • std l) := by
    intro l; rw [hφ, map_smul]; simp [flip, gen]
  have h2 := (ExteriorAlgebra.ιMulti R S.card (M := Fin n → R)).map_smul_univ
    (fun a => (flipSign i j (S.orderEmbOfFin rfl a) : R)) (fun a => std (S.orderEmbOfFin rfl a))
  have h3 : ∏ a : Fin S.card, (flipSign i j (S.orderEmbOfFin rfl a) : R) =
      ∏ l ∈ S, (flipSign i j l : R) := by
    conv_rhs => rw [← S.map_orderEmbOfFin_univ rfl]
    rw [Finset.prod_map]; rfl
  rw [← h3, cell_eq]
  refine Eq.trans ?_ h2
  rw [← cell_eq, cell, map_list_prod, List.map_ofFn, ExteriorAlgebra.ιMulti_apply]
  congr 2
  funext a
  exact h1 _

/-- **The product of all generators is multiplied by the determinant.** -/
theorem map_top (g : Fin n → Fin n → R) {φ : Ext R n →ₐ[R] Ext R n}
    (hφ : ∀ i, φ (gen i) = ∑ j, g i j • gen j) :
    φ (List.ofFn fun i : Fin n => gen (R := R) i).prod =
      leibniz g • (List.ofFn fun i : Fin n => gen (R := R) i).prod := by
  have h1 : ∀ i, φ (gen i) = ExteriorAlgebra.ι R (∑ j, g i j • std j) := by
    intro i; rw [hφ, map_sum]; simp only [map_smul, gen]
  have h2 : (List.ofFn fun i : Fin n => gen (R := R) i).prod =
      ExteriorAlgebra.ιMulti R n fun i => std i := by
    rw [ExteriorAlgebra.ιMulti_apply]; rfl
  have h3 : φ (List.ofFn fun i : Fin n => gen (R := R) i).prod =
      ExteriorAlgebra.ιMulti R n fun i => ∑ j, g i j • std j := by
    rw [map_list_prod, List.map_ofFn, ExteriorAlgebra.ιMulti_apply]
    congr 2
    funext i
    exact h1 i
  rw [h3, h2, leibniz, Finset.sum_smul]
  have h4 := (ExteriorAlgebra.ιMulti R n (M := Fin n → R)).toMultilinearMap.map_sum
    fun i j => g i j • (std j : Fin n → R)
  refine h4.trans ?_
  have h5 : ∀ r : Fin n → Fin n,
      (ExteriorAlgebra.ιMulti R n (M := Fin n → R)).toMultilinearMap (fun i => g i (r i) • std (r i)) =
        (∏ i, g i (r i)) • ExteriorAlgebra.ιMulti R n fun i => std (r i) := fun r =>
    (ExteriorAlgebra.ιMulti R n (M := Fin n → R)).toMultilinearMap.map_smul_univ _ _
  simp only [h5]
  symm
  refine Finset.sum_of_injOn (fun σ : Perm (Fin n) => (σ : Fin n → Fin n))
    (fun _ _ _ _ h => DFunLike.coe_injective h) (fun _ _ => by simp) ?_ ?_
  · intro r _ hr
    have hni : ¬ Function.Injective r := by
      intro hi
      exact hr ⟨Equiv.ofBijective r (Finite.injective_iff_bijective.mp hi), by simp, rfl⟩
    have hz : ¬ Function.Injective fun i => (std (r i) : Fin n → R) := by
      intro hi; exact hni fun a b hab => hi (by simp only [hab])
    rw [(ExteriorAlgebra.ιMulti R n).map_eq_zero_of_not_injective _ hz, smul_zero]
  · intro σ _
    have hp := (ExteriorAlgebra.ιMulti R n).map_perm (fun i => (std i : Fin n → R)) σ
    have hp' : (ExteriorAlgebra.ιMulti R n fun i => (std (σ i) : Fin n → R)) =
        Perm.sign σ • ExteriorAlgebra.ιMulti R n fun i => (std i : Fin n → R) := hp
    rw [hp', smul_comm, smul_assoc]

theorem cell_univ : cell (R := R) (Finset.univ : Finset (Fin n)) =
    (List.ofFn fun i : Fin n => gen (R := R) i).prod := by
  have key : ∀ (k : ℕ) (hk : k = n) (f : Fin k ↪o Fin n),
      (List.ofFn fun a => gen (R := R) (f a)).prod = (List.ofFn fun i => gen (R := R) i).prod := by
    rintro k rfl f
    have hb := Finite.injective_iff_surjective.mp f.injective
    have hf : (f : Fin k → Fin k) = id :=
      (StrictMono.range_inj_of_wellFoundedLT f.strictMono strictMono_id).mp (by rw [hb.range_eq, Set.range_id])
    simp only [hf, id]
  exact key _ (by simp) _

/-- **Empty or full.** The antisymmetric state of a cell is fixed by determinant one exactly when the
cell is empty or contains every state. -/
theorem cell_invariant_iff [Nontrivial R] (h2 : IsRegular (2 : R)) (S : Finset (Fin n)) :
    Invariant (cell (R := R) S) ↔ S = ∅ ∨ S = Finset.univ := by
  constructor
  · intro h
    by_contra hS
    rw [not_or] at hS
    obtain ⟨i, hi⟩ := Finset.nonempty_iff_ne_empty.mpr hS.1
    obtain ⟨j, hj⟩ : ∃ j, j ∉ S := by
      by_contra hn
      push Not at hn
      exact hS.2 (Finset.eq_univ_iff_forall.mpr hn)
    obtain ⟨φ, hφ⟩ := exists_hom (flip (R := R) i j)
    have e := h _ φ hφ (leibniz_flip i j)
    rw [map_flip_cell i j hφ, prod_flipSign, ite_eq_left hi, ite_eq_right hj, mul_one, neg_smul,
      one_smul] at e
    have h0 : (2 : R) • cell (R := R) S = 0 := by
      rw [two_smul]
      nth_rewrite 1 [← e]
      exact neg_add_cancel _
    have h1 := eq_zero_of_smul_cell h0
    exact one_ne_zero (h2.left (show (2 : R) * 1 = 2 * 0 by rw [h1, zero_mul, zero_mul]))
  · rintro (rfl | rfl)
    · intro g φ _ _
      simp [cell]
    · intro g φ hφ hg
      rw [cell_univ, map_top g hφ, hg, one_smul]

/-- **The premise holds for invariants.** With four one-nucleon states, reading "the cell closes" as
"its antisymmetric state is fixed by determinant one" satisfies `ClosesOnlyOnZeroWeight`. -/
theorem closesOnlyOnZeroWeight_invariant [Nontrivial R] (h2 : IsRegular (2 : R)) :
    QuartetSingletClosure.ClosesOnlyOnZeroWeight fun S => Invariant (cell (R := R) S) :=
  ⟨fun S => (cell_invariant_iff h2 S).trans
    (QuartetSingletClosure.subset_weight_zero_iff S).symm⟩

/-- So a nonempty cell has an invariant antisymmetric state exactly when it is the full quartet. -/
theorem invariant_iff_quartet [Nontrivial R] (h2 : IsRegular (2 : R)) {S : Finset (Fin 4)}
    (hne : S.Nonempty) : Invariant (cell (R := R) S) ↔ S = Finset.univ :=
  haveI := closesOnlyOnZeroWeight_invariant (R := R) h2
  QuartetSingletClosure.closes_iff_complete_quartet
    (closes := fun S => Invariant (cell (R := R) S)) hne

end QOU.Nuclear.QuartetCellInvariant
