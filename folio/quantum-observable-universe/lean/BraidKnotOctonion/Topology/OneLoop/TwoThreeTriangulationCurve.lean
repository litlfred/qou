import BraidKnotOctonion.Topology.OneLoop.TwoThreeTriangulationInvariant

/-!
# Closed curves under a 2–3 move

`IsTwoThree.exists_loop`: every closed normal curve in the link of the cusp before a 2–3 move has a corresponding
one after the move (`SameCurve`). With `IsTwoThree.triangulationValue_iff` this gives
`IsTwoThree.exists_triangulationValue_iff`.

*Proof.* The bipyramid meets the link in five discs, one at each of its vertices. The curve is cut into its
passages through these discs. A disc at an apex is one triangle before the move and three triangles after it; a disc
at the equator is a quadrilateral with one diagonal before the move and the other one after it. So a passage has at
most two turns before the move, and there is one with at most two turns after the move that has the same ends and
the same rotation number (`passage_one`, `passage_two`). These are finitely many cases.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing OneLoop

/-! ### Paths in a part of the link -/

section Local

variable {t n : ℕ}

/-- A side of one of `t` tetrahedra. -/
abbrev LocalSide (t : ℕ) := Fin t × Fin 4 × Fin 4

/-- The side through which the path leaves after the turn `b`. -/
def localExit (b : Bool) (d : LocalSide t) : LocalSide t :=
  (d.1, d.2.1, if b then rotFace d.2.1 d.2.2 else rotFace d.2.1 (rotFace d.2.1 d.2.2))

/-- The last side of the path with the turns `b :: w`, where `cr` is the gluing of the inner faces. -/
def lastExit (cr : LocalSide t → LocalSide t) : LocalSide t → Bool → List Bool → LocalSide t
  | d, b, [] => localExit b d
  | d, b, b' :: w => lastExit cr (cr (localExit b d)) b' w

/-- The path crosses only inner faces before it leaves. -/
def staysInside (cr : LocalSide t → LocalSide t) (inner : Fin 4 → Bool) : LocalSide t → Bool → List Bool → Bool
  | _, _, [] => true
  | d, b, b' :: w => inner (localExit b d).2.2 && staysInside cr inner (cr (localExit b d)) b' w

/-- The corners that the path cuts off, with the turns. -/
def corners (cr : LocalSide t → LocalSide t) : LocalSide t → Bool → List Bool → List (LocalSide t × Bool)
  | d, b, [] => [(localExit (!b) d, b)]
  | d, b, b' :: w => (localExit (!b) d, b) :: corners cr (cr (localExit b d)) b' w

/-- The row of a list of corners. -/
def cornersRow (L : List (LocalSide t × Bool)) (a : Fin t) (q : Fin 3) : ℤ :=
  (L.map fun p => if p.1.1 = a ∧ edgeLabel p.1.2.1 p.1.2.2 = q then sgn p.2 else 0).sum

/-- A side of the `t` tetrahedra as a side of the gluing. -/
def globalSide (g : Fin t → Fin n) (d : LocalSide t) : Side n := (g d.1, d.2)

/-- The function on the corners that belongs to a list of corners. -/
def cornersFun (g : Fin t → Fin n) (L : List (LocalSide t × Bool)) : Side n → ℤ :=
  (L.map fun p => (Pi.single (globalSide g p.1) (sgn p.2) : Side n → ℤ)).sum

theorem exitSide_globalSide (g : Fin t → Fin n) (b : Bool) (d : LocalSide t) :
    exitSide b (globalSide g d) = globalSide g (localExit b d) := by
  cases b <;> rfl

theorem run_globalSide {G : Gluing n} {g : Fin t → Fin n} {cr : LocalSide t → LocalSide t} {inner : Fin 4 → Bool}
    (hcr : ∀ d, inner d.2.2 → cross G (globalSide g d) = globalSide g (cr d)) (w : List Bool) (d : LocalSide t)
    (b : Bool) (h : staysInside cr inner d b w) :
    run G (globalSide g d) (b :: w) = cross G (globalSide g (lastExit cr d b w)) ∧
      turns G (globalSide g d) (b :: w) = cornersFun g (corners cr d b w) := by
  induction w generalizing d b with
  | nil =>
    refine ⟨congrArg (cross G) (exitSide_globalSide g b d), ?_⟩
    simp only [turns, corners, cornersFun, exitSide_globalSide, List.map_cons, List.map_nil, List.sum_cons,
      List.sum_nil]
  | cons b' w ih =>
    simp only [staysInside, Bool.and_eq_true] at h
    obtain ⟨i1, i2⟩ := ih _ b' h.2
    have h1 : step G b (globalSide g d) = globalSide g (cr (localExit b d)) := by
      rw [step, exitSide_globalSide, hcr _ h.1]
    constructor
    · rw [run, h1, i1]
      rfl
    · rw [turns, h1, i2, exitSide_globalSide]
      rfl

variable {n : ℕ}

