import Mathlib.AlgebraicTopology.AlternatingFaceMapComplex
import Mathlib.Algebra.Homology.Homotopy
import Mathlib.Tactic

/-!
# A simplicial homotopy gives a chain homotopy

Let `X` and `Y` be simplicial objects in a preadditive category and `f g : X ⟶ Y`. A simplicial
homotopy from `f` to `g`, in the sense of May (*Simplicial objects in algebraic topology*,
Definition 5.1), is a family of maps `h n j : X_n ⟶ Y_{n+1}`, `0 ≤ j ≤ n`, with

* `d_0 h_0 = f` and `d_{n+1} h_n = g`;
* `d_{j+1} h_{j+1} = d_{j+1} h_j`;
* `d_i h_j = h_{j-1} d_i` for `i < j`, and `d_i h_j = h_j d_{i-1}` for `i > j + 1`.

Only the face identities are needed here, so `SimplicialHomotopy` records only those. Then
`s_n = Σ_j (-1)^j h_j` is a chain homotopy between the maps that `f` and `g` induce on the
alternating face map complexes (`SimplicialHomotopy.homotopy`; May, Proposition 5.3).

**Why.** In `d s + s d` the terms `d_j h_j` and `d_{j+1} h_j` telescope to `d_0 h_0 - d_{n+1} h_n`,
which is `f - g`. Every other term `d_i h_j` of `d s` equals, by the last two identities, a term of
`s d` with the opposite sign: the exponent of `-1` drops by one because one of the two indices
drops by one.

This is the step from which singular homology is homotopy invariant: a homotopy `X × I → Y`
gives such a family on singular simplices by the prism decomposition of `Δⁿ × I`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SimplicialHomotopyChain

open CategoryTheory CategoryTheory.Limits CategoryTheory.Preadditive Opposite Simplicial
  AlgebraicTopology Homotopy

variable {C : Type*} [Category C]

/-- The face identities of a simplicial homotopy from `f` to `g` (May, Definition 5.1). -/
structure SimplicialHomotopy {X Y : SimplicialObject C} (f g : X ⟶ Y) where
  /-- The map `h_j : X_n ⟶ Y_{n+1}`. -/
  h : ∀ n : ℕ, Fin (n + 1) → (X _⦋n⦌ ⟶ Y _⦋n + 1⦌)
  face_zero : ∀ n, h n 0 ≫ Y.δ 0 = f.app (op ⦋n⦌)
  face_last : ∀ n, h n (Fin.last n) ≫ Y.δ (Fin.last (n + 1)) = g.app (op ⦋n⦌)
  face_succ : ∀ n (j : Fin n),
    h n j.succ ≫ Y.δ j.succ.castSucc = h n j.castSucc ≫ Y.δ j.succ.castSucc
  face_lt : ∀ n (i : Fin (n + 2)) (j : Fin (n + 1)), (i : ℕ) ≤ j →
    h (n + 1) j.succ ≫ Y.δ i.castSucc = X.δ i ≫ h n j
  face_gt : ∀ n (i : Fin (n + 2)) (j : Fin (n + 1)), (j : ℕ) < i →
    h (n + 1) j.castSucc ≫ Y.δ i.succ = X.δ i ≫ h n j

namespace SimplicialHomotopy

variable {D : Type*} [Category D] {X Y : SimplicialObject C} {f g : X ⟶ Y}

/-- A functor carries a simplicial homotopy to a simplicial homotopy. -/
def map (H : SimplicialHomotopy f g) (F : C ⥤ D) :
    SimplicialHomotopy (((SimplicialObject.whiskering C D).obj F).map f)
      (((SimplicialObject.whiskering C D).obj F).map g) where
  h n j := F.map (H.h n j)
  face_zero n := (F.map_comp _ _).symm.trans (congrArg F.map (H.face_zero n))
  face_last n := (F.map_comp _ _).symm.trans (congrArg F.map (H.face_last n))
  face_succ n j := (F.map_comp _ _).symm.trans
    ((congrArg F.map (H.face_succ n j)).trans (F.map_comp _ _))
  face_lt n i j hij := (F.map_comp _ _).symm.trans
    ((congrArg F.map (H.face_lt n i j hij)).trans (F.map_comp _ _))
  face_gt n i j hij := (F.map_comp _ _).symm.trans
    ((congrArg F.map (H.face_gt n i j hij)).trans (F.map_comp _ _))

