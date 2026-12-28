import Mathlib.Data.Set.Card
import Mathlib.Logic.Relation
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.Linarith

/-!
# Chain reaction after a bond: termination and the light cone

Issue #7895, PR #7896 (round 6).  A bond changes the joint selection problem of
the particles it joins.  Re-selection then runs as a cascade of improving moves.
Two generic facts, independent of the Hecke algebra:

* `exists_stable_of_potential`, `no_infinite_cascade`: if every move strictly
  lowers a natural-number potential, every cascade stops, after at most
  `E s` moves (`cascade_length_le`), at a stable state (no improving move leaves it).
* `exists_potential_iff`: on a FINITE state space there is such a potential if and only
  if no cascade returns to its start.  In particular the moves can be contained in any
  strict order (`exists_potential_of_strictOrder`), such as lexicographic (violation,
  crossing cost) on bounded powers.
* `light_cone`: if one synchronous round updates each particle from its
  bond-graph neighbours only, then after `t` rounds a change at a set `D` can
  only have reached particles within `t` bond steps of `D`.

Whether the joint selection rule IS local is not claimed here; that is the
probe's question (`computations/probes/chain_reaction_cascade_probe.py`).
-/

namespace QOU.Optimization.ChainReaction

section Termination

variable {S : Type*}

/-- A state is stable when no improving move leaves it. -/
def Stable (step : S → S → Prop) (s : S) : Prop := ∀ t, ¬ step s t

/-- Every state reaches a stable state by improving moves, if every move
strictly lowers a natural-number potential. -/
theorem exists_stable_of_potential (step : S → S → Prop) (E : S → ℕ)
    (hE : ∀ s t, step s t → E t < E s) (s : S) :
    ∃ t, Relation.ReflTransGen step s t ∧ Stable step t := by
  suffices H : ∀ n, ∀ s, E s = n →
      ∃ t, Relation.ReflTransGen step s t ∧ Stable step t from H _ s rfl
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro s hs
    by_cases hst : Stable step s
    · exact ⟨s, Relation.ReflTransGen.refl, hst⟩
    · simp only [Stable, not_forall, not_not] at hst
      obtain ⟨u, hu⟩ := hst
      have hlt : E u < n := by rw [← hs]; exact hE s u hu
      obtain ⟨t, hut, ht⟩ := ih (E u) hlt u rfl
      exact ⟨t, Relation.ReflTransGen.head hu hut, ht⟩

/-- **A cascade that starts at `f 0` has at most `E (f 0)` moves.** -/
theorem cascade_length_le (step : S → S → Prop) (E : S → ℕ)
    (hE : ∀ s t, step s t → E t < E s) (f : ℕ → S) (n : ℕ)
    (hf : ∀ k < n, step (f k) (f (k + 1))) : E (f n) + n ≤ E (f 0) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h1 := ih fun k hk => hf k (Nat.lt_succ_of_lt hk)
    have h2 := hE _ _ (hf n (Nat.lt_succ_self n))
    omega

/-- **On a finite set a potential exists exactly when no cascade returns to its start.** The number of states that can be
reached from `s` by at least one move is a potential. -/
theorem exists_potential_iff [Finite S] (step : S → S → Prop) :
    (∃ E : S → ℕ, ∀ s t, step s t → E t < E s) ↔ ∀ s, ¬ Relation.TransGen step s s := by
  constructor
  · rintro ⟨E, hE⟩ s hs
    have key : ∀ t, Relation.TransGen step s t → E t < E s := fun t ht => by
      induction ht with
      | single h => exact hE _ _ h
      | tail _ h ih => exact (hE _ _ h).trans ih
    exact lt_irrefl _ (key s hs)
  · intro h
    refine ⟨fun s => {t | Relation.TransGen step s t}.ncard, fun s t hst => ?_⟩
    refine Set.ncard_lt_ncard ⟨fun u hu => Relation.TransGen.head hst hu, fun hsub => ?_⟩ (Set.toFinite _)
    exact h t (hsub (Relation.TransGen.single hst))

/-- **Moves on a finite set that go down in a strict order have a potential.** -/
theorem exists_potential_of_strictOrder [Finite S] (step lt : S → S → Prop) [IsStrictOrder S lt]
    (h : ∀ s t, step s t → lt t s) : ∃ E : S → ℕ, ∀ s t, step s t → E t < E s := by
  refine (exists_potential_iff step).2 fun s hs => irrefl (r := lt) s ?_
  have key : ∀ t, Relation.TransGen step s t → lt t s := fun t ht => by
    induction ht with
    | single hst => exact h _ _ hst
    | tail _ hst ih => exact _root_.trans (h _ _ hst) ih
  exact key s hs

/-- Along any cascade, after `k` moves the potential has dropped by at least `k`. -/
theorem potential_drop (step : S → S → Prop) (E : S → ℕ)
    (hE : ∀ s t, step s t → E t < E s) (f : ℕ → S)
    (hf : ∀ k, step (f k) (f (k + 1))) (k : ℕ) : E (f k) + k ≤ E (f 0) := by
  induction k with
  | zero => simp
  | succ k ih => have := hE _ _ (hf k); omega

/-- No cascade of improving moves is infinite. -/
theorem no_infinite_cascade (step : S → S → Prop) (E : S → ℕ)
    (hE : ∀ s t, step s t → E t < E s) (f : ℕ → S)
    (hf : ∀ k, step (f k) (f (k + 1))) : False := by
  have := potential_drop step E hE f hf (E (f 0) + 1)
  omega