theorem cornerRow_add (y z : Side n → ℤ) (p : Fin n × Fin 3) :
    IsTwoThree.cornerRow (y + z) p = IsTwoThree.cornerRow y p + IsTwoThree.cornerRow z p := by
  rw [IsTwoThree.cornerRow, IsTwoThree.cornerRow, IsTwoThree.cornerRow, ← pairSum_add]
  exact congrArg (fun T => pairSum T p) (funext fun s => add_add_add_comm _ _ _ _)

theorem cornerRow_zero (p : Fin n × Fin 3) : IsTwoThree.cornerRow (0 : Side n → ℤ) p = 0 := by
  obtain ⟨i, q⟩ := p
  fin_cases q <;> rfl

theorem cornerRow_single {i : Fin n} {v w : Fin 4} (hvw : v ≠ w) (r : ℤ) (a : Fin n) (q : Fin 3) :
    IsTwoThree.cornerRow (Pi.single (i, v, w) r) (a, q) = if i = a ∧ edgeLabel v w = q then r else 0 := by
  by_cases h : i = a
  · subst h
    fin_cases v <;> fin_cases w <;> first
      | exact absurd rfl hvw
      | fin_cases q <;> simp [IsTwoThree.cornerRow, pairSum, OneLoop.flip, Pi.single_apply, edgeLabel]
  · have h0 : ∀ v' w', (Pi.single (i, v, w) r : Side n → ℤ) (a, v', w') = 0 := fun v' w' => by
      rw [Pi.single_apply, if_neg fun e => h (congrArg Prod.fst e).symm]
    rw [if_neg fun e => h e.1]
    fin_cases q <;> simp [IsTwoThree.cornerRow, pairSum, OneLoop.flip, h0]

theorem cornerRow_cornersFun {g : Fin t → Fin n} (hg : Function.Injective g) {L : List (LocalSide t × Bool)}
    (hL : ∀ p ∈ L, p.1.2.1 ≠ p.1.2.2) (a : Fin t) (q : Fin 3) :
    IsTwoThree.cornerRow (cornersFun g L) (g a, q) = cornersRow L a q := by
  induction L with
  | nil => exact cornerRow_zero _
  | cons p L ih =>
    have h1 : cornersFun g (p :: L) = Pi.single (globalSide g p.1) (sgn p.2) + cornersFun g L := rfl
    have h2 : cornersRow (p :: L) a q =
        (if p.1.1 = a ∧ edgeLabel p.1.2.1 p.1.2.2 = q then sgn p.2 else 0) + cornersRow L a q := rfl
    rw [h1, h2, cornerRow_add, ih fun p' hp' => hL p' (List.mem_cons_of_mem _ hp')]
    refine congrArg (· + _) ((cornerRow_single (hL p List.mem_cons_self) _ _ _).trans ?_)
    simp only [hg.eq_iff]

theorem cornerRow_cornersFun_of_notMem {g : Fin t → Fin n} {L : List (LocalSide t × Bool)}
    (hL : ∀ p ∈ L, p.1.2.1 ≠ p.1.2.2) {a : Fin n} (ha : ∀ i, g i ≠ a) (q : Fin 3) :
    IsTwoThree.cornerRow (cornersFun g L) (a, q) = 0 := by
  induction L with
  | nil => exact cornerRow_zero _
  | cons p L ih =>
    have h1 : cornersFun g (p :: L) = Pi.single (globalSide g p.1) (sgn p.2) + cornersFun g L := rfl
    rw [h1, cornerRow_add, ih fun p' hp' => hL p' (List.mem_cons_of_mem _ hp'), add_zero]
    exact (cornerRow_single (hL p List.mem_cons_self) _ _ _).trans (if_neg fun e => ha _ e.1)

end Local

/-! ### The passages through the bipyramid -/

/-- The common face of the two tetrahedra. -/
def oldCross (d : LocalSide 2) : LocalSide 2 := (1 - d.1, Equiv.swap 2 3 d.2.1, 0)

/-- The faces around the axis. -/
def newCross (d : LocalSide 3) : LocalSide 3 :=
  if d.2.2 = 2 then (d.1 + 1, Equiv.swap 2 3 d.2.1, 3) else (d.1 - 1, Equiv.swap 2 3 d.2.1, 2)

/-- An outer side, before the move. -/
def oldLocal (i : Fin 2) (l : Fin 3) (u : Fin 4) : LocalSide 2 := (i, oldVertex i l u, oldVertex i l 1)

/-- An outer side, after the move. -/
def newLocal (i : Fin 2) (l : Fin 3) (u : Fin 4) : LocalSide 3 := (l, newVertex i u, newVertex i 1)

