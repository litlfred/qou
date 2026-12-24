import QOU.PreTranscription.TraceMonoid.Dependence
import MathlibExt.CausalSite

/-!
# The causal site of a trace monoid, its sheaves and its points

The prefix order of a trace monoid is locally distributive and well-founded. So the finite-join
coverage is a Grothendieck topology, a presheaf of types is a sheaf exactly when it has a unique
initial state and glues two pieces, and the category of sheaves is the category of presheaves on
the prime traces, those with a greatest occurrence.

* `trace_prefix_causal_site`: `prop:trace-prefix-causal-site`;
* `traceSheafEquiv`: the points of the topos (`rem:trace-monoid-braid-words`).

-- Ref: [cartier-foata1969]; [diekert-rozenberg1995]; [johnstone2002] Theorem C2.2.3.
-/

set_option autoImplicit false

open CategoryTheory Opposite MathlibExt.CausalSite

namespace QOU.PreTranscription.TraceMonoid

universe u v w'

variable {E : Type u} {I : E → E → Prop} [DecidableEq E] [IsSymm E I] [IsIrrefl E I]

instance : LocallyDistributive (Trace I) := ⟨Trace.exists_isLUB, Trace.isLUB_inf⟩

theorem len_lt {u w : Trace I} (h : u < w) : Trace.len u < Trace.len w :=
  lt_of_le_of_ne (Trace.len_le h.le) fun e => h.ne (Trace.eq_of_le_of_len h.le e.ge)

instance : WellFoundedLT (Trace I) :=
  ⟨Subrelation.wf (fun h => len_lt h) (InvImage.wf Trace.len Nat.lt_wfRel.wf)⟩

/-- **The points of the topos of histories.** Sheaves on traces are the same as presheaves on the
prime traces. By `irreducible_iff` a trace is prime exactly when it has a greatest occurrence. -/
noncomputable def traceSheafEquiv (A : Type w') [Category.{v} A]
    [Limits.HasLimitsOfSize.{u, u} A] :
    Sheaf (causalTopology (Trace I)) A ≌ (Primes (Trace I))ᵒᵖ ⥤ A :=
  sheafEquivPresheafPrimes A

variable (I) in
/-- **`prop:trace-prefix-causal-site`.** Let `I` be a symmetric and irreflexive relation.

1. The trace monoid is cancellative on both sides and has no units other than `1`. The prefix
   relation is a partial order, and any two traces have a greatest common prefix.
2. The prefixes of the trace of a word are the order ideals of its dependence poset; there are
   finitely many. Two prefixes of one trace have a least common extension, and meets distribute
   over it.
3. The sieves on `w` that contain finitely many traces with join `w` form a Grothendieck topology,
   and the empty family covers `1`.
4. A presheaf of types is a sheaf exactly when its value at `1` is a singleton and its value at a
   join `x ∨ y` is the fibre product over `x ∧ y`.
5. The trace of a word is prime (not `1`, and not a join of two other traces) exactly when its
   dependence poset has a greatest occurrence, and restriction to the prime traces is an equivalence
   from the category of sheaves to the category of presheaves on them. -/
theorem trace_prefix_causal_site :
    ((∀ a u v : Trace I, a * u = a * v → u = v) ∧ (∀ a u v : Trace I, u * a = v * a → u = v) ∧
      (∀ u v : Trace I, u * v = 1 → u = 1 ∧ v = 1) ∧
      (∀ u w : Trace I, u ≤ w ↔ ∃ v, u * v = w) ∧
      ∀ u w : Trace I, IsGLB {u, w} (u ⊓ w)) ∧
    ((∀ l : List E, Nonempty (LowerSet (DepPoset I l) ≃o Set.Iic (Trace.mk l : Trace I))) ∧
      (∀ w : Trace I, (Set.Iic w).Finite) ∧
      (∀ x y w : Trace I, x ≤ w → y ≤ w → ∃ s, IsLUB {x, y} s) ∧
      ∀ x y s z : Trace I, IsLUB {x, y} s → z ≤ s → IsLUB {z ⊓ x, z ⊓ y} z) ∧
    ((∀ (w : Trace I) (S : Sieve w), S ∈ causalTopology (Trace I) w ↔
        ∃ t : Set (Trace I), t.Finite ∧ (∀ x ∈ t, ∃ h : x ≤ w, S (homOfLE h)) ∧ IsLUB t w) ∧
      (⊥ : Sieve (1 : Trace I)) ∈ causalTopology (Trace I) 1) ∧
    (∀ P : (Trace I)ᵒᵖ ⥤ Type v, Presieve.IsSheaf (causalTopology (Trace I)) P ↔
      (∃ a : P.obj (op 1), ∀ b, b = a) ∧
      ∀ (x y s : Trace I) (h : IsLUB {x, y} s) (a : P.obj (op x)) (b : P.obj (op y)),
        res P (inf_le_left : x ⊓ y ≤ x) a = res P (inf_le_right : x ⊓ y ≤ y) b →
          ∃! c : P.obj (op s), res P (h.1 (.inl rfl)) c = a ∧ res P (h.1 (.inr rfl)) c = b) ∧
    (∀ l : List E, ((Trace.mk l : Trace I) ≠ 1 ∧
        ∀ a b : Trace I, IsLUB {a, b} (Trace.mk l) → a = Trace.mk l ∨ b = Trace.mk l) ↔
          ∃ m : DepPoset I l, ∀ i, i ≤ m) ∧
      (sheafToPresheaf (causalTopology (Trace I)) (Type u) ⋙ (Functor.whiskeringLeft _ _ _).obj
        (primesInclusion (Trace I)).op).IsEquivalence :=
  ⟨⟨fun _ _ _ => mul_left_cancel, fun _ _ _ => mul_right_cancel,
      fun _ _ => Trace.eq_one_of_mul_eq_one, fun _ _ => Iff.rfl, fun _ _ => isGLB_pair⟩,
    ⟨fun l => ⟨prefixIso l⟩, finite_Iic, fun _ _ _ => Trace.exists_isLUB,
      fun _ _ _ _ => Trace.isLUB_inf⟩,
    ⟨fun _ _ => Iff.rfl, ∅, Set.finite_empty, by simp, by simpa using Trace.bot_eq_one.symm⟩,
    fun _ => isSheaf_iff, irreducible_iff, inferInstanceAs (restrictPrimes (Trace I) (Type u)).IsEquivalence⟩

end QOU.PreTranscription.TraceMonoid
