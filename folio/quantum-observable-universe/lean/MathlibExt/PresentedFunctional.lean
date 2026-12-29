import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.Star.Module
import Mathlib.Analysis.Complex.Basic

set_option autoImplicit false

/-!
# Linear functionals on an algebra given by generators and relations

`exists_functional`: a function `F` on words extends to a linear functional on `RingQuot r` if it
respects each relation `r a b` with any words to the left and to the right.

`exists_words`: every element of `RingQuot r` is a finite combination of words.
-/

namespace PresentedFunctional

open Finset

variable {X : Type*} {r : FreeAlgebra ℂ X → FreeAlgebra ℂ X → Prop}

/-- A word in the free algebra. -/
noncomputable def word (w : List X) : FreeAlgebra ℂ X := (w.map (FreeAlgebra.ι ℂ)).prod

theorem word_append (w w' : List X) : word (w ++ w') = word w * word w' := by
  rw [word, word, word, List.map_append, List.prod_append]

theorem mem_span_word (a : FreeAlgebra ℂ X) :
    a ∈ Submodule.span ℂ (Set.range (word : List X → FreeAlgebra ℂ X)) := by
  induction a using FreeAlgebra.induction with
  | grade0 c =>
    rw [Algebra.algebraMap_eq_smul_one]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨[], rfl⟩)
  | grade1 x => exact Submodule.subset_span ⟨[x], by simp [word]⟩
  | mul a b ha hb =>
    refine Submodule.span_induction (p := fun a _ => a * b ∈ _) ?_ (by simp)
      (fun x y _ _ hx hy => by simp only [add_mul]; exact Submodule.add_mem _ hx hy)
      (fun c x _ hx => by simp only [smul_mul_assoc]; exact Submodule.smul_mem _ _ hx) ha
    rintro _ ⟨w, rfl⟩
    refine Submodule.span_induction (p := fun b _ => word w * b ∈ _) ?_ (by simp)
      (fun x y _ _ hx hy => by simp only [mul_add]; exact Submodule.add_mem _ hx hy)
      (fun c x _ hx => by simp only [mul_smul_comm]; exact Submodule.smul_mem _ _ hx) hb
    rintro _ ⟨w', rfl⟩
    exact Submodule.subset_span ⟨w ++ w', word_append w w'⟩
  | add a b ha hb => exact Submodule.add_mem _ ha hb

theorem exists_free (F : List X → ℂ) :
    ∃ L : FreeAlgebra ℂ X →ₗ[ℂ] ℂ, ∀ w, L (word w) = F w := by
  let e := FreeAlgebra.equivMonoidAlgebraFreeMonoid (R := ℂ) (X := X)
  let G : MonoidAlgebra ℂ (FreeMonoid X) →ₗ[ℂ] ℂ :=
    (Finsupp.linearCombination ℂ (fun w : FreeMonoid X => F w.toList)).comp
      (MonoidAlgebra.coeffLinearEquiv ℂ).toLinearMap
  have he : ∀ w : List X, e (word w) = MonoidAlgebra.single (FreeMonoid.ofList w) 1 := by
    intro w
    induction w with
    | nil => rw [word, List.map_nil, List.prod_nil, map_one]; rfl
    | cons x w ih =>
      have hx : e (FreeAlgebra.ι ℂ x) = MonoidAlgebra.single (FreeMonoid.of x) 1 := by
        simp [e, FreeAlgebra.equivMonoidAlgebraFreeMonoid]
      have : word (x :: w) = FreeAlgebra.ι ℂ x * word w := by simp [word]
      rw [this, map_mul, ih, hx, MonoidAlgebra.single_mul_single, one_mul]
      rfl
  refine ⟨G.comp e.toLinearMap, fun w => ?_⟩
  change G (e (word w)) = F w
  rw [he]
  exact (Finsupp.linearCombination_single ℂ 1 _).trans (one_smul _ _)

