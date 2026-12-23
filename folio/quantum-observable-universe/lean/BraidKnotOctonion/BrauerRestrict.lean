import BraidKnotOctonion.BMWReduction
import BraidKnotOctonion.BrauerGenerators
import Mathlib.GroupTheory.Perm.ViaEmbedding

/-!
# Restriction of a representation of the Brauer algebra to the first strands

* `IsBMWRep.castLE`: the first generators satisfy the BMW relations.
* `extPerm`: permutations of the first strands as permutations of all strands.
* `brauerRes_extPerm`: the KZ residues of the first strands are those of all strands.
* `IsBMWRep.exists_scalar`: in a representation of the Brauer algebra, `e₀ x e₀` is a multiple of
  `e₀` for `x` in the algebra of the first three strands, which contains the permutations.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD

open Equiv KZHolonomy

variable {k A : Type*} [CommRing k] [Ring A] [Algebra k A]

/-- The first generators of a representation of the BMW algebra. -/
theorem IsBMWRep.castLE {n m : ℕ} (hnm : n ≤ m) {z r r' δ : k} {t e : Fin m → A}
    (h : IsBMWRep m z r r' δ t e) :
    IsBMWRep n z r r' δ (fun i => t (i.castLE hnm)) (fun i => e (i.castLE hnm)) where
  tt_far _ _ hij := h.tt_far _ _ hij
  te_far _ _ hij := h.te_far _ _ hij
  et_far _ _ hij := h.et_far _ _ hij
  ee_far _ _ hij := h.ee_far _ _ hij
  braid _ _ hij := h.braid _ _ hij
  skein _ := h.skein _
  te _ := h.te _
  et _ := h.et _
  ee _ := h.ee _
  eee _ _ hij := h.eee _ _ hij
  eee' _ _ hij := h.eee' _ _ hij
  tte _ _ hij := h.tte _ _ hij
  tte' _ _ hij := h.tte' _ _ hij
  ett _ _ hij := h.ett _ _ hij
  ett' _ _ hij := h.ett' _ _ hij
  ete _ _ hij := h.ete _ _ hij
  ete' _ _ hij := h.ete' _ _ hij

/-- Permutations of the first strands. -/
noncomputable def extPerm {a b : ℕ} (h : a ≤ b) : Perm (Fin a) →* Perm (Fin b) :=
  Perm.viaEmbeddingHom (Fin.castLEEmb h)

lemma extPerm_castLE {a b : ℕ} (h : a ≤ b) (π : Perm (Fin a)) (i : Fin a) :
    extPerm h π (i.castLE h) = (π i).castLE h :=
  Perm.viaEmbedding_apply π (Fin.castLEEmb h) i

lemma extPerm_swap {a b : ℕ} (h : a ≤ b) (i j : Fin a) :
    extPerm h (swap i j) = swap (i.castLE h) (j.castLE h) := by
  refine Equiv.ext fun x => ?_
  by_cases hx : x ∈ Set.range (Fin.castLEEmb h)
  · obtain ⟨x, rfl⟩ := hx
    change extPerm h _ (x.castLE h) = swap _ _ (x.castLE h)
    rw [extPerm_castLE, swap_apply_def, swap_apply_def]
    simp only [Fin.castLE_inj]
    split_ifs <;> rfl
  · refine (Perm.viaEmbedding_apply_of_notMem _ (Fin.castLEEmb h) x hx).trans ?_
    rw [swap_apply_of_ne_of_ne] <;> rintro rfl <;> exact hx ⟨_, rfl⟩

lemma extPerm_adjSwap {n m : ℕ} (h : n ≤ m) (j : Fin n) :
    extPerm (Nat.succ_le_succ h) (adjSwap j) = adjSwap (j.castLE h) :=
  extPerm_swap _ _ _

variable {n m : ℕ} {P : Perm (Fin (m + 2)) →* A} {E : A} {ε nN : k}

/-- The residues are natural in the algebra. -/
lemma map_brauerRes {B : Type*} [Ring B] [Algebra k B] (f : A →ₐ[k] B)
    {P : Perm (Fin (n + 2)) →* A} {Q : Perm (Fin (n + 2)) →* B} {F : B}
    (hP : ∀ π, f (P π) = Q π) (hE : f E = F) (i2 : k) (a b : Fin (n + 2)) :
    f (brauerRes P E i2 a b) = brauerRes Q F i2 a b := by
  rw [brauerRes, brauerRes, pairOp, pairOp, map_smul, map_sub, hP]
  split_ifs
  · rw [map_zero]
  · rw [map_mul, map_mul, hP, hP, hE]

/-- The residues of the first strands. -/
theorem brauerRes_extPerm (hnm : n + 2 ≤ m + 2) (h : IsBrauer P E ε nN)
    (h' : IsBrauer (P.comp (extPerm hnm)) E ε nN) (i2 : k) (a b : Fin (n + 2)) :
    brauerRes (P.comp (extPerm hnm)) E i2 a b = brauerRes P E i2 (a.castLE hnm) (b.castLE hnm) := by
  rw [brauerRes, brauerRes, MonoidHom.comp_apply, extPerm_swap]
  congr 2
  by_cases hab : a = b
  · rw [hab, pairOp, pairOp, if_pos rfl, if_pos rfl]
  · have e := h'.pairOp_eq (pairPerm a b)
    have e' := h.pairOp_eq (extPerm hnm (pairPerm a b))
    have c0 : (0 : Fin (m + 2)) = (0 : Fin (n + 2)).castLE hnm := rfl
    have c1 : (1 : Fin (m + 2)) = (1 : Fin (n + 2)).castLE hnm := rfl
    rw [pairPerm_zero hab, pairPerm_one] at e
    rw [c0, c1, extPerm_castLE, extPerm_castLE, pairPerm_zero hab, pairPerm_one] at e'
    rw [e, e', ← map_inv]
    rfl

/-- **Three strands of the Brauer algebra**: the subalgebra of the first three strands contains the
permutations, and `e₀ x e₀` is a multiple of `e₀` there. -/
theorem IsBMWRep.exists_scalar {δ : k} (hε : ε * ε = 1) {t e : Fin 2 → A}
    (h : IsBMWRep 2 0 ε ε δ t e) {P : Perm (Fin (1 + 2)) →* A} (hP : ∀ j, P (adjSwap j) = t j) :
    (∀ π, P π ∈ Algebra.adjoin k {t 0, t 1, e 0, e 1}) ∧
      ε • e 0 ∈ Algebra.adjoin k {t 0, t 1, e 0, e 1} ∧
      ∀ y ∈ Algebra.adjoin k {t 0, t 1, e 0, e 1}, ∃ a : k,
        ε • e 0 * y * (ε • e 0) = a • ε • e 0 := by
  have mem {x : A} (hx : x ∈ ({t 0, t 1, e 0, e 1} : Set A)) :
      x ∈ Algebra.adjoin k {t 0, t 1, e 0, e 1} := Algebra.subset_adjoin hx
  refine ⟨fun π => ?_, Subalgebra.smul_mem _ (mem (by simp)) _, fun y hy => ?_⟩
  · have hπ : π ∈ Submonoid.closure (Set.range fun i : Fin 2 => swap i.castSucc i.succ) := by
      rw [Perm.mclosure_swap_castSucc_succ]; trivial
    induction hπ using Submonoid.closure_induction with
    | mem π hπ =>
      obtain ⟨i, rfl⟩ := hπ
      change P (adjSwap i) ∈ _
      rw [hP]
      refine mem ?_
      fin_cases i <;> simp
    | one => rw [map_one]; exact Subalgebra.one_mem _
    | mul π τ _ _ a b => rw [map_mul]; exact Subalgebra.mul_mem _ a b
  · have h3 : ThreeStrand (0 : k) ε ε δ (t 0) (t 1) (e 0) (e 1) :=
      { rr' := hε
        loop := by ring
        braid := h.braid 0 1 rfl
        skein₁ := h.skein 0
        skein₂ := h.skein 1
        te₁ := h.te 0
        te₂ := h.te 1
        et₁ := h.et 0
        et₂ := h.et 1
        ee₁ := h.ee 0
        ee₂ := h.ee 1
        slide₁ := by rw [h.tte 0 1 rfl, ← mul_assoc, h.ett' 0 1 rfl]
        slide₂ := by rw [h.tte' 0 1 rfl, ← mul_assoc, h.ett 0 1 rfl] }
    obtain ⟨a, ha⟩ := h3.exists_e_mul_mul_e (h.ete 0 1 rfl) (h.eee 0 1 rfl) hy
    refine ⟨ε * a, ?_⟩
    rw [smul_mul_assoc, smul_mul_smul_comm, ha, smul_smul, smul_smul]
    congr 1
    ring

end QOU.KohnoBCD
