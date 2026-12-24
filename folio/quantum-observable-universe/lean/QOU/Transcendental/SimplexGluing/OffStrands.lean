import QOU.Core.StrandRelation
import QOU.Transcendental.SimplexGluing.OpenQuotient
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# SimplexGluing: a product with identified ends, without its strands

* `off_strands`: the quotient of `A × [0, 1]` without the strands over `C` can be turned over. If the strands are
  closed, it does not matter whether the strands are put in one class before they are removed, or are kept as they are.

Archimedean step: T3 `off_strands`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **The product without its strands.** -/
theorem off_strands {A : Type*} [TopologicalSpace A] (C : A → Prop) (B D : Setoid A) :
    Nonempty (OffStrand ℝ C B D ≃ₜ OffStrand ℝ C D B) ∧ (IsClosed {x : Under fun _ : A => (1 : ℝ) | OnStrand C B D x} →
        Nonempty (OffStrand ℝ C B D ≃ₜ {y : Quotient (strandSetoid (R := ℝ) (fun _ => False) B D) //
          ¬∃ x : Under fun _ : A => (1 : ℝ), C x.1.1 ∧ Quotient.mk _ x = y})) := by
  constructor
  · let f : (Under fun _ : A => (1 : ℝ)) → Under fun _ : A => (1 : ℝ) := fun x =>
      ⟨(x.1.1, 1 - x.1.2), sub_nonneg.2 x.2.2, sub_le_self _ x.2.1⟩
    have cf : Continuous f := ((continuous_fst.comp continuous_subtype_val).prodMk
      (continuous_const.sub (continuous_snd.comp continuous_subtype_val))).subtype_mk _
    have ff : ∀ x, f (f x) = x := fun x => Subtype.ext (Prod.ext rfl (sub_sub_cancel _ _))
    have f0 : ∀ {x : Under fun _ : A => (1 : ℝ)}, x.1.2 = 0 → (f x).1.2 = 1 := fun {x} h => by
      change 1 - x.1.2 = 1; rw [h, sub_zero]
    have f1 : ∀ {x : Under fun _ : A => (1 : ℝ)}, x.1.2 = 1 → (f x).1.2 = 0 := fun {x} h => by
      change 1 - x.1.2 = 0; rw [h, sub_self]
    have on : ∀ B D x, OnStrand C B D x → OnStrand C D B (f x) := by
      rintro B D x (h | ⟨a, h⟩ | ⟨a, h⟩)
      · exact .inl h
      · exact .inr (.inr ⟨f0 a, h⟩)
      · exact .inr (.inl ⟨f1 a, h⟩)
    have on' : ∀ B D x, ¬OnStrand C B D x → ¬OnStrand C D B (f x) := fun B D x h h' => h (ff x ▸ on _ _ _ h')
    have rel : ∀ B D x y, strandSetoid C B D x y → strandSetoid C D B (f x) (f y) := by
      rintro B D x y (h | ⟨h, a, b⟩ | ⟨h, a, b⟩ | ⟨a, b⟩)
      · exact .inl (congrArg f h)
      · exact .inr (.inr (.inl ⟨h, f0 a, f0 b⟩))
      · exact .inr (.inl ⟨h, f1 a, f1 b⟩)
      · exact .inr (.inr (.inr ⟨on _ _ _ a, on _ _ _ b⟩))
    let F : ∀ B D, OffStrand ℝ C B D → OffStrand ℝ C D B := fun B D q => ⟨Quotient.map f (rel B D) q.1, by
      obtain ⟨_, x, hx, rfl⟩ := q
      exact ⟨f x, on' _ _ _ hx, rfl⟩⟩
    have cF : ∀ B D, Continuous (F B D) := fun B D =>
      ((continuous_quot_lift _ (continuous_quot_mk.comp cf)).comp continuous_subtype_val).subtype_mk _
    have FF : ∀ B D q, F D B (F B D q) = q := by
      rintro B D ⟨_, x, hx, rfl⟩
      exact Subtype.ext (congrArg (Quotient.mk _) (ff x))
    exact ⟨⟨⟨F B D, F D B, FF B D, FF D B⟩, cF B D, cF D B⟩⟩
  · intro cl
    let X := {x : Under fun _ : A => (1 : ℝ) // ¬OnStrand C B D x}
    have hι : IsOpenEmbedding (Subtype.val : X → _) := cl.isOpen_compl.isOpenEmbedding_subtypeVal
    let s := strandSetoid (R := ℝ) C B D
    let s' := strandSetoid (R := ℝ) (fun _ : A => False) B D
    let r : X → X → Prop := fun x x' => s x.1 x'.1
    have hs : ∀ x x', Relation.EqvGen r x x' ↔ s x.1 x'.1 := fun x x' =>
      ⟨fun h => by
        induction h with
        | rel _ _ h => exact h
        | refl => exact s.refl' _
        | symm _ _ _ ih => exact s.symm' ih
        | trans _ _ _ _ _ ih ih' => exact s.trans' ih ih', fun h => .rel _ _ h⟩
    have no : ∀ x, ¬OnStrand (R := ℝ) (fun _ : A => False) B D x := by
      rintro x (h | ⟨-, k, h, -⟩ | ⟨-, k, h, -⟩) <;> exact h
    have le : ∀ x y, s' x y → s x y := by
      rintro x y (h | h | h | ⟨h, -⟩)
      · exact .inl h
      · exact .inr (.inl h)
      · exact .inr (.inr (.inl h))
      · exact absurd h (no _)
    have ge : ∀ x y, ¬OnStrand C B D x → s x y → s' x y := by
      rintro x y hx (h | h | h | ⟨h, -⟩)
      · exact .inl h
      · exact .inr (.inl h)
      · exact .inr (.inr (.inl h))
      · exact absurd h hx
    have sat : ∀ (x : X) y, s x.1 y → ∃ x' : X, x'.1 = y := fun x y h =>
      ⟨⟨y, fun hy => x.2 (onStrand_of_rel (s.symm' h) hy)⟩, rfl⟩
    obtain ⟨e, ce, ce', -⟩ := exists_open_quotient hι s r hs sat
    obtain ⟨e', c1, c1', -⟩ := exists_open_quotient hι s' r
      (fun x x' => (hs x x').trans ⟨ge _ _ x.2, le _ _⟩) fun x y h => sat x y (le _ _ h)
    have p1 : (fun q : Quotient s => ∃ x : X, Quotient.mk s x.1 = q) =
        fun q => ∃ x, ¬OnStrand C B D x ∧ Quotient.mk _ x = q := funext fun q => propext
      ⟨fun ⟨x, h⟩ => ⟨x.1, x.2, h⟩, fun ⟨x, a, h⟩ => ⟨⟨x, a⟩, h⟩⟩
    have p2 : (fun q : Quotient s' => ∃ x : X, Quotient.mk s' x.1 = q) =
        fun q => ¬∃ x : Under fun _ : A => (1 : ℝ), C x.1.1 ∧ Quotient.mk _ x = q := funext fun q => propext (by
      constructor
      · rintro ⟨x, rfl⟩ ⟨y, c, h⟩
        exact x.2 (onStrand_of_rel (le _ _ (Quotient.exact h)) (.inl c))
      · intro h
        obtain ⟨x, rfl⟩ := Quotient.exists_rep q
        refine ⟨⟨x, ?_⟩, rfl⟩
        rintro (c | ⟨a, k, c, e⟩ | ⟨a, k, c, e⟩)
        · exact h ⟨x, c, rfl⟩
        · exact h ⟨⟨(k, 0), le_rfl, zero_le_one⟩, c, Quotient.sound (.inr (.inl ⟨e, rfl, a⟩))⟩
        · exact h ⟨⟨(k, 1), zero_le_one, le_rfl⟩, c, Quotient.sound (.inr (.inr (.inl ⟨e, rfl, a⟩)))⟩)
    have E : Nonempty ({q : Quotient s // ∃ x : X, Quotient.mk s x.1 = q} ≃ₜ
        {q : Quotient s' // ∃ x : X, Quotient.mk s' x.1 = q}) :=
      ⟨⟨e.symm.trans e', c1.comp ce', ce.comp c1'⟩⟩
    rw [p1, p2] at E
    exact E

end QOU.Core.SimplexGluing
