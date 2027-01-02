import BraidKnotOctonion.KauffmanStateBracket
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# Kauffman's bracket does not change under the third Reidemeister move

Three strands with the lower ends `p₁ p₂ p₃` and the upper ends `q₁ q₂ q₃` cross in the pattern
`σ₁σ₂σ₁` (`triangle`) or `σ₂σ₁σ₂` (`triangle'`), with three inner edges. `bracket_third_move`: the brackets
of the two diagrams agree if `A B = 1` and `d = -A² - B²`.

Each side has eight states. Removing the inner edges leaves one of five ways to join the six ends, and one
state on each side has a small circle. The two sums then have the same coefficients.

The diagram may be virtual, as in `BraidKnotOctonion.KauffmanStateBracket`.

-- Ref: [kauffman1987] Kauffman, "State models and the Jones polynomial"
-/

set_option autoImplicit false

namespace KauffmanStateBracket

universe u

variable {E : Type u} {R : Type*} [CommRing R]

/-- The joins of a diagram, in the diagram with three more edges. -/
def liftJoins₃ (J : List (E × E)) : List ((E ⊕ Fin 3) × (E ⊕ Fin 3)) :=
  J.map fun p => (Sum.inl p.1, Sum.inl p.2)

/-- The crossings of a diagram, in the diagram with three more edges. -/
def liftCrossing₃ (x : Crossing E) : Crossing (E ⊕ Fin 3) :=
  ⟨Sum.inl x.a, Sum.inl x.b, Sum.inl x.c, Sum.inl x.d⟩

theorem mem_liftJoins₃ {J : List (E × E)} {x y : E ⊕ Fin 3} :
    (x, y) ∈ liftJoins₃ J ↔ ∃ u v, (u, v) ∈ J ∧ x = Sum.inl u ∧ y = Sum.inl v := by
  rw [liftJoins₃, List.mem_map]
  constructor
  · rintro ⟨⟨u, v⟩, h, e⟩
    exact ⟨u, v, h, (congrArg Prod.fst e).symm, (congrArg Prod.snd e).symm⟩
  · rintro ⟨u, v, h, rfl, rfl⟩
    exact ⟨(u, v), h, rfl⟩

