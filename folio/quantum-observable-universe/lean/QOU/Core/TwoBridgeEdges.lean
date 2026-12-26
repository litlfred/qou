import QOU.Core.TwoBridgeTable

/-!
# QOU.Core.TwoBridgeEdges — the edges of the collapsed 2-bridge triangulation: labels

Garoufalidis–Yoon (arXiv 2411.03801, §3.2) name the edges of the collapsed triangulation after
the diagram: C-edges for crossings, R-edges for regions, and O- and U-edges for over-arcs and
under-arcs, with some of these identified. For the 2-bridge diagram of a word with crossings
`0, …, n` we give each edge of each tetrahedron such a label (`Word.labN`, `Word.labS`,
`Word.labI`) and prove, for each face pairing of the table in `TwoBridgeTable`, that the glued edges
have the same label (the lemmas `Word.agree_…`).

* `C i` for the axis of the crossing `i`, `2 ≤ i ≤ n - 2`.
* `R i` for the region below the crossing `i`, when a crossing with its letter follows before `n`.
* `U i` for the under-arc through the crossing `i`. The over-arc at `j` is the under-arc of the
  crossing before `j` with the same letter, or `U 0` if there is none after `0`. The under-arc at
  `n - 1` is that of the last crossing with the other letter.

Finite combinatorics; no ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram

namespace Diagram

variable {N : ℕ} {D : Diagram N} {s : Fin N × Fin 4}

/-- **A path of corners can be walked back**, by the inverse correspondence. -/
theorem Through.symm {p q : (Fin N × Fin 4) × Fin 4} {σ : Fin 4 → Fin 4}
    (h : D.Through s p q σ) : ∃ τ, D.Through s q p τ ∧ ∀ m, τ (σ m) = m := by
  have hinv : ∀ (x : Fin N × Fin 4) f m,
      D.cornerPerm (D.cornerPartner x f).1 (D.cornerPartner x f).2 (D.cornerPerm x f m) = m := by
    intro x f m
    rw [D.cornerPerm_partner, cornerPerm]
    split_ifs <;> revert m <;> decide
  induction h with
  | cross =>
    refine ⟨_, ?_, hinv p.1 p.2⟩
    have := Through.cross (D := D) (s := s) (p := D.cornerPartner p.1 p.2)
    rwa [D.cornerPartner_partner] at this
  | @step q σ a b _ hq ih =>
    obtain ⟨τ, hτ, h1⟩ := ih
    have hc : D.Cross (q.1, Equiv.swap a b q.2) _ _ := ⟨rfl, rfl⟩
    refine ⟨_, (hc.symm.through (s := s)).trans (a := a) (b := b) hq
      (show D.Through s (q.1, Equiv.swap a b (Equiv.swap a b q.2)) p τ by
        rw [Equiv.swap_apply_self]; exact hτ), fun m => ?_⟩
    have h2 := hinv q.1 (Equiv.swap a b q.2) (Equiv.swap a b (σ m))
    rw [D.cornerPerm_partner] at h2
    simp only [Function.comp_apply]
    rw [h2, Equiv.swap_apply_self, h1]

variable [∀ x a b, Decidable (D.CrushedEdge s x a b)]

