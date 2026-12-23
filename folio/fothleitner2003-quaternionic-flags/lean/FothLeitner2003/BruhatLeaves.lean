import FothLeitner2003.BruhatField
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.GroupTheory.Coset.Defs
import Mathlib.Topology.Algebra.ConstMulAction
import Mathlib.Topology.Connected.Clopen

/-!
# The leaves of `ℵ⁺` are the Bruhat cells

`BruhatField` shows that at every point of `F_n = 𝓑\GL_n(ℍ)` the image of `ℵ⁺` is the tangent
space of the Bruhat cell through the point. Here is the global part, over `ℝ`, with the quotient
topology on `F_n` (`Fl`):

* `isConnected_cell`: every Bruhat cell is connected;
* `subset_cell`: a connected subset of `F_n` on which `ℵ⁺` has constant rank lies in one cell;
* `leaves_are_cells`: both, with the image and the rank of `ℵ⁺` on the cell.

A connected integral manifold of the image is connected and `ℵ⁺` has constant rank on it (its
dimension), so it lies in one cell; and the cell itself is one. That is the statement on leaves.
Constant rank is needed: a curve may pass from one cell to another with its velocity in the image
of `ℵ⁺` at every time, for instance `t ↦ t²` through the point cell of `F_2 = ℍP¹`.

The proof. The rank of the lower left corner of `g` with rows `≥ a` and columns `< c` is the number
`N w a c` of `q < c` with `a ≤ w q` (`cutRank_eq`), and the set where such a rank is at least
`k` is open. So near a point of the cell of `w` only cells of `u` with `N w ≤ N u` occur. Two
counts of `{p < q, w q < u p}` show that then `ℓ(w) ≤ ℓ(u)`, with equality only for `u = w`
(`eq_of_corner_le`). So on a set where the rank `4 ℓ` is constant, every cell is relatively open.

-- Ref: [fothleitner2003] P. Foth, F. C. Leitner, quaternionic flag manifolds, §5.
-/

namespace FothLeitner2003.BruhatField

open Quaternion Matrix BruhatQuatrisson Topology
open RankClassification (contrSpan rank)

/-! ### Corner numbers of permutations -/

section Perm

variable {n : ℕ}

/-- The number of `q < c` with `a ≤ w q`: the rank of the lower left corner of `P_w` with rows
`≥ a` and columns `< c`. -/
def corner (w : Equiv.Perm (Fin n)) (a c : ℕ) : ℕ :=
  (Finset.univ.filter fun q : Fin n => (q : ℕ) < c ∧ a ≤ (w q : ℕ)).card

/-- The pairs `p < q` with `w q < u p`. -/
def mixed (u w : Equiv.Perm (Fin n)) : Finset (Fin n × Fin n) :=
  Finset.univ.filter fun b => b.1 < b.2 ∧ w b.2 < u b.1

lemma mixed_self (w : Equiv.Perm (Fin n)) : mixed w w = invs w := rfl

/-- Counting `mixed` by the second entry. -/
lemma card_mixed (u w : Equiv.Perm (Fin n)) :
    (mixed u w).card = ∑ q, corner u ((w q : ℕ) + 1) q := by
  rw [mixed, Finset.card_filter, Fintype.sum_prod_type_right]
  refine Finset.sum_congr rfl fun q _ => ?_
  rw [corner, Finset.card_filter]
  rfl

