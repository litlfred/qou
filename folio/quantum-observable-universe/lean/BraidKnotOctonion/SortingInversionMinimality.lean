import BraidKnotOctonion.sorting_color_energy
import Mathlib.Data.List.Perm.Basic
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.RingTheory.Adjoin.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# Sorting by adjacent swaps: the minimum number of swaps is the inversion count

For a list `w` of naturals, `inversionCount w` (`QOU.BraidKnot.inversionCount`) counts the pairs
`i < j` with `w_j < w_i`. This file proves that `inversionCount w` is the minimum number of
adjacent swaps that sort `w` [bjorner-brenti2005, Prop. 1.5.2]:

* `inversionCount_adjStep`: an adjacent swap changes the inversion count by at most one, and by
  exactly one when the swapped entries differ (always, for a list of distinct entries);
* `exists_adj_disordered`: a list with a positive inversion count has an adjacent pair `a, b`
  with `b < a`;
* `inversionCount_eq_zero_iff`: the inversion count is zero exactly on sorted lists;
* `inversionCount_eq_min_swaps`: `w` sorts in `inversionCount w` adjacent swaps, and in no fewer.

-- Ref: [bjorner-brenti2005] Björner, Brenti, "Combinatorics of Coxeter Groups", Prop. 1.5.2
-/

namespace QOU.BraidKnot