/-- **The kept face at the end of a path is unique.** -/
theorem Through.unique (h : D.Collapsible s) {p q q' : (Fin N × Fin 4) × Fin 4}
    {σ σ' : Fin 4 → Fin 4} (hp : ¬ ∃ a b, D.CrushedEdge s p.1 a b)
    (hq : ¬ ∃ a b, D.CrushedEdge s q.1 a b) (hq' : ¬ ∃ a b, D.CrushedEdge s q'.1 a b)
    (h1 : D.Through s p q σ) (h2 : D.Through s p q' σ') : q = q' ∧ σ = σ' := by
  have hx := (h.kept_iff p.1).2 hp
  obtain ⟨a1, a2⟩ := (h1.path h hp).target_eq D.octGluing_wellFormed hx ((h.kept_iff q.1).2 hq)
  obtain ⟨b1, b2⟩ := (h2.path h hp).target_eq D.octGluing_wellFormed hx ((h.kept_iff q'.1).2 hq')
  have h3 := a1.symm.trans b1
  have h4 := finProdFinEquiv.injective (congrArg Prod.fst h3)
  have h5 := congrArg Prod.snd h3
  exact ⟨Prod.ext h4 h5, a2.symm.trans b2⟩

end Diagram

namespace Word

variable {n : ℕ} (w : Word n)

/-! ## The crossings before a given one -/

/-- The last crossing `m` with `0 < m < i` and the letter `b`, or `0` if there is none. -/
def before (b : Bool) (i : Fin (n + 1)) : Fin (n + 1) :=
  (insert 0 (Finset.univ.filter fun m => 0 < m ∧ m < i ∧ w.letter m = b)).max'
    (Finset.insert_nonempty _ _)

theorem before_eq_zero {b : Bool} {i : Fin (n + 1)}
    (h : ∀ m, 0 < m → m < i → w.letter m ≠ b) : w.before b i = 0 := by
  refine le_antisymm (Finset.max'_le _ _ _ fun m hm => ?_) (Fin.zero_le _)
  rcases Finset.mem_insert.1 hm with rfl | hm
  · exact le_rfl
  · obtain ⟨-, h1, h2, h3⟩ := Finset.mem_filter.1 hm
    exact absurd h3 (h m h1 h2)

theorem before_eq {b : Bool} {i m : Fin (n + 1)} (h0 : 0 < m) (hm : m < i)
    (hb : w.letter m = b) (h : ∀ m', m < m' → m' < i → w.letter m' ≠ b) : w.before b i = m := by
  refine le_antisymm (Finset.max'_le _ _ _ fun m' hm' => ?_) (Finset.le_max' _ _
    (Finset.mem_insert_of_mem (Finset.mem_filter.2 ⟨Finset.mem_univ _, h0, hm, hb⟩)))
  rcases Finset.mem_insert.1 hm' with rfl | hm'
  · exact Fin.zero_le _
  · obtain ⟨-, -, h2, h3⟩ := Finset.mem_filter.1 hm'
    exact not_lt.1 fun hc => h m' hc h2 h3

/-- `before` is `0`, or a crossing with the letter. -/
theorem before_cases (b : Bool) (i : Fin (n + 1)) :
    (w.before b i = 0 ∧ ∀ m, 0 < m → m < i → w.letter m ≠ b) ∨
      0 < w.before b i ∧ w.before b i < i ∧ w.letter (w.before b i) = b ∧
        ∀ m, w.before b i < m → m < i → w.letter m ≠ b := by
  have hle : ∀ m, 0 < m → m < i → w.letter m = b → m ≤ w.before b i := fun m h1 h2 h3 =>
    Finset.le_max' _ _ (Finset.mem_insert_of_mem (Finset.mem_filter.2
      ⟨Finset.mem_univ _, h1, h2, h3⟩))
  rcases Finset.mem_insert.1 (Finset.max'_mem _ (Finset.insert_nonempty _ _) :
    w.before b i ∈ insert 0 (Finset.univ.filter fun m => 0 < m ∧ m < i ∧ w.letter m = b))
    with h | h
  · exact Or.inl ⟨h, fun m h1 h2 h3 => absurd ((hle m h1 h2 h3).trans h.le) (not_le.2 h1)⟩
  · obtain ⟨-, h1, h2, h3⟩ := Finset.mem_filter.1 h
    exact Or.inr ⟨h1, h2, h3, fun m h4 h5 h6 =>
      absurd (hle m (h1.trans h4) h5 h6) (not_le.2 h4)⟩

/-- Just below a crossing with the letter `b`. -/
theorem before_succ_self {b : Bool} {i j : Fin (n + 1)} (h : i.val + 1 = j.val) (h0 : 0 < i)
    (hb : w.letter i = b) : w.before b j = i :=
  w.before_eq h0 (Fin.lt_def.2 (by omega)) hb fun m h1 h2 => by
    have := Fin.lt_def.1 h1; have := Fin.lt_def.1 h2; omega

/-- Just below a crossing with another letter. -/
theorem before_succ_ne {b : Bool} {i j : Fin (n + 1)} (h : i.val + 1 = j.val)
    (hb : w.letter i ≠ b) : w.before b j = w.before b i := by
  have key : ∀ m : Fin (n + 1), m < j → m ≠ i → m < i := fun m h1 h2 => by
    have h3 := Fin.lt_def.1 h1
    have h4 : m.val ≠ i.val := fun h => h2 (Fin.ext h)
    exact Fin.lt_def.2 (by omega)
  rcases w.before_cases b i with ⟨h1, h2⟩ | ⟨h1, h2, h3, h4⟩
  · rw [h1]
    refine w.before_eq_zero fun m h3 h4 => ?_
    rcases eq_or_ne m i with rfl | h5
    · exact hb
    · exact h2 m h3 (key m h4 h5)
  · refine w.before_eq h1 (h2.trans (Fin.lt_def.2 (by omega))) h3 fun m h5 h6 => ?_
    rcases eq_or_ne m i with rfl | h7
    · exact hb
    · exact h4 m h5 (key m h6 h7)

/-! ## The labels -/

/-- The names of edges. -/
inductive EdgeName (n : ℕ)
  /-- The axis of a crossing. -/
  | C (i : Fin (n + 1))
  /-- The region below a crossing. -/
  | R (i : Fin (n + 1))
  /-- The under-arc through a crossing. -/
  | U (i : Fin (n + 1))
  deriving DecidableEq

open EdgeName

/-- The last crossing before `p` with another letter than `p`; used for `p = n - 1`. -/
def turn (p : Fin (n + 1)) : Fin (n + 1) := w.before (!w.letter p) p

variable (p : Fin (n + 1))

/-- The under-arc at the crossing `i`. -/
def underArc (i : Fin (n + 1)) : EdgeName n := U (if i = p then w.turn p else i)

/-- The over-arc at the crossing `i`. -/
def overArc (i : Fin (n + 1)) : EdgeName n := U (w.before (w.letter i) i)

/-- The region below the crossing `i`; for `i = 0`, the inner region beside the crossing `1`. -/
def region (one i : Fin (n + 1)) : EdgeName n :=
  if i = 0 then w.underArc p one else if i = w.turn p then w.overArc p else R i

/-- The axis of the crossing `i`. -/
def axis (one i : Fin (n + 1)) : EdgeName n :=
  if i = one then w.overArc i else if i = p then w.underArc p i else C i

/-- A symmetric table of the six edges of a tetrahedron: the vertices are `0`, `1`, `fa b`,
`fb b`. -/
def sixEdges {L : Type*} (b : Bool) (l01 l0a l0b l1a l1b lab : L) (u v : Fin 4) : L :=
  let hit := fun x y => (u = x ∧ v = y) ∨ (u = y ∧ v = x)
  if hit 0 1 then l01 else if hit 0 (fa b) then l0a else if hit 0 (fb b) then l0b
  else if hit 1 (fa b) then l1a else if hit 1 (fb b) then l1b else lab

/-- The edges of `N_j`, where `i` is the crossing before `j`. -/
def labN (one i j : Fin (n + 1)) : Fin 4 → Fin 4 → EdgeName n :=
  sixEdges (w.letter j) (w.axis p one j) (w.underArc p j) (w.overArc i) (w.overArc j) (w.overArc j)
    (w.region p one (w.before (w.letter j) j))

/-- The edges of `S_i`, where `j` is the crossing after `i`. -/
def labS (one i j : Fin (n + 1)) : Fin 4 → Fin 4 → EdgeName n :=
  sixEdges (w.letter i) (w.axis p one i) (w.underArc p i) (w.underArc p i) (w.underArc p j) (w.overArc i)
    (w.region p one i)

/-- The edges of `I_j`, where `i` and `k` are the crossings before and after `j`. -/
def labI (one i j k : Fin (n + 1)) : Fin 4 → Fin 4 → EdgeName n :=
  sixEdges (w.letter j) (w.axis p one j) (w.overArc i) (w.underArc p j) (w.overArc j) (w.underArc p k)
    (w.region p one (w.before (!w.letter j) j))

/-- The labels `l` on the face `f` agree with the labels `l'` after the correspondence `σ`. -/
def Agree {L : Type*} (l l' : Fin 4 → Fin 4 → L) (f : Fin 4) (σ : Fin 4 → Fin 4) : Prop :=
  ∀ u v, u ≠ v → u ≠ f → v ≠ f → l u v = l' (σ u) (σ v)

section Tables

variable {L : Type*} (b : Bool) {x01 x0a x0b x1a x1b xab y01 y0a y0b y1a y1b yab : L}

/-! Three equalities give agreement on a face, for each shape of face pairing. -/

theorem agree_middle_same (h1 : x1a = y0a) (h2 : x1b = y0b) (h3 : xab = yab) :
    Agree (sixEdges b x01 x0a x0b x1a x1b xab) (sixEdges b y01 y0a y0b y1a y1b yab) 0
      ![1, 0, 2, 3] := by
  subst h1 h2 h3
  intro u v
  cases b <;> fin_cases u <;> fin_cases v <;> simp [sixEdges, fa, fb]

theorem agree_middle_ne (h1 : x1a = y0b) (h2 : x1b = y0a) (h3 : xab = yab) :
    Agree (sixEdges b x01 x0a x0b x1a x1b xab) (sixEdges (!b) y01 y0a y0b y1a y1b yab) 0
      ![1, 0, 2, 3] := by
  subst h1 h2 h3
  intro u v
  cases b <;> fin_cases u <;> fin_cases v <;> simp [sixEdges, fa, fb]

theorem agree_outer (h1 : x0a = y1a) (h2 : x0b = y1b) (h3 : xab = yab) :
    Agree (sixEdges b x01 x0a x0b x1a x1b xab) (sixEdges b y01 y0a y0b y1a y1b yab) 1
      ![1, 0, 2, 3] := by
  subst h1 h2 h3
  intro u v
  cases b <;> fin_cases u <;> fin_cases v <;> simp [sixEdges, fa, fb]

theorem agree_round_a (h1 : x01 = y01) (h2 : x0b = y0a) (h3 : x1b = y1a) :
    Agree (sixEdges b x01 x0a x0b x1a x1b xab) (sixEdges b y01 y0a y0b y1a y1b yab) (fa b)
      ![0, 1, 3, 2] := by
  subst h1 h2 h3
  intro u v
  cases b <;> fin_cases u <;> fin_cases v <;> simp [sixEdges, fa, fb]

theorem agree_round_b (h1 : x01 = y01) (h2 : x0a = y0b) (h3 : x1a = y1b) :
    Agree (sixEdges b x01 x0a x0b x1a x1b xab) (sixEdges b y01 y0a y0b y1a y1b yab) (fb b)
      ![0, 1, 3, 2] := by
  subst h1 h2 h3
  intro u v
  cases b <;> fin_cases u <;> fin_cases v <;> simp [sixEdges, fa, fb]

theorem agree_first_inner_same (h1 : x01 = y0a) (h2 : x0a = yab) (h3 : x1a = y0b) :
    Agree (sixEdges b x01 x0a x0b x1a x1b xab) (sixEdges b y01 y0a y0b y1a y1b yab) (fb b)
      (permFirstInner b) := by
  subst h1 h2 h3
  intro u v
  cases b <;> fin_cases u <;> fin_cases v <;> simp [sixEdges, fa, fb, permFirstInner]

theorem agree_first_inner_ne (h1 : x01 = y0b) (h2 : x0a = yab) (h3 : x1a = y0a) :
    Agree (sixEdges b x01 x0a x0b x1a x1b xab) (sixEdges (!b) y01 y0a y0b y1a y1b yab) (fb b)
      (permFirstInner b) := by
  subst h1 h2 h3
  intro u v
  cases b <;> fin_cases u <;> fin_cases v <;> simp [sixEdges, fa, fb, permFirstInner]

theorem agree_last_inner_same (h1 : x01 = y1b) (h2 : x0b = y1a) (h3 : x1b = yab) :
    Agree (sixEdges b x01 x0a x0b x1a x1b xab) (sixEdges b y01 y0a y0b y1a y1b yab) (fa b)
      (permLastInner b) := by
  subst h1 h2 h3
  intro u v
  cases b <;> fin_cases u <;> fin_cases v <;> simp [sixEdges, fa, fb, permLastInner]

theorem agree_last_inner_ne (h1 : x01 = y1a) (h2 : x0b = y1b) (h3 : x1b = yab) :
    Agree (sixEdges b x01 x0a x0b x1a x1b xab) (sixEdges (!b) y01 y0a y0b y1a y1b yab) (fa b)
      (permLastInner b) := by
  subst h1 h2 h3
  intro u v
  cases b <;> fin_cases u <;> fin_cases v <;> simp [sixEdges, fa, fb, permLastInner]

theorem agree_first_outer (h1 : x01 = y1b) (h2 : x0b = yab) (h3 : x1b = y1a) :
    Agree (sixEdges b x01 x0a x0b x1a x1b xab) (sixEdges (!b) y01 y0a y0b y1a y1b yab) (fa b)
      (permFirstOuter b) := by
  subst h1 h2 h3
  intro u v
  cases b <;> fin_cases u <;> fin_cases v <;> simp [sixEdges, fa, fb, permFirstOuter]

theorem agree_last_outer (h1 : x01 = y0a) (h2 : x0a = y0b) (h3 : x1a = yab) :
    Agree (sixEdges b x01 x0a x0b x1a x1b xab) (sixEdges (!b) y01 y0a y0b y1a y1b yab) (fb b)
      (permLastOuter b) := by
  subst h1 h2 h3
  intro u v
  cases b <;> fin_cases u <;> fin_cases v <;> simp [sixEdges, fa, fb, permLastOuter]

end Tables

/-! ## Glued edges have the same label -/

section Rows

variable {p} {one : Fin (n + 1)}

theorem underArc_of_ne {i : Fin (n + 1)} (h : i ≠ p) : w.underArc p i = U i := by
  rw [underArc, if_neg h]

/-- Round a crossing. -/
theorem agree_round (i j k : Fin (n + 1)) :
    Agree (w.labN p one i j) (w.labI p one i j k) (fa (w.letter j)) ![0, 1, 3, 2] ∧
      Agree (w.labS p one j k) (w.labI p one i j k) (fb (w.letter j)) ![0, 1, 3, 2] ∧
      Agree (w.labN p one i j) (w.labS p one j k) (fb (w.letter j)) ![0, 1, 3, 2] :=
  ⟨agree_round_a _ rfl rfl rfl, agree_round_b _ rfl rfl rfl, agree_round_b _ rfl rfl rfl⟩

/-- Down the middle column. -/
theorem agree_middle {i j : Fin (n + 1)} (h : i.val + 1 = j.val) (h0 : 0 < i)
    (g k : Fin (n + 1)) :
    (w.letter j = w.letter i → Agree (w.labS p one i j) (w.labN p one i j) 0 ![1, 0, 2, 3] ∧
      Agree (w.labI p one g i j) (w.labI p one i j k) 0 ![1, 0, 2, 3]) ∧
    (w.letter j ≠ w.letter i → Agree (w.labS p one i j) (w.labI p one i j k) 0 ![1, 0, 2, 3] ∧
      Agree (w.labI p one g i j) (w.labN p one i j) 0 ![1, 0, 2, 3]) := by
  constructor
  · intro hl
    unfold labS labN labI
    rw [hl, w.before_succ_self h h0 rfl,
      w.before_succ_ne (b := !w.letter i) h (by cases w.letter i <;> decide)]
    exact ⟨agree_middle_same _ rfl rfl rfl, agree_middle_same _ rfl rfl rfl⟩
  · intro hl
    have hl' : w.letter j = !w.letter i := Bool.eq_not.2 hl
    unfold labS labN labI
    rw [hl', Bool.not_not, w.before_succ_self h h0 rfl,
      w.before_succ_ne (b := !w.letter i) h (by cases w.letter i <;> decide)]
    exact ⟨agree_middle_ne _ rfl rfl rfl, agree_middle_ne _ rfl rfl rfl⟩

/-- `Next` in terms of `before`. -/
theorem Next.before_eq {i j : Fin (n + 1)} (h : w.Next i j) (h0 : 0 < i) :
    w.before (w.letter j) j = i :=
  w.before_eq h0 h.1 h.2.1.symm fun m h1 h2 h3 =>
    absurd (h.2.2 m h1 (h3.trans h.2.1)) (not_le.2 h2)

/-- Down an outer column. -/
theorem agree_down {i j : Fin (n + 1)} (h : w.Next i j) (h0 : 0 < i) (hp : j ≤ p)
    (g k : Fin (n + 1)) :
    Agree (w.labS p one i k) (w.labN p one g j) 1 ![1, 0, 2, 3] := by
  have hb := h.before_eq w h0
  have hu : w.underArc p i = w.overArc j := by
    rw [w.underArc_of_ne (h.1.trans_le hp).ne, overArc, hb]
  unfold labS labN
  rw [hb, h.2.1]
  exact agree_outer _ hu hu rfl

/-- `S_1 → I`. -/
theorem agree_first_inner {j : Fin (n + 1)} (h1 : one.val = 1) (h : one.val + 1 = j.val)
    (k : Fin (n + 1)) :
    (w.letter j = w.letter one → Agree (w.labS p one one j) (w.labI p one one j k)
      (fb (w.letter one)) (permFirstInner (w.letter one))) ∧
    (w.letter j ≠ w.letter one → Agree (w.labS p one one j) (w.labN p one one j)
      (fb (w.letter one)) (permFirstInner (w.letter one))) := by
  have hax : w.axis p one one = w.overArc one := if_pos rfl
  have h0 : w.before (!w.letter one) j = 0 := w.before_eq_zero fun m h2 h3 => by
    have h4 : m = one := Fin.ext (by
      have := Fin.lt_def.1 h2; have := Fin.lt_def.1 h3; rw [Fin.val_zero] at *; omega)
    rw [h4]; cases w.letter one <;> decide
  have hreg : w.region p one 0 = w.underArc p one := if_pos rfl
  constructor
  · intro hl
    unfold labS labI
    rw [hl, h0, hreg]
    exact agree_first_inner_same _ hax rfl rfl
  · intro hl
    have hl' : w.letter j = !w.letter one := Bool.eq_not.2 hl
    unfold labS labN
    rw [hl', h0, hreg]
    exact agree_first_inner_ne _ hax rfl rfl

/-- The last crossing with another letter than `p`. -/
theorem region_turn (h : 0 < w.turn p) : w.region p one (w.turn p) = w.overArc p := by
  rw [region, if_neg h.ne', if_pos rfl]

/-- `N_{n-1} → I`. -/
theorem agree_last_inner {i : Fin (n + 1)} (hp : p ≠ one) (ht : 0 < w.turn p)
    (h : i.val + 1 = p.val) (g : Fin (n + 1)) :
    (w.letter p = w.letter i → Agree (w.labN p one i p) (w.labI p one g i p)
      (fa (w.letter p)) (permLastInner (w.letter p))) ∧
    (w.letter p ≠ w.letter i → Agree (w.labN p one i p) (w.labS p one i p)
      (fa (w.letter p)) (permLastInner (w.letter p))) := by
  have hax : w.axis p one p = w.underArc p p := by rw [axis, if_neg hp, if_pos rfl]
  constructor
  · intro hl
    have hb : w.before (!w.letter i) i = w.turn p := by
      rw [turn, hl]
      exact (w.before_succ_ne h (by cases w.letter i <;> decide)).symm
    unfold labN labI
    rw [hb, w.region_turn ht, ← hl]
    exact agree_last_inner_same _ hax rfl rfl
  · intro hl
    have hl' : w.letter i = !w.letter p := Bool.eq_not.2 (Ne.symm hl)
    have hi : 0 < i := by
      rcases w.before_cases (!w.letter p) p with ⟨h1, -⟩ | ⟨h1, h2, -, -⟩
      · exact absurd h1 ht.ne'
      · have := Fin.lt_def.1 h1; have := Fin.lt_def.1 h2
        exact Fin.lt_def.2 (by omega)
    have hb : i = w.turn p := (w.before_succ_self h hi hl').symm
    have hr : w.region p one i = w.overArc p := by
      conv_lhs => rw [hb]
      exact w.region_turn ht
    unfold labN labS
    rw [hr, hl']
    exact agree_last_inner_ne _ hax rfl rfl

/-- `S_1 → O`. -/
theorem agree_first_outer' {t : Fin (n + 1)} (h1 : one.val = 1) (ht : w.letter t ≠ w.letter one)
    (hmin : ∀ m, one < m → w.letter m ≠ w.letter one → t ≤ m) (g k : Fin (n + 1)) :
    Agree (w.labS p one one k) (w.labN p one g t) (fa (w.letter one))
      (permFirstOuter (w.letter one)) := by
  have hax : w.axis p one one = w.overArc one := if_pos rfl
  have hl' : w.letter t = !w.letter one := Bool.eq_not.2 ht
  have h0 : w.before (w.letter one) one = 0 := w.before_eq_zero fun m h2 h3 => by
    have := Fin.lt_def.1 h2; have := Fin.lt_def.1 h3; rw [Fin.val_zero] at *; omega
  have h0' : w.before (w.letter t) t = 0 := w.before_eq_zero fun m h2 h3 h4 => by
    have h5 : m ≠ one := by rintro rfl; exact ht h4.symm
    have h6 : one < m := Fin.lt_def.2 (by
      have := Fin.lt_def.1 h2
      have h7 : m.val ≠ one.val := fun h => h5 (Fin.ext h)
      rw [Fin.val_zero] at this; omega)
    exact absurd (hmin m h6 (by rw [h4]; exact ht)) (not_le.2 h3)
  have ho : w.overArc one = w.overArc t := by rw [overArc, overArc, h0, h0']
  have hreg : w.region p one 0 = w.underArc p one := if_pos rfl
  unfold labS labN
  rw [h0', hreg, hl']
  exact agree_first_outer _ (hax.trans ho) rfl ho

/-- `N_{n-1} → O`. -/
theorem agree_last_outer' (hp : p ≠ one) (ht : 0 < w.turn p) (g k : Fin (n + 1)) :
    Agree (w.labN p one g p) (w.labS p one (w.turn p) k) (fb (w.letter p))
      (permLastOuter (w.letter p)) := by
  have hax : w.axis p one p = w.underArc p p := by rw [axis, if_neg hp, if_pos rfl]
  obtain ⟨h1, -⟩ | ⟨-, h2, h3, -⟩ := w.before_cases (!w.letter p) p
  · exact absurd h1 ht.ne'
  have hu : w.underArc p p = w.underArc p (w.turn p) := by
    rw [w.underArc_of_ne (show w.turn p ≠ p from h2.ne), underArc, if_pos rfl]
  have hl : w.letter (w.turn p) = !w.letter p := h3
  unfold labN labS
  rw [w.region_turn ht, hl]
  exact agree_last_outer _ (hax.trans hu) hu rfl

end Rows

end Word

end QOU.Core.OctahedralGluing
