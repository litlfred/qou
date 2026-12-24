import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Data.Finite.Card
import Mathlib.Tactic.Ring

/-!
# The state sum of Kauffman's bracket, and Lemma 2.3 of "State models and the Jones polynomial"

An unoriented link diagram is given by the set `E` of its edges, the list of its crossings, and a
list of joins. A crossing has its four edges `a, b, c, d` in cyclic order; its `A`-smoothing joins
`a` to `b` and `c` to `d`, and its `B`-smoothing joins `b` to `c` and `d` to `a`. A join `(x, y)`
says that the edges `x` and `y` are parts of the same strand. An edge that is in no crossing and no
join is a free circle.

A state chooses a smoothing at each crossing. Its loops are the classes of edges under the joins.
The bracket is the sum over the states of `A ^ i * B ^ j * d ^ (number of loops - 1)`, where `i`
and `j` are the numbers of `A`- and `B`-smoothings. Here `A`, `B` and `d` are any three elements of
a commutative ring.

* `bracket_cons`: `⟨crossing⟩ = A ⟨A-smoothing⟩ + B ⟨B-smoothing⟩`.
* `kauffman_lemma_2_3`: the formula for a bigon of two crossings with the same strand on top, and
  the invariance under the second Reidemeister move if `A B = 1` and `d = - A² - B²`.

The diagram may be virtual: the planar embedding is not used, as in the proof of the source.

-- Ref: [kauffman1987] Kauffman, "State models and the Jones polynomial", Lemma 2.3
-/

set_option autoImplicit false

namespace KauffmanStateBracket

/-- A crossing, by its four edges in cyclic order. The `A`-smoothing joins `a` to `b` and `c` to
`d`. -/
structure Crossing (E : Type*) where
  /-- The first edge. -/
  a : E
  /-- The second edge. -/
  b : E
  /-- The third edge. -/
  c : E
  /-- The fourth edge. -/
  d : E

/-- An unoriented link diagram with the set `E` of edges. -/
structure Diagram (E : Type*) where
  /-- The crossings. -/
  crossings : List (Crossing E)
  /-- The joins: pairs of edges that are parts of the same strand. -/
  joins : List (E × E)

variable {E F R : Type*} [CommRing R]

/-- The two joins of a smoothing; `true` is the `A`-smoothing. -/
def Crossing.smooth (x : Crossing E) : Bool → List (E × E)
  | true => [(x.a, x.b), (x.c, x.d)]
  | false => [(x.b, x.c), (x.d, x.a)]

/-- The number of loops: the number of classes of edges under the joins. -/
noncomputable def loops (J : List (E × E)) : ℕ := Nat.card (Quot fun x y => (x, y) ∈ J)

/-- The joins of a state: a choice of a smoothing at each crossing. -/
def stateJoins (D : Diagram E) (s : Fin D.crossings.length → Bool) : List (E × E) :=
  (List.ofFn fun i => (D.crossings.get i).smooth (s i)).flatten ++ D.joins

/-- **Kauffman's bracket**, as a sum over the states. -/
noncomputable def bracket (A B d : R) (D : Diagram E) : R :=
  ∑ s : Fin D.crossings.length → Bool,
    (∏ i, if s i then A else B) * d ^ (loops (stateJoins D s) - 1)

theorem loops_congr {J J' : List (E × E)} (h : ∀ p, p ∈ J ↔ p ∈ J') : loops J = loops J' := by
  have : (fun x y => (x, y) ∈ J) = fun x y => (x, y) ∈ J' :=
    funext fun x => funext fun y => propext (h _)
  rw [loops, loops, this]