/-- **Extension of a function on words.** -/
theorem exists_functional (F : List X → ℂ)
    (hF : ∀ L : FreeAlgebra ℂ X → ℂ, (∀ a b, L (a + b) = L a + L b) →
      (∀ (c : ℂ) a, L (c • a) = c * L a) → (∀ w, L (word w) = F w) →
      ∀ a b, r a b → ∀ y z, L (word y * a * word z) = L (word y * b * word z)) :
    ∃ h : RingQuot r → ℂ, (∀ a b, h (a + b) = h a + h b) ∧ (∀ (c : ℂ) a, h (c • a) = c * h a) ∧
      ∀ w, h (RingQuot.mkAlgHom ℂ r (word w)) = F w := by
  obtain ⟨L, hL⟩ := exists_free F
  have h1 := hF L (map_add L) (fun c a => map_smul L c a) hL
  have h2 : ∀ a b, r a b → ∀ y z, L (y * a * z) = L (y * b * z) := by
    intro a b hab y z
    refine Submodule.span_induction (p := fun y _ => L (y * a * z) = L (y * b * z)) ?_ (by simp)
      (fun x y _ _ hx hy => by simp only [add_mul, map_add, hx, hy])
      (fun c x _ hx => by simp only [smul_mul_assoc, map_smul, hx]) (mem_span_word y)
    rintro _ ⟨w, rfl⟩
    refine Submodule.span_induction (p := fun z _ => L (word w * a * z) = L (word w * b * z)) ?_
      (by simp) (fun x y _ _ hx hy => by simp only [mul_add, map_add, hx, hy])
      (fun c x _ hx => by simp only [mul_smul_comm, map_smul, hx]) (mem_span_word z)
    rintro _ ⟨w', rfl⟩
    exact h1 a b hab w w'
  let c : RingCon (FreeAlgebra ℂ X) :=
    { r := fun a b => ∀ y z, L (y * a * z) = L (y * b * z)
      iseqv := ⟨fun _ _ _ => rfl, fun h y z => (h y z).symm, fun h h' y z => (h y z).trans (h' y z)⟩
      add' := fun h h' y z => by simp only [mul_add, add_mul, map_add, h y z, h' y z]
      mul' := fun {a b a' b'} h h' y z => by
        have e1 := h y (a' * z)
        have e2 := h' (y * b) z
        simp only [mul_assoc] at e1 e2 ⊢
        rw [e1, e2] }
  have h3 : ∀ a b, RingQuot.mkAlgHom ℂ r a = RingQuot.mkAlgHom ℂ r b → L a = L b := by
    intro a b hab
    have hab' : RingQuot.mkRingHom r a = RingQuot.mkRingHom r b := by
      rw [← RingQuot.mkAlgHom_coe ℂ r]; exact hab
    let f : RingQuot r →+* c.Quotient :=
      RingQuot.lift ⟨c.mk', fun a b h => (RingCon.eq c).2 (h2 a b h)⟩
    have hf : ∀ a, f (RingQuot.mkRingHom r a) = c.mk' a :=
      fun a => RingQuot.lift_mkRingHom_apply _ _ _
    have h5 : c.mk' a = c.mk' b := by rw [← hf, ← hf, hab']
    have := (RingCon.eq c).1 h5 1 1
    simpa using this
  have hsur := RingQuot.mkAlgHom_surjective ℂ r
  have h4 : ∀ a, L (Function.surjInv hsur (RingQuot.mkAlgHom ℂ r a)) = L a :=
    fun a => h3 _ _ (Function.surjInv_eq hsur _)
  refine ⟨fun a => L (Function.surjInv hsur a), fun a b => ?_, fun c a => ?_, fun w => ?_⟩
  · obtain ⟨a, rfl⟩ := hsur a
    obtain ⟨b, rfl⟩ := hsur b
    simp only [← map_add, h4]
  · obtain ⟨a, rfl⟩ := hsur a
    simp only [← map_smul, h4]
    simp only [map_smul, smul_eq_mul]
  · simp only [h4, hL]

/-- Words span. -/
theorem exists_words (a : RingQuot r) : ∃ (n : ℕ) (c : Fin n → ℂ) (w : Fin n → List X),
    a = ∑ t, c t • RingQuot.mkAlgHom ℂ r (word (w t)) := by
  obtain ⟨a, rfl⟩ := RingQuot.mkAlgHom_surjective ℂ r a
  obtain ⟨n, c, g, h⟩ := (Submodule.mem_span_set' (R := ℂ)).1 (mem_span_word a)
  refine ⟨n, c, fun t => (g t).2.choose, ?_⟩
  rw [← h, map_sum]
  refine sum_congr rfl fun t _ => ?_
  rw [map_smul, (g t).2.choose_spec]

end PresentedFunctional