end SimplicialHomotopy

variable [Preadditive C]

/-- `Σ_b (u b - v b) = u 0 - v last` when `u (b + 1) = v b`. -/
theorem sum_sub_telescope {A : Type*} [AddCommGroup A] (n : ℕ) (u v : Fin (n + 1) → A)
    (huv : ∀ j : Fin n, u j.succ = v j.castSucc) :
    ∑ b, (u b - v b) = u 0 - v (Fin.last n) := by
  rw [Finset.sum_sub_distrib, Fin.sum_univ_succ u, Fin.sum_univ_castSucc v]
  simp only [huv]
  abel

variable {X Y : SimplicialObject C} {f g : X ⟶ Y}

namespace SimplicialHomotopy

variable (H : SimplicialHomotopy f g)

/-- The chain homotopy `s_n = Σ_j (-1)^j h_j`. -/
def s (n : ℕ) : X _⦋n⦌ ⟶ Y _⦋n + 1⦌ := ∑ j : Fin (n + 1), ((-1 : ℤ) ^ (j : ℕ)) • H.h n j

/-- The term `(-1)^(a+b) d_a h_b` of `d s`. -/
def termY (n : ℕ) (a : Fin (n + 2)) (b : Fin (n + 1)) : X _⦋n⦌ ⟶ Y _⦋n⦌ :=
  ((-1 : ℤ) ^ ((a : ℕ) + b)) • (H.h n b ≫ Y.δ a)

/-- `s ≫ d` as a double sum. -/
theorem s_comp_d (n : ℕ) :
    H.s n ≫ (∑ a : Fin (n + 2), ((-1 : ℤ) ^ (a : ℕ)) • Y.δ a) =
      ∑ b : Fin (n + 1), ∑ a : Fin (n + 2), H.termY n a b := by
  simp only [s, termY, Preadditive.sum_comp, Preadditive.comp_sum, Preadditive.zsmul_comp,
    Preadditive.comp_zsmul, pow_add]
  simp only [Finset.smul_sum, smul_smul]
  rw [Finset.sum_comm]

/-- The diagonal and subdiagonal terms of `s ≫ d` telescope to `f - g`. -/
theorem diag_sum (n : ℕ) :
    ∑ b : Fin (n + 1), (H.termY n b.castSucc b + H.termY n b.succ b) =
      f.app (op ⦋n⦌) - g.app (op ⦋n⦌) := by
  have key : ∀ b : Fin (n + 1), H.termY n b.castSucc b + H.termY n b.succ b =
      H.h n b ≫ Y.δ b.castSucc - H.h n b ≫ Y.δ b.succ := by
    intro b
    have e : Even ((b : ℕ) + b) := ⟨b, rfl⟩
    have o : Odd ((b : ℕ) + 1 + b) := ⟨b, by ring⟩
    simp only [termY, Fin.coe_castSucc, Fin.val_succ, e.neg_one_pow, o.neg_one_pow, one_smul,
      neg_smul, sub_eq_add_neg]
  rw [Finset.sum_congr rfl fun b _ => key b, sum_sub_telescope n
      (fun b => H.h n b ≫ Y.δ b.castSucc) (fun b => H.h n b ≫ Y.δ b.succ)]
  · rw [show (Fin.last n).succ = Fin.last (n + 1) from rfl, H.face_last]
    exact congrArg (· - _) (H.face_zero n)
  · intro j
    simpa using H.face_succ n j