/-- Counting `mixed` by the first entry. -/
lemma card_mixed' (u w : Equiv.Perm (Fin n)) :
    (mixed u w).card + ∑ p : Fin n, ((p : ℕ) + 1) =
      ∑ p, ((u p : ℕ) + corner w (u p) ((p : ℕ) + 1)) := by
  rw [mixed, Finset.card_filter, Fintype.sum_prod_type, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [← Finset.card_filter]
  have h1 : (Finset.univ.filter fun q : Fin n => p < q ∧ w q < u p).card +
      (Finset.univ.filter fun q : Fin n => q ≤ p ∧ w q < u p).card = u p := by
    rw [← Finset.card_union_of_disjoint]
    · have : (Finset.univ.filter fun q : Fin n => p < q ∧ w q < u p) ∪
          (Finset.univ.filter fun q : Fin n => q ≤ p ∧ w q < u p) =
          (Finset.Iio (u p)).map w.symm.toEmbedding := by
        ext q
        simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and,
          Finset.mem_map_equiv, Equiv.symm_symm, Finset.mem_Iio]
        rcases lt_or_ge p q with h | h
        · simp [h, h.not_ge]
        · simp [h, h.not_gt]
      rw [this, Finset.card_map, Fin.card_Iio]
    · rw [Finset.disjoint_filter]
      rintro q _ ⟨h, _⟩ ⟨h', _⟩
      exact absurd h h'.not_gt
  have h2 : (Finset.univ.filter fun q : Fin n => q ≤ p ∧ w q < u p).card +
      corner w (u p) ((p : ℕ) + 1) = p + 1 := by
    rw [corner, ← Finset.card_union_of_disjoint]
    · have : (Finset.univ.filter fun q : Fin n => q ≤ p ∧ w q < u p) ∪
          (Finset.univ.filter fun q : Fin n => (q : ℕ) < p + 1 ∧ (u p : ℕ) ≤ w q) =
          Finset.Iic p := by
        ext q
        simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and,
          Finset.mem_Iic, Fin.le_def, Fin.lt_def]
        omega
      rw [this, Fin.card_Iic]
    · rw [Finset.disjoint_filter]
      rintro q _ ⟨_, h⟩ ⟨_, h'⟩
      exact absurd h (not_lt.2 h')
  change (Finset.univ.filter fun q : Fin n => p < q ∧ w q < u p).card + ((p : ℕ) + 1) = _
  omega

/-- If every corner number of `u` is at least that of `w`, then `u` has at least as many
inversions as `w`. -/
lemma card_invs_le {u w : Equiv.Perm (Fin n)} (h : ∀ a c, corner w a c ≤ corner u a c) :
    (invs w).card ≤ (invs u).card := by
  have h1 : (mixed w w).card ≤ (mixed u w).card := by
    rw [card_mixed, card_mixed]; exact Finset.sum_le_sum fun q _ => h _ _
  have h2 : (mixed u w).card ≤ (mixed u u).card := by
    have a := card_mixed' u w
    have b := card_mixed' u u
    have : ∑ p, ((u p : ℕ) + corner w (u p) ((p : ℕ) + 1)) ≤
        ∑ p, ((u p : ℕ) + corner u (u p) ((p : ℕ) + 1)) :=
      Finset.sum_le_sum fun p _ => Nat.add_le_add_left (h _ _) _
    omega
  exact h1.trans h2

/-- If moreover the numbers of inversions agree, then `u = w`. -/
lemma eq_of_corner_le {u w : Equiv.Perm (Fin n)} (h : ∀ a c, corner w a c ≤ corner u a c)
    (hl : (invs u).card = (invs w).card) : u = w := by
  have h1 : (mixed w w).card ≤ (mixed u w).card := by
    rw [card_mixed, card_mixed]; exact Finset.sum_le_sum fun q _ => h _ _
  have key : ∀ p : Fin n, corner w (u p) ((p : ℕ) + 1) = corner u (u p) ((p : ℕ) + 1) := by
    have a := card_mixed' u w
    have b := card_mixed' u u
    rw [mixed_self] at h1 b
    have hle : ∀ p ∈ (Finset.univ : Finset (Fin n)),
        (u p : ℕ) + corner w (u p) ((p : ℕ) + 1) ≤ (u p : ℕ) + corner u (u p) ((p : ℕ) + 1) :=
      fun p _ => Nat.add_le_add_left (h _ _) _
    have hs := Finset.sum_le_sum hle
    have := (Finset.sum_eq_sum_iff_of_le hle).1 (by omega)
    intro p
    have := this p (Finset.mem_univ p)
    omega
  -- a corner number with one more column
  have step : ∀ (x : Equiv.Perm (Fin n)) (a : ℕ) (p : Fin n),
      corner x a ((p : ℕ) + 1) = corner x a p + if a ≤ (x p : ℕ) then 1 else 0 := by
    intro x a p
    have : (Finset.univ.filter fun q : Fin n => (q : ℕ) < p + 1 ∧ a ≤ (x q : ℕ)) =
        (Finset.univ.filter fun q : Fin n => (q : ℕ) < p ∧ a ≤ (x q : ℕ)) ∪
          (if a ≤ (x p : ℕ) then {p} else ∅) := by
      ext q
      split_ifs with hp
      · simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and,
          Finset.mem_singleton]
        constructor
        · rintro ⟨h1, h2⟩
          rcases Nat.lt_succ_iff_lt_or_eq.1 h1 with h3 | h3
          · exact Or.inl ⟨h3, h2⟩
          · exact Or.inr (Fin.ext h3)
        · rintro (⟨h1, h2⟩ | rfl)
          · exact ⟨by omega, h2⟩
          · exact ⟨by omega, hp⟩
      · simp only [Finset.union_empty, Finset.mem_filter, Finset.mem_univ, true_and]
        refine and_congr_left fun h2 => ⟨fun h1 => ?_, fun h1 => by omega⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 h1 with h3 | h3
        · exact h3
        · exact absurd (Fin.ext h3 ▸ h2) hp
    rw [corner, this, Finset.card_union_of_disjoint]
    · congr 1; split_ifs <;> simp
    · split_ifs
      · simp
      · simp
  refine Equiv.ext fun p => ?_
  induction p using WellFoundedLT.induction with
  | ind p ih =>
    have hc : ∀ a, corner u a p = corner w a p := fun a => by
      rw [corner, corner]
      congr 1
      refine Finset.filter_congr fun q _ => ?_
      refine and_congr_right fun hq => ?_
      rw [ih q hq]
    have e1 := key p
    rw [step, step, hc, if_pos le_rfl] at e1
    have e2 := h (w p) ((p : ℕ) + 1)
    rw [step, step, hc, if_pos le_rfl] at e2
    refine Fin.ext (le_antisymm ?_ ?_)
    · by_contra hn
      rw [if_neg hn] at e1; omega
    · by_contra hn
      rw [if_neg hn] at e2; omega

end Perm

/-! ### Corner ranks of matrices -/

section Corner

variable {n : ℕ}

/-- The diagonal projection to the coordinates in `s`. -/
noncomputable def dproj (s : Fin n → Prop) [DecidablePred s] : Mat ℝ n :=
  Matrix.diagonal fun i => if s i then 1 else 0

