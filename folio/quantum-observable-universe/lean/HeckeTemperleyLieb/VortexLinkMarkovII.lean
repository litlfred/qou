import HeckeTemperleyLieb.VortexLinkMarkov

set_option autoImplicit false

/-!
# `VortexLinkMarkovII`: stabilisation invariance of component linking

Continues `VortexLinkMarkov` (Markov I). A braid word `w` on `n + 1` strands is
read as a word on `n + 2` strands that leaves the last strand alone (`lift w`),
and is then stabilised by one letter `σ_{n+1}^{±1}` (`stab w e`).

The added strand joins an existing component of the closure, and the added
crossing is a crossing of that component with itself. So:

* every component assignment of the stabilised closure restricts to a component
  assignment of the original closure, and conversely extends uniquely
  (`stab_component`, `stab_component_extend`);
* every crossing sum between two **different** components is unchanged
  (`markovII`), hence so is every linking number;
* the self-crossing sum of the component that is met moves by exactly `2·sgn e`,
  and the others do not move (`markovII_self`). This is the writhe change of a
  Reidemeister I curl, so the diagonal sums are not invariants of the closure.

With `markovI_conj` and the braid relations (`run_R2`, `run_braid`, `run_far`)
this covers every Markov move. That Markov moves generate isotopy of closed
braids is Markov's theorem, which is cited and not proved here.
-/

namespace VortexLink

open Finset

variable {n : ℕ} {K : Type*}

/-- The word `w`, read on one more strand. -/
def lift (w : List (Letter n)) : List (Letter (n + 1)) :=
  w.map fun l => (l.1.castSucc, l.2)

/-- The stabilised word `w σ_{n+1}^{±1}`. -/
def stab (w : List (Letter n)) (e : Bool) : List (Letter (n + 1)) :=
  lift w ++ [(Fin.last n, e)]

/-- A state on `n + 1` strands with one further strand that crosses nothing. -/
def addStrand (s : St n) : St (n + 1) :=
  ⟨Fin.lastCases (Fin.last (n + 1)) fun x => (s.pos x).castSucc,
   Fin.lastCases (fun _ => 0) fun x => Fin.lastCases 0 fun y => s.C x y⟩

lemma addStrand_init : addStrand (init n) = init (n + 1) := by
  simp only [addStrand, init, St.mk.injEq]
  constructor
  · funext x
    refine Fin.lastCases ?_ (fun x => ?_) x <;> simp
  · funext x y
    refine Fin.lastCases ?_ (fun x => ?_) x
    · simp
    · refine Fin.lastCases ?_ (fun y => ?_) y <;> simp

