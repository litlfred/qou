import QOU.PreTranscription.T0TraceProjection
import Mathlib.Order.Bounds.Basic
import Mathlib.Data.Nat.Lattice
import Mathlib.Order.Lattice

/-!
# Trace monoids: cancellation, the prefix order, joins and meets

`Trace I` is the free monoid on `E` modulo `ab = ba` for `I a b`, with `I` symmetric and
irreflexive. The projections `pr` onto the dependent pairs of letters embed it in a product of free
monoids (Projection Lemma, `traceEq_of_proj_eq`). Under this embedding the prefix order is the
product of the prefix orders of words (`le_iff`), and prefixes of one word form a chain. So the
prefixes of a trace form a sublattice of a product of chains:

* `IsCancelMul (Trace I)`, `eq_one_of_mul_eq_one`, `PartialOrder (Trace I)`;
* `exists_cross`: for prefixes `x`, `y` of one trace, the componentwise longer and the
  componentwise shorter projections are the projections of traces;
* `exists_isLUB`, `SemilatticeInf (Trace I)`, `isLUB_inf` (distributivity).

-- Ref: [cartier-foata1969]; [diekert1990]; [diekert-metivier1997] Prop. 2.1.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.TraceMonoid

open QOU.PreTranscription.T0TraceProjection QOU.PreTranscription.T0TraceGluing

universe u

variable {E : Type u} (I : E → E → Prop)

/-- Words up to exchanging neighbouring independent letters. -/
def traceSetoid : Setoid (List E) := ⟨TraceEq I, traceEq_refl, traceEq_symm, traceEq_trans⟩

/-- The trace monoid `M(E, I)`: the free monoid modulo `ab = ba` for `I a b`. -/
def Trace : Type u := Quotient (traceSetoid I)

variable {I}

