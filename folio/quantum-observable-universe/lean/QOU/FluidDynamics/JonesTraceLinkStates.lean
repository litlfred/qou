import QOU.FluidDynamics.AetherTLCellMarkovJW
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.SetTheory.Cardinal.Finite

/-!
# Jones's trace from link states, in one statement

`card_walk`: the numbers `paths M j` count the walks on `ℕ` from `0` to `j` with `M` steps `±1`.
`jones_trace_from_link_states` states every item of the page of that name.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace QOU.FluidDynamics.AetherTLCell

open Finset QOU.MathlibExt.TemperleyLieb
open QOU.FluidDynamics.AetherFusionCited (qd paths)

/-- `w` is a walk on `{0, 1, 2, …}` with `M` steps `±1`, from `0` to `j`. -/
def IsWalk (M j : ℕ) (w : Fin (M + 1) → ℕ) : Prop :=
  w 0 = 0 ∧ (∀ i : Fin M, w i.succ = w i.castSucc + 1 ∨ w i.castSucc = w i.succ + 1) ∧ w (Fin.last M) = j

/-- A walk with one step more is a walk followed by a step to `j`. -/
theorem isWalk_succ {M j : ℕ} {w : Fin (M + 2) → ℕ} : IsWalk (M + 1) j w ↔
    w (Fin.last (M + 1)) = j ∧ (IsWalk M (j + 1) (Fin.init w) ∨ ∃ i, i + 1 = j ∧ IsWalk M i (Fin.init w)) := by
  unfold IsWalk
  rw [Fin.forall_fin_succ']
  constructor
  · rintro ⟨h0, ⟨h1, h2⟩, h3⟩
    refine ⟨h3, ?_⟩
    rw [Fin.succ_last, h3] at h2
    rcases h2 with h2 | h2
    · exact Or.inr ⟨_, h2.symm, h0, h1, rfl⟩
    · exact Or.inl ⟨h0, h1, h2⟩
  · rintro ⟨h3, ⟨h0, h1, h2⟩ | ⟨i, hi, h0, h1, h2⟩⟩
    · exact ⟨h0, ⟨h1, Or.inr (by rw [Fin.succ_last, h3]; exact h2)⟩, h3⟩
    · exact ⟨h0, ⟨h1, Or.inl (by rw [Fin.succ_last, h3, ← hi]; exact congrArg (· + 1) h2.symm)⟩, h3⟩

theorem finite_card_walk (M : ℕ) : ∀ j, {w | IsWalk M j w}.Finite ∧ {w | IsWalk M j w}.ncard = paths M j := by
  induction M with
  | zero =>
    intro j
    rcases eq_or_ne j 0 with rfl | hj
    · have h : {w | IsWalk 0 0 w} = {fun _ => 0} := Set.ext fun w =>
        ⟨fun h => funext fun i => (congrArg w (Fin.fin_one_eq_zero i)).trans h.1,
          fun h => by rw [Set.mem_singleton_iff.1 h]; exact ⟨rfl, fun i => i.elim0, rfl⟩⟩
      rw [h]; exact ⟨Set.finite_singleton _, by rw [Set.ncard_singleton]; rfl⟩
    · have h : {w | IsWalk 0 j w} = ∅ := Set.eq_empty_of_forall_notMem fun w h => hj (h.2.2.symm.trans h.1)
      rw [h]; exact ⟨Set.finite_empty, by rw [Set.ncard_empty]; simp [paths, hj]⟩
  | succ M ih =>
    intro j
    let s : (Fin (M + 1) → ℕ) → Fin (M + 2) → ℕ := fun v => Fin.snoc v j
    have hs : Function.Injective s := fun v v' h => by
      have := congrArg (Fin.init (α := fun _ => ℕ)) h
      simpa [s] using this
    have key : {w | IsWalk (M + 1) j w}
        = s '' {v | IsWalk M (j + 1) v ∨ ∃ i, i + 1 = j ∧ IsWalk M i v} := Set.ext fun w => by
      refine isWalk_succ.trans ⟨fun h => ⟨_, h.2, ?_⟩, ?_⟩
      · show Fin.snoc (Fin.init w) j = w
        rw [← h.1]; exact Fin.snoc_init_self w
      · rintro ⟨v, hv, rfl⟩
        exact ⟨Fin.snoc_last _ _, by rw [Fin.init_snoc]; exact hv⟩
    rw [key, Set.ncard_image_of_injective _ hs]
    cases j with
    | zero =>
      have e : {v | IsWalk M (0 + 1) v ∨ ∃ i, i + 1 = 0 ∧ IsWalk M i v} = {v | IsWalk M 1 v} :=
        Set.ext fun v => ⟨fun h => h.resolve_right fun ⟨i, hi, _⟩ => i.succ_ne_zero hi, Or.inl⟩
      rw [e]; exact ⟨(ih 1).1.image _, (ih 1).2⟩
    | succ j =>
      have e : {v | IsWalk M (j + 1 + 1) v ∨ ∃ i, i + 1 = j + 1 ∧ IsWalk M i v}
          = {v | IsWalk M j v} ∪ {v | IsWalk M (j + 2) v} := Set.ext fun v =>
        ⟨fun h => h.symm.imp (fun ⟨i, hi, h⟩ => Nat.succ_injective hi ▸ h) id,
          fun h => h.symm.imp id fun h => ⟨j, rfl, h⟩⟩
      rw [e]
      refine ⟨((ih j).1.union (ih (j + 2)).1).image _, ?_⟩
      rw [Set.ncard_union_eq _ (ih j).1 (ih (j + 2)).1, (ih j).2, (ih (j + 2)).2]
      · rfl
      · exact Set.disjoint_left.2 fun v h h' => absurd (h.2.2.symm.trans h'.2.2) (by omega)

