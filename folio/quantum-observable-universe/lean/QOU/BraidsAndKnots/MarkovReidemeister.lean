import QOU.BraidsAndKnots.LinkCarrier
import MathlibExt.LinkDiagramMarkov
import Mathlib.GroupTheory.FreeGroup.Reduce

/-!
# Markov moves are Reidemeister moves

The easy direction of Markov's theorem, on codes: braid words that give the same braid have
Reidemeister equivalent closures, and so do braid words related by conjugation.

* `Q m` is the monoid of words on `m + 1` strands up to the local moves of
  `PLDiagram.Markov.LocRel` (an empty level goes, a letter and its inverse cancel, far letters
  commute, the braid relation). The letters are units of `Q m`, and they satisfy the braid
  relations, so `Φ m : Braid m →* (Q m)ˣ` sends `σᵢ` to the letter `(i, true)`.
* `cloEq_of_mk_eq`: two words that give the same braid have equivalent closures.
* `cloEq_conj`: the closure of `g b g⁻¹` is equivalent to the closure of `b`, by rotating the
  letters of `g` round the closure one at a time (`cloEq_rotate_some`).
-/

namespace QOU.LinkCarrier

open PLDiagram PLDiagram.Markov

/-- Words on `m + 1` strands up to local moves. -/
abbrev Q (m : ℕ) : Type := (conGen (locR (m := m))).Quotient

/-- The class of a word. -/
def wq {m : ℕ} (l : List (Option (Fin m × Bool))) : Q m := ((FreeMonoid.ofList l : FreeMonoid _) : Q m)

theorem wq_append {m : ℕ} (l l' : List (Option (Fin m × Bool))) : wq (l ++ l') = wq l * wq l' := by
  unfold wq
  rw [← Con.coe_mul]; rfl

theorem wq_nil {m : ℕ} : wq ([] : List (Option (Fin m × Bool))) = 1 := by
  unfold wq; rw [← Con.coe_one]; rfl

theorem wq_eq {m : ℕ} {l l' : List (Option (Fin m × Bool))} (h : LocRel l l') : wq l = wq l' :=
  (Con.eq _).2 (ConGen.Rel.of _ _ h)

theorem wq_pair {m : ℕ} (i : Fin m) (s : Bool) : wq [some (i, s), some (i, !s)] = 1 :=
  (wq_eq (LocRel.cancel i s)).trans ((wq_eq LocRel.noneNil).trans wq_nil)

/-- The letter `(i, true)` as a unit. -/
def unitσ {m : ℕ} (i : Fin m) : (Q m)ˣ where
  val := wq [some (i, true)]
  inv := wq [some (i, false)]
  val_inv := by rw [← wq_append]; exact wq_pair i true
  inv_val := by rw [← wq_append]; exact wq_pair i false

/-- **Braids act on words up to local moves.** -/
def Φ (m : ℕ) : Braid m →* (Q m)ˣ :=
  lift unitσ
    (fun i j h => Units.ext (by
      simp only [Units.val_mul, unitσ, ← wq_append, List.cons_append, List.nil_append]
      exact wq_eq (LocRel.braid i j h.symm)))
    (fun i j h => Units.ext (by
      simp only [Units.val_mul, unitσ, ← wq_append, List.cons_append, List.nil_append]
      exact wq_eq (LocRel.far i j true true (.inl h))))

/-- The braid of a braid word. -/
def br {m : ℕ} (l : List (Fin m × Bool)) : Braid m := PresentedGroup.mk _ (FreeGroup.mk l)

theorem br_append {m : ℕ} (l l' : List (Fin m × Bool)) : br (l ++ l') = br l * br l' := by
  simp only [br, ← FreeGroup.mul_mk, map_mul]

theorem br_invRev {m : ℕ} (l : List (Fin m × Bool)) : br (FreeGroup.invRev l) = (br l)⁻¹ := by
  simp only [br, ← FreeGroup.inv_mk, map_inv]