/-- A product of a start state: a stable state reachable from it by improving
moves.  Two distinct products of the same start are two outcomes of the same
reactants along different pathways (the cascade's isomers). -/
def IsProduct (step : S → S → Prop) (s t : S) : Prop :=
  Relation.ReflTransGen step s t ∧ Stable step t

/-- Every start state has at least one product. -/
theorem exists_product (step : S → S → Prop) (E : S → ℕ)
    (hE : ∀ s t, step s t → E t < E s) (s : S) : ∃ t, IsProduct step s t :=
  exists_stable_of_potential step E hE s

/-- A stable start state is its own only product: nothing moves. -/
theorem isProduct_of_stable {step : S → S → Prop} {s t : S} (hs : Stable step s)
    (h : IsProduct step s t) : t = s := by
  rcases h.1.cases_head with h' | ⟨u, hu, _⟩
  · exact h'.symm
  · exact absurd hu (hs u)

end Termination

section LightCone

variable {ι α : Type*}

/-- `Reach adj D t i`: particle `i` is joined to the set `D` by a path of
exactly `t` steps of `adj` (with `adj` reflexive this is "within `t` steps"). -/
def Reach (adj : ι → ι → Prop) (D : ι → Prop) : ℕ → ι → Prop
  | 0, i => D i
  | t + 1, i => ∃ j, adj i j ∧ Reach adj D t j

/-- The light cone.  If the synchronous update `F` reads, at particle `i`,
only the particles `adj`-joined to `i`, and two configurations differ only on
`D`, then after `t` rounds they still agree at every particle not reached from
`D` in `t` steps. -/
theorem light_cone (adj : ι → ι → Prop) (F : (ι → α) → (ι → α))
    (hloc : ∀ x y i, (∀ j, adj i j → x j = y j) → F x i = F y i)
    (D : ι → Prop) (x y : ι → α) (hxy : ∀ i, ¬ D i → x i = y i) :
    ∀ t i, ¬ Reach adj D t i → F^[t] x i = F^[t] y i := by
  intro t
  induction t with
  | zero => intro i hi; exact hxy i hi
  | succ t ih =>
    intro i hi
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
    apply hloc
    intro j hj
    apply ih
    intro hjt
    exact hi ⟨j, hj, hjt⟩

end LightCone

/-- **Cascades end, and changes spread one step at a time**, every item of `prop:cascade-termination-light-cone`. With a
potential: (1) every state reaches a stable one, (2) a stable state admits no first move, (3) no cascade is infinite and
(5) a cascade from `s` has at most `E s` moves. (4) The light cone of a local update. (6) On a finite set a potential
exists exactly when no cascade returns, in particular when every move goes down in a strict order. -/
theorem cascade_termination_light_cone {S : Type*} (step : S → S → Prop) :
    (∀ E : S → ℕ, (∀ s t, step s t → E t < E s) →
      (∀ s, ∃ t, Relation.ReflTransGen step s t ∧ Stable step t) ∧
      (∀ f : ℕ → S, (∀ k, step (f k) (f (k + 1))) → ∀ k, E (f k) + k ≤ E (f 0)) ∧
      (¬ ∃ f : ℕ → S, ∀ k, step (f k) (f (k + 1))) ∧
      ∀ (f : ℕ → S) (n : ℕ), (∀ k < n, step (f k) (f (k + 1))) → E (f n) + n ≤ E (f 0) ∧ n ≤ E (f 0)) ∧
    (∀ s, Stable step s → (∀ t, Relation.ReflTransGen step s t → t = s) ∧ ∀ t, ¬ Relation.TransGen step s t) ∧
    (∀ {ι α : Type*} (adj : ι → ι → Prop) (F : (ι → α) → (ι → α)),
      (∀ x y i, (∀ j, adj i j → x j = y j) → F x i = F y i) → ∀ (D : ι → Prop) (x y : ι → α),
        (∀ i, ¬ D i → x i = y i) → ∀ t i, ¬ Reach adj D t i → F^[t] x i = F^[t] y i) ∧
    ∀ [Finite S], ((∃ E : S → ℕ, ∀ s t, step s t → E t < E s) ↔ ∀ s, ¬ Relation.TransGen step s s) ∧
      ∀ (lt : S → S → Prop) [IsStrictOrder S lt], (∀ s t, step s t → lt t s) →
        ∃ E : S → ℕ, ∀ s t, step s t → E t < E s := by
  refine ⟨fun E hE => ⟨exists_stable_of_potential step E hE, potential_drop step E hE,
      fun ⟨f, hf⟩ => no_infinite_cascade step E hE f hf, fun f n hf => ?_⟩, fun s hs => ⟨fun t h => ?_, fun t h => ?_⟩,
    fun adj F hloc D x y => light_cone adj F hloc D x y,
    ⟨exists_potential_iff step, fun lt _ => exists_potential_of_strictOrder step lt⟩⟩
  · have := cascade_length_le step E hE f n hf
    exact ⟨this, by omega⟩
  · rcases h.cases_head with h' | ⟨u, hu, _⟩
    · exact h'.symm
    · exact absurd hu (hs u)
  · obtain ⟨u, hu, _⟩ := Relation.TransGen.head'_iff.1 h
    exact hs u hu

end QOU.Optimization.ChainReaction