theorem traceEq_append_left (l : List E) {m m' : List E} (h : TraceEq I m m') :
    TraceEq I (l ++ m) (l ++ m') := by
  induction l with
  | nil => exact h
  | cons a l ih => exact traceEq_cons a ih

theorem traceEq_append_right (m : List E) {l l' : List E} (h : TraceEq I l l') :
    TraceEq I (l ++ m) (l' ++ m) := by
  induction h with
  | rel a b hab =>
    obtain ⟨u, v, x, y, hxy⟩ := hab
    refine Relation.EqvGen.rel _ _ ?_
    simpa using Step.swap u (v ++ m) x y hxy
  | refl => exact traceEq_refl _
  | symm _ _ _ ih => exact traceEq_symm ih
  | trans _ _ _ _ _ ih ih' => exact traceEq_trans ih ih'

namespace Trace

/-- The trace of a word. -/
def mk (l : List E) : Trace I := Quotient.mk (traceSetoid I) l

theorem mk_eq_mk {l l' : List E} : (mk l : Trace I) = mk l' ↔ TraceEq I l l' := Quotient.eq

theorem ind {p : Trace I → Prop} (h : ∀ l, p (mk l)) (w : Trace I) : p w := Quotient.ind h w

instance : Monoid (Trace I) where
  mul := Quotient.map₂ (· ++ ·) fun _ _ h _ _ h' =>
    traceEq_trans (traceEq_append_right _ h) (traceEq_append_left _ h')
  one := mk []
  mul_assoc := by
    rintro ⟨a⟩ ⟨b⟩ ⟨c⟩; exact congrArg mk (List.append_assoc a b c)
  one_mul := by rintro ⟨a⟩; rfl
  mul_one := by rintro ⟨a⟩; exact congrArg mk (List.append_nil a)

theorem mk_append (l m : List E) : (mk (l ++ m) : Trace I) = mk l * mk m := rfl

theorem mk_nil : (mk [] : Trace I) = 1 := rfl

theorem mk_cons (a : E) (l : List E) : (mk (a :: l) : Trace I) = mk [a] * mk l := rfl

/-- The defining relation of the trace monoid. -/
theorem mk_swap {a b : E} (h : I a b) : (mk [a] * mk [b] : Trace I) = mk [b] * mk [a] :=
  mk_eq_mk.2 (Relation.EqvGen.rel _ _ (Step.swap [] [] a b h))

/-- Two words have the same trace if they have the same image under every monoid homomorphism that
respects the commutations: `Trace I` has the universal property of the presentation. -/
def lift {M : Type*} [Monoid M] (f : E → M) (hf : ∀ a b, I a b → f a * f b = f b * f a) :
    Trace I →* M where
  toFun := Quotient.lift (fun l => (l.map f).prod) fun l l' h => by
    induction h with
    | rel a b hab =>
      obtain ⟨u, v, x, y, hxy⟩ := hab
      simp only [List.map_append, List.map_cons, List.prod_append, List.prod_cons,
        ← mul_assoc (f x), ← mul_assoc (f y), hf x y hxy]
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih ih' => exact ih.trans ih'
  map_one' := rfl
  map_mul' := by rintro ⟨a⟩ ⟨b⟩; exact (congrArg List.prod List.map_append).trans List.prod_append

/-- The number of letters. -/
def len : Trace I → ℕ := Quotient.lift List.length fun l l' h => by
  induction h with
  | rel a b hab => obtain ⟨u, v, x, y, _⟩ := hab; simp
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih ih' => exact ih.trans ih'

@[simp] theorem len_mk (l : List E) : len (mk l : Trace I) = l.length := rfl

theorem len_mul (u v : Trace I) : len (u * v) = len u + len v := by
  induction u using ind; induction v using ind; exact List.length_append

theorem eq_one_of_len {u : Trace I} (h : len u = 0) : u = 1 := by
  induction u using ind with
  | h l => rw [List.length_eq_zero_iff.1 h]; rfl

/-- The trace monoid has no units other than `1`. -/
theorem eq_one_of_mul_eq_one {u v : Trace I} (h : u * v = 1) : u = 1 ∧ v = 1 := by
  have := congrArg len h
  rw [len_mul, show len (1 : Trace I) = 0 from rfl] at this
  exact ⟨eq_one_of_len (by omega), eq_one_of_len (by omega)⟩

/-! ## Projections onto dependent pairs -/

variable [DecidableEq E] [Std.Symm E I] [IsIrrefl E I]

omit [DecidableEq E] [IsIrrefl E I] in
theorem symmI : Symmetric I := fun _ _ h => Std.Symm.symm _ _ h

/-- The projection of a trace onto a pair of dependent letters. -/
noncomputable def pr {s t : E} (h : ¬ I s t) : Trace I → List E :=
  Quotient.lift (proj s t) fun _ _ hl => proj_eq_of_traceEq symmI hl h

variable {s t : E} (h : ¬ I s t)

omit [IsIrrefl E I] in
@[simp] theorem pr_mk (l : List E) : pr h (mk l) = proj s t l := rfl

omit [IsIrrefl E I] in
@[simp] theorem pr_one : pr h (1 : Trace I) = [] := rfl

omit [IsIrrefl E I] in
theorem pr_mul (u v : Trace I) : pr h (u * v) = pr h u ++ pr h v := by
  induction u using ind; induction v using ind; exact proj_append s t _ _

omit [IsIrrefl E I] in
theorem pr_letter {a : E} (ha : a = s ∨ a = t) : pr h (mk [a] : Trace I) = [a] := by
  rw [pr_mk, proj_cons_of s t ha]; rfl

omit [IsIrrefl E I] in
theorem pr_letter_of_not {a : E} (ha : ¬ (a = s ∨ a = t)) : pr h (mk [a] : Trace I) = [] := by
  rw [pr_mk, proj_cons_of_not s t ha]; rfl

/-- **Projection Lemma**: a trace is determined by its projections onto dependent pairs. -/
theorem ext_pr {u v : Trace I} (huv : ∀ s t (h : ¬ I s t), pr h u = pr h v) : u = v := by
  induction u using ind; induction v using ind
  exact mk_eq_mk.2 (traceEq_of_proj_eq symmI (fun z => irrefl_of I z) _ _ huv)

instance : IsCancelMul (Trace I) where
  mul_left_cancel u v w huv := ext_pr fun s t h => by
    have := congrArg (pr h) huv
    simp only [pr_mul] at this
    exact List.append_cancel_left this
  mul_right_cancel u v w huv := ext_pr fun s t h => by
    have := congrArg (pr h) huv
    simp only [pr_mul] at this
    exact List.append_cancel_right this

/-- The prefix order: `u ≤ w` when `u * v = w` for some `v`. -/
instance : PartialOrder (Trace I) where
  le u w := ∃ v, u * v = w
  le_refl u := ⟨1, mul_one u⟩
  le_trans := by rintro u _ _ ⟨v, rfl⟩ ⟨v', rfl⟩; exact ⟨v * v', (mul_assoc u v v').symm⟩
  le_antisymm := by
    rintro u _ ⟨v, rfl⟩ ⟨v', hv⟩
    rw [mul_assoc] at hv
    have := eq_one_of_mul_eq_one (mul_left_cancel (hv.trans (mul_one u).symm))
    rw [this.1, mul_one]

theorem le_def {u w : Trace I} : u ≤ w ↔ ∃ v, u * v = w := Iff.rfl

instance : OrderBot (Trace I) where
  bot := 1
  bot_le w := ⟨w, one_mul w⟩

theorem bot_eq_one : (⊥ : Trace I) = 1 := rfl

theorem mul_le_mul_iff {a u v : Trace I} : a * u ≤ a * v ↔ u ≤ v := by
  constructor
  · rintro ⟨w, hw⟩; exact ⟨w, mul_left_cancel ((mul_assoc a u w).symm.trans hw)⟩
  · rintro ⟨w, rfl⟩; exact ⟨w, mul_assoc a u w⟩

theorem len_le {u w : Trace I} (h : u ≤ w) : len u ≤ len w := by
  obtain ⟨v, rfl⟩ := h; rw [len_mul]; omega

theorem eq_of_le_of_len {u w : Trace I} (h : u ≤ w) (hl : len w ≤ len u) : u = w := by
  obtain ⟨v, rfl⟩ := h
  rw [len_mul] at hl
  rw [eq_one_of_len (u := v) (by omega), mul_one]

omit [IsIrrefl E I] in
theorem mem_pr {a : E} (ha : a = s ∨ a = t) (l : List E) : a ∈ pr h (mk l : Trace I) ↔ a ∈ l := by
  simp [proj, ha]

/-- A trace whose first projections all start with `a` starts with `a`. -/
theorem letter_mul_of_pr {a : E} (w : Trace I)
    (hw : ∀ s t (h : ¬ I s t), a = s ∨ a = t → [a] <+: pr h w) : ∃ w', w = mk [a] * w' := by
  induction w using ind with
  | h l =>
    have haa : ¬ I a a := irrefl_of I a
    have hal : a ∈ l := (mem_pr haa (.inl rfl) l).1 ((hw a a haa (.inl rfl)).subset (by simp))
    obtain ⟨p, q, rfl, hap⟩ := exists_first_occ hal
    refine ⟨mk (p ++ q), mk_eq_mk.2 (traceEq_move symmI a q p fun z hz => ?_)⟩
    by_contra hI
    have h1 := hw a z hI (.inl rfl)
    rw [pr_mk, proj_append] at h1
    have h2 : proj a z p ≠ [] := by
      intro h0
      have : z ∈ proj a z p := by simp [proj, hz]
      rw [h0] at this; simp at this
    obtain ⟨b, r, hb⟩ := List.exists_cons_of_ne_nil h2
    rw [hb, List.cons_append, List.cons_prefix_cons] at h1
    have : a ∈ proj a z p := by rw [hb, h1.1]; simp
    exact hap (List.mem_filter.1 this).1

/-- **The prefix order is seen by the projections.** -/
theorem le_iff {u w : Trace I} : u ≤ w ↔ ∀ s t (h : ¬ I s t), pr h u <+: pr h w := by
  constructor
  · rintro ⟨v, rfl⟩ s t h; rw [pr_mul]; exact List.prefix_append _ _
  · induction u using ind with
    | h l =>
      induction l generalizing w with
      | nil => intro _; exact bot_le (a := w)
      | cons a l ih =>
        intro hw
        rw [mk_cons] at hw ⊢
        obtain ⟨w', rfl⟩ := letter_mul_of_pr w fun s t h ha => by
          have := hw s t h
          rw [pr_mul, pr_letter h ha] at this
          exact (List.prefix_append _ _).trans this
        refine mul_le_mul_iff.2 (ih fun s t h => ?_)
        have := hw s t h
        rwa [pr_mul, pr_mul, List.prefix_append_right_inj] at this

/-- `s` and `t` have the componentwise longer and shorter projections of `x` and `y`. -/
def Cross (s t x y : Trace I) : Prop := ∀ a b (h : ¬ I a b),
  (pr h x <+: pr h y ∧ pr h s = pr h y ∧ pr h t = pr h x) ∨
    (pr h y <+: pr h x ∧ pr h s = pr h x ∧ pr h t = pr h y)

/-- **Joins and meets of prefixes of one trace.** -/
theorem exists_cross {x y w : Trace I} (hx : x ≤ w) (hy : y ≤ w) : ∃ s t, Cross s t x y := by
  induction x using ind with
  | h l =>
    induction l generalizing y w with
    | nil => exact ⟨y, 1, fun a b h => .inl ⟨by simp [proj], rfl, rfl⟩⟩
    | cons a l ih =>
      obtain ⟨v, rfl⟩ := hx
      rw [mk_cons, mul_assoc] at hy
      rw [mk_cons]
      set w' := mk l * v with hw'
      have hl : mk l ≤ w' := ⟨v, rfl⟩
      have hy' := le_iff.1 hy
      by_cases ha : ∃ y', y = mk [a] * y'
      · obtain ⟨y', rfl⟩ := ha
        obtain ⟨s, t, hst⟩ := ih (mul_le_mul_iff.1 hy) hl
        refine ⟨mk [a] * s, mk [a] * t, fun b c h => ?_⟩
        simp only [pr_mul, List.prefix_append_right_inj, List.append_cancel_left_eq]
        exact hst b c h
      · have h0 : ∀ b c (h : ¬ I b c), a = b ∨ a = c → pr h y = [] := by
          intro b c h hbc
          by_contra hne
          have start : ∀ b c (h : ¬ I b c), a = b ∨ a = c → pr h y ≠ [] → [a] <+: pr h y := by
            intro b c h hbc hne
            have h1 := hy' b c h
            rw [pr_mul, pr_letter h hbc] at h1
            obtain ⟨d, r, hd⟩ := List.exists_cons_of_ne_nil hne
            rw [hd, List.singleton_append, List.cons_prefix_cons] at h1
            rw [hd, h1.1]; exact ⟨r, rfl⟩
          have hmem : a ∈ pr h y := (start b c h hbc hne).subset (by simp)
          refine ha (letter_mul_of_pr y fun d e h' hde => start d e h' hde ?_)
          induction y using ind with
          | h m =>
            exact List.ne_nil_of_mem ((mem_pr h' hde m).2 ((mem_pr h hbc m).1 hmem))
        have hyw : y ≤ w' := le_iff.2 fun b c h => by
          by_cases hbc : a = b ∨ a = c
          · rw [h0 b c h hbc]; exact List.nil_prefix
          · have h1 := hy' b c h
            rwa [pr_mul, pr_letter_of_not h hbc, List.nil_append] at h1
        obtain ⟨s, t, hst⟩ := ih hyw hl
        refine ⟨mk [a] * s, t, fun b c h => ?_⟩
        have h1 := hst b c h
        by_cases hbc : a = b ∨ a = c
        · rw [h0 b c h hbc] at h1 ⊢
          refine .inr ⟨List.nil_prefix, ?_, ?_⟩
          · rw [pr_mul, pr_mul]
            rcases h1 with ⟨h2, h3, -⟩ | ⟨-, h3, -⟩
            · rw [h3, List.prefix_nil.1 h2]
            · rw [h3]
          · rcases h1 with ⟨h2, -, h3⟩ | ⟨-, -, h3⟩
            · rw [h3, List.prefix_nil.1 h2]
            · exact h3
        · simpa only [pr_mul, pr_letter_of_not h hbc, List.nil_append] using h1

theorem Cross.isLUB {s t x y : Trace I} (h : Cross s t x y) : IsLUB {x, y} s := by
  constructor
  · rintro z (rfl | rfl) <;> refine le_iff.2 fun a b hab => ?_ <;>
      rcases h a b hab with ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩ <;> rw [h2] <;> exact h1
  · intro z hz
    refine le_iff.2 fun a b hab => ?_
    rcases h a b hab with ⟨-, h2, -⟩ | ⟨-, h2, -⟩ <;> rw [h2]
    · exact le_iff.1 (hz (.inr rfl)) a b hab
    · exact le_iff.1 (hz (.inl rfl)) a b hab

theorem Cross.isGLB {s t x y : Trace I} (h : Cross s t x y) : IsGLB {x, y} t := by
  constructor
  · rintro z (rfl | rfl) <;> refine le_iff.2 fun a b hab => ?_ <;>
      rcases h a b hab with ⟨h1, -, h2⟩ | ⟨h1, -, h2⟩ <;> rw [h2] <;> exact h1
  · intro z hz
    refine le_iff.2 fun a b hab => ?_
    rcases h a b hab with ⟨-, -, h2⟩ | ⟨-, -, h2⟩ <;> rw [h2]
    · exact le_iff.1 (hz (.inl rfl)) a b hab
    · exact le_iff.1 (hz (.inr rfl)) a b hab

/-- Two prefixes of one trace have a least common extension. -/
theorem exists_isLUB {x y w : Trace I} (hx : x ≤ w) (hy : y ≤ w) : ∃ s, IsLUB {x, y} s :=
  let ⟨s, _, h⟩ := exists_cross hx hy; ⟨s, h.isLUB⟩

/-- Any two traces have a greatest common prefix. -/
theorem exists_isGLB (x y : Trace I) : ∃ g, IsGLB {x, y} g := by
  let P : Set ℕ := {n | ∃ g, g ≤ x ∧ g ≤ y ∧ len g = n}
  have hP : BddAbove P := ⟨len x, by rintro _ ⟨g, hg, -, rfl⟩; exact len_le hg⟩
  obtain ⟨g, hgx, hgy, hg⟩ :=
    Nat.sSup_mem (s := P) ⟨0, 1, bot_le (a := x), bot_le (a := y), rfl⟩ hP
  refine ⟨g, ?_, fun z hz => ?_⟩
  · rintro z (rfl | rfl); exacts [hgx, hgy]
  · have hzx := hz (.inl rfl)
    have hzy := hz (.inr rfl)
    obtain ⟨s, hs⟩ := exists_isLUB hgx hzx
    have hsx : s ≤ x := hs.2 (by rintro _ (rfl | rfl); exacts [hgx, hzx])
    have hsy : s ≤ y := hs.2 (by rintro _ (rfl | rfl); exacts [hgy, hzy])
    have := le_csSup hP (show len s ∈ P from ⟨s, hsx, hsy, rfl⟩)
    rw [eq_of_le_of_len (hs.1 (.inl rfl)) (this.trans hg.ge)]
    exact hs.1 (.inr rfl)

noncomputable instance : SemilatticeInf (Trace I) where
  inf x y := (exists_isGLB x y).choose
  inf_le_left x y := (exists_isGLB x y).choose_spec.1 (.inl rfl)
  inf_le_right x y := (exists_isGLB x y).choose_spec.1 (.inr rfl)
  le_inf x y z hy hz := (exists_isGLB y z).choose_spec.2 (by rintro _ (rfl | rfl); exacts [hy, hz])

/-- The projections of the greatest common prefix of two prefixes of one trace. -/
theorem pr_inf {x y w : Trace I} (hx : x ≤ w) (hy : y ≤ w) :
    (pr h x <+: pr h y ∧ pr h (x ⊓ y) = pr h x) ∨ (pr h y <+: pr h x ∧ pr h (x ⊓ y) = pr h y) := by
  obtain ⟨s', t', hc⟩ := exists_cross hx hy
  have e : x ⊓ y = t' := (exists_isGLB x y).choose_spec.unique hc.isGLB
  rw [e]
  rcases hc s t h with ⟨h1, -, h2⟩ | ⟨h1, -, h2⟩
  exacts [.inl ⟨h1, h2⟩, .inr ⟨h1, h2⟩]

/-- **Distributivity**: a prefix of `x ∨ y` is the join of its meets with `x` and `y`. -/
theorem isLUB_inf {x y s' z : Trace I} (hs : IsLUB {x, y} s') (hz : z ≤ s') :
    IsLUB {z ⊓ x, z ⊓ y} z := by
  constructor
  · rintro _ (rfl | rfl) <;> exact inf_le_left
  · intro m hm
    have hx : x ≤ s' := hs.1 (.inl rfl)
    have hy : y ≤ s' := hs.1 (.inr rfl)
    obtain ⟨s₀, t₀, hc⟩ := exists_cross hx hy
    obtain rfl : s₀ = s' := hc.isLUB.unique hs
    refine le_iff.2 fun a b hab => ?_
    have hz' := le_iff.1 hz a b hab
    have key : ∀ u, u ≤ s₀ → z ⊓ u ≤ m → pr hab z <+: pr hab u → pr hab z <+: pr hab m := by
      intro u hu hum hzu
      have h1 := le_iff.1 hum a b hab
      rcases pr_inf hab hz hu with ⟨-, h2⟩ | ⟨h3, h2⟩
      · rwa [h2] at h1
      · rw [h2] at h1
        rwa [← List.IsPrefix.eq_of_length_le h3 hzu.length_le]
    rcases hc a b hab with ⟨-, h2, -⟩ | ⟨-, h2, -⟩ <;> rw [h2] at hz'
    · exact key y hy (hm (.inr rfl)) hz'
    · exact key x hx (hm (.inl rfl)) hz'

end Trace

end QOU.PreTranscription.TraceMonoid
