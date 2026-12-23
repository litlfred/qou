/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Means on bounded functions, and amenable groups

A *mean* on a set is a positive, normalised, linear functional on its bounded functions (`Mean`). A group is
amenable when it has a left-invariant mean (`WeightedGraph.GroupAmenable`).
-/

set_option autoImplicit false

open Finset

namespace MathlibExt

/-- A function with bounded values. -/
def Bdd {X : Type*} (f : X → ℝ) : Prop := ∃ C, ∀ x, |f x| ≤ C

/-- A mean: a positive, normalised, linear functional on bounded functions. Its values on
unbounded functions carry no meaning. -/
structure Mean (I : Type*) where
  /-- The functional. -/
  toFun : (I → ℝ) → ℝ
  add : ∀ {f g}, Bdd f → Bdd g → toFun (fun a => f a + g a) = toFun f + toFun g
  smul : ∀ (r : ℝ) {f}, Bdd f → toFun (fun a => r * f a) = r * toFun f
  nonneg : ∀ {f}, Bdd f → (∀ a, 0 ≤ f a) → 0 ≤ toFun f
  one : toFun (fun _ => 1) = 1

theorem Bdd.add {X : Type*} {f g : X → ℝ} (hf : Bdd f) (hg : Bdd g) : Bdd fun a => f a + g a := by
  obtain ⟨C, hC⟩ := hf
  obtain ⟨C', hC'⟩ := hg
  exact ⟨C + C', fun x => (abs_add_le _ _).trans (add_le_add (hC x) (hC' x))⟩

theorem Bdd.smul {X : Type*} {f : X → ℝ} (r : ℝ) (hf : Bdd f) : Bdd fun a => r * f a := by
  obtain ⟨C, hC⟩ := hf
  exact ⟨|r| * C, fun x => by
    rw [abs_mul]; exact mul_le_mul_of_nonneg_left (hC x) (abs_nonneg r)⟩

theorem Bdd.comp {X Y : Type*} {f : X → ℝ} (hf : Bdd f) (g : Y → X) : Bdd fun y => f (g y) :=
  hf.imp fun _ h y => h (g y)

theorem Bdd.sum {X ι : Type*} (s : Finset ι) {f : ι → X → ℝ} (h : ∀ i ∈ s, Bdd (f i)) :
    Bdd fun x => ∑ i ∈ s, f i x := by
  induction s using Finset.cons_induction with
  | empty => exact ⟨0, by simp⟩
  | cons i s hi ih =>
    simp only [sum_cons]
    exact (h i (mem_cons_self i s)).add (ih fun j hj => h j (mem_cons_of_mem hj))

namespace Mean

variable {I : Type*} (μ : Mean I)

theorem sum {ι : Type*} (s : Finset ι) {f : ι → I → ℝ} (h : ∀ i ∈ s, Bdd (f i)) :
    μ.toFun (fun x => ∑ i ∈ s, f i x) = ∑ i ∈ s, μ.toFun (f i) := by
  induction s using Finset.cons_induction with
  | empty => simpa using μ.smul 0 (f := fun _ => 1) ⟨1, by simp⟩
  | cons i s hi ih =>
    simp only [sum_cons]
    rw [μ.add (h i (mem_cons_self i s)) (Bdd.sum s fun j hj => h j (mem_cons_of_mem hj)),
      ih fun j hj => h j (mem_cons_of_mem hj)]

end Mean

/-- A group is amenable when it has a left-invariant mean. -/
def WeightedGraph.GroupAmenable (Γ : Type*) [Group Γ] : Prop :=
  ∃ μ : Mean Γ, ∀ (s : Γ) (f : Γ → ℝ), Bdd f → μ.toFun (fun g => f (s * g)) = μ.toFun f

end MathlibExt