/-- `l'` is `l` with one adjacent pair swapped. -/
def AdjStep (l l' : List ℕ) : Prop :=
  ∃ pre : List ℕ, ∃ a b : ℕ, ∃ suf : List ℕ, l = pre ++ a :: b :: suf ∧ l' = pre ++ b :: a :: suf

/-- `SwapsTo k l l'`: `l` becomes `l'` after `k` adjacent swaps. -/
inductive SwapsTo : ℕ → List ℕ → List ℕ → Prop
  | refl (l : List ℕ) : SwapsTo 0 l l
  | step {k : ℕ} {l m l' : List ℕ} : AdjStep l m → SwapsTo k m l' → SwapsTo (k + 1) l l'

lemma countInversionsWith_perm (x : ℕ) {s t : List ℕ} (h : s.Perm t) :
    countInversionsWith x s = countInversionsWith x t :=
  (h.filter _).length_eq

/-- Swapping the adjacent pair `a, b` changes the inversion count by `[a < b] − [b < a]`. -/
lemma inversionCount_swap (pre : List ℕ) (a b : ℕ) (suf : List ℕ) :
    inversionCount (pre ++ a :: b :: suf) + (if a < b then 1 else 0) =
      inversionCount (pre ++ b :: a :: suf) + (if b < a then 1 else 0) := by
  induction pre with
  | nil =>
    simp only [List.nil_append, inversionCount, countInversionsWith_cons]
    split_ifs <;> omega
  | cons x pre ih =>
    simp only [List.cons_append, inversionCount]
    rw [countInversionsWith_perm x
      ((List.Perm.swap a b suf).symm.append_left pre : (pre ++ a :: b :: suf).Perm _)]
    omega

/-- An adjacent swap changes the inversion count by at most one. -/
lemma inversionCount_adjStep {l l' : List ℕ} (h : AdjStep l l') :
    inversionCount l ≤ inversionCount l' + 1 ∧ inversionCount l' ≤ inversionCount l + 1 := by
  obtain ⟨pre, a, b, suf, rfl, rfl⟩ := h
  have := inversionCount_swap pre a b suf
  split_ifs at this <;> omega

/-- An adjacent swap of two different entries changes the inversion count by exactly one. -/
lemma inversionCount_adjStep_of_ne {pre : List ℕ} {a b : ℕ} {suf : List ℕ} (hab : a ≠ b) :
    inversionCount (pre ++ b :: a :: suf) = inversionCount (pre ++ a :: b :: suf) + 1 ∨
      inversionCount (pre ++ a :: b :: suf) = inversionCount (pre ++ b :: a :: suf) + 1 := by
  have := inversionCount_swap pre a b suf
  rcases Nat.lt_or_gt_of_ne hab with h | h
  · rw [if_pos h, if_neg (by omega)] at this; omega
  · rw [if_neg (by omega), if_pos h] at this; omega

/-- For a list of distinct entries, every adjacent swap changes the inversion count by one. -/
lemma inversionCount_adjStep_nodup {l l' : List ℕ} (hl : l.Nodup) (h : AdjStep l l') :
    inversionCount l' = inversionCount l + 1 ∨ inversionCount l = inversionCount l' + 1 := by
  obtain ⟨pre, a, b, suf, rfl, rfl⟩ := h
  have hab : a ≠ b := by
    have := (List.nodup_append.mp hl).2.1
    simp only [List.nodup_cons, List.mem_cons, not_or] at this
    exact this.1.1
  exact inversionCount_adjStep_of_ne hab

lemma countInversionsWith_eq_zero {x : ℕ} {xs : List ℕ} :
    countInversionsWith x xs = 0 ↔ ∀ z ∈ xs, x ≤ z := by
  simp [countInversionsWith, List.filter_eq_nil_iff]

/-- The inversion count vanishes exactly on sorted lists. -/
theorem inversionCount_eq_zero_iff (l : List ℕ) :
    inversionCount l = 0 ↔ l.Pairwise (· ≤ ·) := by
  induction l with
  | nil => simp [inversionCount]
  | cons x xs ih =>
    rw [inversionCount, List.pairwise_cons, ← ih, ← countInversionsWith_eq_zero]
    omega

/-- A list with a positive inversion count has an adjacent disordered pair. -/
theorem exists_adj_disordered (l : List ℕ) (h : 0 < inversionCount l) :
    ∃ pre : List ℕ, ∃ a b : ℕ, ∃ suf : List ℕ, l = pre ++ a :: b :: suf ∧ b < a := by
  induction l with
  | nil => simp [inversionCount] at h
  | cons x xs ih =>
    by_cases hxs : 0 < inversionCount xs
    · obtain ⟨pre, a, b, suf, rfl, hba⟩ := ih hxs
      exact ⟨x :: pre, a, b, suf, rfl, hba⟩
    · have h0 : inversionCount xs = 0 := by omega
      have hc : 0 < countInversionsWith x xs := by rw [inversionCount] at h; omega
      cases xs with
      | nil => simp [countInversionsWith] at hc
      | cons y ys =>
        refine ⟨[], x, y, ys, rfl, ?_⟩
        have hy : ∀ z ∈ ys, y ≤ z := by
          rw [inversionCount] at h0
          exact countInversionsWith_eq_zero.mp (by omega)
        obtain ⟨z, hz, hzx⟩ : ∃ z ∈ y :: ys, z < x := by
          by_contra hne
          push_neg at hne
          exact absurd (countInversionsWith_eq_zero.mpr hne) (by omega)
        rcases List.mem_cons.mp hz with rfl | hz
        · exact hzx
        · exact lt_of_le_of_lt (hy z hz) hzx

/-- `k` adjacent swaps lower the inversion count by at most `k`. -/
lemma inversionCount_le_of_swapsTo {k : ℕ} {l l' : List ℕ} (h : SwapsTo k l l') :
    inversionCount l ≤ k + inversionCount l' := by
  induction h with
  | refl => simp
  | step hs _ ih => have := (inversionCount_adjStep hs).1; omega

/-- Every list sorts in exactly `inversionCount l` adjacent swaps. -/
lemma swapsTo_sorted (l : List ℕ) :
    ∃ l', SwapsTo (inversionCount l) l l' ∧ inversionCount l' = 0 := by
  induction hn : inversionCount l generalizing l with
  | zero => exact ⟨l, hn ▸ SwapsTo.refl l, hn⟩
  | succ n ih =>
    obtain ⟨pre, a, b, suf, rfl, hba⟩ := exists_adj_disordered l (by omega)
    have hs := inversionCount_swap pre a b suf
    rw [if_neg (by omega), if_pos hba] at hs
    obtain ⟨l', h1, h2⟩ := ih (pre ++ b :: a :: suf) (by omega)
    exact ⟨l', SwapsTo.step ⟨pre, a, b, suf, rfl, rfl⟩ h1, h2⟩

/-- **The minimum number of adjacent swaps that sort `l` is its inversion count**
[bjorner-brenti2005, Prop. 1.5.2]: `l` sorts in `inversionCount l` adjacent swaps, and any
sequence of `k` adjacent swaps that sorts `l` has `inversionCount l ≤ k`. -/
theorem inversionCount_eq_min_swaps (l : List ℕ) :
    (∃ l', SwapsTo (inversionCount l) l l' ∧ l'.Pairwise (· ≤ ·)) ∧
      ∀ k l', SwapsTo k l l' → l'.Pairwise (· ≤ ·) → inversionCount l ≤ k := by
  refine ⟨?_, fun k l' h hs => ?_⟩
  · obtain ⟨l', h1, h2⟩ := swapsTo_sorted l
    exact ⟨l', h1, (inversionCount_eq_zero_iff l').mp h2⟩
  · have := inversionCount_le_of_swapsTo h
    rw [(inversionCount_eq_zero_iff l').mpr hs] at this
    omega

/-! ## Every item of the proposition in one statement -/

/-- **Every item of `prop:sorting-color-energy`**, over a commutative ring `R` in which `q` and `s = q + q⁻¹` are units.
`σ` is an operator on an `R`-module `M` with `σ² = (q - q⁻¹) σ + 1`; the page takes `M = V ⊗ V`.
(1) The eigenspaces `ker (σ - q)` and `ker (σ + q⁻¹)` are complementary, and they are the images of the idempotents
`e₊ = s⁻¹ (σ + q⁻¹)` and `e₋ = s⁻¹ (q - σ)`. (2) Every element `T` of the algebra generated by `σ` preserves both eigenspaces, and `e₊`
vanishes on the second one; so `T` maps a vector of the second eigenspace into the first only if it sends it to zero. (3) A list sorts
in `inv` adjacent swaps and in no fewer, every swap of a disordered adjacent pair lowers the sorting energy by the gap `q - (-q⁻¹)`
between the eigenvalues, a sorted list has energy zero, and the energy of a list is `inv · (q + q⁻¹)`. -/
theorem sorting_color_energy_every_item {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] (q s : Rˣ)
    (hs : (s : R) = q + ((q⁻¹ : Rˣ) : R)) (σ : Module.End R M)
    (hσ : σ * σ = ((q : R) - ((q⁻¹ : Rˣ) : R)) • σ + 1) :
    let ep : Module.End R M := ((s⁻¹ : Rˣ) : R) • (σ + ((q⁻¹ : Rˣ) : R) • 1)
    let em : Module.End R M := ((s⁻¹ : Rˣ) : R) • ((q : R) • 1 - σ)
    let Sym := LinearMap.ker (σ - (q : R) • 1)
    let Alt := LinearMap.ker (σ + ((q⁻¹ : Rˣ) : R) • 1)
    ((ep + em = 1 ∧ ep * em = 0 ∧ em * ep = 0 ∧ ep * ep = ep ∧ em * em = em) ∧
      IsCompl Sym Alt ∧ LinearMap.range ep = Sym ∧ LinearMap.range em = Alt ∧
      (∀ x, x ∈ Sym ↔ σ x = (q : R) • x) ∧ ∀ x, x ∈ Alt ↔ σ x = -((q⁻¹ : Rˣ) : R) • x) ∧
    ((∀ x ∈ Alt, ep x = 0) ∧ ∀ T ∈ Algebra.adjoin R {σ},
      (∀ x ∈ Sym, T x ∈ Sym) ∧ (∀ x ∈ Alt, T x ∈ Alt) ∧ ep * T * em = 0 ∧ ∀ x ∈ Alt, T x ∈ Sym → T x = 0) ∧
    ∀ w : List ℕ,
      ((∃ w', SwapsTo (inversionCount w) w w' ∧ w'.Pairwise (· ≤ ·)) ∧
        ∀ k w', SwapsTo k w w' → w'.Pairwise (· ≤ ·) → inversionCount w ≤ k) ∧
      sortingColorEnergyTotal q w = (inversionCount w : R) * ((q : R) + ((q⁻¹ : Rˣ) : R)) ∧
      (w.Pairwise (· ≤ ·) → sortingColorEnergyTotal q w = 0) ∧
      ∀ (pre : List ℕ) (a b : ℕ) (suf : List ℕ), w = pre ++ a :: b :: suf → b < a →
        sortingColorEnergyTotal q w =
          sortingColorEnergyTotal q (pre ++ b :: a :: suf) + ((q : R) - -((q⁻¹ : Rˣ) : R)) := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have h2 : ((s⁻¹ : Rˣ) : R) * ((q : R) + ((q⁻¹ : Rˣ) : R)) = 1 := by rw [← hs]; exact s.inv_mul
  have h3 : ∀ w, sortingColorEnergyTotal q w = (inversionCount w : R) * ((q : R) + ((q⁻¹ : Rˣ) : R)) := fun w => rfl
  generalize ((q⁻¹ : Rˣ) : R) = p at *
  generalize ((s⁻¹ : Rˣ) : R) = t at *
  intro ep em Sym Alt
  have hx : ∀ x, σ (σ x) = ((q : R) - p) • σ x + x := fun x => by simpa using LinearMap.congr_fun hσ x
  have mS : ∀ x, x ∈ Sym ↔ σ x = (q : R) • x := fun x => by simp [Sym, sub_eq_zero]
  have mA : ∀ x, x ∈ Alt ↔ σ x = -p • x := fun x => by simp [Alt, add_eq_zero_iff_eq_neg]
  have vp : ∀ x, ep x = t • (σ x + p • x) := fun x => by simp [ep]
  have vm : ∀ x, em x = t • ((q : R) • x - σ x) := fun x => by simp [em]
  have sum : ∀ x, ep x + em x = x := fun x => by
    rw [vp, vm]
    linear_combination (norm := module) h2 • x
  have pS : ∀ x, ep x ∈ Sym := fun x => by
    rw [mS, vp, map_smul, map_add, map_smul, hx]
    linear_combination (norm := module) (-t * h1) • x
  have mAl : ∀ x, em x ∈ Alt := fun x => by
    rw [mA, vm, map_smul, map_sub, map_smul, hx]
    linear_combination (norm := module) (t * h1) • x
  have eS : ∀ x ∈ Sym, em x = 0 := fun x h => by rw [vm, (mS x).1 h, sub_self, smul_zero]
  have eA : ∀ x ∈ Alt, ep x = 0 := fun x h => by rw [vp, (mA x).1 h, neg_smul, neg_add_cancel, smul_zero]
  have iS : ∀ x ∈ Sym, ep x = x := fun x h => by simpa [eS x h] using sum x
  have iA : ∀ x ∈ Alt, em x = x := fun x h => by simpa [eA x h] using sum x
  have ds : Disjoint Sym Alt := Submodule.disjoint_def.2 fun x h k => by rw [← iS x h, eA x k]
  refine ⟨⟨⟨LinearMap.ext sum, LinearMap.ext fun x => eA _ (mAl x), LinearMap.ext fun x => eS _ (pS x),
      LinearMap.ext fun x => iS _ (pS x), LinearMap.ext fun x => iA _ (mAl x)⟩,
    ⟨ds, codisjoint_iff.2 (eq_top_iff.2 fun x _ => ?_)⟩, ?_, ?_, mS, mA⟩, ⟨eA, fun T hT => ?_⟩, fun w => ?_⟩
  · exact Submodule.mem_sup.2 ⟨ep x, pS x, em x, mAl x, sum x⟩
  · exact le_antisymm (LinearMap.range_le_iff_comap.2 (eq_top_iff.2 fun x _ => pS x)) fun x h => ⟨x, iS x h⟩
  · exact le_antisymm (LinearMap.range_le_iff_comap.2 (eq_top_iff.2 fun x _ => mAl x)) fun x h => ⟨x, iA x h⟩
  · have c : Commute σ T := Algebra.commute_of_mem_adjoin_self hT
    have cx : ∀ x, σ (T x) = T (σ x) := fun x => LinearMap.congr_fun c x
    have kA : ∀ x ∈ Alt, T x ∈ Alt := fun x h => by rw [mA, cx, (mA x).1 h, map_smul]
    exact ⟨fun x h => by rw [mS, cx, (mS x).1 h, map_smul], kA, LinearMap.ext fun x => eA _ (kA _ (mAl x)),
      fun x h k => Submodule.disjoint_def.1 ds _ k (kA x h)⟩
  · refine ⟨inversionCount_eq_min_swaps w, ?_, fun h => ?_, ?_⟩
    · exact h3 w
    · rw [h3, (inversionCount_eq_zero_iff w).2 h, Nat.cast_zero, zero_mul]
    · rintro pre a b suf rfl hab
      have k := inversionCount_swap pre a b suf
      rw [if_neg (by omega), if_pos hab, Nat.add_zero] at k
      rw [h3, h3, k]
      push_cast
      ring

end QOU.BraidKnot
