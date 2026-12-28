import Mathlib.Algebra.FreeMonoid.Basic
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.LinearAlgebra.Basis.Defs
import Mathlib.LinearAlgebra.Finsupp.Supported
import Mathlib.RingTheory.TwoSidedIdeal.Operations
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.TFAE

/-!
# Bergman's Diamond Lemma

Let `k` be a commutative ring, `X` a set, `k⟨X⟩` the free algebra, here the monoid algebra of the
free monoid `⟨X⟩`. Let `S` be a set of rules `W ↦ f` with `W` a word and `f ∈ k⟨X⟩`. A *reduction*
replaces the word `uWv` by `u f v` in an element and fixes all other words. Let `<` be a strict
partial order on words such that `b < c` implies `a b d < a c d`, with no infinite descending
chain, and such that every `f` is a combination of words smaller than its `W`.

**Theorem** (`diamond_lemma`). These are equivalent:

* (a) every overlap and inclusion ambiguity of `S` is resolvable: the two ways to reduce the word
  have a common reduct;
* (a') every ambiguity is resolvable relative to `<`: the two results differ by a combination of
  elements `u (W - f) v` with `u W v` smaller than the word;
* (b) every element of `k⟨X⟩` is reduction-unique;
* (c) the irreducible elements represent the quotient `R = k⟨X⟩ / (W - f)`: each class contains
  exactly one.

Then the irreducible words are a `k`-basis of `R` (`irreducibleBasis`), and the product of two
classes is the class of the irreducible form of the product (`exists_irreducible_mul`).

*Why it holds.* Suppose (a'). By induction along `<`, assume that every word below `D` has only
one irreducible form. Then every combination of such words has one, and it depends linearly on the
element, because a reduction is a linear map and one sequence of reductions can be applied to two
summands. An element `u (W - f) v` with `u W v < D` has irreducible form `0`, since one reduction
sends it to `0`. Now take two different first steps from `D`. The two rule words lie in `D` side
by side, or they overlap, or one contains the other. In the first case the two results differ by a
combination of the elements above by plain algebra, in the other two by (a'). So the two results
have the same irreducible form, and `D` has only one. The order is not assumed total: only smaller
words are used.

-- Ref: [bergman1978] "The diamond lemma for ring theory", Adv. Math. 29 (1978), 178–218
-/

namespace BergmanDiamond

variable {X k : Type*} [CommRing k]

/-- A word, as an element of the free algebra. -/
noncomputable abbrev word (k : Type*) [CommRing k] (w : FreeMonoid X) :
    MonoidAlgebra k (FreeMonoid X) :=
  MonoidAlgebra.of k (FreeMonoid X) w

/-- A rule `W ↦ f`. -/
structure Rule (X k : Type*) [CommRing k] where
  /-- The word that is replaced. -/
  W : FreeMonoid X
  /-- What replaces it. -/
  f : MonoidAlgebra k (FreeMonoid X)

/-- The element `u (W - f) v` of the free algebra. -/
noncomputable def Rule.rel (s : Rule X k) (u v : FreeMonoid X) : MonoidAlgebra k (FreeMonoid X) :=
  word k u * (word k s.W - s.f) * word k v

/-- The reduction at `u W v`: it sends the word `u W v` to `u f v` and fixes every other word. -/
noncomputable def Rule.red (s : Rule X k) (u v : FreeMonoid X) :
    Module.End k (MonoidAlgebra k (FreeMonoid X)) :=
  LinearMap.id - (Finsupp.lapply (u * s.W * v) ∘ₗ
    (MonoidAlgebra.coeffLinearEquiv k).toLinearMap).smulRight (s.rel u v)

variable (S : Set (Rule X k))

/-- The reductions by the rules in `S`. -/
noncomputable def basicReductions : Set (Module.End k (MonoidAlgebra k (FreeMonoid X))) :=
  {r | ∃ s ∈ S, ∃ u v, r = s.red u v}

/-- Compositions of reductions. -/
noncomputable def reductions : Submonoid (Module.End k (MonoidAlgebra k (FreeMonoid X))) :=
  Submonoid.closure (basicReductions S)

/-- The irreducible elements: no word `u W v` occurs in them. -/
noncomputable def irreducible : Submodule k (MonoidAlgebra k (FreeMonoid X)) where
  carrier := {a | ∀ s ∈ S, ∀ u v, a.coeff (u * s.W * v) = 0}
  zero_mem' := fun _ _ _ _ => rfl
  add_mem' := fun {a b} ha hb s hs u v => by
    rw [MonoidAlgebra.coeff_add, Finsupp.add_apply, ha s hs, hb s hs, add_zero]
  smul_mem' := fun c a ha s hs u v => by
    rw [MonoidAlgebra.coeff_smul, Finsupp.smul_apply, ha s hs, smul_zero]

/-- The successive results of a sequence of reductions. -/
noncomputable def iter (r : ℕ → Module.End k (MonoidAlgebra k (FreeMonoid X)))
    (a : MonoidAlgebra k (FreeMonoid X)) : ℕ → MonoidAlgebra k (FreeMonoid X)
  | 0 => a
  | n + 1 => r n (iter r a n)

/-- `a` is reduction-finite: in every infinite sequence of reductions all but finitely many act
trivially. -/
def ReductionFinite (a : MonoidAlgebra k (FreeMonoid X)) : Prop :=
  ∀ r : ℕ → Module.End k (MonoidAlgebra k (FreeMonoid X)), (∀ n, r n ∈ basicReductions S) →
    ∃ N, ∀ n ≥ N, r n (iter r a n) = iter r a n

/-- `a` is reduction-unique: it is reduction-finite, and all its irreducible images under
reductions agree. -/
def ReductionUnique (a : MonoidAlgebra k (FreeMonoid X)) : Prop :=
  ReductionFinite S a ∧ ∀ r ∈ reductions S, ∀ r' ∈ reductions S,
    r a ∈ irreducible S → r' a ∈ irreducible S → r a = r' a

/-- The two-sided ideal generated by the elements `W - f`. -/
noncomputable def ruleIdeal : TwoSidedIdeal (MonoidAlgebra k (FreeMonoid X)) :=
  TwoSidedIdeal.span {x | ∃ s ∈ S, x = word k s.W - s.f}

/-- (a) Every overlap ambiguity (`W = AB`, `W' = BC` with `A, B, C ≠ 1`) and every inclusion
ambiguity (`W' = A W C`, two different rules) is resolvable: `f C` and `A f'`, or `A f C` and
`f'`, have a common reduct. -/
def Resolvable : Prop :=
  (∀ s ∈ S, ∀ t ∈ S, ∀ A B C : FreeMonoid X, A ≠ 1 → B ≠ 1 → C ≠ 1 → s.W = A * B → t.W = B * C →
    ∃ r ∈ reductions S, ∃ r' ∈ reductions S, r (s.f * word k C) = r' (word k A * t.f)) ∧
  (∀ s ∈ S, ∀ t ∈ S, s ≠ t → ∀ A C : FreeMonoid X, t.W = A * s.W * C →
    ∃ r ∈ reductions S, ∃ r' ∈ reductions S, r (word k A * s.f * word k C) = r' t.f)

variable (lt : FreeMonoid X → FreeMonoid X → Prop)

/-- The span of the elements `u (W - f) v` with `u W v` smaller than `D`. -/
noncomputable def below (D : FreeMonoid X) : Submodule k (MonoidAlgebra k (FreeMonoid X)) :=
  Submodule.span k {x | ∃ s ∈ S, ∃ u v, lt (u * s.W * v) D ∧ x = s.rel u v}

/-- (a') Every ambiguity is resolvable relative to the order. -/
def ResolvableRel : Prop :=
  (∀ s ∈ S, ∀ t ∈ S, ∀ A B C : FreeMonoid X, A ≠ 1 → B ≠ 1 → C ≠ 1 → s.W = A * B → t.W = B * C →
    s.f * word k C - word k A * t.f ∈ below S lt (A * B * C)) ∧
  (∀ s ∈ S, ∀ t ∈ S, s ≠ t → ∀ A C : FreeMonoid X, t.W = A * s.W * C →
    word k A * s.f * word k C - t.f ∈ below S lt (A * s.W * C))

/-- The combinations of words smaller than `D`. -/
noncomputable def smaller (k : Type*) [CommRing k] (D : FreeMonoid X) :
    Submodule k (MonoidAlgebra k (FreeMonoid X)) :=
  MonoidAlgebra.supported k k {w | lt w D}

/-- The order is a semigroup partial order with the descending chain condition, compatible with
`S`. -/
structure Compatible : Prop where
  trans : ∀ {a b c}, lt a b → lt b c → lt a c
  wf : WellFounded lt
  mul : ∀ a {b c} d, lt b c → lt (a * b * d) (a * c * d)
  value : ∀ s ∈ S, s.f ∈ smaller lt k s.W

/-! ### Words and single reductions -/

theorem word_self (w : FreeMonoid X) : (word k w).coeff w = 1 := Finsupp.single_eq_same

theorem word_ne {w w' : FreeMonoid X} (h : w ≠ w') : (word k w).coeff w' = 0 := by
  rw [word, MonoidAlgebra.of_apply]
  exact Finsupp.single_eq_of_ne (by first | exact h | exact h.symm)

theorem word_mul (u v : FreeMonoid X) : word k (u * v) = word k u * word k v := map_mul _ u v

theorem word_one : word k (1 : FreeMonoid X) = 1 := map_one _

/-- To prove something linear for all elements it is enough to prove it for words. -/
theorem mem_of_words (P : Submodule k (MonoidAlgebra k (FreeMonoid X))) (h : ∀ w, word k w ∈ P)
    (a : MonoidAlgebra k (FreeMonoid X)) : a ∈ P := by
  induction a using MonoidAlgebra.induction_linear with
  | zero => exact P.zero_mem
  | add a b ha hb => exact P.add_mem ha hb
  | single w c =>
    have := P.smul_mem c (h w)
    rwa [word, MonoidAlgebra.of_apply, MonoidAlgebra.smul_single, smul_eq_mul, mul_one] at this

theorem mem_smaller {D : FreeMonoid X} {a : MonoidAlgebra k (FreeMonoid X)} :
    a ∈ smaller lt k D ↔ ∀ w, a.coeff w ≠ 0 → lt w D := by
  rw [smaller, MonoidAlgebra.mem_supported]
  exact ⟨fun h w hw => h (Finsupp.mem_support_iff.2 hw),
      fun h w hw => h w (Finsupp.mem_support_iff.1 hw)⟩

/-- A submodule that contains the words below `D` contains their combinations. -/
theorem smaller_le {D : FreeMonoid X} (P : Submodule k (MonoidAlgebra k (FreeMonoid X)))
    (h : ∀ w, lt w D → word k w ∈ P) : smaller lt k D ≤ P := by
  rw [smaller, MonoidAlgebra.supported_eq_span_single, Submodule.span_le]
  rintro _ ⟨w, hw, rfl⟩
  exact h w hw

theorem word_mem_smaller {w D : FreeMonoid X} (h : lt w D) : word k w ∈ smaller lt k D :=
  Finsupp.single_mem_supported k _ h

theorem red_apply (s : Rule X k) (u v : FreeMonoid X) (a : MonoidAlgebra k (FreeMonoid X)) :
    s.red u v a = a - a.coeff (u * s.W * v) • s.rel u v := rfl

theorem rel_eq (s : Rule X k) (u v : FreeMonoid X) :
    s.rel u v = word k (u * s.W * v) - word k u * s.f * word k v := by
  rw [Rule.rel, word_mul, word_mul, mul_sub, sub_mul]

/-- The reduction at `u W v` sends the word `u W v` to `u f v`. -/
theorem red_word (s : Rule X k) (u v : FreeMonoid X) :
    s.red u v (word k (u * s.W * v)) = word k u * s.f * word k v := by
  rw [red_apply, word_self, one_smul, rel_eq, sub_sub_cancel]

/-- It fixes every other word. -/
theorem red_word_of_ne (s : Rule X k) {u v w : FreeMonoid X} (h : w ≠ u * s.W * v) :
    s.red u v (word k w) = word k w := by
  rw [red_apply, word_ne h, zero_smul, sub_zero]

variable {S lt}

theorem red_mem {s : Rule X k} (hs : s ∈ S) (u v : FreeMonoid X) : s.red u v ∈ reductions S :=
  Submonoid.subset_closure ⟨s, hs, u, v, rfl⟩

/-- Reductions fix the irreducible elements. -/
theorem fix_of_irreducible {a : MonoidAlgebra k (FreeMonoid X)} (ha : a ∈ irreducible S)
    {r : Module.End k (MonoidAlgebra k (FreeMonoid X))} (hr : r ∈ reductions S) : r a = a := by
  induction hr using Submonoid.closure_induction with
  | mem r hr =>
    obtain ⟨s, hs, u, v, rfl⟩ := hr
    rw [red_apply, ha s hs, zero_smul, sub_zero]
  | one => rfl
  | mul r r' _ _ h h' => rw [Module.End.mul_apply, h', h]

/-! ### The order -/

namespace Compatible

variable (h : Compatible S lt)
include h

theorem irrefl (a : FreeMonoid X) : ¬ lt a a := fun ha => by
  induction a using h.wf.induction with
  | _ a ih => exact ih a ha ha

theorem smaller_mono {D E : FreeMonoid X} (hDE : lt D E) : smaller lt k D ≤ smaller lt k E :=
  smaller_le lt _ fun _ hw => word_mem_smaller lt (h.trans hw hDE)

theorem mul_smaller {D : FreeMonoid X} {a : MonoidAlgebra k (FreeMonoid X)} (ha : a ∈
    smaller lt k D)
    (u v : FreeMonoid X) : word k u * a * word k v ∈ smaller lt k (u * D * v) := by
  let P := (smaller lt k (u * D * v)).comap
    ((LinearMap.mulRight k (word k v)).comp (LinearMap.mulLeft k (word k u)))
  suffices hP : smaller lt k D ≤ P from hP ha
  refine smaller_le lt P fun w hw => ?_
  change word k u * word k w * word k v ∈ smaller lt k (u * D * v)
  rw [← word_mul, ← word_mul]
  exact word_mem_smaller lt (h.mul u v hw)

/-- `u f v` is a combination of words smaller than `u W v`. -/
theorem value_mem {s : Rule X k} (hs : s ∈ S) (u v : FreeMonoid X) :
    word k u * s.f * word k v ∈ smaller lt k (u * s.W * v) :=
  h.mul_smaller (h.value s hs) u v

theorem value_coeff {s : Rule X k} (hs : s ∈ S) (u v : FreeMonoid X) :
    (word k u * s.f * word k v).coeff (u * s.W * v) = 0 := by
  by_contra hne
  exact h.irrefl _ ((mem_smaller lt).1 (h.value_mem hs u v) _ hne)

theorem below_mono {D E : FreeMonoid X} (hDE : lt D E) : below S lt D ≤ below S lt E := by
  refine Submodule.span_mono ?_
  rintro _ ⟨s, hs, u, v, hlt, rfl⟩
  exact ⟨s, hs, u, v, h.trans hlt hDE, rfl⟩

theorem mul_below {D : FreeMonoid X} {a : MonoidAlgebra k (FreeMonoid X)} (ha : a ∈ below S lt D)
    (u v : FreeMonoid X) : word k u * a * word k v ∈ below S lt (u * D * v) := by
  induction ha using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨s, hs, u', v', hlt, rfl⟩ := hx
    have he : word k u * s.rel u' v' * word k v = s.rel (u * u') (v' * v) := by
      simp only [Rule.rel, word_mul, mul_assoc]
    have hlt' : lt (u * u' * s.W * (v' * v)) (u * D * v) := by
      have := h.mul u v hlt
      simpa only [mul_assoc] using this
    rw [he]
    exact Submodule.subset_span ⟨s, hs, u * u', v' * v, hlt', rfl⟩
  | zero => rw [mul_zero, zero_mul]; exact Submodule.zero_mem _
  | add x y _ _ hx hy => rw [mul_add, add_mul]; exact Submodule.add_mem _ hx hy
  | smul c x _ hx => rw [mul_smul_comm, smul_mul_assoc]; exact Submodule.smul_mem _ c hx

/-- A combination of words below `D` stays one under reductions, and changes by an element of
`below D`. -/
theorem reduce_smaller {D : FreeMonoid X} {r : Module.End k (MonoidAlgebra k (FreeMonoid X))}
    (hr : r ∈ reductions S) : ∀ a ∈ smaller lt k D, r a ∈ smaller lt k D ∧ a - r a ∈
        below S lt D := by
  induction hr using Submonoid.closure_induction with
  | mem r hr =>
    obtain ⟨s, hs, u, v, rfl⟩ := hr
    intro a ha
    rw [red_apply, sub_sub_cancel]
    by_cases h0 : a.coeff (u * s.W * v) = 0
    · rw [h0, zero_smul, sub_zero]
      exact ⟨ha, Submodule.zero_mem _⟩
    · have hlt : lt (u * s.W * v) D := (mem_smaller lt).1 ha _ h0
      refine ⟨Submodule.sub_mem _ ha (Submodule.smul_mem _ _ ?_),
        Submodule.smul_mem _ _ (Submodule.subset_span ⟨s, hs, u, v, hlt, rfl⟩)⟩
      rw [rel_eq]
      exact Submodule.sub_mem _ (word_mem_smaller lt hlt) (h.smaller_mono hlt (h.value_mem hs u v))
  | one =>
    intro a ha
    rw [Module.End.one_apply, sub_self]
    exact ⟨ha, Submodule.zero_mem _⟩
  | mul r r' _ _ hr hr' =>
    intro a ha
    obtain ⟨h1, h2⟩ := hr' a ha
    obtain ⟨h3, h4⟩ := hr _ h1
    refine ⟨h3, ?_⟩
    rw [Module.End.mul_apply, ← sub_add_sub_cancel a (r' a)]
    exact Submodule.add_mem _ h2 h4

/-! ### Every element is reduction-finite and has an irreducible form -/

omit h in
/-- A composition of reductions either fixes a word, or it is a first step followed by other
reductions. -/
theorem first_step (D : FreeMonoid X) {r : Module.End k (MonoidAlgebra k (FreeMonoid X))}
    (hr : r ∈ reductions S) : r (word k D) = word k D ∨
      ∃ s ∈ S, ∃ u v, D = u * s.W * v ∧ ∃ r' ∈ reductions S, r (word k D) =
          r' (word k u * s.f * word k v) := by
  induction hr using Submonoid.closure_induction_right with
  | one => exact Or.inl rfl
  | mul_right r hr t ht ih =>
    obtain ⟨s, hs, u, v, rfl⟩ := ht
    by_cases hD : D = u * s.W * v
    · subst hD
      exact Or.inr ⟨s, hs, u, v, rfl, r, hr, by rw [Module.End.mul_apply, red_word]⟩
    · rwa [Module.End.mul_apply, red_word_of_ne s hD]

omit h in
/-- A word is irreducible, or it has the form `u W v`. -/
theorem word_cases (S : Set (Rule X k)) (D : FreeMonoid X) :
    word k D ∈ irreducible S ∨ ∃ s ∈ S, ∃ u v, D = u * s.W * v := by
  by_cases hD : ∃ s ∈ S, ∃ u v, D = u * s.W * v
  · exact Or.inr hD
  · exact Or.inl fun s hs u v => word_ne fun he => hD ⟨s, hs, u, v, he⟩

/-- After any reductions, further reductions lead to an irreducible element. -/
theorem exists_irreducible (a : MonoidAlgebra k (FreeMonoid X)) :
    ∀ r ∈ reductions S, ∃ r' ∈ reductions S, r' (r a) ∈ irreducible S := by
  let P : Submodule k (MonoidAlgebra k (FreeMonoid X)) :=
    { carrier := {a | ∀ r ∈ reductions S, ∃ r' ∈ reductions S, r' (r a) ∈ irreducible S}
      zero_mem' := fun r _ => ⟨1, one_mem _, by rw [map_zero, map_zero]; exact Submodule.zero_mem _⟩
      smul_mem' := fun c a ha r hr => by
        obtain ⟨r', hr', h'⟩ := ha r hr
        exact ⟨r', hr', by rw [map_smul, map_smul]; exact Submodule.smul_mem _ _ h'⟩
      add_mem' := fun {a b} ha hb r hr => by
        obtain ⟨r', hr', h'⟩ := ha r hr
        obtain ⟨r₁, hr₁, h₁⟩ := hb (r' * r) (mul_mem hr' hr)
        refine ⟨r₁ * r', mul_mem hr₁ hr', ?_⟩
        rw [map_add, map_add]
        refine Submodule.add_mem _ ?_ h₁
        rw [Module.End.mul_apply, fix_of_irreducible h' hr₁]
        exact h' }
  suffices hP : ∀ D : FreeMonoid X, word k D ∈ P from mem_of_words P hP a
  intro D
  induction D using h.wf.induction with
  | _ D ih =>
    have key : ∀ s ∈ S, ∀ u v, D = u * s.W * v → word k u * s.f * word k v ∈ P := by
      rintro s hs u v rfl
      exact smaller_le lt P ih (h.value_mem hs u v)
    intro r hr
    rcases first_step D hr with h0 | ⟨s, hs, u, v, hD, r₁, hr₁, h₁⟩
    · rw [h0]
      rcases word_cases S D with hD | ⟨s, hs, u, v, hD⟩
      · exact ⟨1, one_mem _, hD⟩
      · obtain ⟨r', hr', h'⟩ := key s hs u v hD 1 (one_mem _)
        refine ⟨r' * s.red u v, mul_mem hr' (red_mem hs u v), ?_⟩
        rw [Module.End.mul_apply, hD, red_word]
        exact h'
    · rw [h₁]
      exact key s hs u v hD r₁ hr₁

omit h in
theorem iter_add (r : ℕ → Module.End k (MonoidAlgebra k (FreeMonoid X))) (a b) (n : ℕ) :
    iter r (a + b) n = iter r a n + iter r b n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iter, iter, iter, ih, map_add]

omit h in
theorem iter_smul (r : ℕ → Module.End k (MonoidAlgebra k (FreeMonoid X))) (c : k) (a) (n : ℕ) :
    iter r (c • a) n = c • iter r a n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iter, iter, ih, map_smul]

omit h in
theorem iter_shift (r : ℕ → Module.End k (MonoidAlgebra k (FreeMonoid X))) (a) (m n : ℕ) :
    iter r a (m + n) = iter (fun i => r (m + i)) (iter r a m) n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [← add_assoc, iter, ih, iter]

/-- The chain condition makes every element reduction-finite. -/
theorem reductionFinite (a : MonoidAlgebra k (FreeMonoid X)) : ReductionFinite S a := by
  let P : Submodule k (MonoidAlgebra k (FreeMonoid X)) :=
    { carrier := {a | ReductionFinite S a}
      zero_mem' := fun r _ => ⟨0, fun n _ => by
        have : iter r (0 : MonoidAlgebra k (FreeMonoid X)) n = 0 := by
          have := iter_smul r (0 : k) 0 n
          rwa [zero_smul, zero_smul] at this
        rw [this, map_zero]⟩
      smul_mem' := fun c a ha r hr => by
        obtain ⟨N, hN⟩ := ha r hr
        exact ⟨N, fun n hn => by rw [iter_smul, map_smul, hN n hn]⟩
      add_mem' := fun {a b} ha hb r hr => by
        obtain ⟨N, hN⟩ := ha r hr
        obtain ⟨M, hM⟩ := hb r hr
        exact ⟨max N M, fun n hn => by
          rw [iter_add, map_add, hN n (le_of_max_le_left hn), hM n (le_of_max_le_right hn)]⟩ }
  suffices hP : ∀ D : FreeMonoid X, word k D ∈ P from mem_of_words P hP a
  intro D
  induction D using h.wf.induction with
  | _ D ih =>
    intro r hr
    by_cases hall : ∀ n, iter r (word k D) n = word k D
    · exact ⟨0, fun n _ => by
        have := hall (n + 1)
        rw [iter] at this
        rw [this, hall n]⟩
    · have hex : ∃ n, iter r (word k D) n ≠ word k D := by
        by_contra hc
        exact hall fun n => by_contra fun hn => hc ⟨n, hn⟩
      have step : ∃ m, iter r (word k D) m = word k D ∧ r m (word k D) ≠ word k D := by
        by_contra hc
        obtain ⟨n, hn⟩ := hex
        refine hn ?_
        clear hn
        induction n with
        | zero => rfl
        | succ n ihn =>
          rw [iter, ihn]
          exact by_contra fun hne => hc ⟨n, ihn, hne⟩
      obtain ⟨m, hm, hne⟩ := step
      obtain ⟨s, hs, u, v, hrm⟩ := hr m
      have hD : D = u * s.W * v := by
        by_contra hD
        exact hne (by rw [hrm, red_word_of_ne s hD])
      have hnext : iter r (word k D) (m + 1) = word k u * s.f * word k v := by
        rw [iter, hm, hrm, hD, red_word]
      have hmem : word k u * s.f * word k v ∈ P := by
        refine smaller_le lt P ih ?_
        rw [hD]
        exact h.value_mem hs u v
      obtain ⟨N, hN⟩ := hmem (fun i => r (m + 1 + i)) (fun i => hr _)
      refine ⟨m + 1 + N, fun n hn => ?_⟩
      obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le (le_of_add_le_left hn)
      rw [iter_shift, hnext]
      exact hN j (by omega)

/-! ### Elements with one irreducible form -/

/-- `x` is an irreducible form of `a`, and the only one. -/
def Form (S : Set (Rule X k)) (a x : MonoidAlgebra k (FreeMonoid X)) : Prop :=
  ∀ r ∈ reductions S, r a ∈ irreducible S → r a = x

omit h in
theorem form_iff {a : MonoidAlgebra k (FreeMonoid X)} {r :
    Module.End k (MonoidAlgebra k (FreeMonoid X))}
    (hu : ReductionUnique S a) (hr : r ∈ reductions S) (hi : r a ∈ irreducible S) :
        Form S a (r a) :=
  fun _ hr' hi' => hu.2 _ hr' _ hr hi' hi

theorem Form.unique {a x : MonoidAlgebra k (FreeMonoid X)} (hx : Form S a x) :
    ReductionUnique S a :=
  ⟨h.reductionFinite a, fun r hr r' hr' hi hi' => (hx r hr hi).trans (hx r' hr' hi').symm⟩

theorem exists_form {a : MonoidAlgebra k (FreeMonoid X)} (hu : ReductionUnique S a) :
    ∃ r ∈ reductions S, r a ∈ irreducible S ∧ Form S a (r a) := by
  obtain ⟨r, hr, hi⟩ := h.exists_irreducible a 1 (one_mem _)
  exact ⟨r, hr, hi, form_iff hu hr hi⟩

/-- The irreducible form of a sum is the sum of the irreducible forms. -/
theorem form_add {a b x y : MonoidAlgebra k (FreeMonoid X)} (ha : Form S a x) (hb : Form S b y) :
    Form S (a + b) (x + y) := by
  intro r hr hi
  obtain ⟨r', hr', h'⟩ := h.exists_irreducible a r hr
  obtain ⟨r₁, hr₁, h₁⟩ := h.exists_irreducible b (r' * r) (mul_mem hr' hr)
  have ea : r₁ (r' (r a)) = x := by
    rw [fix_of_irreducible h' hr₁]
    exact ha _ (mul_mem hr' hr) h'
  have eb : r₁ (r' (r b)) = y := hb _ (mul_mem hr₁ (mul_mem hr' hr)) h₁
  rw [← ea, ← eb, ← map_add, ← map_add, ← map_add, fix_of_irreducible hi hr',
      fix_of_irreducible hi hr₁]

theorem form_smul (c : k) {a x : MonoidAlgebra k (FreeMonoid X)} (hx : Form S a x) :
    Form S (c • a) (c • x) := by
  intro r hr hi
  obtain ⟨r', hr', h'⟩ := h.exists_irreducible a r hr
  have := hx _ (mul_mem hr' hr) h'
  rw [← this, Module.End.mul_apply, ← map_smul, ← map_smul, fix_of_irreducible hi hr']

/-- The reduction-unique elements form a submodule. -/
def unique : Submodule k (MonoidAlgebra k (FreeMonoid X)) where
  carrier := {a | ReductionUnique S a}
  zero_mem' := Form.unique h (x := 0) fun r _ _ => map_zero r
  smul_mem' c a ha := by
    obtain ⟨r, _, _, hf⟩ := h.exists_form ha
    exact Form.unique h (h.form_smul c hf)
  add_mem' ha hb := by
    obtain ⟨r, _, _, hf⟩ := h.exists_form ha
    obtain ⟨r', _, _, hf'⟩ := h.exists_form hb
    exact Form.unique h (h.form_add hf hf')

/-- The elements whose only irreducible form is `0`. -/
def null : Submodule k (MonoidAlgebra k (FreeMonoid X)) where
  carrier := {a | Form S a 0}
  zero_mem' := fun r _ _ => map_zero r
  smul_mem' c a ha := by
    have := h.form_smul c ha
    rwa [smul_zero] at this
  add_mem' ha hb := by
    have := h.form_add ha hb
    rwa [add_zero] at this

/-- One reduction sends `u (W - f) v` to `0`. -/
theorem rel_null {s : Rule X k} (hs : s ∈ S) (u v : FreeMonoid X) (hu :
    ReductionUnique S (s.rel u v)) :
    s.rel u v ∈ h.null := by
  have h0 : s.red u v (s.rel u v) = 0 := by
    have hc : (s.rel u v).coeff (u * s.W * v) = 1 := by
      rw [rel_eq, MonoidAlgebra.coeff_sub, Finsupp.sub_apply, word_self, h.value_coeff hs, sub_zero]
    rw [red_apply, hc, one_smul, sub_self]
  have := form_iff hu (red_mem hs u v) (by rw [h0]; exact Submodule.zero_mem _)
  rwa [h0] at this

theorem below_null {D : FreeMonoid X} (hD : ∀ w, lt w D → ReductionUnique S (word k w)) :
    below S lt D ≤ h.null := by
  refine Submodule.span_le.2 ?_
  rintro _ ⟨s, hs, u, v, hlt, rfl⟩
  refine h.rel_null hs u v (smaller_le lt h.unique hD ?_)
  rw [rel_eq]
  exact Submodule.sub_mem _ (word_mem_smaller lt hlt) (h.smaller_mono hlt (h.value_mem hs u v))

/-! ### (a) implies (a') -/

theorem resolvableRel (ha : Resolvable S) : ResolvableRel S lt := by
  have key : ∀ {D a b} {r r' : Module.End k (MonoidAlgebra k (FreeMonoid X))}, a ∈ smaller lt k D →
      b ∈ smaller lt k D → r ∈ reductions S → r' ∈ reductions S → r a = r' b → a - b ∈
          below S lt D := by
    intro D a b r r' ha hb hr hr' he
    have h1 := (h.reduce_smaller hr a ha).2
    have h2 := (h.reduce_smaller hr' b hb).2
    have := Submodule.sub_mem _ h1 h2
    rwa [he, sub_sub_sub_cancel_right] at this
  constructor
  · intro s hs t ht A B C hA hB hC hsW htW
    obtain ⟨r, hr, r', hr', he⟩ := ha.1 s hs t ht A B C hA hB hC hsW htW
    refine key ?_ ?_ hr hr' he
    · have := h.value_mem hs 1 C
      rwa [word_one, one_mul, one_mul, hsW] at this
    · have := h.value_mem ht A 1
      rwa [word_one, mul_one, mul_one, htW, ← mul_assoc] at this
  · intro s hs t ht hne A C htW
    obtain ⟨r, hr, r', hr', he⟩ := ha.2 s hs t ht hne A C htW
    refine key (h.value_mem hs A C) ?_ hr hr' he
    have := h.value t ht
    rwa [htW] at this

/-! ### (a') implies (b) -/

omit h in
/-- Two occurrences of words in one word: side by side, one inside the other, or overlapping. -/
theorem position {a₁ W₁ b₁ a₂ W₂ b₂ : FreeMonoid X} (e : a₁ * W₁ * b₁ = a₂ * W₂ * b₂)
    (hl : a₁.length ≤ a₂.length) :
    (∃ m, a₂ = a₁ * W₁ * m ∧ b₁ = m * W₂ * b₂) ∨
    (∃ x y, W₁ = x * W₂ * y ∧ a₂ = a₁ * x ∧ b₂ = y * b₁) ∨
    (∃ y, W₂ = W₁ * y ∧ a₂ = a₁ ∧ b₁ = y * b₂) ∨
    (∃ A B C, A ≠ 1 ∧ B ≠ 1 ∧ C ≠ 1 ∧ W₁ = A * B ∧ W₂ = B * C ∧ a₂ = a₁ * A ∧ b₁ = C * b₂) := by
  have e' : a₁ * (W₁ * b₁) = a₂ * (W₂ * b₂) := by rwa [← mul_assoc, ← mul_assoc]
  obtain ⟨a', rfl⟩ : ∃ a', a₂ = a₁ * a' := by
    obtain ⟨c, hc⟩ := List.prefix_of_prefix_length_le (l₁ := a₁.toList) (l₂ := a₂.toList)
      (l₃ := (a₁ * (W₁ * b₁)).toList) ⟨(W₁ * b₁).toList, rfl⟩ ⟨(W₂ * b₂).toList,
          congrArg FreeMonoid.toList e'.symm⟩ hl
    exact ⟨FreeMonoid.ofList c, hc.symm⟩
  rw [mul_assoc a₁ a', mul_right_inj] at e'
  rcases List.append_eq_append_iff.1 (congrArg FreeMonoid.toList e') with ⟨c, h1, h2⟩ | ⟨c, h1, h2⟩
  · exact Or.inl ⟨FreeMonoid.ofList c, by rw [mul_assoc]; exact congrArg (a₁ * ·) h1,
      by rw [mul_assoc]; exact h2⟩
  · change W₁ = a' * FreeMonoid.ofList c at h1
    have h2' : W₂ * b₂ = FreeMonoid.ofList c * b₁ := h2
    generalize FreeMonoid.ofList c = B at h1 h2'
    subst h1
    rcases List.append_eq_append_iff.1 (congrArg FreeMonoid.toList h2') with ⟨d, h3, h4⟩ | ⟨d,
        h3, h4⟩
    · refine Or.inr (Or.inl ⟨a', FreeMonoid.ofList d, ?_, rfl, h4⟩)
      rw [mul_assoc]
      exact congrArg (a' * ·) h3
    · change W₂ = B * FreeMonoid.ofList d at h3
      change b₁ = FreeMonoid.ofList d * b₂ at h4
      generalize FreeMonoid.ofList d = C at h3 h4
      by_cases hA : a' = 1
      · exact Or.inr (Or.inr (Or.inl ⟨C, by rw [hA, one_mul, h3], by rw [hA, mul_one], h4⟩))
      by_cases hB : B = 1
      · exact Or.inl ⟨1, by rw [hB, mul_one, mul_one], by rw [h3, hB, h4]; simp only [one_mul]⟩
      by_cases hC : C = 1
      · exact Or.inr (Or.inl ⟨a', 1, by rw [h3, hC, mul_one, mul_one], rfl, by rw [h4, hC,
          one_mul, one_mul]⟩)
      exact Or.inr (Or.inr (Or.inr ⟨a', B, C, hA, hB, hC, rfl, h3, rfl, h4⟩))

/-- `u x q (W - f) v` lies below `u E q W v` if `x` is a combination of words smaller than `E`. -/
theorem mul_rel_mem {t : Rule X k} (ht : t ∈ S) {E : FreeMonoid X} {x :
    MonoidAlgebra k (FreeMonoid X)}
    (hx : x ∈ smaller lt k E) (u q v : FreeMonoid X) :
    word k u * x * t.rel q v ∈ below S lt (u * E * (q * t.W * v)) := by
  let P := (below S lt (u * E * (q * t.W * v))).comap
    ((LinearMap.mulRight k (t.rel q v)).comp (LinearMap.mulLeft k (word k u)))
  suffices hP : smaller lt k E ≤ P from hP hx
  refine smaller_le lt P fun w hw => ?_
  change word k u * word k w * t.rel q v ∈ below S lt (u * E * (q * t.W * v))
  refine Submodule.subset_span ⟨t, ht, u * w * q, v, ?_, ?_⟩
  · have := h.mul u (q * t.W * v) hw
    simpa only [mul_assoc] using this
  · simp only [Rule.rel, word_mul, mul_assoc]

/-- `u (W - f) q x v` lies below `u W q E v` if `x` is a combination of words smaller than `E`. -/
theorem rel_mul_mem {s : Rule X k} (hs : s ∈ S) {E : FreeMonoid X} {x :
    MonoidAlgebra k (FreeMonoid X)}
    (hx : x ∈ smaller lt k E) (u q v : FreeMonoid X) :
    s.rel u q * x * word k v ∈ below S lt (u * s.W * q * E * v) := by
  let P := (below S lt (u * s.W * q * E * v)).comap
    ((LinearMap.mulRight k (word k v)).comp (LinearMap.mulLeft k (s.rel u q)))
  suffices hP : smaller lt k E ≤ P from hP hx
  refine smaller_le lt P fun w hw => ?_
  change s.rel u q * word k w * word k v ∈ below S lt (u * s.W * q * E * v)
  refine Submodule.subset_span ⟨s, hs, u, q * w * v, ?_, ?_⟩
  · have := h.mul (u * s.W * q) v hw
    simpa only [mul_assoc] using this
  · simp only [Rule.rel, word_mul, mul_assoc]

/-- Two first steps from one word differ by an element of the span below it. -/
theorem steps (hr : ResolvableRel S lt) {s t : Rule X k} (hs : s ∈ S) (ht : t ∈ S)
    {a₁ b₁ a₂ b₂ : FreeMonoid X} (e : a₁ * s.W * b₁ = a₂ * t.W * b₂) (hl : a₁.length ≤ a₂.length) :
    word k a₁ * s.f * word k b₁ - word k a₂ * t.f * word k b₂ ∈ below S lt (a₁ * s.W * b₁) := by
  rcases position e hl with ⟨m, rfl, rfl⟩ | ⟨x, y, hW, rfl, rfl⟩ | ⟨y, hW, rfl, rfl⟩ |
    ⟨A, B, C, hA, hB, hC, h1, h2, rfl, rfl⟩
  · have h1 := h.mul_rel_mem ht (h.value s hs) a₁ m b₂
    have h2 := h.rel_mul_mem hs (h.value t ht) a₁ m b₂
    have h3 : a₁ * s.W * m * t.W * b₂ = a₁ * s.W * (m * t.W * b₂) := by simp only [mul_assoc]
    rw [h3] at h2
    have := Submodule.sub_mem _ h2 h1
    convert Submodule.neg_mem _ this using 1
    simp only [Rule.rel, word_mul]
    noncomm_ring
  · by_cases hst : t = s
    · subst hst
      have hlen := congrArg FreeMonoid.length hW
      rw [FreeMonoid.length_mul, FreeMonoid.length_mul] at hlen
      obtain rfl : x = 1 := FreeMonoid.length_eq_zero.1 (by omega)
      obtain rfl : y = 1 := FreeMonoid.length_eq_zero.1 (by omega)
      rw [mul_one, one_mul, sub_self]
      exact Submodule.zero_mem _
    · have := h.mul_below (hr.2 t ht s hs hst x y hW) a₁ b₁
      rw [← hW] at this
      convert Submodule.neg_mem _ this using 1
      simp only [word_mul]
      noncomm_ring
  · by_cases hst : s = t
    · subst hst
      have hlen := congrArg FreeMonoid.length hW
      rw [FreeMonoid.length_mul] at hlen
      obtain rfl : y = 1 := FreeMonoid.length_eq_zero.1 (by omega)
      rw [one_mul, sub_self]
      exact Submodule.zero_mem _
    · have := h.mul_below (hr.2 s hs t ht hst 1 y (by rw [one_mul]; exact hW)) a₂ b₂
      rw [one_mul, ← mul_assoc, mul_assoc _ y b₂] at this
      convert this using 1
      simp only [word_mul, word_one]
      noncomm_ring
  · have := h.mul_below (hr.1 s hs t ht A B C hA hB hC h1 h2) a₁ b₂
    rw [← h1, ← mul_assoc, mul_assoc _ C b₂] at this
    convert this using 1
    simp only [word_mul]
    noncomm_ring

theorem reductionUnique_word (hr : ResolvableRel S lt) (D : FreeMonoid X) :
    ReductionUnique S (word k D) := by
  induction D using h.wf.induction with
  | _ D ih =>
    refine ⟨h.reductionFinite _, fun r hr₀ r' hr₀' hi hi' => ?_⟩
    rcases word_cases S D with hD | ⟨s₀, hs₀, u₀, v₀, hD₀⟩
    · rw [fix_of_irreducible hD hr₀, fix_of_irreducible hD hr₀']
    have hnot : ¬ word k D ∈ irreducible S ∨ (1 : k) = 0 := by
      by_cases h1 : (1 : k) = 0
      · exact Or.inr h1
      · refine Or.inl fun hc => h1 ?_
        have := hc s₀ hs₀ u₀ v₀
        rwa [← hD₀, word_self] at this
    rcases hnot with hnot | h1
    swap
    · rw [← one_smul k (r (word k D)), ← one_smul k (r' (word k D)), h1, zero_smul, zero_smul]
    rcases first_step D hr₀ with h0 | ⟨s, hs, u, v, hD, r₁, hr₁, h₁⟩
    · exact absurd (h0 ▸ hi) hnot
    rcases first_step D hr₀' with h0 | ⟨t, ht, u', v', hD', r₁', hr₁', h₁'⟩
    · exact absurd (h0 ▸ hi') hnot
    have hdiff : word k u * s.f * word k v - word k u' * t.f * word k v' ∈ below S lt D := by
      rcases le_total u.length u'.length with hl | hl
      · have := h.steps hr hs ht (hD.symm.trans hD') hl
        rwa [← hD] at this
      · have := h.steps hr ht hs (hD'.symm.trans hD) hl
        rw [← hD'] at this
        rw [← neg_sub]
        exact Submodule.neg_mem _ this
    have hz := h.below_null ih hdiff
    have hu' : ReductionUnique S (word k u' * t.f * word k v') := by
      refine smaller_le lt h.unique ih ?_
      rw [hD']
      exact h.value_mem ht u' v'
    rw [h₁] at hi ⊢
    rw [h₁'] at hi' ⊢
    have := h.form_add hz (form_iff hu' hr₁' hi')
    rw [sub_add_cancel, zero_add] at this
    exact this r₁ hr₁ hi

theorem reductionUnique (hr : ResolvableRel S lt) (a : MonoidAlgebra k (FreeMonoid X)) :
    ReductionUnique S a :=
  mem_of_words h.unique (h.reductionUnique_word hr) a

/-! ### (b) implies (a) -/

theorem resolvable (hb : ∀ a : MonoidAlgebra k (FreeMonoid X), ReductionUnique S a) :
    Resolvable S := by
  have key : ∀ {D a b} {q q' : Module.End k (MonoidAlgebra k (FreeMonoid X))}, q ∈ reductions S →
      q' ∈ reductions S → q (word k D) = a → q' (word k D) = b →
      ∃ r ∈ reductions S, ∃ r' ∈ reductions S, r a = r' b := by
    rintro D _ _ q q' hq hq' rfl rfl
    obtain ⟨r, hr, hi⟩ := h.exists_irreducible (word k D) q hq
    obtain ⟨r', hr', hi'⟩ := h.exists_irreducible (word k D) q' hq'
    exact ⟨r, hr, r', hr', (hb (word k D)).2 _ (mul_mem hr hq) _ (mul_mem hr' hq') hi hi'⟩
  constructor
  · intro s hs t ht A B C _ _ _ hsW htW
    refine key (D := A * B * C) (red_mem hs 1 C) (red_mem ht A 1) ?_ ?_
    · have := red_word s 1 C
      rwa [word_one, one_mul, one_mul, hsW] at this
    · have := red_word t A 1
      rwa [word_one, mul_one, mul_one, htW, ← mul_assoc] at this
  · intro s hs t ht _ A C htW
    refine key (D := A * s.W * C) (red_mem hs A C) (red_mem ht 1 1) (red_word s A C) ?_
    have := red_word t 1 1
    rwa [word_one, mul_one, mul_one, one_mul, one_mul, htW] at this

/-! ### The quotient -/

omit h in
theorem rel_mem_ideal {s : Rule X k} (hs : s ∈ S) (u v : FreeMonoid X) : s.rel u v ∈ ruleIdeal S :=
  TwoSidedIdeal.mul_mem_right _ _ _
    (TwoSidedIdeal.mul_mem_left _ _ _ (TwoSidedIdeal.subset_span ⟨s, hs, rfl⟩))

omit h in
theorem smul_mem_ideal (c : k) {a : MonoidAlgebra k (FreeMonoid X)} (ha : a ∈ ruleIdeal S) :
    c • a ∈ ruleIdeal S := by
  rw [Algebra.smul_def]
  exact TwoSidedIdeal.mul_mem_left _ _ _ ha

omit h in
/-- Reductions do not change the class modulo the ideal. -/
theorem sub_mem_ideal {r : Module.End k (MonoidAlgebra k (FreeMonoid X))} (hr : r ∈ reductions S) :
    ∀ a, r a - a ∈ ruleIdeal S := by
  induction hr using Submonoid.closure_induction with
  | mem r hr =>
    obtain ⟨s, hs, u, v, rfl⟩ := hr
    intro a
    rw [red_apply, sub_sub_cancel_left]
    exact TwoSidedIdeal.neg_mem _ (smul_mem_ideal _ (rel_mem_ideal hs u v))
  | one => exact fun a => by rw [Module.End.one_apply, sub_self]; exact TwoSidedIdeal.zero_mem _
  | mul r r' _ _ hr hr' =>
    intro a
    rw [Module.End.mul_apply, ← sub_add_sub_cancel _ (r' a)]
    exact TwoSidedIdeal.add_mem _ (hr _) (hr' a)

/-- If every element is reduction-unique, the elements of the ideal have irreducible form `0`. -/
theorem ideal_null (hb : ∀ a : MonoidAlgebra k (FreeMonoid X), ReductionUnique S a)
    {a : MonoidAlgebra k (FreeMonoid X)} (ha : a ∈ ruleIdeal S) : a ∈ h.null := by
  rw [ruleIdeal, TwoSidedIdeal.mem_span_iff_mem_addSubgroup_closure] at ha
  refine (AddSubgroup.closure_le h.null.toAddSubgroup).2 ?_ ha
  rintro _ ⟨_, ⟨a, -, _, ⟨s, hs, rfl⟩, rfl⟩, b, -, rfl⟩
  change a * (word k s.W - s.f) * b ∈ h.null
  let P : Submodule k (MonoidAlgebra k (FreeMonoid X)) :=
    h.null.comap (LinearMap.mulLeft k (a * (word k s.W - s.f)))
  refine mem_of_words P (fun v => ?_) b
  let Q : Submodule k (MonoidAlgebra k (FreeMonoid X)) :=
    h.null.comap (LinearMap.mulRight k ((word k s.W - s.f) * word k v))
  have hQ : a ∈ Q := by
    refine mem_of_words Q (fun u => ?_) a
    change word k u * ((word k s.W - s.f) * word k v) ∈ h.null
    rw [← mul_assoc]
    exact h.rel_null hs u v (hb _)
  change a * ((word k s.W - s.f) * word k v) ∈ h.null at hQ
  change a * (word k s.W - s.f) * word k v ∈ h.null
  rwa [mul_assoc]

end Compatible

/-- The class of an irreducible element in the quotient by the ideal of the rules. -/
noncomputable def toQuotient (S : Set (Rule X k)) (a : irreducible S) :
    (ruleIdeal S).ringCon.Quotient :=
  (ruleIdeal S).ringCon.mk' a

theorem toQuotient_eq {a b : irreducible S} :
    toQuotient S a = toQuotient S b ↔ (a - b : MonoidAlgebra k (FreeMonoid X)) ∈ ruleIdeal S := by
  rw [← TwoSidedIdeal.rel_iff]
  exact RingCon.eq _

namespace Compatible

variable (h : Compatible S lt)
include h

theorem toQuotient_surjective : Function.Surjective (toQuotient S) := by
  intro q
  obtain ⟨a, rfl⟩ := Quotient.exists_rep q
  obtain ⟨r, hr, hi⟩ := h.exists_irreducible a 1 (one_mem _)
  refine ⟨⟨r a, hi⟩, (RingCon.eq _).2 ?_⟩
  rw [TwoSidedIdeal.rel_iff]
  exact sub_mem_ideal hr a

theorem toQuotient_bijective (hb : ∀ a : MonoidAlgebra k (FreeMonoid X), ReductionUnique S a) :
    Function.Bijective (toQuotient S) := by
  refine ⟨fun a b hab => ?_, h.toQuotient_surjective⟩
  have h0 := h.ideal_null hb (toQuotient_eq.1 hab)
  exact Subtype.ext (sub_eq_zero.1 (h0 1 (one_mem _) (Submodule.sub_mem _ a.2 b.2)))

theorem reductionUnique_of_bijective (hc : Function.Bijective (toQuotient S))
    (a : MonoidAlgebra k (FreeMonoid X)) : ReductionUnique S a := by
  refine ⟨h.reductionFinite a, fun r hr r' hr' hi hi' => ?_⟩
  refine congrArg Subtype.val (hc.1 (a₁ := ⟨r a, hi⟩) (a₂ := ⟨r' a, hi'⟩) (toQuotient_eq.2 ?_))
  have := TwoSidedIdeal.sub_mem _ (sub_mem_ideal hr a) (sub_mem_ideal hr' a)
  rwa [sub_sub_sub_cancel_right] at this

end Compatible

/-- **Bergman's Diamond Lemma.** Let `S` be a set of rules `W ↦ f` in the free algebra `k⟨X⟩` over
a commutative ring, and `<` a semigroup partial order on the words with the descending chain
condition, compatible with `S`. Then these are equivalent: all ambiguities of `S` are resolvable;
all are resolvable relative to `<`; every element of `k⟨X⟩` is reduction-unique; the irreducible
elements are a set of representatives of `k⟨X⟩ / (W - f)`.

Cited result: bergman1978#theorem:1.2 -/
theorem diamond_lemma (S : Set (Rule X k)) (lt : FreeMonoid X → FreeMonoid X → Prop)
    (h : Compatible S lt) :
    List.TFAE [Resolvable S, ResolvableRel S lt,
      ∀ a : MonoidAlgebra k (FreeMonoid X), ReductionUnique S a,
      Function.Bijective (toQuotient S)] := by
  tfae_have 1 → 2 := h.resolvableRel
  tfae_have 2 → 3 := h.reductionUnique
  tfae_have 3 → 1 := h.resolvable
  tfae_have 3 → 4 := h.toQuotient_bijective
  tfae_have 4 → 3 := h.reductionUnique_of_bijective
  tfae_finish

/-! ### The basis of irreducible words -/

/-- A word is irreducible if no rule word occurs in it. -/
def IrreducibleWord (S : Set (Rule X k)) (w : FreeMonoid X) : Prop :=
  ∀ s ∈ S, ∀ u v, w ≠ u * s.W * v

theorem irreducible_eq_supported (S : Set (Rule X k)) :
    irreducible S = MonoidAlgebra.supported k k {w | IrreducibleWord S w} := by
  ext a
  rw [MonoidAlgebra.mem_supported]
  constructor
  · rintro ha w hw s hs u v rfl
    exact Finsupp.mem_support_iff.1 hw (ha s hs u v)
  · intro ha s hs u v
    by_contra hne
    exact ha (Finsupp.mem_support_iff.2 hne) s hs u v rfl

/-- The class map on irreducible elements is linear, and an isomorphism if the ambiguities are
resolvable. -/
noncomputable def irreducibleEquiv (h : Compatible S lt) (ha : Resolvable S) :
    irreducible S ≃ₗ[k] (ruleIdeal S).ringCon.Quotient :=
  LinearEquiv.ofBijective
    { toFun := toQuotient S
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
    (((diamond_lemma S lt h).out 1 4).1 ha)

/-- If the ambiguities are resolvable, the irreducible words are a basis of the quotient algebra. -/
noncomputable def irreducibleBasis (h : Compatible S lt) (ha : Resolvable S) :
    Module.Basis {w // IrreducibleWord S w} k (ruleIdeal S).ringCon.Quotient :=
  Module.Basis.ofRepr ((irreducibleEquiv h ha).symm.trans
    ((LinearEquiv.ofEq _ _ (irreducible_eq_supported S)).trans
      (MonoidAlgebra.supportedEquivFinsupp {w | IrreducibleWord S w})))

theorem irreducibleBasis_apply (h : Compatible S lt) (ha : Resolvable S) (w :
    {w // IrreducibleWord S w}) :
    irreducibleBasis h ha w = (ruleIdeal S).ringCon.mk' (word k w) := by
  have hw : word k (w : FreeMonoid X) ∈ irreducible S := by
    rw [irreducible_eq_supported]
    exact Finsupp.single_mem_supported k _ w.2
  rw [irreducibleBasis, Module.Basis.apply_eq_iff]
  have hq : (ruleIdeal S).ringCon.mk' (word k (w : FreeMonoid X)) = irreducibleEquiv h ha ⟨_,
      hw⟩ := rfl
  change (LinearEquiv.trans _ _) _ = _
  rw [hq, LinearEquiv.trans_apply, LinearEquiv.symm_apply_apply]
  ext v
  change (word k (w : FreeMonoid X)).coeff v = Finsupp.single w 1 v
  by_cases hv : v = w
  · rw [hv, word_self, Finsupp.single_eq_same]
  · rw [word_ne fun e => hv (Subtype.ext e.symm), Finsupp.single_eq_of_ne hv]

/-- The product in the quotient: reduce the product of the representatives until it is
irreducible. -/
theorem exists_irreducible_mul (h : Compatible S lt) (a b : irreducible S) :
    ∃ r ∈ reductions S, ∃ hr : r (a * b) ∈ irreducible S,
      toQuotient S a * toQuotient S b = toQuotient S ⟨r (a * b), hr⟩ := by
  obtain ⟨r, hr, hi⟩ := h.exists_irreducible (a * b : MonoidAlgebra k (FreeMonoid X)) 1 (one_mem _)
  refine ⟨r, hr, hi, ((RingCon.eq _).2 ?_).symm⟩
  rw [TwoSidedIdeal.rel_iff]
  exact Compatible.sub_mem_ideal hr _

end BergmanDiamond