/-- **The rule for a crossing.** -/
theorem bracket_cons (A B d : R) (x : Crossing E) (l : List (Crossing E)) (J : List (E × E)) :
    bracket A B d ⟨x :: l, J⟩ = A * bracket A B d ⟨l, x.smooth true ++ J⟩ +
      B * bracket A B d ⟨l, x.smooth false ++ J⟩ := by
  have key : ∀ b (s : Fin l.length → Bool), loops (stateJoins ⟨x :: l, J⟩ (Fin.cons b s)) =
      loops (stateJoins ⟨l, x.smooth b ++ J⟩ s) := fun b s => loops_congr fun p => by
    simp only [stateJoins, List.length_cons, List.ofFn_succ, List.flatten_cons, List.mem_append,
      Fin.cons_zero, Fin.cons_succ, List.get_cons_zero]
    tauto
  rw [bracket]
  refine ((Fin.consEquiv fun _ : Fin (l.length + 1) => Bool).sum_comp fun s =>
    (∏ i : Fin (l.length + 1), if s i then A else B) *
      d ^ (loops (stateJoins ⟨x :: l, J⟩ s) - 1)).symm.trans ?_
  rw [bracket, bracket, Fintype.sum_prod_type, Fintype.sum_bool, Finset.mul_sum, Finset.mul_sum]
  congr 1 <;> refine Finset.sum_congr rfl fun s _ => ?_
  · change (∏ i : Fin (l.length + 1), if (Fin.cons true s : Fin (l.length + 1) → Bool) i then A
      else B) * d ^ (loops (stateJoins ⟨x :: l, J⟩ (Fin.cons true s)) - 1) = _
    rw [key, Fin.prod_univ_succ]
    simp only [Fin.cons_zero, Fin.cons_succ, if_true, mul_assoc]
  · change (∏ i : Fin (l.length + 1), if (Fin.cons false s : Fin (l.length + 1) → Bool) i then A
      else B) * d ^ (loops (stateJoins ⟨x :: l, J⟩ (Fin.cons false s)) - 1) = _
    rw [key, Fin.prod_univ_succ]
    simp only [Fin.cons_zero, Fin.cons_succ, mul_assoc]
    rfl

theorem bracket_nil (A B d : R) (J : List (E × E)) :
    bracket A B d ⟨[], J⟩ = d ^ (loops J - 1) := by
  have : Unique (Fin (Diagram.mk ([] : List (Crossing E)) J).crossings.length → Bool) :=
    inferInstanceAs (Unique (Fin 0 → Bool))
  rw [bracket, Fintype.sum_unique]
  have h : (∏ i : Fin 0, if (default : Fin 0 → Bool) i then A else B) = 1 := rfl
  change (∏ i : Fin 0, if (default : Fin 0 → Bool) i then A else B) * _ = _
  rw [h, one_mul]
  rfl

/-! ### Counting loops -/

/-- A map of edges that has an inverse up to joins does not change the number of loops. -/
theorem loops_eq {J : List (E × E)} {K : List (F × F)} (f : E → F) (g : F → E)
    (hf : ∀ x y, (x, y) ∈ J → Quot.mk (fun x y => (x, y) ∈ K) (f x) = Quot.mk _ (f y))
    (hg : ∀ x y, (x, y) ∈ K → Quot.mk (fun x y => (x, y) ∈ J) (g x) = Quot.mk _ (g y))
    (hfg : ∀ x, Quot.mk (fun x y => (x, y) ∈ J) (g (f x)) = Quot.mk _ x)
    (hgf : ∀ y, Quot.mk (fun x y => (x, y) ∈ K) (f (g y)) = Quot.mk _ y) : loops J = loops K :=
  Nat.card_congr
    { toFun := Quot.lift (fun x => Quot.mk _ (f x)) hf
      invFun := Quot.lift (fun y => Quot.mk _ (g y)) hg
      left_inv := fun q => Quot.inductionOn q hfg
      right_inv := fun q => Quot.inductionOn q hgf }

/-- The joins of a diagram with the edges `E`, in the diagram with two more edges. -/
def liftJoins (J : List (E × E)) : List ((E ⊕ Bool) × (E ⊕ Bool)) :=
  J.map fun p => (Sum.inl p.1, Sum.inl p.2)