/-- A matrix as an `ℝ`-linear map on `ℍⁿ`. -/
noncomputable def act (A : Mat ℝ n) : (Fin n → ℍ[ℝ]) →ₗ[ℝ] (Fin n → ℍ[ℝ]) where
  toFun v := A *ᵥ v
  map_add' := Matrix.mulVec_add A
  map_smul' r v := by
    rw [RingHom.id_apply, Matrix.mulVec_smul]

lemma act_mul (A B : Mat ℝ n) : act (A * B) = act A ∘ₗ act B :=
  LinearMap.ext fun v => (Matrix.mulVec_mulVec v A B).symm

/-- `act` is linear in the matrix. -/
noncomputable def actL (n : ℕ) : Mat ℝ n →ₗ[ℝ] (Fin n → ℍ[ℝ]) →ₗ[ℝ] (Fin n → ℍ[ℝ]) where
  toFun := act
  map_add' A B := LinearMap.ext fun v => Matrix.add_mulVec A B v
  map_smul' r A := LinearMap.ext fun v => Matrix.smul_mulVec r A v

/-- The lower left corner with rows `≥ a` and columns `< c`. -/
noncomputable def cut (a c : ℕ) (A : Mat ℝ n) : Mat ℝ n :=
  dproj (fun i => a ≤ (i : ℕ)) * A * dproj fun j => (j : ℕ) < c

/-- The real rank of a corner. -/
noncomputable def cutRank (a c : ℕ) (A : Mat ℝ n) : ℕ :=
  Module.finrank ℝ (LinearMap.range (act (cut a c A)))

lemma dproj_mul_apply (s : Fin n → Prop) [DecidablePred s] (A : Mat ℝ n) (i j : Fin n) :
    (dproj s * A) i j = if s i then A i j else 0 := by
  rw [dproj, Matrix.diagonal_mul]; split_ifs <;> simp

lemma mul_dproj_apply (s : Fin n → Prop) [DecidablePred s] (A : Mat ℝ n) (i j : Fin n) :
    (A * dproj s) i j = if s j then A i j else 0 := by
  rw [dproj, Matrix.mul_diagonal]; split_ifs <;> simp

lemma cut_apply (a c : ℕ) (A : Mat ℝ n) (i j : Fin n) :
    cut a c A i j = if a ≤ (i : ℕ) ∧ (j : ℕ) < c then A i j else 0 := by
  rw [cut, mul_dproj_apply, dproj_mul_apply]
  by_cases h1 : a ≤ (i : ℕ) <;> by_cases h2 : (j : ℕ) < c <;> simp [h1, h2]

/-- The rank of a corner does not grow under upper triangular factors. -/
lemma cutRank_mul_le {M V : Mat ℝ n} (hM : M ∈ bb ℝ n) (hV : V ∈ bb ℝ n) (a c : ℕ)
    (A : Mat ℝ n) : cutRank a c (M * A * V) ≤ cutRank a c A := by
  have h1 : dproj (fun i => a ≤ (i : ℕ)) * M =
      dproj (fun i => a ≤ (i : ℕ)) * M * dproj (fun i : Fin n => a ≤ (i : ℕ)) := by
    refine Matrix.ext fun i j => ?_
    rw [mul_dproj_apply, dproj_mul_apply]
    split_ifs with hi hj
    · rfl
    · exact hM i j (Fin.lt_def.2 (by omega))
    all_goals rfl
  have h2 : V * dproj (fun j => (j : ℕ) < c) =
      dproj (fun j => (j : ℕ) < c) * (V * dproj (fun j : Fin n => (j : ℕ) < c)) := by
    refine Matrix.ext fun i j => ?_
    rw [dproj_mul_apply, mul_dproj_apply]
    split_ifs with hj hi
    · rfl
    · exact hV i j (Fin.lt_def.2 (by omega))
    all_goals rfl
  have e : cut a c (M * A * V) =
      (dproj (fun i => a ≤ (i : ℕ)) * M) * cut a c A * (V * dproj fun j => (j : ℕ) < c) := by
    calc _ = (dproj (fun i => a ≤ (i : ℕ)) * M) * A * (V * dproj fun j => (j : ℕ) < c) := by
          rw [cut]; simp only [mul_assoc]
      _ = (dproj (fun i => a ≤ (i : ℕ)) * M * dproj (fun i : Fin n => a ≤ (i : ℕ))) * A *
          (dproj (fun j => (j : ℕ) < c) * (V * dproj (fun j : Fin n => (j : ℕ) < c))) := by
          rw [← h1, ← h2]
      _ = _ := by rw [cut]; simp only [mul_assoc]
  rw [cutRank, cutRank, e, act_mul, act_mul]
  refine (Submodule.finrank_mono (LinearMap.range_comp_le_range _ _)).trans ?_
  rw [LinearMap.range_comp]
  exact Submodule.finrank_map_le _ _

