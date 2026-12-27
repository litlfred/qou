import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import QOU.BraidsAndKnots.KauffmanBracketThirdMove

/-!
# A curl on a loop that meets some closed curve an odd number of times cannot be removed

Fix a closed curve `η` on a surface. A link diagram on the surface has the data of
`KauffmanStateBracket.Diagram`, and in addition each edge has a label in `ℤ/2`: the parity of its
crossings with `η`. The sum of the labels is the intersection number of the link with `η` modulo 2.

* `IsSkeinFunction`: a function on labelled diagrams with the rule for a crossing, the rule for a small
  circle (its label is `0`), the second and third Reidemeister moves (new edges have label `0`), a change
  of names of the edges, and any change of the labels that keeps their sum. Moving `η` past a crossing or
  a finger of the diagram past `η` is such a change.
* `evenBracket`: Kauffman's bracket on the diagrams with even sum, and `0` on those with odd sum.
  `evenBracket_isSkeinFunction`: it is a skein function, because no rule changes the sum.
* `curl_not_removable`: let `γ` be a loop with odd label. The closure along `γ` of a crossing on two strands
  has the even label `2 = 0`, and `evenBracket` is the unit `-B³` or `-A³` on it, while it is `0` on `γ`. So
  no factor `c` makes a curl along `γ` equal to `c` times `γ`.

A nonseparating simple loop on a closed surface meets some closed curve `η` exactly once, so this covers
the loops round a hole. The input about curves is only this one. That links in a thickened surface, up to
isotopy, are the same as diagrams up to these moves is Reidemeister's theorem; here the moves are the definition.
-/

set_option autoImplicit false

namespace QOU.CurlOnOddLoop

open KauffmanStateBracket

variable {R : Type*} [CommRing R]

/-- The labels of a diagram with two more edges, which have label `0`. -/
def liftLabel {E : Type} (α : E → ZMod 2) : E ⊕ Bool → ZMod 2 := Sum.elim α fun _ => 0

/-- A diagram with one more small circle, which is made of the two new edges. -/
def addCircle {E : Type} (D : Diagram E) : Diagram (E ⊕ Bool) :=
  ⟨D.crossings.map liftCrossing, (Sum.inr false, Sum.inr true) :: liftJoins D.joins⟩

/-- A diagram with other names for the edges. -/
def rename {E F : Type} (f : E ≃ F) (D : Diagram E) : Diagram F :=
  ⟨D.crossings.map fun x => ⟨f x.a, f x.b, f x.c, f x.d⟩, D.joins.map fun p => (f p.1, f p.2)⟩

