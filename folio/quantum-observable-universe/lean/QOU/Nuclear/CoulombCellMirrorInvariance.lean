/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.CoulombCellGammaGammaVertex

/-!
# The Coulomb cell from mirror invariance

A step weight assigns a ring element to every word of crossings, is multiplicative, and gives
`q` to each positive crossing. The only freedom left is the weight of the negative crossings.

* If the weight does not change under the mirror, a word of `n` crossings has weight `q ^ n`,
  so the pair-production vertex `σᵢ σᵢ₊₁⁻¹` has weight `q ^ 2`.
* If a crossing followed by its inverse has weight `1`, the vertex has weight `1`.
* Both kinds of weight exist and they agree on every word of positive crossings.
* No weight is of both kinds unless `q ^ 2 = 1`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.CoulombCellMirrorInvariance

open QOU.Mass.GammaGammaWordSelection QOU.Nuclear.CoulombCellGammaGammaVertex

variable {R : Type*} [CommRing R]

/-- Replace every crossing by the crossing of the other sign. -/
def mirror (w : Word) : Word := w.map fun c => { c with pos := !c.pos }

/-- A multiplicative weight on words with `q` on each positive crossing. -/
structure IsStepWeight (q : R) (φ : Word → R) : Prop where
  nil : φ [] = 1
  append : ∀ u v, φ (u ++ v) = φ u * φ v
  pos : ∀ c : Crossing, c.pos = true → φ [c] = q

/-- A mirror-invariant step weight is `q` to the number of crossings. -/
theorem eq_absHolonomy_of_mirror {q : R} {φ : Word → R} (h : IsStepWeight q φ)
    (hm : ∀ w, φ (mirror w) = φ w) (w : Word) : φ w = absHolonomy q w := by
  have h1 : ∀ c : Crossing, φ [c] = q := by
    intro c
    cases hc : c.pos with
    | true => exact h.pos c hc
    | false =>
      rw [← hm [c]]
      exact h.pos _ (by simp [hc])
  induction w with
  | nil => simpa [absHolonomy] using h.nil
  | cons c w ih =>
    have e : c :: w = [c] ++ w := rfl
    rw [e, h.append, h1, ih, absHolonomy_append]
    simp [absHolonomy]

/-- A mirror-invariant step weight gives the pair-production vertex the weight `q ^ 2`. -/
theorem vertex_of_mirror {q : R} {φ : Word → R} (h : IsStepWeight q φ)
    (hm : ∀ w, φ (mirror w) = φ w) (i : ℕ) : φ (vertex i) = q ^ 2 := by
  rw [eq_absHolonomy_of_mirror h hm, absHolonomy_vertex]

/-- If a crossing followed by its inverse has weight `1`, the vertex has weight `1`. -/
theorem vertex_of_cancel {q : R} {φ : Word → R} (h : IsStepWeight q φ)
    (hc : ∀ c : Crossing, φ [c, { c with pos := !c.pos }] = 1) (i : ℕ) : φ (vertex i) = 1 := by
  have hsplit : ∀ c d : Crossing, φ [c, d] = φ [c] * φ [d] := fun c d => h.append [c] [d]
  have hn : ∀ c : Crossing, c.pos = false → q * φ [c] = 1 := by
    intro c hcn
    have e := hc { c with pos := true }
    rw [hsplit, h.pos _ rfl] at e
    have hcc : ({ c with pos := !true } : Crossing) = c := by cases c; simp_all
    rwa [hcc] at e
  have e : vertex i = [(vertex i).head (by simp [vertex]), (vertex i).getLast (by simp [vertex])] := by
    simp [vertex]
  rw [e, hsplit, h.pos _ (by simp [vertex])]
  exact hn _ (by simp [vertex])

theorem isStepWeight_abs (q : R) : IsStepWeight q (absHolonomy q) where
  nil := by simp [absHolonomy]
  append := absHolonomy_append q
  pos := by intro c _; simp [absHolonomy]

theorem isStepWeight_signed (q : R) : IsStepWeight q (signedHolonomy q) where
  nil := by simp [signedHolonomy]
  append := signedHolonomy_append q
  pos := by intro c hc; simp [signedHolonomy, hc]

/-- **Both kinds of step weight exist.** They agree on every word of positive crossings, the
first is mirror-invariant and the second lets inverse crossings cancel. So nothing proved about
positive words decides between them. -/
theorem both_weights_exist {q : R} (hq : IsUnit q) :
    (IsStepWeight q (absHolonomy q) ∧ ∀ w, absHolonomy q (mirror w) = absHolonomy q w) ∧
    (IsStepWeight q (signedHolonomy q) ∧
      ∀ c : Crossing, signedHolonomy q [c, { c with pos := !c.pos }] = 1) ∧
    ∀ w : Word, (∀ c ∈ w, c.pos = true) → absHolonomy q w = signedHolonomy q w := by
  refine ⟨⟨isStepWeight_abs q, fun w => by simp [absHolonomy, mirror]⟩,
    ⟨isStepWeight_signed q, fun c => ?_⟩, fun w hw => ?_⟩
  · cases hc : c.pos <;>
      simp [signedHolonomy, hc, Ring.mul_inverse_cancel q hq, Ring.inverse_mul_cancel q hq]
  · have e : (w.map fun c => if c.pos then q else Ring.inverse q) = w.map fun _ => q :=
      List.map_congr_left fun c hc => by simp [hw c hc]
    simp [absHolonomy, signedHolonomy, e]

/-- No step weight is both mirror-invariant and cancelling, unless `q ^ 2 = 1`. -/
theorem sq_eq_one_of_both {q : R} {φ : Word → R} (h : IsStepWeight q φ)
    (hm : ∀ w, φ (mirror w) = φ w)
    (hc : ∀ c : Crossing, φ [c, { c with pos := !c.pos }] = 1) : q ^ 2 = 1 :=
  (vertex_of_mirror h hm 0).symm.trans (vertex_of_cancel h hc 0)

/-- **The value of the vertex under each of the two rules, and that the rules exclude each other.** -/
theorem cell_fork {q : R} (hq : IsUnit q) :
    (∀ φ : Word → R, IsStepWeight q φ → (∀ w, φ (mirror w) = φ w) →
      (∀ w, φ w = q ^ w.length) ∧ ∀ i, φ (vertex i) = q ^ 2) ∧
    (∀ φ : Word → R, IsStepWeight q φ →
      (∀ c : Crossing, φ [c, { c with pos := !c.pos }] = 1) → ∀ i, φ (vertex i) = 1) ∧
    ((IsStepWeight q (absHolonomy q) ∧ ∀ w, absHolonomy q (mirror w) = absHolonomy q w) ∧
      (IsStepWeight q (signedHolonomy q) ∧
        ∀ c : Crossing, signedHolonomy q [c, { c with pos := !c.pos }] = 1) ∧
      ∀ w : Word, (∀ c ∈ w, c.pos = true) → absHolonomy q w = signedHolonomy q w) ∧
    (q ^ 2 ≠ 1 → ¬ ∃ φ : Word → R, IsStepWeight q φ ∧ (∀ w, φ (mirror w) = φ w) ∧
      ∀ c : Crossing, φ [c, { c with pos := !c.pos }] = 1) :=
  ⟨fun _ h hm => ⟨eq_absHolonomy_of_mirror h hm, vertex_of_mirror h hm⟩,
    fun _ h hc => vertex_of_cancel h hc, both_weights_exist hq,
    fun h2 ⟨_, h, hm, hc⟩ => h2 (sq_eq_one_of_both h hm hc)⟩

end QOU.Nuclear.CoulombCellMirrorInvariance