/-- `paths M j` is the number of walks with `M` steps `±1` on `{0, 1, 2, …}` from `0` to `j`. -/
theorem card_walk (M j : ℕ) : Nat.card {w // IsWalk M j w} = paths M j := (finite_card_walk M j).2

/-- **All items of the page.** `tlTower δ` has level `0` the ground ring and level `M = n + 1` the
algebra `TLFin K δ n` on `M` strands; `χ M x j` is the trace of `x` on the free module on the link
states of `M` points with `j` defects. (a) The branching rule, and the number of walks. (b) The three
properties of the trace, at loop value `q + t`; the second also for the step from `0` to `1` strand.
(c) Weights compatible with adding a strand are `c 0 [j+1]`. -/
theorem jones_trace_from_link_states {K : Type*} [CommRing K] (q t : K) (hqt : q * t = 1) :
    (∀ (δ : K) (M : ℕ),
      (∀ x : (tlTower δ).A M,
        (tlTower δ).χ (M + 1) ((tlTower δ).incl M x) 0 = (tlTower δ).χ M x 1 ∧
        ∀ j, (tlTower δ).χ (M + 1) ((tlTower δ).incl M x) (j + 1)
          = (tlTower δ).χ M x j + (tlTower δ).χ M x (j + 2)) ∧
      ∀ j, (tlTower δ).χ M (towerOne δ M) j = (Nat.card {w // IsWalk M j w} : K)) ∧
    ((∀ (n : ℕ) (x y : TLFin K (q + t) n),
        markovTr (q + t) q t n (x * y) = markovTr (q + t) q t n (y * x) ∧
        markovTr (q + t) q t (n + 1) (ι (q + t) n x) = (q + t) * markovTr (q + t) q t n x ∧
        markovTr (q + t) q t (n + 1) (ι (q + t) n x * e K (q + t) adjFin (Fin.last n))
          = markovTr (q + t) q t n x) ∧
      ∀ M (x : (tlTower (q + t)).A M), (tlTower (q + t)).trace q t (M + 1) ((tlTower (q + t)).incl M x)
        = (q + t) * (tlTower (q + t)).trace q t M x) ∧
    ((∀ i, IsUnit (qd q t i)) → ∀ c : ℕ → K,
      (∀ M (x : (tlTower (q + t)).A M),
        ∑ j ∈ range (M + 2), (tlTower (q + t)).χ (M + 1) ((tlTower (q + t)).incl M x) j * c j
          = (q + t) * ∑ j ∈ range (M + 1), (tlTower (q + t)).χ M x j * c j) →
      ∀ j, c j = c 0 * qd q t j) :=
  ⟨fun δ M => ⟨fun x => ⟨(tlTower δ).branch M x 0, fun j => (tlTower δ).branch M x (j + 1)⟩,
      fun j => by rw [tlTower_chi_one, card_walk]⟩,
    ⟨fun n x y => ⟨markovTr_comm _ q t n x y, markovTr_incl _ hqt n x, tl_markov _ hqt rfl n x⟩,
      fun M x => (tlTower (q + t)).trace_incl hqt M x⟩,
    fun hu c h => tl_weights_unique' _ hqt rfl c hu h⟩

end QOU.FluidDynamics.AetherTLCell
