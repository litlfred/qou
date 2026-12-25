import HeckeTemperleyLieb.FusionGraph
import MathlibExt.CategoryTheory.Linear.Regular
import Mathlib.Data.Fintype.EquivFin

/-!
# The graph of a self-adjoint functor

`Regular.exists_level`: a self-adjoint linear functor that acts on objects `F 0, …, F k` by the
fusion rule `T F_j = F_{j+1} + F_{j-1}` gives a graph on their indecomposable summands that
satisfies `HeckeTemperleyLieb.FusionGraph.Level`.
-/

set_option autoImplicit false

open CategoryTheory Module HeckeTemperleyLieb.FusionGraph

namespace CategoryTheory.RegularLinear

universe v u

variable {D : Type u} [Category.{v} D] [Preadditive D] {K : Type*} [Field K] [Linear K D]

theorem indec_of_finrank {M : D} (h : finrank K (M ⟶ M) = 1) : Indec M := by
  have h1 : 𝟙 M ≠ 0 := by
    intro h0
    have : Subsingleton (M ⟶ M) := subsingleton_of_forall_eq 0 fun f => by
      rw [← Category.comp_id f, h0, Limits.comp_zero]
    rw [finrank_zero_of_subsingleton] at h; omega
  refine ⟨h1, fun e he => ?_⟩
  obtain ⟨c, rfl⟩ := (finrank_eq_one_iff_of_nonzero' (𝟙 M) h1).mp h e
  have h2 : (c * c - c) • 𝟙 M = 0 := by
    rw [sub_smul, sub_eq_zero]; simpa [smul_smul] using he
  rcases eq_zero_or_eq_zero_of_smul_eq_zero h2 with h3 | h3
  · have h4 : c * (c - 1) = 0 := by rw [← h3]; ring
    rcases mul_eq_zero.mp h4 with h5 | h5
    · left; rw [h5, zero_smul]
    · right; rw [sub_eq_zero.mp h5, one_smul]
  · exact absurd h3 h1

variable [∀ X Y : D, FiniteDimensional K (X ⟶ Y)] [IsAlgClosed K]

/-- **The graph of a self-adjoint functor.** In a regular linear category let `T` be a linear
functor that is its own adjoint, and let `F 0, …, F k` follow the fusion rule `T F_j = F_{j+1} + F_{j-1}`
with `F_{k+1} = 0`, where `F 0` has only scalar endomorphisms. Then the matrix of `T` on the
indecomposable summands of the `F j` satisfies `Level`. -/
theorem Regular.exists_level [IsIdempotentComplete D] (hD : Regular D) (T : D ⥤ D) [T.Additive]
    [T.Linear K] (adj : T ⊣ T) (k : ℕ) (F : ℕ → D) (h0 : finrank K (F 0 ⟶ F 0) = 1)
    (h1 : ∀ M, finrank K (M ⟶ T.obj (F 0)) = finrank K (M ⟶ F 1))
    (h2 : ∀ M, ∀ j, j + 1 ≤ k → finrank K (M ⟶ T.obj (F (j + 1))) =
      finrank K (M ⟶ F (j + 2)) + finrank K (M ⟶ F j))
    (htop : ∀ M, finrank K (M ⟶ F (k + 1)) = 0) :
    ∃ (n : ℕ) (X : Fin n → Fin n → ℕ) (o : Fin n), Level X o (k + 2) ∧
      ∀ j ≤ k + 1, cheb X o j o = finrank K (F 0 ⟶ F j) := by
  have i0 := indec_of_finrank h0
  choose α fα P hP iP using fun j : Fin (k + 1) => exists_isSum K (F j)
  -- the summands, and representatives of their isomorphism classes
  let Q : Unit ⊕ (Σ j, α j) → D := Sum.elim (fun _ => F 0) fun a => P a.1 a.2
  have iQ : ∀ a, Indec (Q a) := by rintro (_ | a); exacts [i0, iP _ _]
  let e := Fintype.equivFin (Unit ⊕ (Σ j, α j))
  obtain ⟨n, r, hr, hr'⟩ := exists_reps _ fun a => Q (e.symm a)
  let M : Fin n → D := fun i => Q (e.symm (r i))
  have iM : ∀ i, Indec (M i) := fun i => iQ _
  have hM : ∀ a, ∃ i, Nonempty (Q a ≅ M i) := fun a => by simpa using hr' (e a)
  have dM : ∀ i j, finrank K (M i ⟶ M j) = if i = j then 1 else 0 := by
    intro i j
    split_ifs with hij
    · subst hij; exact hD.finrank_end (iM i)
    · exact hD.finrank_not_iso (iM i) (iM j) fun h => hij (hr i j h)
  obtain ⟨o, ⟨eo⟩⟩ : ∃ i, Nonempty (F 0 ≅ M i) := hM (.inl ())
  let X : Fin n → Fin n → ℕ := fun i j => finrank K (M i ⟶ T.obj (M j))
  -- the functor acts on dimensions through `X`
  have hact : ∀ j ≤ k, ∀ i, act X (fun i => (finrank K (M i ⟶ F j) : ℤ)) i =
      finrank K (M i ⟶ T.obj (F j)) := by
    intro j hj i
    have hs := hP ⟨j, by omega⟩
    choose s hs' using fun a : α ⟨j, by omega⟩ => hM (.inr ⟨_, a⟩)
    have hs' : ∀ a, Nonempty (P ⟨j, by omega⟩ a ≅ M (s a)) := hs'
    have e1 : ∀ i', finrank K (M i' ⟶ F j) = ∑ a, if i' = s a then 1 else 0 := by
      intro i'
      rw [hs.finrank_to K]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [finrank_congr_right K (hs' a).some, dM]
    have e2 : finrank K (M i ⟶ T.obj (F j)) = ∑ a, X i (s a) := by
      rw [(hs.map T).finrank_to K]
      exact Finset.sum_congr rfl fun a _ => finrank_congr_right K (T.mapIso (hs' a).some)
    simp only [act, e1, e2]
    push_cast
    simp only [Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun a _ => ?_
    simp
  have hc : ∀ j ≤ k + 1, cheb X o j = fun i => (finrank K (M i ⟶ F j) : ℤ) := by
    intro j
    induction j using Nat.strong_induction_on with
    | h j ih =>
      intro hj
      have c0 : cheb X o 0 = fun i => (finrank K (M i ⟶ F 0) : ℤ) := by
        funext i
        rw [finrank_congr_right K eo, dM]
        by_cases hi : i = o
        · subst hi; simp [cheb]
        · simp [cheb, hi]
      rcases j with _ | _ | j
      · exact c0
      · rw [zero_add, ← act_cheb_zero, c0]; funext i; rw [hact 0 (by omega), h1]
      · have e1 := act_cheb (X := X) (o := o) j
        rw [ih (j + 1) (by omega) (by omega), ih j (by omega) (by omega)] at e1
        funext i
        have e2 := congrFun e1 i
        rw [hact _ (by omega), h2 _ _ (by omega), Pi.add_apply] at e2
        push_cast at e2
        rw [show j + 1 + 1 = j + 2 from rfl]
        omega
  refine ⟨n, X, o, ⟨fun i j => ?_, fun j hj => ?_, ?_⟩, fun j hj => ?_⟩
  · change finrank K (M i ⟶ T.obj (M j)) = finrank K (M j ⟶ T.obj (M i))
    rw [← finrank_adj K adj, hD.finrank_symm K]
  · rw [hc j (by omega)]; intro i; simp
  · rw [show k + 2 - 1 = k + 1 by omega, hc _ le_rfl]; funext i; simp [htop]
  · rw [hc j hj, finrank_congr_left K eo]

end CategoryTheory.RegularLinear