/-- Each column of `s ≫ d` splits into the terms above the diagonal, the diagonal, the subdiagonal
and the terms below it. -/
theorem column_split (n : ℕ) (b : Fin (n + 1)) :
    ∑ a : Fin (n + 2), H.termY n a b =
      (∑ a : Fin (n + 2), if (a : ℕ) < b then H.termY n a b else 0) +
        (H.termY n b.castSucc b + H.termY n b.succ b) +
        ∑ a : Fin (n + 2), if (b : ℕ) + 1 < a then H.termY n a b else 0 := by
  have hpt : ∀ a : Fin (n + 2), H.termY n a b =
      ((if (a : ℕ) < b then H.termY n a b else 0) +
        ((if b.castSucc = a then H.termY n a b else 0) + (if b.succ = a then H.termY n a b else 0)))
        + (if (b : ℕ) + 1 < a then H.termY n a b else 0) := by
    intro a
    have h1 : b.castSucc = a ↔ (a : ℕ) = b := by rw [Fin.ext_iff]; simp [eq_comm]
    have h2 : b.succ = a ↔ (a : ℕ) = b + 1 := by rw [Fin.ext_iff]; simp [eq_comm]
    simp only [h1, h2]
    split_ifs <;> first | omega | simp
  rw [Finset.sum_congr rfl fun a _ => hpt a, Finset.sum_add_distrib, Finset.sum_add_distrib,
    Finset.sum_add_distrib, Finset.sum_ite_eq, Finset.sum_ite_eq]
  simp

/-- The term `(-1)^(i+j) h_j d_i` of `d ≫ s`. -/
def termX (m : ℕ) (i : Fin (m + 2)) (j : Fin (m + 1)) : X _⦋m + 1⦌ ⟶ Y _⦋m + 1⦌ :=
  ((-1 : ℤ) ^ ((i : ℕ) + j)) • (X.δ i ≫ H.h m j)

/-- `d ≫ s` as a double sum. -/
theorem d_comp_s (m : ℕ) :
    (∑ i : Fin (m + 2), ((-1 : ℤ) ^ (i : ℕ)) • X.δ i) ≫ H.s m =
      ∑ j : Fin (m + 1), ∑ i : Fin (m + 2), H.termX m i j := by
  simp only [s, termX, Preadditive.sum_comp, Preadditive.comp_sum, Preadditive.zsmul_comp,
    Preadditive.comp_zsmul, pow_add, Finset.smul_sum, smul_smul]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by rw [mul_comm]

theorem neg_one_pow_succ_smul {A : Type*} [AddCommGroup A] (k : ℕ) (x : A) :
    ((-1 : ℤ) ^ (k + 1)) • x = -(((-1 : ℤ) ^ k) • x) := by
  rw [pow_succ, mul_neg_one, neg_smul]

/-- The terms of `s ≫ d` above the diagonal cancel the terms `i ≤ j` of `d ≫ s`. -/
theorem above_sum (m : ℕ) :
    ∑ b : Fin (m + 2), ∑ a : Fin (m + 3), (if (a : ℕ) < b then H.termY (m + 1) a b else 0) =
      -∑ j : Fin (m + 1), ∑ i : Fin (m + 2), if (i : ℕ) ≤ j then H.termX m i j else 0 := by
  rw [Fin.sum_univ_succ, ← Finset.sum_neg_distrib]
  simp only [Fin.val_zero, Nat.not_lt_zero, if_false, Finset.sum_const_zero, zero_add]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Fin.sum_univ_castSucc, ← Finset.sum_neg_distrib]
  have hl : ¬ ((Fin.last (m + 2) : ℕ) < (j.succ : ℕ)) := by
    simp only [Fin.val_last, Fin.val_succ]; omega
  rw [if_neg hl, add_zero]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [Fin.coe_castSucc, Fin.val_succ, Nat.lt_succ_iff]
  split_ifs with hij
  · rw [termY, termX, H.face_lt m i j hij]
    simp only [Fin.coe_castSucc, Fin.val_succ, ← add_assoc, neg_one_pow_succ_smul]
  · simp

/-- The terms of `s ≫ d` below the subdiagonal cancel the terms `i > j` of `d ≫ s`. -/
theorem below_sum (m : ℕ) :
    ∑ b : Fin (m + 2), ∑ a : Fin (m + 3),
        (if (b : ℕ) + 1 < a then H.termY (m + 1) a b else 0) =
      -∑ j : Fin (m + 1), ∑ i : Fin (m + 2), if (j : ℕ) < i then H.termX m i j else 0 := by
  rw [Fin.sum_univ_castSucc, ← Finset.sum_neg_distrib]
  have hl : ∀ a : Fin (m + 3), ¬ (((Fin.last (m + 1) : Fin (m + 2)) : ℕ) + 1 < a) := by
    intro a; simp; omega
  simp only [hl, if_false, Finset.sum_const_zero, add_zero]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Fin.sum_univ_succ, ← Finset.sum_neg_distrib]
  simp only [Fin.coe_castSucc, Fin.val_zero, Nat.not_lt_zero, if_false, zero_add, Fin.val_succ,
    Nat.add_lt_add_iff_right]
  refine Finset.sum_congr rfl fun i _ => ?_
  split_ifs with hij
  · rw [termY, termX, H.face_gt m i j hij, Fin.coe_castSucc, Fin.val_succ,
      show (i : ℕ) + 1 + j = i + j + 1 by ring, neg_one_pow_succ_smul]
  · simp