/-- A function on labelled diagrams that obeys the rules of Kauffman's bracket. -/
structure IsSkeinFunction (A B d : R)
    (V : ∀ (E : Type) [Fintype E], Diagram E → (E → ZMod 2) → R) : Prop where
  crossing : ∀ (E : Type) [Fintype E] (x : Crossing E) (l : List (Crossing E)) (J : List (E × E))
    (α : E → ZMod 2), V E ⟨x :: l, J⟩ α =
      A * V E ⟨l, x.smooth true ++ J⟩ α + B * V E ⟨l, x.smooth false ++ J⟩ α
  circle : ∀ (E : Type) [Fintype E] [Nonempty E] (D : Diagram E) (α : E → ZMod 2),
    V (E ⊕ Bool) (addCircle D) (liftLabel α) = d * V E D α
  second_move : ∀ (E : Type) [Fintype E] (D : Diagram E) (p q r s : E) (α : E → ZMod 2),
    V (E ⊕ Bool) (bigon D p q r s) (liftLabel α) = V E (withJoins D p r q s) α
  third_move : ∀ (E : Type) [Fintype E] (D : Diagram E) (p₁ p₂ p₃ q₁ q₂ q₃ : E) (α : E → ZMod 2),
    V (E ⊕ Fin 3) (triangle D p₁ p₂ p₃ q₁ q₂ q₃) (Sum.elim α fun _ => 0) =
      V (E ⊕ Fin 3) (triangle' D p₁ p₂ p₃ q₁ q₂ q₃) (Sum.elim α fun _ => 0)
  names : ∀ (E F : Type) [Fintype E] [Fintype F] (f : E ≃ F) (D : Diagram E) (α : F → ZMod 2),
    V F (rename f D) α = V E D (α ∘ f)
  labels : ∀ (E : Type) [Fintype E] (D : Diagram E) (α β : E → ZMod 2), ∑ e, α e = ∑ e, β e →
    V E D α = V E D β

/-- The bracket on the diagrams that meet `η` an even number of times, and `0` on the others. -/
noncomputable def evenBracket (A B d : R) (E : Type) [Fintype E] (D : Diagram E)
    (α : E → ZMod 2) : R := if ∑ e, α e = 0 then bracket A B d D else 0

theorem sum_liftLabel {E : Type} [Fintype E] (α : E → ZMod 2) :
    ∑ e, liftLabel α e = ∑ e, α e := by
  rw [Fintype.sum_sum_type]
  simp [liftLabel]

theorem bracket_addCircle {E : Type} [Finite E] [Nonempty E] (A B d : R) (D : Diagram E) :
    bracket A B d (addCircle D) = d * bracket A B d D :=
  bracket_lift A B d d D.crossings [(Sum.inr false, Sum.inr true)] [] (fun J => by
    have : Nonempty (Quot fun x y => (x, y) ∈ J) := ‹Nonempty E›.map (Quot.mk _)
    have hn : 0 < loops J := Nat.card_pos
    rw [List.singleton_append, List.nil_append, loops_circle, Nat.add_sub_cancel, ← pow_succ',
      Nat.sub_add_cancel hn]) D.joins

theorem bracket_rename {E F : Type} (A B d : R) (f : E ≃ F) (l : List (Crossing E))
    (J : List (E × E)) : bracket A B d (rename f ⟨l, J⟩) = bracket A B d ⟨l, J⟩ := by
  induction l generalizing J with
  | nil =>
    change bracket A B d ⟨[], J.map fun p => (f p.1, f p.2)⟩ = _
    rw [bracket_nil, bracket_nil]
    congr 2
    refine loops_eq f.symm f ?_ ?_ (fun x => by rw [f.apply_symm_apply])
      fun x => by rw [f.symm_apply_apply]
    · intro x y h
      obtain ⟨p, hp, e⟩ := List.mem_map.1 h
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      rw [f.symm_apply_apply, f.symm_apply_apply]
      exact Quot.sound hp
    · exact fun x y h => Quot.sound (List.mem_map.2 ⟨(x, y), h, rfl⟩)
  | cons x l ih =>
    have h : ∀ b, bracket A B d ⟨l.map fun x => ⟨f x.a, f x.b, f x.c, f x.d⟩,
        (Crossing.mk (f x.a) (f x.b) (f x.c) (f x.d)).smooth b ++ J.map fun p => (f p.1, f p.2)⟩ =
        bracket A B d ⟨l, x.smooth b ++ J⟩ := fun b => by
      rw [← ih (x.smooth b ++ J)]
      cases b <;> rfl
    rw [rename, List.map_cons, bracket_cons, bracket_cons, h, h]

/-- **The bracket of the even diagrams is a skein function.** -/
theorem evenBracket_isSkeinFunction (A B d : R) (h : A * B = 1) (hd : d = -A ^ 2 - B ^ 2) :
    IsSkeinFunction A B d (evenBracket A B d) where
  crossing E _ x l J α := by
    unfold evenBracket
    split_ifs
    · exact bracket_cons A B d x l J
    · ring
  circle E _ _ D α := by
    unfold evenBracket
    rw [sum_liftLabel]
    split_ifs
    · exact bracket_addCircle A B d D
    · ring
  second_move E _ D p q r s α := by
    unfold evenBracket
    rw [sum_liftLabel, (kauffman_lemma_2_3 A B d D p q r s).2 h hd]
  third_move E _ D p₁ p₂ p₃ q₁ q₂ q₃ α := by
    unfold evenBracket
    rw [bracket_third_move A B d h hd]
  names E F _ _ f D α := by
    unfold evenBracket
    rw [← f.sum_comp α, bracket_rename A B d f D.crossings D.joins]
    rfl
  labels E _ D α β e := by unfold evenBracket; rw [e]

/-- The loop `γ`: one edge and no crossing. -/
def loop : Diagram Unit := ⟨[], []⟩

/-- The closure along `γ` of one crossing on two strands. The strand on the left is `false`, the one on the
right is `true`, and the ends at the bottom and at the top of the crossing are joined round `γ`. -/
def curl : Diagram Bool := ⟨[⟨false, true, true, false⟩], []⟩

/-- The closure of the opposite crossing. -/
def curl' : Diagram Bool := ⟨[⟨true, true, false, false⟩], []⟩

theorem loops_join (J : List (Bool × Bool)) (h : (false, true) ∈ J ∨ (true, false) ∈ J) :
    loops J = 1 := by
  have e : Quot.mk (fun x y => (x, y) ∈ J) false = Quot.mk _ true :=
    h.elim (fun h => Quot.sound h) fun h => (Quot.sound h).symm
  rw [loops, Nat.card_eq_one_iff_unique]
  refine ⟨⟨fun a b => Quot.inductionOn a fun x => Quot.inductionOn b fun y => ?_⟩, ⟨Quot.mk _ true⟩⟩
  cases x <;> cases y <;> first | rfl | exact e | exact e.symm

theorem loops_parallel (J : List (Bool × Bool)) (h : ∀ x y, (x, y) ∈ J → x = y) :
    loops J = 2 := by
  have e : (Quot fun x y => (x, y) ∈ J) ≃ Bool :=
    { toFun := Quot.lift id h
      invFun := Quot.mk _
      left_inv := fun q => Quot.inductionOn q fun _ => rfl
      right_inv := fun _ => rfl }
  rw [loops, Nat.card_congr e, Nat.card_eq_fintype_card, Fintype.card_bool]

theorem bracket_curl (A B d : R) : bracket A B d curl = A + B * d := by
  rw [curl, bracket_cons, bracket_nil, bracket_nil, loops_join _ (by simp [Crossing.smooth]),
    loops_parallel _ (by simp [Crossing.smooth])]
  ring

theorem bracket_curl' (A B d : R) : bracket A B d curl' = A * d + B := by
  rw [curl', bracket_cons, bracket_nil, bracket_nil, loops_parallel _ (by simp [Crossing.smooth]),
    loops_join _ (by simp [Crossing.smooth])]
  ring

/-- **A curl on a loop with odd label is not a multiple of the loop**, for either sign of the crossing: some
skein function is `0` on the loop and a unit on both curls. -/
theorem curl_not_removable [Nontrivial R] (A B d : R) (h : A * B = 1) (hd : d = -A ^ 2 - B ^ 2) :
    ∃ V : ∀ (E : Type) [Fintype E], Diagram E → (E → ZMod 2) → R, IsSkeinFunction A B d V ∧
      ∀ c : R, V Bool curl (fun _ => 1) ≠ c * V Unit loop (fun _ => 1) ∧
        V Bool curl' (fun _ => 1) ≠ c * V Unit loop (fun _ => 1) := by
  refine ⟨evenBracket A B d, evenBracket_isSkeinFunction A B d h hd, fun c => ?_⟩
  have h2 : ∑ _e : Bool, (1 : ZMod 2) = 0 := by decide
  have h1 : ¬ ∑ _e : Unit, (1 : ZMod 2) = 0 := by decide
  rw [evenBracket, evenBracket, evenBracket, if_pos h2, if_pos h2, if_neg h1, mul_zero,
    bracket_curl, bracket_curl']
  have hu : ∀ a b : R, a * b = 1 → -a ^ 3 ≠ 0 := fun a b hab h0 => one_ne_zero (α := R) (by
    linear_combination (-b ^ 3) * h0 - (a ^ 2 * b ^ 2 + a * b + 1) * hab)
  refine ⟨fun h0 => hu B A (by rw [mul_comm, h]) ?_, fun h0 => hu A B h ?_⟩
  · rw [hd] at h0; linear_combination h0 + A * h
  · rw [hd] at h0; linear_combination h0 + B * h

end QOU.CurlOnOddLoop