lemma step_addStrand (s : St n) (l : Letter n) :
    step (addStrand s) (l.1.castSucc, l.2) = addStrand (step s l) := by
  have hs : l.1.castSucc.succ = l.1.succ.castSucc := Fin.succ_castSucc _
  simp only [step, addStrand, St.mk.injEq, hs, Fin.lastCases_castSucc]
  constructor
  · funext x
    refine Fin.lastCases ?_ (fun x => ?_) x
    · have h1 : Fin.last (n + 1) ≠ l.1.castSucc.castSucc := (Fin.castSucc_lt_last _).ne'
      have h2 : Fin.last (n + 1) ≠ l.1.succ.castSucc := (Fin.castSucc_lt_last _).ne'
      rw [Function.comp_apply, Equiv.swap_apply_of_ne_of_ne h1 h2]
      simp
    · have : Equiv.swap l.1.castSucc.castSucc l.1.succ.castSucc x.castSucc
          = (Equiv.swap l.1.castSucc l.1.succ x).castSucc :=
        (Fin.castSucc_injective _).swap_apply _ _ _
      rw [Function.comp_apply, this]
      simp
  · funext x y
    refine Fin.lastCases ?_ (fun x => ?_) x
    · simp [bump, (Fin.castSucc_lt_last _).ne']
    · refine Fin.lastCases ?_ (fun y => ?_) y
      · simp [bump, (Fin.castSucc_lt_last _).ne']
      · simp [bump]

/-- Running the lifted word leaves the added strand alone. -/
theorem run_lift (w : List (Letter n)) :
    run (init (n + 1)) (lift w) = addStrand (run (init n) w) := by
  rw [← addStrand_init]
  generalize init n = s
  induction w generalizing s with
  | nil => rfl
  | cons l w ih =>
    simp only [lift, List.map_cons, run_cons, step_addStrand] at ih ⊢
    exact ih _

lemma tr_last_last (e : Bool) :
    tr ((Fin.last n, e) : Letter (n + 1)) (Fin.last (n + 1)) = (Fin.last n).castSucc :=
  Equiv.swap_apply_right _ _

lemma tr_last_prev (e : Bool) :
    tr ((Fin.last n, e) : Letter (n + 1)) (Fin.last n).castSucc = Fin.last (n + 1) :=
  Equiv.swap_apply_left _ _

lemma tr_last_of_ne (e : Bool) {x : Fin (n + 1)} (hx : x ≠ Fin.last n) :
    tr ((Fin.last n, e) : Letter (n + 1)) x.castSucc = x.castSucc :=
  Equiv.swap_apply_of_ne_of_ne (fun h => hx (Fin.castSucc_injective _ h))
    (Fin.castSucc_lt_last x).ne

lemma run_stab (w : List (Letter n)) (e : Bool) :
    run (init (n + 1)) (stab w e)
      = ⟨(addStrand (run (init n) w)).pos ∘ tr (Fin.last n, e),
         (addStrand (run (init n) w)).C
          + bump 0 ((run (init n) w).pos (Fin.last n)).castSucc (Fin.last (n + 1)) (sgn e)⟩ := by
  rw [stab, run_snoc_init, run_lift]
  simp [addStrand]

/-- A component assignment of the stabilised closure gives the added strand the
component of the last old strand, and restricts to a component assignment of the
original closure. -/
theorem stab_component (w : List (Letter n)) (e : Bool) (κ : Fin (n + 2) → K)
    (hκ : ∀ x, κ ((run (init (n + 1)) (stab w e)).pos x) = κ x) :
    κ (Fin.last (n + 1)) = κ (Fin.last n).castSucc ∧
    ∀ x, (κ ∘ Fin.castSucc) ((run (init n) w).pos x) = (κ ∘ Fin.castSucc) x := by
  rw [run_stab] at hκ
  simp only [Function.comp_apply] at hκ
  have hlast : κ (Fin.last (n + 1)) = κ (Fin.last n).castSucc := by
    have := hκ (Fin.last n).castSucc
    rw [tr_last_prev] at this
    simpa [addStrand] using this
  refine ⟨hlast, fun x => ?_⟩
  simp only [Function.comp_apply]
  by_cases hx : x = Fin.last n
  · subst hx
    have := hκ (Fin.last (n + 1))
    rw [tr_last_last] at this
    rw [← hlast]
    simpa [addStrand] using this
  · have := hκ x.castSucc
    rw [tr_last_of_ne e hx] at this
    simpa [addStrand] using this

/-- Conversely, a component assignment of the original closure extends to one of
the stabilised closure (uniquely, by `stab_component`). -/
theorem stab_component_extend (w : List (Letter n)) (e : Bool) (κ : Fin (n + 1) → K)
    (hκ : ∀ x, κ ((run (init n) w).pos x) = κ x) (x : Fin (n + 2)) :
    (Fin.lastCases (κ (Fin.last n)) κ : Fin (n + 2) → K)
        ((run (init (n + 1)) (stab w e)).pos x)
      = (Fin.lastCases (κ (Fin.last n)) κ : Fin (n + 2) → K) x := by
  rw [run_stab]
  simp only [Function.comp_apply]
  refine Fin.lastCases ?_ (fun x => ?_) x
  · rw [tr_last_last]
    simp [addStrand, hκ]
  · by_cases hx : x = Fin.last n
    · subst hx
      rw [tr_last_prev]
      simp [addStrand]
    · rw [tr_last_of_ne e hx]
      simp [addStrand, hκ]

variable [DecidableEq K]

lemma compSum_addStrand (s : St n) (κ : Fin (n + 2) → K) (A B : K) :
    compSum κ (addStrand s).C A B = compSum (κ ∘ Fin.castSucc) s.C A B := by
  simp [compSum, addStrand, Fin.sum_univ_castSucc]

/-- **Markov II, all component crossing sums.** Stabilisation adds `2·sgn e` to
the self-crossing sum of the component that the new strand joins, and changes no
other sum. -/
theorem markovII_self (w : List (Letter n)) (e : Bool) (κ : Fin (n + 2) → K)
    (hκ : ∀ x, κ ((run (init (n + 1)) (stab w e)).pos x) = κ x) (A B : K) :
    compSum κ (run (init (n + 1)) (stab w e)).C A B
      = compSum (κ ∘ Fin.castSucc) (run (init n) w).C A B
        + if κ (Fin.last (n + 1)) = A ∧ κ (Fin.last (n + 1)) = B then 2 * sgn e else 0 := by
  obtain ⟨hlast, hres⟩ := stab_component w e κ hκ
  have ha : κ ((run (init n) w).pos (Fin.last n)).castSucc = κ (Fin.last (n + 1)) := by
    rw [hlast]; exact hres (Fin.last n)
  rw [run_stab]
  simp only
  rw [compSum_add, compSum_addStrand, compSum_bump_zero, ha]
  split_ifs <;> ring

/-- **Markov II (stabilisation invariance of component linking).** The crossing
sum between two different components of the closure is unchanged when the word is
stabilised by `σ_{n+1}^{±1}`. -/
theorem markovII (w : List (Letter n)) (e : Bool) (κ : Fin (n + 2) → K)
    (hκ : ∀ x, κ ((run (init (n + 1)) (stab w e)).pos x) = κ x) {A B : K} (hAB : A ≠ B) :
    compSum κ (run (init (n + 1)) (stab w e)).C A B
      = compSum (κ ∘ Fin.castSucc) (run (init n) w).C A B := by
  rw [markovII_self w e κ hκ, if_neg, add_zero]
  rintro ⟨rfl, h⟩
  exact hAB h

end VortexLink