theorem mem_liftJoins {J : List (E × E)} {x y : E ⊕ Bool} :
    (x, y) ∈ liftJoins J ↔ ∃ u v, (u, v) ∈ J ∧ x = Sum.inl u ∧ y = Sum.inl v := by
  rw [liftJoins, List.mem_map]
  constructor
  · rintro ⟨⟨u, v⟩, h, e⟩
    exact ⟨u, v, h, (congrArg Prod.fst e).symm, (congrArg Prod.snd e).symm⟩
  · rintro ⟨u, v, h, rfl, rfl⟩
    exact ⟨(u, v), h, rfl⟩

/-- Two new edges that are joined to old edges `u` and `v` do not change the number of loops. The
list `L` has the joins that contain a new edge or are new, and `L'` those that remain. -/
theorem loops_attach {J L' : List (E × E)} {L : List ((E ⊕ Bool) × (E ⊕ Bool))} (u v : E)
    (h1 : ∀ x y, (x, y) ∈ L → Quot.mk (fun x y => (x, y) ∈ L' ++ J) (Sum.elim id (cond · u v) x) =
      Quot.mk _ (Sum.elim id (cond · u v) y))
    (h2 : ∀ x y, (x, y) ∈ L' → Quot.mk (fun x y => (x, y) ∈ L ++ liftJoins J) (Sum.inl x) =
      Quot.mk _ (Sum.inl y))
    (h3 : Quot.mk (fun x y => (x, y) ∈ L ++ liftJoins J) (Sum.inl u) = Quot.mk _ (Sum.inr true))
    (h4 : Quot.mk (fun x y => (x, y) ∈ L ++ liftJoins J) (Sum.inl v) = Quot.mk _ (Sum.inr false)) :
    loops (L ++ liftJoins J) = loops (L' ++ J) := by
  refine loops_eq (Sum.elim id (cond · u v)) Sum.inl ?_ ?_ ?_ fun _ => rfl
  · intro x y h
    rcases List.mem_append.1 h with h | h
    · exact h1 x y h
    · obtain ⟨a, b, h', rfl, rfl⟩ := mem_liftJoins.1 h
      exact Quot.sound (List.mem_append_right _ h')
  · intro x y h
    rcases List.mem_append.1 h with h | h
    · exact h2 x y h
    · exact Quot.sound (List.mem_append_right _ (mem_liftJoins.2 ⟨x, y, h, rfl, rfl⟩))
  · rintro (x | x)
    · rfl
    · cases x
      · exact h4
      · exact h3

/-- Two new edges that are joined to each other give one more loop. -/
theorem loops_circle [Finite E] (J : List (E × E)) :
    loops ((Sum.inr false, Sum.inr true) :: liftJoins J) = loops J + 1 := by
  rw [loops, loops, ← Finite.card_option]
  refine Nat.card_congr
    { toFun := Quot.lift (Sum.elim (fun x => some (Quot.mk _ x)) fun _ => none) ?_
      invFun := fun o => o.elim (Quot.mk _ (Sum.inr true))
        (Quot.lift (fun x => Quot.mk _ (Sum.inl x)) ?_)
      left_inv := ?_
      right_inv := ?_ }
  · intro x y h
    rcases List.mem_cons.1 h with h | h
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
      rfl
    · obtain ⟨a, b, h', rfl, rfl⟩ := mem_liftJoins.1 h
      exact congrArg some (Quot.sound h')
  · intro x y h
    exact Quot.sound (List.mem_cons_of_mem _ (mem_liftJoins.2 ⟨x, y, h, rfl, rfl⟩))
  · refine fun q => Quot.inductionOn q ?_
    rintro (x | x)
    · rfl
    · cases x
      · exact (Quot.sound List.mem_cons_self).symm
      · rfl
  · rintro (_ | q)
    · rfl
    · exact Quot.inductionOn q fun x => rfl

/-! ### The bigon -/

/-- The crossings of a diagram with the edges `E`, in the diagram with two more edges. -/
def liftCrossing (x : Crossing E) : Crossing (E ⊕ Bool) :=
  ⟨Sum.inl x.a, Sum.inl x.b, Sum.inl x.c, Sum.inl x.d⟩

theorem liftCrossing_smooth (x : Crossing E) (b : Bool) :
    (liftCrossing x).smooth b = liftJoins (x.smooth b) := by
  cases b <;> rfl

/-- **The bigon.** The four ends are `p` (top left), `q` (top right), `r` (bottom left) and `s`
(bottom right). The left side of the bigon is the new edge `true` and the right side is `false`.
The strand from `p` to `r` passes over at both crossings, on the right side of the bigon. So the
`A`-smoothing of the upper crossing is horizontal, and that of the lower crossing is vertical. -/
def bigon (D : Diagram E) (p q r s : E) : Diagram (E ⊕ Bool) where
  crossings := ⟨Sum.inl p, Sum.inl q, Sum.inr false, Sum.inr true⟩ ::
    ⟨Sum.inr true, Sum.inl r, Sum.inl s, Sum.inr false⟩ :: D.crossings.map liftCrossing
  joins := liftJoins D.joins

/-- The diagram with the two joins `(u, v)` and `(u', v')` in place of the bigon. -/
def withJoins (D : Diagram E) (u v u' v' : E) : Diagram E :=
  ⟨D.crossings, (u, v) :: (u', v') :: D.joins⟩

/-- The bracket of a diagram with two more edges, if they do not change the number of loops. -/
theorem bracket_lift (A B d c : R) (l : List (Crossing E)) (L : List ((E ⊕ Bool) × (E ⊕ Bool)))
    (L' : List (E × E))
    (h : ∀ J, d ^ (loops (L ++ liftJoins J) - 1) = c * d ^ (loops (L' ++ J) - 1))
    (J : List (E × E)) : bracket A B d ⟨l.map liftCrossing, L ++ liftJoins J⟩ =
      c * bracket A B d ⟨l, L' ++ J⟩ := by
  induction l generalizing J with
  | nil => rw [List.map_nil, bracket_nil, bracket_nil, h]
  | cons x l ih =>
    have e1 : ∀ b, bracket A B d ⟨l.map liftCrossing, (liftCrossing x).smooth b ++
        (L ++ liftJoins J)⟩ = bracket A B d ⟨l.map liftCrossing,
          L ++ liftJoins (x.smooth b ++ J)⟩ := fun b => by
        simp only [bracket]
        refine Finset.sum_congr rfl fun s _ => ?_
        rw [loops_congr fun p => ?_]
        simp only [stateJoins, liftCrossing_smooth, liftJoins, List.map_append, List.mem_append]
        tauto
    have e2 : ∀ b, bracket A B d ⟨l, x.smooth b ++ (L' ++ J)⟩ =
        bracket A B d ⟨l, L' ++ (x.smooth b ++ J)⟩ := fun b => by
      simp only [bracket]
      refine Finset.sum_congr rfl fun s _ => ?_
      rw [loops_congr fun p => ?_]
      simp only [stateJoins, List.mem_append]
      tauto
    rw [List.map_cons, bracket_cons, bracket_cons, e1, e1, e2, e2, ih, ih]
    ring

section States

variable (J : List (E × E)) (p q r s : E)

/-- Horizontal above, vertical below. -/
theorem loops_horizontal_vertical : loops ([(Sum.inr true, Sum.inl r), (Sum.inl s, Sum.inr false),
    (Sum.inl p, Sum.inl q), (Sum.inr false, Sum.inr true)] ++ liftJoins J) =
      loops ([(p, q), (r, s)] ++ J) := by
  refine loops_attach r s (fun x y h => ?_) (fun x y h => ?_) (Quot.sound (by simp)).symm
    (Quot.sound (by simp))
  · simp only [List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · rfl
    · rfl
    · exact Quot.sound (by simp)
    · exact (Quot.sound (by simp)).symm
  · simp only [List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact Quot.sound (by simp)
    · have h1 := Quot.sound (r := fun x' y' => (x', y') ∈ [(Sum.inr true, Sum.inl x),
        (Sum.inl y, Sum.inr false), (Sum.inl p, Sum.inl q), (Sum.inr false, Sum.inr true)] ++
          liftJoins J) (a := Sum.inr true) (b := Sum.inl x) (by simp)
      exact h1.symm.trans ((Quot.sound (a := Sum.inr false) (by simp)).symm.trans
        (Quot.sound (by simp)).symm)

/-- Vertical above, horizontal below. -/
theorem loops_vertical_horizontal : loops ([(Sum.inl r, Sum.inl s), (Sum.inr false, Sum.inr true),
    (Sum.inl q, Sum.inr false), (Sum.inr true, Sum.inl p)] ++ liftJoins J) =
      loops ([(p, q), (r, s)] ++ J) := by
  refine loops_attach p q (fun x y h => ?_) (fun x y h => ?_) (Quot.sound (by simp)).symm
    (Quot.sound (by simp))
  · simp only [List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact Quot.sound (by simp)
    · exact (Quot.sound (by simp)).symm
    · rfl
    · rfl
  · simp only [List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · have h1 := Quot.sound (r := fun x' y' => (x', y') ∈ [(Sum.inl r, Sum.inl s),
        (Sum.inr false, Sum.inr true), (Sum.inl y, Sum.inr false), (Sum.inr true, Sum.inl x)] ++
          liftJoins J) (a := Sum.inr true) (b := Sum.inl x) (by simp)
      exact h1.symm.trans ((Quot.sound (a := Sum.inr false) (by simp)).symm.trans
        (Quot.sound (by simp)).symm)
    · exact Quot.sound (by simp)

/-- Vertical above and below. -/
theorem loops_vertical : loops ([(Sum.inr true, Sum.inl r), (Sum.inl s, Sum.inr false),
    (Sum.inl q, Sum.inr false), (Sum.inr true, Sum.inl p)] ++ liftJoins J) =
      loops ([(p, r), (q, s)] ++ J) := by
  refine loops_attach p q (fun x y h => ?_) (fun x y h => ?_) (Quot.sound (by simp)).symm
    (Quot.sound (by simp))
  · simp only [List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact Quot.sound (by simp)
    · exact (Quot.sound (by simp)).symm
    · rfl
    · rfl
  · simp only [List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · have h1 := Quot.sound (r := fun x' y' => (x', y') ∈ [(Sum.inr true, Sum.inl y),
        (Sum.inl s, Sum.inr false), (Sum.inl q, Sum.inr false), (Sum.inr true, Sum.inl x)] ++
          liftJoins J) (a := Sum.inr true) (b := Sum.inl x) (by simp)
      exact h1.symm.trans (Quot.sound (by simp))
    · have h1 := Quot.sound (r := fun x' y' => (x', y') ∈ [(Sum.inr true, Sum.inl r),
        (Sum.inl y, Sum.inr false), (Sum.inl x, Sum.inr false), (Sum.inr true, Sum.inl p)] ++
          liftJoins J) (a := Sum.inl x) (b := Sum.inr false) (by simp)
      exact h1.trans (Quot.sound (by simp)).symm

/-- Horizontal above and below: the bigon becomes a circle. -/
theorem loops_horizontal [Finite E] : loops ([(Sum.inl r, Sum.inl s), (Sum.inr false,
    Sum.inr true),
    (Sum.inl p, Sum.inl q), (Sum.inr false, Sum.inr true)] ++ liftJoins J) =
      loops ([(p, q), (r, s)] ++ J) + 1 := by
  rw [← loops_circle]
  refine loops_congr fun x => ?_
  simp only [liftJoins, List.map_append, List.map_cons, List.map_nil, List.mem_append,
    List.mem_cons, List.not_mem_nil, or_false]
  tauto

end States

/-- **Kauffman, Lemma 2.3.** Let a diagram have a bigon of two crossings with the same strand on
top. Let `⟨)(⟩` be the bracket of the diagram with two vertical strands in place of the bigon, and
`⟨≍⟩` that with two horizontal strands. Then
`⟨bigon⟩ = A B ⟨)(⟩ + (A B d + A² + B²) ⟨≍⟩`.
So the bracket does not change under the second Reidemeister move if `A B = 1` and `d = -A² - B²`.

`A`, `B` and `d` are in any commutative ring.

Cited result: 1-s20-0040938387900097-main#lemma:2.3 -/
theorem kauffman_lemma_2_3 [Finite E] (A B d : R) (D : Diagram E) (p q r s : E) :
    bracket A B d (bigon D p q r s) = A * B * bracket A B d (withJoins D p r q s) +
        (A * B * d + A ^ 2 + B ^ 2) * bracket A B d (withJoins D p q r s) ∧
      (A * B = 1 → d = -A ^ 2 - B ^ 2 →
        bracket A B d (bigon D p q r s) = bracket A B d (withJoins D p r q s)) := by
  have main : bracket A B d (bigon D p q r s) = A * B * bracket A B d (withJoins D p r q s) +
      (A * B * d + A ^ 2 + B ^ 2) * bracket A B d (withJoins D p q r s) := by
    have h1 := bracket_lift A B d 1 D.crossings _ [(p, q), (r, s)]
      (fun J => by rw [one_mul, loops_horizontal_vertical J p q r s]) D.joins
    have h2 := bracket_lift A B d 1 D.crossings _ [(p, q), (r, s)]
      (fun J => by rw [one_mul, loops_vertical_horizontal J p q r s]) D.joins
    have h3 := bracket_lift A B d 1 D.crossings _ [(p, r), (q, s)]
      (fun J => by rw [one_mul, loops_vertical J p q r s]) D.joins
    have h4 := bracket_lift A B d d D.crossings _ [(p, q), (r, s)] (fun J => by
      have : Nonempty (Quot fun x y => (x, y) ∈ [(p, q), (r, s)] ++ J) := ⟨Quot.mk _ p⟩
      have hn : 0 < loops ([(p, q), (r, s)] ++ J) := Nat.card_pos
      obtain ⟨n, hn⟩ : ∃ n, loops ([(p, q), (r, s)] ++ J) = n + 1 :=
        ⟨loops ([(p, q), (r, s)] ++ J) - 1, by omega⟩
      rw [loops_horizontal J p q r s, hn, Nat.add_sub_cancel, Nat.add_sub_cancel,
        pow_succ']) D.joins
    rw [bigon, bracket_cons, bracket_cons, bracket_cons]
    refine (congrArg₂ (· + ·) (congrArg (A * ·) (congrArg₂ (· + ·) (congrArg (A * ·) h1)
      (congrArg (B * ·) h4))) (congrArg (B * ·) (congrArg₂ (· + ·) (congrArg (A * ·) h3)
      (congrArg (B * ·) h2)))).trans ?_
    change _ = A * B * bracket A B d ⟨D.crossings, [(p, r), (q, s)] ++ D.joins⟩ +
      (A * B * d + A ^ 2 + B ^ 2) * bracket A B d ⟨D.crossings, [(p, q), (r, s)] ++ D.joins⟩
    ring
  refine ⟨main, fun h1 h2 => ?_⟩
  have h3 : A * B * d + A ^ 2 + B ^ 2 = 0 := by rw [h1, h2]; ring
  rw [main, h3, h1, one_mul, zero_mul, add_zero]

end KauffmanStateBracket