/-- `d s + s d = f - g` in degree `m + 1`. -/
theorem homotopy_succ (m : ℕ) :
    (∑ i : Fin (m + 2), ((-1 : ℤ) ^ (i : ℕ)) • X.δ i) ≫ H.s m +
        H.s (m + 1) ≫ (∑ a : Fin (m + 3), ((-1 : ℤ) ^ (a : ℕ)) • Y.δ a) =
      f.app (op ⦋m + 1⦌) - g.app (op ⦋m + 1⦌) := by
  rw [d_comp_s, s_comp_d, Finset.sum_congr rfl fun b _ => H.column_split (m + 1) b,
    Finset.sum_add_distrib, Finset.sum_add_distrib, above_sum, below_sum, diag_sum]
  have hsplit : ∀ j : Fin (m + 1), ∑ i : Fin (m + 2), H.termX m i j =
      (∑ i : Fin (m + 2), if (i : ℕ) ≤ j then H.termX m i j else 0) +
        ∑ i : Fin (m + 2), if (j : ℕ) < i then H.termX m i j else 0 := by
    intro j
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    split_ifs <;> first | omega | simp
  rw [Finset.sum_congr rfl fun j _ => hsplit j, Finset.sum_add_distrib]
  abel

/-- `s d = f - g` in degree `0`. -/
theorem homotopy_zero :
    H.s 0 ≫ (∑ a : Fin 2, ((-1 : ℤ) ^ (a : ℕ)) • Y.δ a) = f.app (op ⦋0⦌) - g.app (op ⦋0⦌) := by
  rw [s_comp_d, ← H.diag_sum 0]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [Fin.sum_univ_two]
  have hb : b = 0 := Fin.fin_one_eq_zero b
  subst hb
  rfl

/-- The chain homotopy, as data for `nullHomotopicMap'`. -/
def hom : ∀ i j, (ComplexShape.down ℕ).Rel j i →
    ((AlternatingFaceMapComplex.obj X).X i ⟶ (AlternatingFaceMapComplex.obj Y).X j) :=
  fun n k hnk => H.s n ≫ eqToHom (by
    have : n + 1 = k := hnk
    subst this; rfl)

theorem hom_eq (n : ℕ) : H.hom n (n + 1) rfl = H.s n := by
  simp [hom]

/-- `f - g` is the null-homotopic map of `s`. -/
theorem sub_eq_nullHomotopicMap' :
    (AlternatingFaceMapComplex.map f - AlternatingFaceMapComplex.map g) =
      nullHomotopicMap' H.hom := by
  ext n
  rcases n with _ | m
  · rw [nullHomotopicMap'_f_of_not_rel_left (k₁ := 0 + 1) rfl (fun l hl => by
      simp only [ComplexShape.down_Rel] at hl; omega), hom_eq,
      AlternatingFaceMapComplex.obj_d_eq, H.homotopy_zero]
    rfl
  · rw [nullHomotopicMap'_f (k₂ := m + 1 + 1) (k₀ := m) rfl rfl, hom_eq, hom_eq,
      AlternatingFaceMapComplex.obj_d_eq, AlternatingFaceMapComplex.obj_d_eq, H.homotopy_succ]
    rfl

/-- A simplicial homotopy from `f` to `g` gives a chain homotopy between the induced maps of the
alternating face map complexes (May, Proposition 5.3). -/
def homotopy : Homotopy (AlternatingFaceMapComplex.map f) (AlternatingFaceMapComplex.map g) :=
  Homotopy.equivSubZero.symm
    ((Homotopy.ofEq H.sub_eq_nullHomotopicMap').trans (nullHomotopy' H.hom))

end SimplicialHomotopy

end MathlibExt.SimplicialHomotopyChain

end