/-- The corner of `P_w` has real rank `4 N w a c`. -/
lemma cutRank_perm (w : Equiv.Perm (Fin n)) (a c : ℕ) :
    cutRank a c (paperPerm w : Mat ℝ n) = 4 * corner w a c := by
  let s := {q : Fin n // (q : ℕ) < c ∧ a ≤ (w q : ℕ)}
  -- the corner sends `v` to the vector with entries `v q` at the places `w q`
  have hv : ∀ v i, act (cut a c (paperPerm w)) v i =
      if (w.symm i : ℕ) < c ∧ a ≤ (i : ℕ) then v (w.symm i) else 0 := by
    intro v i
    change (cut a c (paperPerm w) *ᵥ v) i = _
    rw [Matrix.mulVec, dotProduct, Finset.sum_eq_single (w.symm i)]
    · rw [cut_apply, paperPerm_apply, Equiv.apply_symm_apply, if_pos rfl]
      by_cases h : (w.symm i : ℕ) < c ∧ a ≤ (i : ℕ)
      · rw [if_pos h, if_pos h.symm, one_mul]
      · rw [if_neg h, if_neg fun h' => h h'.symm, zero_mul]
    · intro j _ hj
      rw [cut_apply, paperPerm_apply, if_neg fun h : i = w j => hj (by rw [h, w.symm_apply_apply])]
      simp
    · simp
  let φ : (s → ℍ[ℝ]) →ₗ[ℝ] (Fin n → ℍ[ℝ]) :=
    { toFun := fun f i => if h : (w.symm i : ℕ) < c ∧ a ≤ (i : ℕ) then
        f ⟨w.symm i, h.1, by rw [w.apply_symm_apply]; exact h.2⟩ else 0
      map_add' := fun f g => funext fun i => by
        by_cases h : (w.symm i : ℕ) < c ∧ a ≤ (i : ℕ) <;> simp [h]
      map_smul' := fun r f => funext fun i => by
        by_cases h : (w.symm i : ℕ) < c ∧ a ≤ (i : ℕ) <;> simp [h] }
  have hφ : ∀ f (q : s), φ f (w q) = f q := fun f q => by
    have h : (w.symm (w q) : ℕ) < c ∧ a ≤ (w q : ℕ) := by
      rw [w.symm_apply_apply]; exact q.2
    change (if h : (w.symm (w q) : ℕ) < c ∧ a ≤ (w q : ℕ) then _ else 0) = _
    rw [dif_pos h]
    exact congrArg f (Subtype.ext (w.symm_apply_apply _))
  have hinj : Function.Injective φ := fun f g h => funext fun q => by
    rw [← hφ f, ← hφ g, h]
  have hr : LinearMap.range (act (cut a c (paperPerm w))) = LinearMap.range φ := by
    apply le_antisymm
    · rintro _ ⟨v, rfl⟩
      refine ⟨fun q => v q, funext fun i => ?_⟩
      rw [hv]
      change (if h : (w.symm i : ℕ) < c ∧ a ≤ (i : ℕ) then _ else 0) = _
      by_cases h : (w.symm i : ℕ) < c ∧ a ≤ (i : ℕ)
      · rw [dif_pos h, if_pos h]
      · rw [dif_neg h, if_neg h]
    · rintro _ ⟨f, rfl⟩
      refine ⟨fun q => φ f (w q), funext fun i => ?_⟩
      rw [hv, w.apply_symm_apply]
      by_cases h : (w.symm i : ℕ) < c ∧ a ≤ (i : ℕ)
      · rw [if_pos h]
      · rw [if_neg h]
        change 0 = (if h : (w.symm i : ℕ) < c ∧ a ≤ (i : ℕ) then _ else 0)
        rw [dif_neg h]
  rw [cutRank, hr, LinearMap.finrank_range_of_inj hinj, Module.finrank_pi_fintype ℝ]
  simp only [Quaternion.finrank_eq_four, Finset.sum_const, smul_eq_mul, Finset.card_univ]
  rw [mul_comm, corner, Fintype.card_subtype]

/-- On the cell of `w` the corner ranks are the corner numbers of `w`. -/
lemma cutRank_eq {g : (Mat ℝ n)ˣ} {w : Equiv.Perm (Fin n)} {M M' V V' : Mat ℝ n}
    (hd : BruhatData g w M M' V V') (a c : ℕ) :
    cutRank a c (g : Mat ℝ n) = 4 * corner w a c := by
  rw [← cutRank_perm, hd.eq]
  refine le_antisymm (cutRank_mul_le hd.hM hd.hV a c _) ?_
  have : (paperPerm w : Mat ℝ n) = M' * (M * paperPerm w * V) * V' := by
    calc (paperPerm w : Mat ℝ n) = (M' * M) * paperPerm w * (V * V') := by
          rw [hd.m'm, hd.vv', one_mul, mul_one]
      _ = _ := by simp only [mul_assoc]
  conv_lhs => rw [this]
  exact cutRank_mul_le hd.hM' hd.hV' a c _

/-- Corner ranks are lower semicontinuous. -/
lemma isOpen_cutRank (a c k : ℕ) : IsOpen {A : Mat ℝ n | k ≤ cutRank a c A} := by
  let Φ : Mat ℝ n →ₗ[ℝ] (Fin n → ℍ[ℝ]) →L[ℝ] (Fin n → ℍ[ℝ]) :=
    (LinearMap.toContinuousLinearMap (𝕜 := ℝ) (E := Fin n → ℍ[ℝ]) (F' := Fin n → ℍ[ℝ])).toLinearMap
      ∘ₗ actL n ∘ₗ LinearMap.mulRight ℝ (dproj fun j => (j : ℕ) < c) ∘ₗ
        LinearMap.mulLeft ℝ (dproj fun i => a ≤ (i : ℕ))
  have hΦ : Continuous Φ := Φ.continuous_of_finiteDimensional
  have := (isOpen_setOf_nat_le_rank (𝕜 := ℝ) (E := Fin n → ℍ[ℝ])
    (F := Fin n → ℍ[ℝ]) k).preimage hΦ
  convert this using 1
  ext A
  change k ≤ cutRank a c A ↔ (k : Cardinal) ≤ LinearMap.rank (act (cut a c A))
  rw [LinearMap.rank, ← Module.finrank_eq_rank, Nat.cast_le]
  rfl

end Corner

/-! ### The flag manifold and its cells -/

section Leaves

variable {n : ℕ}

/-- `𝓑`: the invertible upper triangular matrices. -/
def borel (n : ℕ) : Subgroup (Mat ℝ n)ˣ where
  carrier := {b | (b : Mat ℝ n) ∈ bb ℝ n ∧ ((b⁻¹ : (Mat ℝ n)ˣ) : Mat ℝ n) ∈ bb ℝ n}
  one_mem' := ⟨one_mem_bb, by rw [inv_one]; exact one_mem_bb⟩
  mul_mem' h h' := ⟨mul_mem_bb h.1 h'.1, by
    rw [_root_.mul_inv_rev]; exact mul_mem_bb h'.2 h.2⟩
  inv_mem' h := ⟨h.2, by rw [inv_inv]; exact h.1⟩

/-- `F_n = 𝓑\GL_n(ℍ)`, with the quotient topology. -/
abbrev Fl (n : ℕ) : Type := Quotient (QuotientGroup.rightRel (borel n))

/-- The point `𝓑g`. -/
def mk (g : (Mat ℝ n)ˣ) : Fl n := Quotient.mk _ g

/-- The Bruhat cell of `w`: the points `𝓑g` with `g ∈ 𝓑 P_w 𝓑`. -/
def cell (w : Equiv.Perm (Fin n)) : Set (Fl n) :=
  {x | ∃ g, mk g = x ∧ ∃ M M' V V', BruhatData g w M M' V V'}

lemma mk_eq {g h : (Mat ℝ n)ˣ} : mk g = mk h ↔ h * g⁻¹ ∈ borel n := by
  rw [mk, mk, Quotient.eq, QuotientGroup.rightRel_apply]

/-- Being in a cell does not depend on the representative. -/
lemma mk_mem_cell {g : (Mat ℝ n)ˣ} {w : Equiv.Perm (Fin n)} :
    mk g ∈ cell w ↔ ∃ M M' V V', BruhatData g w M M' V V' := by
  refine ⟨?_, fun h => ⟨g, rfl, h⟩⟩
  rintro ⟨h, hh, M, M', V, V', hd⟩
  have hb := mk_eq.1 hh
  set b := g * h⁻¹
  have hg : g = b * h := by simp [b]
  refine ⟨b * M, M' * ((b⁻¹ : (Mat ℝ n)ˣ) : Mat ℝ n), V, V', mul_mem_bb hb.1 hd.hM,
    mul_mem_bb hd.hM' hb.2, hd.hV, hd.hV', ?_, ?_, hd.vv', hd.v'v, ?_⟩
  · calc (b : Mat ℝ n) * M * (M' * ((b⁻¹ : (Mat ℝ n)ˣ) : Mat ℝ n))
        = b * (M * M') * ((b⁻¹ : (Mat ℝ n)ˣ) : Mat ℝ n) := by simp only [mul_assoc]
      _ = 1 := by rw [hd.mm', mul_one, Units.mul_inv]
  · calc M' * ((b⁻¹ : (Mat ℝ n)ˣ) : Mat ℝ n) * (b * M)
        = M' * (((b⁻¹ : (Mat ℝ n)ˣ) : Mat ℝ n) * b) * M := by simp only [mul_assoc]
      _ = 1 := by rw [Units.inv_mul, mul_one, hd.m'm]
  · rw [hg, Units.val_mul, hd.eq]; simp only [mul_assoc]

/-- The cells cover `F_n`. -/
lemma exists_mem_cell (x : Fl n) : ∃ w, x ∈ cell w := by
  obtain ⟨g, rfl⟩ := Quotient.exists_rep x
  obtain ⟨w, h⟩ := exists_bruhatData g
  exact ⟨w, g, rfl, h⟩

lemma continuous_mk : Continuous (mk : (Mat ℝ n)ˣ → Fl n) := continuous_quotient_mk'

/-- **A cell is relatively open in the union of the cells of its dimension.** -/
lemma exists_isOpen_cell (w : Equiv.Perm (Fin n)) : ∃ U : Set (Fl n), IsOpen U ∧ cell w ⊆ U ∧
    ∀ u, (invs u).card = (invs w).card → ∀ x ∈ cell u, x ∈ U → u = w := by
  let U₀ : Set (Mat ℝ n)ˣ := {g | ∀ a ∈ Finset.range (n + 1), ∀ c ∈ Finset.range (n + 1),
    4 * corner w a c ≤ cutRank a c (g : Mat ℝ n)}
  have hU₀ : IsOpen U₀ := by
    have : U₀ = ⋂ a ∈ Finset.range (n + 1), ⋂ c ∈ Finset.range (n + 1),
        {g : (Mat ℝ n)ˣ | 4 * corner w a c ≤ cutRank a c (g : Mat ℝ n)} := by
      ext g; simp [U₀]
    rw [this]
    exact isOpen_biInter_finset fun a _ => isOpen_biInter_finset fun c _ =>
      (isOpen_cutRank a c _).preimage Units.continuous_val
  -- corners beyond the size of the matrix
  have big : ∀ (x : Equiv.Perm (Fin n)) (a c : ℕ),
      corner x a c = corner x (min a n) (min c n) := by
    intro x a c
    rw [corner, corner]
    congr 1
    refine Finset.filter_congr fun q _ => ?_
    have := q.2; have := (x q).2
    omega
  have hiff : ∀ {g : (Mat ℝ n)ˣ} {u : Equiv.Perm (Fin n)}, mk g ∈ cell u →
      (g ∈ U₀ ↔ ∀ a c, corner w a c ≤ corner u a c) := by
    intro g u hg
    obtain ⟨M, M', V, V', hd⟩ := mk_mem_cell.1 hg
    constructor
    · intro h a c
      have := h (min a n) (Finset.mem_range.2 (by omega)) (min c n) (Finset.mem_range.2 (by omega))
      rw [cutRank_eq hd] at this
      rw [big w, big u]; omega
    · intro h a _ c _
      rw [cutRank_eq hd]
      exact Nat.mul_le_mul_left 4 (h a c)
  refine ⟨mk '' U₀, ?_, ?_, ?_⟩
  · refine isQuotientMap_quotient_mk'.isOpen_preimage.1 ?_
    have : (mk : (Mat ℝ n)ˣ → Fl n) ⁻¹' (mk '' U₀) = U₀ := by
      ext g
      refine ⟨?_, fun h => ⟨g, h, rfl⟩⟩
      rintro ⟨h, hh, hgh⟩
      obtain ⟨u, hu⟩ := exists_mem_cell (mk g)
      have hu' : mk h ∈ cell u := by rw [show mk h = mk g from hgh]; exact hu
      exact (hiff hu).2 ((hiff hu').1 hh)
    change IsOpen ((mk : (Mat ℝ n)ˣ → Fl n) ⁻¹' (mk '' U₀))
    rwa [this]
  · rintro _ ⟨g, rfl, h⟩
    exact ⟨g, (hiff ⟨g, rfl, h⟩).2 fun _ _ => le_rfl, rfl⟩
  · rintro u hl _ hx ⟨g, hg, rfl⟩
    exact eq_of_corner_le ((hiff hx).1 hg) hl

/-- Different cells are disjoint. -/
lemma cell_unique {u w : Equiv.Perm (Fin n)} {x : Fl n} (hu : x ∈ cell u) (hw : x ∈ cell w) :
    u = w := by
  obtain ⟨g, rfl, M, M', V, V', hd⟩ := hu
  obtain ⟨N, N', W, W', he⟩ := mk_mem_cell.1 hw
  have h : ∀ a c, corner u a c = corner w a c := fun a c => by
    have := (cutRank_eq hd a c).symm.trans (cutRank_eq he a c)
    omega
  exact eq_of_corner_le (fun a c => (h a c).ge)
    (le_antisymm (card_invs_le fun a c => (h a c).le) (card_invs_le fun a c => (h a c).ge))

/-- **A connected set on which `ℵ⁺` has constant rank lies in one Bruhat cell.** -/
theorem subset_cell {t : Fin n × Fin n → ℝ} (ht : ∀ b ∈ prs n, 0 < t b) {S : Set (Fl n)}
    (hS : IsPreconnected S) {r : ℕ} (hr : ∀ g, mk g ∈ S → rank (alephU t g) = r)
    {w : Equiv.Perm (Fin n)} (hw : (S ∩ cell w).Nonempty) : S ⊆ cell w := by
  have hlen : ∀ {u x}, x ∈ S → x ∈ cell u → 4 * (invs u).card = r := by
    rintro u _ hx ⟨g, rfl, M, M', V, V', hd⟩
    rw [← rank_alephU ht hd, hr g hx]
  choose U hU h1 h2 using exists_isOpen_cell (n := n)
  have hmem : ∀ {u x}, x ∈ S → (invs u).card * 4 = r → x ∈ U u → x ∈ cell u := by
    intro u x hx hu hxU
    obtain ⟨v, hv⟩ := exists_mem_cell x
    have := hlen hx hv
    rwa [h2 u v (by omega) x hv hxU] at hv
  obtain ⟨x₀, hx₀, hx₀w⟩ := hw
  have hw4 := hlen hx₀ hx₀w
  let O : Set (Fl n) := ⋃ u ∈ {u | u ≠ w ∧ (invs u).card * 4 = r}, U u
  have hO : IsOpen O := isOpen_biUnion fun u _ => hU u
  intro x hx
  by_contra hxw
  obtain ⟨v, hv⟩ := exists_mem_cell x
  have hvr := hlen hx hv
  obtain ⟨y, hyS, hyw, hyO⟩ := hS (U w) O (hU w) hO
    (fun y hy => by
      obtain ⟨u, hu⟩ := exists_mem_cell y
      have := hlen hy hu
      by_cases huw : u = w
      · exact Or.inl (h1 w (huw ▸ hu))
      · exact Or.inr (Set.mem_biUnion (show u ∈ {u | u ≠ w ∧ (invs u).card * 4 = r} from
          ⟨huw, by omega⟩) (h1 u hu)))
    ⟨x₀, hx₀, h1 w hx₀w⟩
    ⟨x, hx, Set.mem_biUnion (show v ∈ {u | u ≠ w ∧ (invs u).card * 4 = r} from
      ⟨fun h => hxw (h ▸ hv), by omega⟩) (h1 v hv)⟩
  obtain ⟨u, hu, hyu⟩ := Set.mem_iUnion₂.1 hyO
  exact hu.1 (cell_unique (hmem hyS hu.2 hyu) (hmem hyS (by omega) hyw))

/-- Powers of a strictly upper triangular matrix vanish. -/
lemma pow_apply_eq_zero {Z : Mat ℝ n} (hZ : Z ∈ uu ℝ n) (k : ℕ) (i j : Fin n)
    (h : (j : ℕ) < i + k) : (Z ^ k) i j = 0 := by
  induction k generalizing j with
  | zero => rw [pow_zero]; exact Matrix.one_apply_ne (by rintro rfl; omega)
  | succ k ih =>
    rw [pow_succ, Matrix.mul_apply]
    refine Finset.sum_eq_zero fun l _ => ?_
    by_cases hl : (l : ℕ) < i + k
    · rw [ih l hl, zero_mul]
    · rw [hZ l j (Fin.le_def.2 (by omega)), mul_zero]

lemma pow_eq_zero_of_mem_uu {Z : Mat ℝ n} (hZ : Z ∈ uu ℝ n) : Z ^ n = 0 :=
  Matrix.ext fun i j => pow_apply_eq_zero hZ n i j (by have := j.2; omega)

/-- `1 + Z` for `Z` strictly upper triangular, an element of `𝒰`. -/
noncomputable def uni (Z : uu ℝ n) : (Mat ℝ n)ˣ where
  val := 1 + Z
  inv := ∑ k ∈ Finset.range n, (-(Z : Mat ℝ n)) ^ k
  val_inv := by
    have h := mul_neg_geom_sum (-(Z : Mat ℝ n)) n
    rwa [sub_neg_eq_add, pow_eq_zero_of_mem_uu (neg_mem Z.2), sub_zero] at h
  inv_val := by
    have h := geom_sum_mul_neg (-(Z : Mat ℝ n)) n
    rwa [sub_neg_eq_add, pow_eq_zero_of_mem_uu (neg_mem Z.2), sub_zero] at h

lemma continuous_uni : Continuous (uni : uu ℝ n → (Mat ℝ n)ˣ) := by
  refine Units.continuous_iff.2 ⟨?_, ?_⟩
  · exact continuous_const.add continuous_subtype_val
  · change Continuous fun Z : uu ℝ n => ∑ k ∈ Finset.range n, (-(Z : Mat ℝ n)) ^ k
    exact continuous_finset_sum _ fun k _ => (continuous_subtype_val.neg).pow k

/-- `P_w` as an invertible matrix. -/
noncomputable def permU (w : Equiv.Perm (Fin n)) : (Mat ℝ n)ˣ :=
  ⟨paperPerm w, paperPerm w⁻¹, perm_mul w, perm_mul' w⟩

/-- Diagonal entries of inverse upper triangular matrices are inverse. -/
lemma diag_mul {A B : Mat ℝ n} (hA : A ∈ bb ℝ n) (hB : B ∈ bb ℝ n) (h : A * B = 1) (i : Fin n) :
    A i i * B i i = 1 := by
  have := congrFun (congrFun h i) i
  rw [Matrix.mul_apply, Finset.sum_eq_single i, Matrix.one_apply_eq] at this
  · exact this
  · intro k _ hk
    rcases lt_or_gt_of_ne hk with h | h
    · rw [hA i k h, zero_mul]
    · rw [hB k i h, mul_zero]
  · simp

/-- The cell of `w` is the orbit `𝓑 P_w 𝒰`. -/
lemma cell_eq_range (w : Equiv.Perm (Fin n)) :
    cell w = Set.range fun Z : uu ℝ n => mk (permU w * uni Z) := by
  apply Set.Subset.antisymm
  · rintro _ ⟨g, rfl, M, M', V, V', hd⟩
    have hii : ∀ i, V i i * V' i i = 1 := diag_mul hd.hV hd.hV' hd.vv'
    have hii' : ∀ i, V' i i * V i i = 1 := diag_mul hd.hV' hd.hV hd.v'v
    let D : Mat ℝ n := Matrix.diagonal fun i => V i i
    let D' : Mat ℝ n := Matrix.diagonal fun i => V' i i
    have hDD : D * D' = 1 := by
      simp only [D, D', Matrix.diagonal_mul_diagonal, hii]; exact Matrix.diagonal_one
    have hDD' : D' * D = 1 := by
      simp only [D, D', Matrix.diagonal_mul_diagonal, hii']; exact Matrix.diagonal_one
    have hZ : D' * V - 1 ∈ uu ℝ n := by
      intro i j hij
      rw [Matrix.sub_apply, Matrix.diagonal_mul]
      rcases hij.lt_or_eq with h | rfl
      · rw [hd.hV i j h, mul_zero, Matrix.one_apply_ne h.ne', sub_zero]
      · rw [hii', Matrix.one_apply_eq, sub_self]
    refine ⟨⟨_, hZ⟩, ?_⟩
    have hconj : ∀ d : Fin n → ℍ[ℝ],
        (paperPerm w * Matrix.diagonal d * paperPerm w⁻¹ : Mat ℝ n) ∈ bb ℝ n := by
      intro d i j hij
      have := perm_conj_apply (K := ℝ) w⁻¹ (Matrix.diagonal d) i j
      rw [inv_inv] at this
      rw [this, Matrix.diagonal_apply_ne]
      exact fun h => hij.ne' (w⁻¹.injective h)
    -- `g = (M P_w D P_w⁻¹) P_w (1 + Z)`
    have hg : g * (permU w * uni ⟨_, hZ⟩)⁻¹ = (⟨M * (paperPerm w * D * paperPerm w⁻¹),
        paperPerm w * D' * paperPerm w⁻¹ * M', ?_, ?_⟩ : (Mat ℝ n)ˣ) := by
      rw [mul_inv_eq_iff_eq_mul]
      refine Units.ext ?_
      change (g : Mat ℝ n) = M * (paperPerm w * D * paperPerm w⁻¹) *
        (paperPerm w * (1 + (D' * V - 1)))
      rw [add_sub_cancel, hd.eq]
      calc M * paperPerm w * V = M * paperPerm w * (D * D') * V := by rw [hDD, mul_one]
        _ = M * (paperPerm w * D * (paperPerm w⁻¹ * paperPerm w)) * (D' * V) := by
            rw [perm_mul', mul_one]; simp only [mul_assoc]
        _ = _ := by simp only [mul_assoc]
    · calc M * (paperPerm w * D * paperPerm w⁻¹) * (paperPerm w * D' * paperPerm w⁻¹ * M')
          = M * (paperPerm w * (D * (paperPerm w⁻¹ * paperPerm w) * D') * paperPerm w⁻¹) * M' := by
            simp only [mul_assoc]
        _ = 1 := by rw [perm_mul', mul_one, hDD, mul_one, perm_mul, mul_one, hd.mm']
    · calc paperPerm w * D' * paperPerm w⁻¹ * M' * (M * (paperPerm w * D * paperPerm w⁻¹))
          = paperPerm w * (D' * (paperPerm w⁻¹ * (M' * M) * paperPerm w) * D) * paperPerm w⁻¹ := by
            simp only [mul_assoc]
        _ = 1 := by rw [hd.m'm, mul_one, perm_mul', mul_one, hDD', mul_one, perm_mul]
    · refine mk_eq.2 ?_
      rw [hg]
      refine ⟨mul_mem_bb hd.hM (hconj _), ?_⟩
      rw [Units.inv_mk]
      exact mul_mem_bb (hconj _) hd.hM'
  · rintro _ ⟨Z, rfl⟩
    have h1 : ((uni Z : (Mat ℝ n)ˣ) : Mat ℝ n) ∈ bb ℝ n := add_mem one_mem_bb fun i j h =>
      Z.2 i j h.le
    have h2 : (((uni Z)⁻¹ : (Mat ℝ n)ˣ) : Mat ℝ n) ∈ bb ℝ n := by
      obtain ⟨N, hN, h3, _⟩ := exists_inv h1 (Or.inr ⟨_, (uni Z).mul_inv⟩)
      rwa [show (((uni Z)⁻¹ : (Mat ℝ n)ˣ) : Mat ℝ n) = N from Units.inv_eq_of_mul_eq_one_right h3]
    exact ⟨_, rfl, 1, 1, uni Z, ((uni Z)⁻¹ : (Mat ℝ n)ˣ), one_mem_bb, one_mem_bb, h1, h2,
      one_mul 1, one_mul 1, (uni Z).mul_inv, (uni Z).inv_mul, by
        rw [Units.val_mul, one_mul]; rfl⟩

/-- **Bruhat cells are connected.** -/
theorem isConnected_cell (w : Equiv.Perm (Fin n)) : IsConnected (cell w) := by
  rw [cell_eq_range]
  haveI : PathConnectedSpace (uu ℝ n) := IsTopologicalAddGroup.pathConnectedSpace
  exact isConnected_range (continuous_mk.comp (continuous_const.mul continuous_uni))

/-- **Theorem 5.7, corrected.** On the Bruhat cell of `w` the image of `ℵ⁺` is the tangent space of
the cell and the rank is `4 ℓ(w)`; the cell is connected; and a connected subset of `F_n` on which
`ℵ⁺` has constant rank and which meets the cell lies in it. So the leaves of `ℵ⁺` are the Bruhat
cells. -/
theorem leaves_are_cells {t : Fin n × Fin n → ℝ} (ht : ∀ b ∈ prs n, 0 < t b)
    (w : Equiv.Perm (Fin n)) :
    (∀ g, mk g ∈ cell w → contrSpan (alephU t g) = cellTangent g ∧
      rank (alephU t g) = 4 * (invs w).card) ∧
    IsConnected (cell w) ∧
    ∀ S : Set (Fl n), IsPreconnected S → (S ∩ cell w).Nonempty →
      (∃ r, ∀ g, mk g ∈ S → rank (alephU t g) = r) → S ⊆ cell w := by
  refine ⟨fun g hg => ⟨contrSpan_alephU ht g, ?_⟩, isConnected_cell w,
    fun S hS hw ⟨r, hr⟩ => subset_cell ht hS hr hw⟩
  obtain ⟨M, M', V, V', hd⟩ := mk_mem_cell.1 hg
  exact rank_alephU ht hd

end Leaves

end FothLeitner2003.BruhatField