/-- The multiple of the axis, for two lists of corners. -/
def axisPart (L : List (LocalSide 2 × Bool)) (L' : List (LocalSide 3 × Bool)) : ℤ :=
  cornersRow L' 0 0 - cornersRow L' 0 1 + (cornersRow L 0 1 + cornersRow L 1 (idx 1 2))

/-- The multiple of the angle sum, for two lists of corners. -/
def anglePart (L : List (LocalSide 2 × Bool)) (L' : List (LocalSide 3 × Bool)) (l : Fin 3) : ℤ :=
  cornersRow L' l 1 - (cornersRow L 0 (l + 1) + cornersRow L 1 (idx 1 (l + 2)))

/-- The condition of `SameCurve` for two lists of corners. -/
def SameCorners (L : List (LocalSide 2 × Bool)) (L' : List (LocalSide 3 × Bool)) : Prop :=
  2 * axisPart L L' + (anglePart L L' 0 + anglePart L L' 1 + anglePart L L' 2) = 0 ∧
    ∀ l, cornersRow L' l 0 = axisPart L L' + anglePart L L' l ∧
      cornersRow L' l 2 = cornersRow L 0 (l + 2) + cornersRow L 1 (idx 1 (l + 1)) + anglePart L L' l

instance (L : List (LocalSide 2 × Bool)) (L' : List (LocalSide 3 × Bool)) : Decidable (SameCorners L L') :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- The path after the move from `u` with the turns `b' :: w'` leaves at the corner `u₁` of the outer face
`(i₁, l₁)`, and it corresponds to the corners `L` before the move. -/
def IsNewPath (L : List (LocalSide 2 × Bool)) (i : Fin 2) (l : Fin 3) (u : Fin 4) (i₁ : Fin 2) (l₁ : Fin 3)
    (u₁ : Fin 4) (b' : Bool) (w' : List Bool) : Prop :=
  staysInside newCross (fun f => f = 2 ∨ f = 3) (newLocal i l u) b' w' ∧
    lastExit newCross (newLocal i l u) b' w' = newLocal i₁ l₁ u₁ ∧
    (∀ p ∈ corners newCross (newLocal i l u) b' w', p.1.2.1 ≠ p.1.2.2) ∧
    SameCorners L (corners newCross (newLocal i l u) b' w')

instance (L : List (LocalSide 2 × Bool)) (i : Fin 2) (l : Fin 3) (u : Fin 4) (i₁ : Fin 2) (l₁ : Fin 3)
    (u₁ : Fin 4) (b' : Bool) (w' : List Bool) : Decidable (IsNewPath L i l u i₁ l₁ u₁ b' w') :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- The outer side where the path leaves, and a path after the move with the same ends. -/
def HasPassage (i : Fin 2) (l : Fin 3) (u : Fin 4) (b : Bool) (w : List Bool) : Prop :=
  (∀ p ∈ corners oldCross (oldLocal i l u) b w, p.1.2.1 ≠ p.1.2.2) ∧
  ∃ i₁ l₁ u₁, (lastExit oldCross (oldLocal i l u) b w = oldLocal i₁ l₁ u₁ ∧ u₁ ≠ 1) ∧
    ∃ (b' : Bool) (c : Option Bool), IsNewPath (corners oldCross (oldLocal i l u) b w) i l u i₁ l₁ u₁ b' c.toList

instance (i : Fin 2) (l : Fin 3) (u : Fin 4) (b : Bool) (w : List Bool) : Decidable (HasPassage i l u b w) :=
  inferInstanceAs (Decidable (_ ∧ _))

theorem passage_one : ∀ i l u b, u ≠ 1 → (localExit b (oldLocal i l u)).2.2 ≠ 0 → HasPassage i l u b [] := by
  decide +kernel

theorem passage_two : ∀ i l u b b₂, u ≠ 1 → (localExit b (oldLocal i l u)).2.2 = 0 → HasPassage i l u b [b₂] := by
  decide +kernel

/-! ### The curve after the move -/

section Curve

variable {n n' : ℕ} {K : Type*} [Fintype K]

/-- The curves without corners correspond. -/
theorem SameCurve.zero (j : K ⊕ Fin 2 → Fin n) (j' : K ⊕ Fin 3 → Fin n') : SameCurve j j' 0 0 := by
  refine ⟨0, 0, by simp, fun a q => ?_⟩
  rcases a with k | l
  · simp [cornerRow_zero, threePattern]
  · fin_cases q <;> simp [cornerRow_zero, threePattern]

theorem SameCurve.add {j : K ⊕ Fin 2 → Fin n} {j' : K ⊕ Fin 3 → Fin n'} {y z : Side n → ℤ}
    {y' z' : Side n' → ℤ} (h : SameCurve j j' y y') (h' : SameCurve j j' z z') :
    SameCurve j j' (y + z) (y' + z') := by
  obtain ⟨α, β, h0, h⟩ := h
  obtain ⟨α', β', h0', h'⟩ := h'
  refine ⟨α + α', β + β', ?_, fun a q => ?_⟩
  · simp only [Pi.add_apply, sum_add_distrib]
    linarith
  · rw [cornerRow_add, h, h', Pi.add_apply]
    rcases a with k | l
    · simp only [threePattern, Sum.elim_inl, cornerRow_add]
      ring
    · simp only [threePattern, Sum.elim_inr, cornerRow_add]
      split_ifs <;> ring

variable {G : Gluing n} {G' : Gluing n'} {j : K ⊕ Fin 2 ≃ Fin n} {j' : K ⊕ Fin 3 ≃ Fin n'}

/-- A corner of a tetrahedron of `K`. -/
theorem sameCurve_single (k : K) {v w : Fin 4} (hvw : v ≠ w) (r : ℤ) :
    SameCurve j j' (Pi.single (j (.inl k), v, w) r) (Pi.single (j' (.inl k), v, w) r) := by
  refine ⟨0, 0, by simp, fun a q => ?_⟩
  have h2 : ∀ i q, IsTwoThree.cornerRow (Pi.single (j (.inl k), v, w) r) (j (.inr i), q) = 0 := fun i q =>
    (cornerRow_single hvw r _ q).trans (if_neg fun e => Sum.inl_ne_inr (j.injective e.1))
  rcases a with k' | l
  · simp only [threePattern, Sum.elim_inl, Pi.zero_apply, zero_mul, add_zero]
    refine (cornerRow_single hvw r _ q).trans (Eq.trans ?_ (cornerRow_single hvw r _ q).symm)
    refine if_congr (and_congr_left' ?_) rfl rfl
    exact ⟨fun e => by rw [Sum.inl_injective (j'.injective e)], fun e => by rw [Sum.inl_injective (j.injective e)]⟩
  · rw [cornerRow_single hvw, if_neg fun e => Sum.inl_ne_inr (j'.injective e.1)]
    simp [threePattern, h2]

/-- A passage through the bipyramid. -/
theorem sameCurve_cornersFun {L : List (LocalSide 2 × Bool)} {L' : List (LocalSide 3 × Bool)}
    (hL : ∀ p ∈ L, p.1.2.1 ≠ p.1.2.2) (hL' : ∀ p ∈ L', p.1.2.1 ≠ p.1.2.2) (h : SameCorners L L') :
    SameCurve j j' (cornersFun (fun i => j (.inr i)) L) (cornersFun (fun l => j' (.inr l)) L') := by
  have hj : Function.Injective fun i => j (.inr i) := j.injective.comp Sum.inr_injective
  have hj' : Function.Injective fun l => j' (.inr l) := j'.injective.comp Sum.inr_injective
  refine ⟨axisPart L L', Sum.elim (fun _ => 0) (anglePart L L'), ?_, fun a q => ?_⟩
  · rw [Fintype.sum_sum_type, Fin.sum_univ_three]
    simp only [Sum.elim_inl, Sum.elim_inr, sum_const_zero, zero_add]
    exact h.1
  · rcases a with k | l
    · have e1 := cornerRow_cornersFun_of_notMem (g := fun i => j (.inr i)) hL (a := j (.inl k))
        (fun i e => Sum.inr_ne_inl (j.injective e)) q
      have e2 := cornerRow_cornersFun_of_notMem (g := fun l => j' (.inr l)) hL' (a := j' (.inl k))
        (fun i e => Sum.inr_ne_inl (j'.injective e)) q
      rw [e2]
      simp [threePattern, e1]
    · have e1 := cornerRow_cornersFun (g := fun i => j (.inr i)) hj hL
      have e2 := cornerRow_cornersFun (g := fun l => j' (.inr l)) hj' hL' l q
      rw [e2]
      simp only [threePattern, Sum.elim_inr, e1]
      obtain ⟨h0, h2⟩ := h.2 l
      fin_cases q
      · simpa using h0
      · simp [anglePart, idx]
      · simpa [idx] using h2

theorem oldSide_injective {a b : OuterFace K} {u u' : Fin 4} (h : oldSide j a u = oldSide j b u') :
    a = b ∧ u = u' := by
  have h3 : ∀ i l l' u u', oldVertex i l u = oldVertex i l' u' → oldVertex i l 1 = oldVertex i l' 1 →
      l = l' ∧ u = u' := by decide
  rcases a with ⟨k, f⟩ | ⟨i, l⟩ <;> rcases b with ⟨k', f'⟩ | ⟨i', l'⟩
  · have e1 : j (.inl k) = j (.inl k') := congrArg Prod.fst h
    have e2 : u = u' := congrArg (fun d : Side n => d.2.1) h
    have e3 : f = f' := congrArg (fun d : Side n => d.2.2) h
    rw [Sum.inl_injective (j.injective e1), e2, e3]
    exact ⟨rfl, rfl⟩
  · have e1 : j (.inl k) = j (.inr i') := congrArg Prod.fst h
    exact absurd (j.injective e1) Sum.inl_ne_inr
  · have e1 : j (.inr i) = j (.inl k') := congrArg Prod.fst h
    exact absurd (j.injective e1) Sum.inr_ne_inl
  · have e1 : j (.inr i) = j (.inr i') := congrArg Prod.fst h
    obtain rfl := Sum.inr_injective (j.injective e1)
    have e2 : oldVertex i l u = oldVertex i l' u' := congrArg (fun d : Side n => d.2.1) h
    have e3 : oldVertex i l 1 = oldVertex i l' 1 := congrArg (fun d : Side n => d.2.2) h
    obtain ⟨rfl, rfl⟩ := h3 i l l' u u' e2 e3
    exact ⟨rfl, rfl⟩

namespace IsTwoThree

theorem cross_old (h : IsTwoThree G G' j j') (hG : G.WellFormed) (d : LocalSide 2) (hd : d.2.2 = 0) :
    cross G (globalSide (fun i => j (.inr i)) d) = globalSide (fun i => j (.inr i)) (oldCross d) := by
  obtain ⟨i, v, f⟩ := d
  obtain rfl : f = 0 := hd
  fin_cases i
  · exact h.inner v
  · have h1 := h.inner (Equiv.swap 2 3 v)
    rw [Equiv.swap_apply_self] at h1
    change cross G (j (.inr 1), v, 0) = (j (.inr 0), Equiv.swap 2 3 v, 0)
    rw [← h1, cross_cross hG]

theorem cross_new (h : IsTwoThree G G' j j') (hG' : G'.WellFormed) (d : LocalSide 3)
    (hd : d.2.2 = 2 ∨ d.2.2 = 3) :
    cross G' (globalSide (fun l => j' (.inr l)) d) = globalSide (fun l => j' (.inr l)) (newCross d) := by
  obtain ⟨l, v, f⟩ := d
  rcases hd with hd | hd <;> obtain rfl : f = _ := hd
  · exact h.axis l v
  · have h1 := h.axis (l - 1) (Equiv.swap 2 3 v)
    rw [Equiv.swap_apply_self, sub_add_cancel] at h1
    change cross G' (j' (.inr l), v, 3) = (j' (.inr (l - 1)), Equiv.swap 2 3 v, 2)
    rw [← h1, cross_cross hG']

/-- **The path after the move**, for a path between two outer sides before the move. -/
theorem exists_path (h : IsTwoThree G G' j j') (hG : G.WellFormed) (hG' : G'.WellFormed) (m : ℕ) :
    ∀ (w : List Bool) (a : OuterFace K) (u : Fin 4) (b : OuterFace K) (u' : Fin 4), w.length ≤ m →
      (oldSide j a u).2.1 ≠ (oldSide j a u).2.2 → run G (oldSide j a u) w = oldSide j b u' →
      ∃ w', run G' (newSide j' a u) w' = newSide j' b u' ∧
        SameCurve j j' (turns G (oldSide j a u) w) (turns G' (newSide j' a u) w') := by
  have hnil : ∀ (a : OuterFace K) (u : Fin 4) (b : OuterFace K) (u' : Fin 4), oldSide j a u = oldSide j b u' →
      ∃ w', run G' (newSide j' a u) w' = newSide j' b u' ∧
        SameCurve j j' (turns G (oldSide j a u) []) (turns G' (newSide j' a u) w') := fun a u b u' e => by
    obtain ⟨rfl, rfl⟩ := oldSide_injective e
    exact ⟨[], rfl, SameCurve.zero _ _⟩
  induction m with
  | zero =>
    intro w a u b u' hw _ e
    obtain rfl := List.length_eq_zero_iff.1 (Nat.le_zero.1 hw)
    exact hnil a u b u' e
  | succ m ih =>
    rintro (_ | ⟨β, w⟩) a u b u' hw hu e
    · exact hnil a u b u' e
    rw [List.length_cons, Nat.succ_le_succ_iff] at hw
    rcases a with ⟨k, f⟩ | ⟨i, l⟩
    · -- One turn in a tetrahedron of `K`.
      let f₁ := fun b : Bool => if b then rotFace u f else rotFace u (rotFace u f)
      have x0 : ∀ b, exitSide b (oldSide j (.inl (k, f)) u) = oldSide j (.inl (k, f₁ b)) u := by
        rintro (_ | _) <;> rfl
      have x1 : ∀ b, exitSide b (newSide j' (.inl (k, f)) u) = newSide j' (.inl (k, f₁ b)) u := by
        rintro (_ | _) <;> rfl
      have hne : ∀ b, u ≠ f₁ b := fun b => by
        have := exitSide_ne b hu
        rwa [x0] at this
      obtain ⟨a₁, u₁, e1, e2⟩ := h.outer (.inl (k, f₁ β)) u
      have s1 : step G β (oldSide j (.inl (k, f)) u) = oldSide j a₁ u₁ := by rw [step, x0, e1]
      have s2 : step G' β (newSide j' (.inl (k, f)) u) = newSide j' a₁ u₁ := by rw [step, x1, e2]
      have hu₁ := step_ne hG β hu
      rw [s1] at hu₁
      rw [run, s1] at e
      obtain ⟨w', r1, r2⟩ := ih w a₁ u₁ b u' hw hu₁ e
      refine ⟨β :: w', by rw [run, s2, r1], ?_⟩
      rw [turns, turns, s1, s2, x0, x1]
      exact (sameCurve_single k (hne (!β)) (sgn β)).add r2
    · have hu1 : u ≠ 1 := by
        rintro rfl
        exact hu rfl
      have key : ∀ w₁ w₂, w = w₁ ++ w₂ → HasPassage i l u β w₁ →
          staysInside oldCross (fun f => f = 0) (oldLocal i l u) β w₁ →
          ∃ w', run G' (newSide j' (.inr (i, l)) u) w' = newSide j' b u' ∧
            SameCurve j j' (turns G (oldSide j (.inr (i, l)) u) (β :: w))
              (turns G' (newSide j' (.inr (i, l)) u) w') := by
        rintro w₁ w₂ rfl ⟨p1, i₁, l₁, u₁, ⟨p2, hu₁⟩, β', c, p3, p4, p5, p6⟩ p0
        obtain ⟨q1, q2⟩ := run_globalSide (g := fun i => j (.inr i))
          (fun d hd => h.cross_old hG d (of_decide_eq_true hd)) w₁ (oldLocal i l u) β p0
        obtain ⟨q3, q4⟩ := run_globalSide (g := fun l => j' (.inr l))
          (fun d hd => h.cross_new hG' d (of_decide_eq_true hd)) c.toList (newLocal i l u) β' p3
        obtain ⟨a₂, u₂, e1, e2⟩ := h.outer (.inr (i₁, l₁)) u₁
        rw [p2] at q1
        rw [p4] at q3
        have q1' : run G (oldSide j (.inr (i, l)) u) (β :: w₁) = oldSide j a₂ u₂ := q1.trans e1
        have q3' : run G' (newSide j' (.inr (i, l)) u) (β' :: c.toList) = newSide j' a₂ u₂ := q3.trans e2
        have hu₂ := run_ne hG hu (β :: w₁)
        rw [q1'] at hu₂
        rw [← List.cons_append, run_append, q1'] at e
        have hw₂ : w₂.length ≤ m := le_trans (by rw [List.length_append]; exact Nat.le_add_left _ _) hw
        obtain ⟨w', r1, r2⟩ := ih w₂ a₂ u₂ b u' hw₂ hu₂ e
        refine ⟨(β' :: c.toList) ++ w', by rw [run_append, q3', r1], ?_⟩
        rw [← List.cons_append, turns_append, turns_append, q1', q3']
        refine SameCurve.add ?_ r2
        have := sameCurve_cornersFun (j := j) (j' := j') p1 p5 p6
        rw [← q2, ← q4] at this
        exact this
      by_cases hf : (localExit β (oldLocal i l u)).2.2 = 0
      · rcases w with _ | ⟨β₂, w⟩
        · -- The path would end at the inner face.
          exfalso
          have e1 : run G (oldSide j (.inr (i, l)) u) [β] =
              globalSide (fun i => j (.inr i)) (oldCross (localExit β (oldLocal i l u))) :=
            (congrArg (cross G) (exitSide_globalSide (fun i => j (.inr i)) β (oldLocal i l u))).trans
              (h.cross_old hG _ hf)
          rw [e1] at e
          have e2 : (0 : Fin 4) = (oldSide j b u').2.2 := congrArg (fun d : Side n => d.2.2) e
          rcases b with ⟨k', f'⟩ | ⟨i', l'⟩
          · exact Sum.inr_ne_inl (j.injective (congrArg Prod.fst e))
          · have : ∀ i l, (0 : Fin 4) ≠ oldVertex i l 1 := by decide
            exact this i' l' e2
        · refine key [β₂] w rfl (passage_two i l u β β₂ hu1 hf) ?_
          simp only [staysInside, hf, decide_true, Bool.and_self]
      · exact key [] w rfl (passage_one i l u β hu1 hf) rfl

/-- Every side is an outer side, or a side of the common face. -/
theorem exists_oldSide (j : K ⊕ Fin 2 ≃ Fin n) (d : Side n) :
    (∃ a u, d = oldSide j a u) ∨ ∃ i v, d = (j (.inr i), v, 0) := by
  obtain ⟨i, v, f⟩ := d
  obtain ⟨a, rfl⟩ := j.surjective i
  rcases a with k | i
  · exact Or.inl ⟨.inl (k, f), v, rfl⟩
  · by_cases hf : f = 0
    · exact Or.inr ⟨i, v, by rw [hf]⟩
    · have : ∀ (i : Fin 2) (v f : Fin 4), f ≠ 0 → ∃ l u, v = oldVertex i l u ∧ f = oldVertex i l 1 := by decide
      obtain ⟨l, u, e1, e2⟩ := this i v f hf
      exact Or.inl ⟨.inr (i, l), u, by rw [e1, e2]; rfl⟩

/-- **Every closed normal curve has a corresponding one after the move.** -/
theorem exists_loop (h : IsTwoThree G G' j j') (hG : G.WellFormed) (hG' : G'.WellFormed) (L : Loop G) :
    ∃ L' : Loop G', SameCurve j j' L.count L'.count := by
  -- The curve that starts at an outer side.
  have hout : ∀ (a : OuterFace K) (u : Fin 4) (w : List Bool), (oldSide j a u).2.1 ≠ (oldSide j a u).2.2 →
      run G (oldSide j a u) w = oldSide j a u →
      ∃ L' : Loop G', SameCurve j j' (turns G (oldSide j a u) w) L'.count := fun a u w hu e => by
    obtain ⟨w', r1, r2⟩ := h.exists_path hG hG' w.length w a u a u le_rfl hu e
    exact ⟨⟨newSide j' a u, w', (oldSide_ne_iff a u).1 hu, r1⟩, r2⟩
  obtain ⟨d, w, hd, hw⟩ := L
  rcases exists_oldSide j d with ⟨a, u, rfl⟩ | ⟨i, v, rfl⟩
  · exact hout a u w hd hw
  · rcases w with _ | ⟨b, w⟩
    · -- A curve without turns.
      exact ⟨⟨(j' (.inr 0), 0, 1), [], by change (0 : Fin 4) ≠ 1; decide, rfl⟩, SameCurve.zero _ _⟩
    · -- After one turn the curve is at an outer side.
      have h1 : ∃ a u, step G b (j (.inr i), v, 0) = oldSide j a u := by
        rcases exists_oldSide j (exitSide b (j (.inr i), v, 0)) with ⟨a, u, e⟩ | ⟨i', v', e⟩
        · obtain ⟨a', u', e1, -⟩ := h.outer a u
          exact ⟨a', u', by rw [step, e, e1]⟩
        · exfalso
          have : ∀ v : Fin 4, v ≠ 0 → rotFace v 0 ≠ 0 ∧ rotFace v (rotFace v 0) ≠ 0 := by decide
          have e2 : (exitSide b (j (.inr i), v, (0 : Fin 4))).2.2 = 0 := by rw [e]
          rcases b with _ | _
          · exact (this v hd).2 e2
          · exact (this v hd).1 e2
      obtain ⟨a, u, e⟩ := h1
      have hu := step_ne hG b hd
      rw [e] at hu
      rw [run, e] at hw
      have hw' : run G (oldSide j a u) (w ++ [b]) = oldSide j a u := by
        rw [run_append, hw, run, e, run]
      obtain ⟨L', hL'⟩ := hout a u (w ++ [b]) hu hw'
      refine ⟨L', ?_⟩
      have e3 : turns G (oldSide j a u) (w ++ [b]) = turns G (j (.inr i), v, 0) (b :: w) := by
        rw [turns_append, hw, turns, turns, add_zero, add_comm, turns, e]
      rw [e3] at hL'
      exact hL'

section Equations

variable {A : Type*} [CommRing A] {T : Triangulation n} {T' : Triangulation n'} {x : Fin n × Fin 3 → Aˣ}
  {x' : Fin n' × Fin 3 → Aˣ}

theorem prod_row {J : Type*} [Fintype J] (κ : J ≃ Fin n) (H : Fin n × Fin 3 → ℤ) :
    ∏ p, x p ^ H p = gluingProd (fun a q => x (κ a, q)) fun a q => H (κ a, q) :=
  (Fintype.prod_prod_type fun p => x p ^ H p).trans (Equiv.prod_comp κ fun i => ∏ q, x (i, q) ^ H (i, q)).symm

theorem withShapes_old : (fun b q => x (j b, q)) =
    withShapes (fun k q => x (j (.inl k), q)) fun i q => x (j (.inr i), q) := by
  funext b q
  rcases b with k | i <;> rfl

theorem withShapes_new (hK : ∀ k q, x' (j' (.inl k), q) = x (j (.inl k), q)) : (fun b q => x' (j' b, q)) =
    withShapes (fun k q => x (j (.inl k), q)) fun l q => x' (j' (.inr l), q) := by
  funext b q
  rcases b with k | i
  · exact hK k q
  · rfl

/-- **The gluing equations of the edges** hold after the move exactly when they hold before the move. -/
theorem solves_edges_iff (h : IsTwoThree T.gluing T'.gluing j j')
    (hK : ∀ k q, x' (j' (.inl k), q) = x (j (.inl k), q))
    (ht : TwoThree (fun i q => x (j (.inr i), q)) fun l q => x' (j' (.inr l), q)) :
    (∀ I, Solves x (edgeRow T I)) ↔ ∀ I, Solves x' (edgeRow T' I) := by
  obtain ⟨φ, hφ⟩ := h.exists_edgeEquiv
  have h1 : ∀ I, ∏ p, x p ^ edgeRow T I p = gluingProd (withShapes (fun k q => x (j (.inl k), q))
      fun i q => x (j (.inr i), q)) (twoPattern (restRow T j) (equatorRow T j) (apexRow T j) I) := fun I => by
    rw [prod_row j, withShapes_old]
    exact congrArg _ (funext fun a => funext fun q => h.edgeRow_old I a q)
  have h2 : ∀ o, ∏ p, x' p ^ edgeRow T' (φ.symm o) p = gluingProd (withShapes (fun k q => x (j (.inl k), q))
      fun l q => x' (j' (.inr l), q)) (threePattern (restRow T j) (equatorRow T j) (apexRow T j) o) := fun o => by
    rw [prod_row j', withShapes_new hK]
    exact congrArg _ (funext fun a => funext fun q => edgeRow_new hφ o a q)
  have h3 : ∀ I, ∏ p, x' p ^ edgeRow T' (φ.symm (some I)) p = ∏ p, x p ^ edgeRow T I p := fun I => by
    rw [h1, h2, gluingProd_some _ _ _ ht]
  constructor
  · intro hx I'
    obtain ⟨o, rfl⟩ := φ.symm.surjective I'
    rcases o with _ | I
    · exact (h2 none).trans (gluingProd_none _ _ _ ht _)
    · exact (h3 I).trans (hx I)
  · exact fun hx I => (h3 I).symm.trans (hx _)

/-- **The equation of the curve** holds after the move exactly when it holds before the move. -/
theorem solves_curve_iff (hx' : OneLoop.IsShape x') (hK : ∀ k q, x' (j' (.inl k), q) = x (j (.inl k), q))
    (ht : TwoThree (fun i q => x (j (.inr i), q)) fun l q => x' (j' (.inr l), q)) {L : Loop T.gluing}
    {L' : Loop T'.gluing} (hL : SameCurve j j' L.count L'.count) :
    Solves x (curveRow T L) ↔ Solves x' (curveRow T' L') := by
  obtain ⟨α, β, hαβ, hL⟩ := hL
  let s : K → Fin 3 → Aˣ := fun k q => x (j (.inl k), q)
  let N : Unit → K → Fin 3 → ℤ := fun _ k q => cornerRow L.count (j (.inl k), q)
  let p : Unit → Fin 2 → Fin 3 → ℤ := fun _ i l => cornerRow L.count (j (.inr i), idx i l)
  have h1 : ∏ r, x r ^ curveRow T L r = gluingProd (withShapes s fun i q => x (j (.inr i), q))
      (twoPattern N (fun _ _ => 0) p ()) := by
    rw [prod_row j, withShapes_old]
    refine congrArg _ (funext fun a => funext fun q => ?_)
    rcases a with k | i
    · rfl
    · have ii : idx i (idx i q) = q := by revert i q; decide
      simp only [twoPattern, Sum.elim_inr, p, ii, zero_add]
      rfl
  have h2 : ∏ r, x' r ^ curveRow T' L' r = gluingProd (withShapes s fun l q => x' (j' (.inr l), q))
      (threePattern N (fun _ _ => 0) p (some ())) := by
    have e0 : gluingProd (fun a q => x' (j' a, q)) (threePattern (E := Unit) (K := K) (fun _ _ _ => 0)
        (fun _ _ => 0) (fun _ _ _ => 0) none) = 1 := by
      rw [withShapes_new hK]
      exact gluingProd_none _ _ _ ht _
    have e1 : ∀ a, ∏ q, x' (j' a, q) ^ β a = (-1) ^ β a := fun a => by
      rw [prod_zpow, Fin.prod_univ_three, mul_assoc]
      exact congrArg (· ^ β a) (isShape_of hx' (j' a)).prod
    have e2 : ∏ a, ((-1 : Aˣ)) ^ β a = 1 := by
      rw [prod_zpow_sum, show ∑ a, β a = 2 * -α by linarith, zpow_mul, zpow_ofNat, neg_one_sq, one_zpow]
    rw [prod_row j', ← withShapes_new hK]
    calc _ = gluingProd (fun a q => x' (j' a, q)) (threePattern N (fun _ _ => 0) p (some ())) *
          gluingProd (fun a q => x' (j' a, q)) (threePattern (E := Unit) (K := K) (fun _ _ _ => 0)
            (fun _ _ => 0) (fun _ _ _ => 0) none) ^ α * ∏ a, ∏ q, x' (j' a, q) ^ β a := by
          simp only [gluingProd, ← prod_zpow, ← prod_mul_distrib, ← zpow_mul]
          refine prod_congr rfl fun a _ => prod_congr rfl fun q _ => ?_
          rw [← zpow_add, ← zpow_add, mul_comm _ α]
          exact congrArg _ (hL a q)
      _ = _ := by rw [e0, one_zpow, mul_one, prod_congr rfl fun a _ => e1 a, e2, mul_one]
  rw [Solves, Solves, h1, h2, gluingProd_some _ _ _ ht]

end Equations

/-- **The 1-loop invariant of an ideal triangulation under a 2–3 move.** For every closed curve `L` before the
move there is a curve `L'` after the move such that the 1-loop invariants have the same values, up to the sign. -/
theorem exists_triangulationValue_iff {A : Type*} [CommRing A] [DecidableEq K] {T : Triangulation n}
    {T' : Triangulation n'} (h : IsTwoThree T.gluing T'.gluing j j') {x : Fin n × Fin 3 → Aˣ}
    {x' : Fin n' × Fin 3 → Aˣ} (hx' : OneLoop.IsShape x')
    (hK : ∀ k q, x' (j' (.inl k), q) = x (j (.inl k), q))
    (ht : TwoThree (fun i q => x (j (.inr i), q)) fun l q => x' (j' (.inr l), q)) (L : Loop T.gluing) :
    ∃ L' : Loop T'.gluing, SameCurve j j' L.count L'.count ∧
      (Solves x (curveRow T L) ↔ Solves x' (curveRow T' L')) ∧ ∀ (I₀ : Fin n) (I₁ : Fin n') (v : A),
      TriangulationValue T x L I₀ v ↔ TriangulationValue T' x' L' I₁ v := by
  obtain ⟨L', hL⟩ := h.exists_loop T.wellFormed T'.wellFormed L
  exact ⟨L', hL, solves_curve_iff hx' hK ht hL, h.triangulationValue_iff hx' hK ht hL⟩

end IsTwoThree

end Curve

end OneLoopTorsion