/-- Three new edges that are joined to the old edges `f 0`, `f 1`, `f 2` do not change the number of loops. -/
theorem loops_attach₃ {J L' : List (E × E)} {L : List ((E ⊕ Fin 3) × (E ⊕ Fin 3))} (f : Fin 3 → E)
    (h1 : ∀ x y, (x, y) ∈ L → Quot.mk (fun x y => (x, y) ∈ L' ++ J) (Sum.elim id f x) =
      Quot.mk _ (Sum.elim id f y))
    (h2 : ∀ x y, (x, y) ∈ L' → Quot.mk (fun x y => (x, y) ∈ L ++ liftJoins₃ J) (Sum.inl x) =
      Quot.mk _ (Sum.inl y))
    (h3 : ∀ i, Quot.mk (fun x y => (x, y) ∈ L ++ liftJoins₃ J) (Sum.inl (f i)) =
      Quot.mk _ (Sum.inr i)) :
    loops (L ++ liftJoins₃ J) = loops (L' ++ J) := by
  refine loops_eq (Sum.elim id f) Sum.inl ?_ ?_ ?_ fun _ => rfl
  · intro x y h
    rcases List.mem_append.1 h with h | h
    · exact h1 x y h
    · obtain ⟨a, b, h', rfl, rfl⟩ := mem_liftJoins₃.1 h
      exact Quot.sound (List.mem_append_right _ h')
  · intro x y h
    rcases List.mem_append.1 h with h | h
    · exact h2 x y h
    · exact Quot.sound (List.mem_append_right _ (mem_liftJoins₃.2 ⟨x, y, h, rfl, rfl⟩))
  · rintro (x | x)
    · rfl
    · exact h3 x

/-- Three new edges that form a circle give one more loop. -/
theorem loops_circle₃ [Finite E] {J L' : List (E × E)} {L : List ((E ⊕ Fin 3) × (E ⊕ Fin 3))}
    (h1 : ∀ x y, (x, y) ∈ L → Sum.elim (fun x => some (Quot.mk (fun x y => (x, y) ∈ L' ++ J) x))
      (fun _ => none) x = Sum.elim (fun x => some (Quot.mk _ x)) (fun _ => none) y)
    (h2 : ∀ x y, (x, y) ∈ L' → Quot.mk (fun x y => (x, y) ∈ L ++ liftJoins₃ J) (Sum.inl x) =
      Quot.mk _ (Sum.inl y))
    (h3 : ∀ i, Quot.mk (fun x y => (x, y) ∈ L ++ liftJoins₃ J) (Sum.inr 0) = Quot.mk _ (Sum.inr i)) :
    loops (L ++ liftJoins₃ J) = loops (L' ++ J) + 1 := by
  rw [loops, loops, ← Finite.card_option]
  refine Nat.card_congr
    { toFun := Quot.lift (Sum.elim (fun x => some (Quot.mk _ x)) fun _ => none) ?_
      invFun := fun o => o.elim (Quot.mk _ (Sum.inr 0))
        (Quot.lift (fun x => Quot.mk _ (Sum.inl x)) ?_)
      left_inv := ?_
      right_inv := ?_ }
  · intro x y h
    rcases List.mem_append.1 h with h | h
    · exact h1 x y h
    · obtain ⟨a, b, h', rfl, rfl⟩ := mem_liftJoins₃.1 h
      exact congrArg some (Quot.sound (List.mem_append_right _ h'))
  · intro x y h
    rcases List.mem_append.1 h with h | h
    · exact h2 x y h
    · exact Quot.sound (List.mem_append_right _ (mem_liftJoins₃.2 ⟨x, y, h, rfl, rfl⟩))
  · refine fun q => Quot.inductionOn q ?_
    rintro (x | x)
    · rfl
    · exact h3 x
  · rintro (_ | q)
    · rfl
    · exact Quot.inductionOn q fun x => rfl

/-- The bracket of a diagram with three more edges, if they change its value by the factor `c`. -/
theorem bracket_lift₃ (A B d c : R) (l : List (Crossing E))
    (L : List ((E ⊕ Fin 3) × (E ⊕ Fin 3))) (L' : List (E × E))
    (h : ∀ J, d ^ (loops (L ++ liftJoins₃ J) - 1) = c * d ^ (loops (L' ++ J) - 1))
    (J : List (E × E)) : bracket A B d ⟨l.map liftCrossing₃, L ++ liftJoins₃ J⟩ =
      c * bracket A B d ⟨l, L' ++ J⟩ := by
  have comm : ∀ {F : Type u} (l : List (Crossing F)) (K K' : List (F × F)),
      (∀ p, p ∈ K ↔ p ∈ K') → bracket A B d ⟨l, K⟩ = bracket A B d ⟨l, K'⟩ := fun l K K' hK => by
    simp only [bracket]
    refine Finset.sum_congr rfl fun s _ => ?_
    rw [loops_congr fun p => ?_]
    simp only [stateJoins, List.mem_append, hK]
  induction l generalizing J with
  | nil => rw [List.map_nil, bracket_nil, bracket_nil, h]
  | cons x l ih =>
    have e1 : ∀ b, bracket A B d ⟨l.map liftCrossing₃, (liftCrossing₃ x).smooth b ++
        (L ++ liftJoins₃ J)⟩ = c * bracket A B d ⟨l, x.smooth b ++ (L' ++ J)⟩ := fun b => by
      have e : (liftCrossing₃ x).smooth b = liftJoins₃ (x.smooth b) := by cases b <;> rfl
      rw [comm _ _ (L ++ liftJoins₃ (x.smooth b ++ J)) fun p => ?_, ih,
        comm _ (L' ++ (x.smooth b ++ J)) (x.smooth b ++ (L' ++ J)) fun p => ?_]
      · simp only [List.mem_append]; tauto
      · rw [e]; simp only [liftJoins₃, List.map_append, List.mem_append]; tauto
    rw [List.map_cons, bracket_cons, bracket_cons, e1, e1]
    ring

/-- The pattern `σ₁σ₂σ₁` on three strands. -/
def triangle (D : Diagram E) (p₁ p₂ p₃ q₁ q₂ q₃ : E) : Diagram (E ⊕ Fin 3) where
  crossings := ⟨Sum.inl p₁, Sum.inl p₂, Sum.inr 1, Sum.inr 0⟩ ::
    ⟨Sum.inr 1, Sum.inl p₃, Sum.inl q₃, Sum.inr 2⟩ ::
    ⟨Sum.inr 0, Sum.inr 2, Sum.inl q₂, Sum.inl q₁⟩ :: D.crossings.map liftCrossing₃
  joins := liftJoins₃ D.joins

/-- The pattern `σ₂σ₁σ₂` on three strands. -/
def triangle' (D : Diagram E) (p₁ p₂ p₃ q₁ q₂ q₃ : E) : Diagram (E ⊕ Fin 3) where
  crossings := ⟨Sum.inl p₂, Sum.inl p₃, Sum.inr 1, Sum.inr 0⟩ ::
    ⟨Sum.inl p₁, Sum.inr 0, Sum.inr 2, Sum.inl q₁⟩ ::
    ⟨Sum.inr 2, Sum.inr 1, Sum.inl q₃, Sum.inl q₂⟩ :: D.crossings.map liftCrossing₃
  joins := liftJoins₃ D.joins

/-- `m` takes the same value at the two ends of each join in `L`. -/
def Respects {F T : Type*} (m : F → T) (L : List (F × F)) : Prop := ∀ p ∈ L, m p.1 = m p.2

theorem respects_mk {F : Type*} (L K : List (F × F)) :
    Respects (Quot.mk fun x y => (x, y) ∈ L ++ K) L :=
  fun p hp => Quot.sound (List.mem_append_left _ (show (p.1, p.2) ∈ L from hp))

/-- The three old edges to which the new edges are joined. -/
def ends (a b c : E) : Fin 3 → E
  | 0 => a
  | 1 => b
  | 2 => c

/-- `loops_attach₃` with side conditions that are equations between values of a map. -/
theorem pow_attach₃ (d : R) (a b c : E) (L : List ((E ⊕ Fin 3) × (E ⊕ Fin 3)))
    (L' : List (E × E))
    (h1 : ∀ (T : Type u) (m : E → T), Respects m L' → Respects (m ∘ Sum.elim id (ends a b c)) L)
    (h2 : ∀ (T : Type u) (m : E ⊕ Fin 3 → T), Respects m L → Respects (m ∘ Sum.inl) L' ∧
      m (Sum.inl a) = m (Sum.inr 0) ∧ m (Sum.inl b) = m (Sum.inr 1) ∧
        m (Sum.inl c) = m (Sum.inr 2)) (J : List (E × E)) :
    d ^ (loops (L ++ liftJoins₃ J) - 1) = 1 * d ^ (loops (L' ++ J) - 1) := by
  obtain ⟨h, h3, h4, h5⟩ := h2 _ _ (respects_mk L (liftJoins₃ J))
  rw [one_mul, loops_attach₃ (ends a b c) (fun x y h => h1 _ _ (respects_mk L' J) (x, y) h)
    (fun x y hx => h (x, y) hx) fun i => by fin_cases i; exacts [h3, h4, h5]]

/-- `loops_circle₃` with side conditions that are equations between values of a map. -/
theorem pow_circle₃ [Finite E] [Nonempty E] (d : R) (L : List ((E ⊕ Fin 3) × (E ⊕ Fin 3)))
    (L' : List (E × E))
    (h1 : ∀ (T : Type u) (m : E → T), Respects m L' →
      Respects (Sum.elim (fun x => some (m x)) fun _ => none) L)
    (h2 : ∀ (T : Type u) (m : E ⊕ Fin 3 → T), Respects m L → Respects (m ∘ Sum.inl) L' ∧
      m (Sum.inr 0) = m (Sum.inr 1) ∧ m (Sum.inr 0) = m (Sum.inr 2))
    (J : List (E × E)) :
    d ^ (loops (L ++ liftJoins₃ J) - 1) = d * d ^ (loops (L' ++ J) - 1) := by
  have : Nonempty (Quot fun x y => (x, y) ∈ L' ++ J) := ‹Nonempty E›.map (Quot.mk _)
  have hn : 0 < loops (L' ++ J) := Nat.card_pos
  obtain ⟨h, h3, h4⟩ := h2 _ _ (respects_mk L (liftJoins₃ J))
  rw [loops_circle₃ (fun x y hx => h1 _ _ (respects_mk L' J) (x, y) hx) (fun x y hx => h (x, y) hx)
    (fun i => by fin_cases i; exacts [rfl, h3, h4]), Nat.add_sub_cancel, ← pow_succ',
    Nat.sub_add_cancel hn]

/-- Closes the first side condition of `pow_attach₃` for explicit lists of joins. -/
local macro "attach1" : tactic => `(tactic| (
    intro T m h
    simp only [Respects, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true,
      and_true, Function.comp, Sum.elim_inl, Sum.elim_inr, id, ends] at h ⊢
    grind))

/-- Closes the second side condition of `pow_attach₃` and that of `pow_circle₃`. -/
local macro "attach2" : tactic => `(tactic| (
    intro T m h
    simp only [Respects, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true,
      and_true, Function.comp, Fin.forall_fin_succ, IsEmpty.forall_iff] at h ⊢
    grind))

/-- The sum over the eight states of `σ₁σ₂σ₁`. -/
theorem bracket_triangle [Finite E] (A B d : R) (D : Diagram E) (p₁ p₂ p₃ q₁ q₂ q₃ : E) :
    bracket A B d (triangle D p₁ p₂ p₃ q₁ q₂ q₃) =
      B ^ 3 * bracket A B d ⟨D.crossings, [(p₁, q₁), (p₂, q₂), (p₃, q₃)] ++ D.joins⟩ +
        (2 * A * B ^ 2 + A ^ 2 * B * d + A ^ 3) * bracket A B d ⟨D.crossings, [(p₁, p₂), (q₁, q₂), (p₃, q₃)] ++ D.joins⟩ +
        A * B ^ 2 * bracket A B d ⟨D.crossings, [(p₁, q₁), (p₂, p₃), (q₂, q₃)] ++ D.joins⟩ +
        A ^ 2 * B * (bracket A B d ⟨D.crossings, [(p₁, p₂), (p₃, q₁), (q₂, q₃)] ++ D.joins⟩ +
          bracket A B d ⟨D.crossings, [(p₁, q₃), (p₂, p₃), (q₁, q₂)] ++ D.joins⟩) := by
  have : Nonempty E := ⟨p₁⟩
  have h111 := bracket_lift₃ A B d 1 D.crossings
    [(Sum.inr 0, Sum.inr 2), (Sum.inl q₂, Sum.inl q₁), (Sum.inr 1, Sum.inl p₃), (Sum.inl q₃, Sum.inr 2), (Sum.inl p₁, Sum.inl p₂), (Sum.inr 1, Sum.inr 0)]
    [(p₁, p₂), (q₁, q₂), (p₃, q₃)] (pow_attach₃ d p₃ p₃ p₃ _ _ (by attach1) (by attach2)) D.joins
  have h110 := bracket_lift₃ A B d 1 D.crossings
    [(Sum.inr 2, Sum.inl q₂), (Sum.inl q₁, Sum.inr 0), (Sum.inr 1, Sum.inl p₃), (Sum.inl q₃, Sum.inr 2), (Sum.inl p₁, Sum.inl p₂), (Sum.inr 1, Sum.inr 0)]
    [(p₁, p₂), (p₃, q₁), (q₂, q₃)] (pow_attach₃ d q₁ p₃ q₃ _ _ (by attach1) (by attach2)) D.joins
  have h101 := bracket_lift₃ A B d d D.crossings
    [(Sum.inr 0, Sum.inr 2), (Sum.inl q₂, Sum.inl q₁), (Sum.inl p₃, Sum.inl q₃), (Sum.inr 2, Sum.inr 1), (Sum.inl p₁, Sum.inl p₂), (Sum.inr 1, Sum.inr 0)]
    [(p₁, p₂), (q₁, q₂), (p₃, q₃)] (pow_circle₃ d _ _ (by attach1) (by attach2)) D.joins
  have h100 := bracket_lift₃ A B d 1 D.crossings
    [(Sum.inr 2, Sum.inl q₂), (Sum.inl q₁, Sum.inr 0), (Sum.inl p₃, Sum.inl q₃), (Sum.inr 2, Sum.inr 1), (Sum.inl p₁, Sum.inl p₂), (Sum.inr 1, Sum.inr 0)]
    [(p₁, p₂), (q₁, q₂), (p₃, q₃)] (pow_attach₃ d q₁ q₁ q₁ _ _ (by attach1) (by attach2)) D.joins
  have h011 := bracket_lift₃ A B d 1 D.crossings
    [(Sum.inr 0, Sum.inr 2), (Sum.inl q₂, Sum.inl q₁), (Sum.inr 1, Sum.inl p₃), (Sum.inl q₃, Sum.inr 2), (Sum.inl p₂, Sum.inr 1), (Sum.inr 0, Sum.inl p₁)]
    [(p₁, q₃), (p₂, p₃), (q₁, q₂)] (pow_attach₃ d p₁ p₂ q₃ _ _ (by attach1) (by attach2)) D.joins
  have h010 := bracket_lift₃ A B d 1 D.crossings
    [(Sum.inr 2, Sum.inl q₂), (Sum.inl q₁, Sum.inr 0), (Sum.inr 1, Sum.inl p₃), (Sum.inl q₃, Sum.inr 2), (Sum.inl p₂, Sum.inr 1), (Sum.inr 0, Sum.inl p₁)]
    [(p₁, q₁), (p₂, p₃), (q₂, q₃)] (pow_attach₃ d p₁ p₂ q₃ _ _ (by attach1) (by attach2)) D.joins
  have h001 := bracket_lift₃ A B d 1 D.crossings
    [(Sum.inr 0, Sum.inr 2), (Sum.inl q₂, Sum.inl q₁), (Sum.inl p₃, Sum.inl q₃), (Sum.inr 2, Sum.inr 1), (Sum.inl p₂, Sum.inr 1), (Sum.inr 0, Sum.inl p₁)]
    [(p₁, p₂), (q₁, q₂), (p₃, q₃)] (pow_attach₃ d p₁ p₂ p₂ _ _ (by attach1) (by attach2)) D.joins
  have h000 := bracket_lift₃ A B d 1 D.crossings
    [(Sum.inr 2, Sum.inl q₂), (Sum.inl q₁, Sum.inr 0), (Sum.inl p₃, Sum.inl q₃), (Sum.inr 2, Sum.inr 1), (Sum.inl p₂, Sum.inr 1), (Sum.inr 0, Sum.inl p₁)]
    [(p₁, q₁), (p₂, q₂), (p₃, q₃)] (pow_attach₃ d p₁ p₂ q₂ _ _ (by attach1) (by attach2)) D.joins
  rw [triangle]
  simp only [bracket_cons]
  simp only [Crossing.smooth, List.cons_append, List.nil_append] at *
  rw [h111, h110, h101, h100, h011, h010, h001, h000]
  ring

/-- The sum over the eight states of `σ₂σ₁σ₂`. -/
theorem bracket_triangle' [Finite E] (A B d : R) (D : Diagram E) (p₁ p₂ p₃ q₁ q₂ q₃ : E) :
    bracket A B d (triangle' D p₁ p₂ p₃ q₁ q₂ q₃) =
      B ^ 3 * bracket A B d ⟨D.crossings, [(p₁, q₁), (p₂, q₂), (p₃, q₃)] ++ D.joins⟩ +
        (2 * A * B ^ 2 + A ^ 2 * B * d + A ^ 3) * bracket A B d ⟨D.crossings, [(p₁, q₁), (p₂, p₃), (q₂, q₃)] ++ D.joins⟩ +
        A * B ^ 2 * bracket A B d ⟨D.crossings, [(p₁, p₂), (q₁, q₂), (p₃, q₃)] ++ D.joins⟩ +
        A ^ 2 * B * (bracket A B d ⟨D.crossings, [(p₁, p₂), (p₃, q₁), (q₂, q₃)] ++ D.joins⟩ +
          bracket A B d ⟨D.crossings, [(p₁, q₃), (p₂, p₃), (q₁, q₂)] ++ D.joins⟩) := by
  have : Nonempty E := ⟨p₁⟩
  have h111 := bracket_lift₃ A B d 1 D.crossings
    [(Sum.inr 2, Sum.inr 1), (Sum.inl q₃, Sum.inl q₂), (Sum.inl p₁, Sum.inr 0), (Sum.inr 2, Sum.inl q₁), (Sum.inl p₂, Sum.inl p₃), (Sum.inr 1, Sum.inr 0)]
    [(p₁, q₁), (p₂, p₃), (q₂, q₃)] (pow_attach₃ d p₁ p₁ p₁ _ _ (by attach1) (by attach2)) D.joins
  have h110 := bracket_lift₃ A B d 1 D.crossings
    [(Sum.inr 1, Sum.inl q₃), (Sum.inl q₂, Sum.inr 2), (Sum.inl p₁, Sum.inr 0), (Sum.inr 2, Sum.inl q₁), (Sum.inl p₂, Sum.inl p₃), (Sum.inr 1, Sum.inr 0)]
    [(p₁, q₃), (p₂, p₃), (q₁, q₂)] (pow_attach₃ d p₁ p₁ q₁ _ _ (by attach1) (by attach2)) D.joins
  have h101 := bracket_lift₃ A B d d D.crossings
    [(Sum.inr 2, Sum.inr 1), (Sum.inl q₃, Sum.inl q₂), (Sum.inr 0, Sum.inr 2), (Sum.inl q₁, Sum.inl p₁), (Sum.inl p₂, Sum.inl p₃), (Sum.inr 1, Sum.inr 0)]
    [(p₁, q₁), (p₂, p₃), (q₂, q₃)] (pow_circle₃ d _ _ (by attach1) (by attach2)) D.joins
  have h100 := bracket_lift₃ A B d 1 D.crossings
    [(Sum.inr 1, Sum.inl q₃), (Sum.inl q₂, Sum.inr 2), (Sum.inr 0, Sum.inr 2), (Sum.inl q₁, Sum.inl p₁), (Sum.inl p₂, Sum.inl p₃), (Sum.inr 1, Sum.inr 0)]
    [(p₁, q₁), (p₂, p₃), (q₂, q₃)] (pow_attach₃ d q₂ q₂ q₂ _ _ (by attach1) (by attach2)) D.joins
  have h011 := bracket_lift₃ A B d 1 D.crossings
    [(Sum.inr 2, Sum.inr 1), (Sum.inl q₃, Sum.inl q₂), (Sum.inl p₁, Sum.inr 0), (Sum.inr 2, Sum.inl q₁), (Sum.inl p₃, Sum.inr 1), (Sum.inr 0, Sum.inl p₂)]
    [(p₁, p₂), (p₃, q₁), (q₂, q₃)] (pow_attach₃ d p₁ p₃ p₃ _ _ (by attach1) (by attach2)) D.joins
  have h010 := bracket_lift₃ A B d 1 D.crossings
    [(Sum.inr 1, Sum.inl q₃), (Sum.inl q₂, Sum.inr 2), (Sum.inl p₁, Sum.inr 0), (Sum.inr 2, Sum.inl q₁), (Sum.inl p₃, Sum.inr 1), (Sum.inr 0, Sum.inl p₂)]
    [(p₁, p₂), (q₁, q₂), (p₃, q₃)] (pow_attach₃ d p₂ p₃ q₁ _ _ (by attach1) (by attach2)) D.joins
  have h001 := bracket_lift₃ A B d 1 D.crossings
    [(Sum.inr 2, Sum.inr 1), (Sum.inl q₃, Sum.inl q₂), (Sum.inr 0, Sum.inr 2), (Sum.inl q₁, Sum.inl p₁), (Sum.inl p₃, Sum.inr 1), (Sum.inr 0, Sum.inl p₂)]
    [(p₁, q₁), (p₂, p₃), (q₂, q₃)] (pow_attach₃ d p₂ p₂ p₂ _ _ (by attach1) (by attach2)) D.joins
  have h000 := bracket_lift₃ A B d 1 D.crossings
    [(Sum.inr 1, Sum.inl q₃), (Sum.inl q₂, Sum.inr 2), (Sum.inr 0, Sum.inr 2), (Sum.inl q₁, Sum.inl p₁), (Sum.inl p₃, Sum.inr 1), (Sum.inr 0, Sum.inl p₂)]
    [(p₁, q₁), (p₂, q₂), (p₃, q₃)] (pow_attach₃ d p₂ p₃ p₂ _ _ (by attach1) (by attach2)) D.joins
  rw [triangle']
  simp only [bracket_cons]
  simp only [Crossing.smooth, List.cons_append, List.nil_append] at *
  rw [h111, h110, h101, h100, h011, h010, h001, h000]
  ring

/-- **The third Reidemeister move.** -/
theorem bracket_third_move [Finite E] (A B d : R) (h : A * B = 1) (hd : d = -A ^ 2 - B ^ 2)
    (D : Diagram E) (p₁ p₂ p₃ q₁ q₂ q₃ : E) :
    bracket A B d (triangle D p₁ p₂ p₃ q₁ q₂ q₃) = bracket A B d (triangle' D p₁ p₂ p₃ q₁ q₂ q₃) := by
  have e : 2 * A * B ^ 2 + A ^ 2 * B * d + A ^ 3 = A * B ^ 2 := by
    rw [hd]; linear_combination (-(A ^ 3) - A * B ^ 2) * h
  rw [bracket_triangle, bracket_triangle', e]
  ring

end KauffmanStateBracket