theorem br_surjective {m : ℕ} (b : Braid m) : ∃ l, br l = b := by
  obtain ⟨x, rfl⟩ := PresentedGroup.mk_surjective _ b
  exact ⟨x.toWord, by rw [br, FreeGroup.mk_toWord]⟩

theorem Φ_br {m : ℕ} (l : List (Fin m × Bool)) : ((Φ m (br l) : (Q m)ˣ) : Q m) = wq (l.map some) := by
  induction l with
  | nil => simp [br, ← FreeGroup.one_eq_mk, wq_nil]
  | cons x l ih =>
    rw [show x :: l = [x] ++ l from rfl, br_append, map_mul, Units.val_mul, ih, List.map_append,
      wq_append]
    congr 1
    obtain ⟨i, b⟩ := x
    cases b
    · have : br [(i, false)] = (σ i)⁻¹ := by
        rw [show [(i, false)] = FreeGroup.invRev [(i, true)] from rfl, br_invRev]; rfl
      rw [this, map_inv]; unfold Φ; rw [lift_σ]; rfl
    · have : br [(i, true)] = σ i := rfl
      rw [this]; unfold Φ; rw [lift_σ]; rfl

/-- **Words that give the same braid have equivalent closures.** -/
theorem cloEq_of_br_eq {m : ℕ} {l l' : List (Fin m × Bool)} (h : br l = br l') :
    CloEq (l.map some) (l'.map some) := by
  have e := Φ_br l
  rw [h, Φ_br] at e
  have := cloEq_of_conGen ((Con.eq _).1 e.symm) [] []
  simpa using this

/-- The closure of `x v x̄` is the closure of `v`. -/
theorem cloEq_conj_letter {m : ℕ} (x : Fin m × Bool) (v : List (Option (Fin m × Bool))) :
    CloEq (some x :: (v ++ [some (x.1, !x.2)])) v := by
  obtain ⟨i, b⟩ := x
  refine (cloEq_rotate_some i b _).trans ?_
  have h1 := cloEq_ctx (LocRel.cancel i (!b)) v []
  have h2 := cloEq_ctx LocRel.noneNil v []
  simp only [Bool.not_not, List.append_nil] at h1 h2
  rw [List.append_assoc]
  exact h1.trans h2

/-- **Conjugation gives equivalent closures.** -/
theorem cloEq_conj {m : ℕ} (g v : List (Fin m × Bool)) :
    CloEq ((g ++ v ++ FreeGroup.invRev g).map some) (v.map some) := by
  induction g with
  | nil => simpa using ReidemeisterEquiv.refl _
  | cons x g ih =>
    have e : (x :: g ++ v ++ FreeGroup.invRev (x :: g)).map some =
        some x :: ((g ++ v ++ FreeGroup.invRev g).map some ++ [some (x.1, !x.2)]) := by
      simp [FreeGroup.invRev]
    rw [e]
    exact (cloEq_conj_letter x _).trans ih

/-! ### Markov moves -/

theorem br_stab {m : ℕ} (l : List (Fin m × Bool)) :
    br (l.map (Prod.map Fin.castSucc id)) = stab m (br l) := by
  induction l with
  | nil => simp [br, ← FreeGroup.one_eq_mk]
  | cons x l ih =>
    rw [List.map_cons, show Prod.map Fin.castSucc id x :: l.map (Prod.map Fin.castSucc id) =
      [Prod.map Fin.castSucc id x] ++ l.map (Prod.map Fin.castSucc id) from rfl, br_append, ih,
      show x :: l = [x] ++ l from rfl, br_append, map_mul]
    congr 1
    obtain ⟨i, b⟩ := x
    cases b
    · show br (FreeGroup.invRev [(i.castSucc, true)]) = stab m (br (FreeGroup.invRev [(i, true)]))
      rw [br_invRev, br_invRev, map_inv]
      exact congrArg _ (stab_σ m i).symm
    · exact (stab_σ m i).symm

/-- A braid closure is the closure of its word. -/
theorem bc_cc {m : ℕ} (l : List (Fin m × Bool)) :
    ReidemeisterEquiv ⟨_, braidClosure l⟩ ⟨_, cc (l.map some)⟩ := by
  have := cc_embed (l.map some) (can (m := m) l.length) (by
    intro k k' p p' hk hk' e
    rw [List.length_map] at hk hk'
    simp only [can, Prod.mk.injEq, Fin.mk.injEq] at e
    exact ⟨by omega, e.2⟩)
  rw [← braidClosure_eq] at this
  exact this.symm

theorem cloEq_stab {m : ℕ} (l l' : List (Fin m × Bool)) (s : Bool) (l₁ : List (Fin (m + 1) × Bool))
    (h : br l₁ = br (l'.map (Prod.map Fin.castSucc id) ++ [(Fin.last m, s)])) :
    ReidemeisterEquiv ⟨_, braidClosure l₁⟩ ⟨_, braidClosure l'⟩ := by
  have c1 := cloEq_of_br_eq h
  have e : (l'.map (Prod.map Fin.castSucc id) ++ [(Fin.last m, s)]).map some =
      (l'.map some).map stL ++ [some (Fin.last m, s)] := by
    simp [List.map_map, stL, Function.comp_def]
  rw [e] at c1
  exact (bc_cc l₁).trans (c1.trans ((stab_clo (l'.map some) s).trans (bc_cc l').symm))

/-- **Markov moves are Reidemeister moves**: braid words whose braids are Markov equivalent have
Reidemeister equivalent closures. -/
theorem markov_reidemeister {a b : AnyBraid} (h : MarkovEquiv a b) :
    ∀ (l : List (Fin a.1 × Bool)) (l' : List (Fin b.1 × Bool)), br l = a.2 → br l' = b.2 →
      ReidemeisterEquiv ⟨_, braidClosure l⟩ ⟨_, braidClosure l'⟩ := by
  induction h with
  | rel a b hs =>
    cases hs with
    | conj m g b =>
      intro l l' hl hl'
      obtain ⟨lg, hg⟩ := br_surjective g
      have e : br l = br (lg ++ l' ++ FreeGroup.invRev lg) := by
        rw [br_append, br_append, br_invRev, hg, hl', hl]
      exact (bc_cc l).trans (((cloEq_of_br_eq e).trans (cloEq_conj lg l')).trans (bc_cc l').symm)
    | stabPos m b =>
      intro l l' hl hl'
      refine cloEq_stab l' l' true l ?_
      rw [hl, br_append, br_stab, hl']; rfl
    | stabNeg m b =>
      intro l l' hl hl'
      refine cloEq_stab l' l' false l ?_
      rw [hl, br_append, br_stab, hl',
        show [(Fin.last m, false)] = FreeGroup.invRev [(Fin.last m, true)] from rfl, br_invRev]; rfl
  | refl a =>
    intro l l' hl hl'
    exact (bc_cc l).trans ((cloEq_of_br_eq (hl.trans hl'.symm)).trans (bc_cc l').symm)
  | symm a b _ ih =>
    intro l l' hl hl'
    exact (ih l' l hl' hl).symm
  | trans a b c _ _ ih ih' =>
    intro l l' hl hl'
    obtain ⟨lb, hb⟩ := br_surjective b.2
    exact (ih l lb hl hb).trans (ih' lb l' hb hl')

/-- **Markov's theorem, easy direction, on codes.** -/
theorem braidClosure_reidemeister_of_markov {m m' : ℕ} (l : List (Fin m × Bool)) (l' : List (Fin m' × Bool))
    (h : MarkovEquiv ⟨m, br l⟩ ⟨m', br l'⟩) :
    ReidemeisterEquiv ⟨_, braidClosure l⟩ ⟨_, braidClosure l'⟩ :=
  markov_reidemeister h l l' rfl rfl

end QOU.LinkCarrier
