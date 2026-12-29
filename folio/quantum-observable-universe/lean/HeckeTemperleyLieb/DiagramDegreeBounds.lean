/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.HomflyDegree
import MathlibExt.LinkDiagram.CycleParity

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Morton's two degree bounds, from the skein relation

A diagram with crossings `X` has states: a finite set `A` of crossings that are kept, the others being smoothed,
and a sign for each crossing. All states have the same Seifert circles, the cycles of `S ∅`. Let `F` give a
Laurent polynomial in `v` to each state, such that

* `v⁻¹ F(+) - v F(-) = z F(smoothed)` at each crossing that is kept (`IsStateSkein`),
* for each `A` some choice of signs and the opposite one have the bounds of an unlink with as many components as
  `S A` has cycles.

Then `F` has, at a state with `c` crossings of total sign `w` and with `s` Seifert circles,
degree at most `c - s + 1` in `z` and at most `w + s - 1` in `v` (`stateBounds`). The only property of the
plane that is used is `EvenCrossings`: two different components cross an even number of times.

-- Ref: [morton1986] H. R. Morton, Seifert circles and knot polynomials, Math. Proc. Cambridge
--   Philos. Soc. 99 (1986) 107–109.
-- Ref: [franks1987] J. Franks, R. F. Williams, Braids and the Jones polynomial, Trans. Amer. Math.
--   Soc. 303 (1987) 97–108.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.SchurWeyl.HomflyDegree

open Equiv LaurentPolynomial CombinatorialMapEuler MathlibExt.LinkDiagram

variable {K : Type*} [CommRing K] (Φ : DegreeFiltration K)

/-- The coefficients of `f` have degree at most `d`, and no power of `v` above the `j`-th occurs. -/
def InWindow (d j : ℤ) (f : K[T;T⁻¹]) : Prop := CoeffIn Φ d f ∧ ∀ i, j < i → f.coeff i = 0

variable {Φ} {d j : ℤ} {f g : K[T;T⁻¹]}

lemma InWindow.mono {d' j' : ℤ} (h : InWindow Φ d j f) (hd : d ≤ d') (hj : j ≤ j') : InWindow Φ d' j' f :=
  ⟨h.1.mono hd, fun i hi => h.2 i (hj.trans_lt hi)⟩

lemma InWindow.add (hf : InWindow Φ d j f) (hg : InWindow Φ d j g) : InWindow Φ d j (f + g) :=
  ⟨hf.1.add hg.1, fun i hi => by
    change f.coeff i + g.coeff i = 0; rw [hf.2 i hi, hg.2 i hi, add_zero]⟩

lemma InWindow.neg (hf : InWindow Φ d j f) : InWindow Φ d j (-f) :=
  ⟨fun i => neg_mem (hf.1 i), fun i hi => by
    change -f.coeff i = 0; rw [hf.2 i hi, neg_zero]⟩

lemma InWindow.single_mul {e i : ℤ} {a : K} (ha : a ∈ Φ.F e) (hf : InWindow Φ d j f) :
    InWindow Φ (e + d) (i + j) (C a * T i * f) := by
  have hs : C a * T i = (AddMonoidAlgebra.single i a : K[T;T⁻¹]) := (single_eq_C_mul_T a i).symm
  refine ⟨hs ▸ (coeffIn_single ha).mul hf.1, fun k hk => ?_⟩
  have h1 : (C a * T i * f : K[T;T⁻¹]).coeff k = a * f.coeff (-i + k) := by
    rw [hs]; exact AddMonoidAlgebra.coeff_single_mul_eq_mul_coeff _ fun m _ => by omega
  rw [h1, hf.2 _ (by omega), mul_zero]

variable {V X : Type*} [Fintype V] [DecidableEq V] [DecidableEq X]

/-- **The skein relation at every crossing of a diagram**, and signs at smoothed crossings do not matter. -/
structure IsStateSkein (z : K) (F : Finset X → (X → Bool) → K[T;T⁻¹]) : Prop where
  congr : ∀ A ε ε', (∀ x ∈ A, ε x = ε' x) → F A ε = F A ε'
  skein : ∀ A ε, ∀ x ∈ A, T (-1) * F A (Function.update ε x true) - T 1 * F A (Function.update ε x false) =
    C z * F (A.erase x) ε

/-- The total sign of the crossings of a state. -/
def stateWrithe (A : Finset X) (ε : X → Bool) : ℤ := ∑ x ∈ A, if ε x then 1 else -1

lemma stateWrithe_erase {A : Finset X} {ε : X → Bool} {x : X} (hx : x ∈ A) :
    stateWrithe A ε = stateWrithe (A.erase x) ε + if ε x then 1 else -1 :=
  (Finset.sum_erase_add A _ hx).symm

lemma stateWrithe_congr {A : Finset X} {ε ε' : X → Bool} (h : ∀ x ∈ A, ε x = ε' x) :
    stateWrithe A ε = stateWrithe A ε' :=
  Finset.sum_congr rfl fun x hx => by rw [h x hx]

lemma stateWrithe_not (A : Finset X) (ε : X → Bool) :
    stateWrithe A (fun x => !ε x) = -stateWrithe A ε := by
  unfold stateWrithe
  rw [← Finset.sum_neg_distrib]
  exact Finset.sum_congr rfl fun x _ => by cases h : ε x <;> simp [h]

variable {z : K} {F : Finset X → (X → Bool) → K[T;T⁻¹]}

/-- One switch: the bounds pass from one sign to the other one, given those of the smoothed diagram. -/
lemma IsStateSkein.switch (hF : IsStateSkein z F) (hz : z ∈ Φ.F 1) {A : Finset X} {ε : X → Bool} {x : X}
    (hx : x ∈ A) {s : ℤ}
    (h0 : InWindow Φ ((A.erase x).card - s + 1) (stateWrithe (A.erase x) ε + s - 1) (F (A.erase x) ε))
    (h : InWindow Φ (A.card - s + 1) (stateWrithe A ε + s - 1) (F A ε)) :
    InWindow Φ (A.card - s + 1) (stateWrithe A (Function.update ε x !ε x) + s - 1)
      (F A (Function.update ε x !ε x)) := by
  have hc : ((A.erase x).card : ℤ) = A.card - 1 := by
    rw [Finset.card_erase_of_mem hx, Nat.cast_sub (Finset.card_pos.2 ⟨x, hx⟩)]; rfl
  have hw := stateWrithe_erase (ε := ε) hx
  have hw' := stateWrithe_erase (ε := Function.update ε x !ε x) hx
  have he : stateWrithe (A.erase x) (Function.update ε x !ε x) = stateWrithe (A.erase x) ε :=
    stateWrithe_congr fun y hy => Function.update_of_ne (Finset.ne_of_mem_erase hy) _ _
  have hu : F A ε = F A (Function.update ε x (ε x)) := by rw [Function.update_eq_self]
  have hs := hF.skein A ε x hx
  have t1 : (T 1 : K[T;T⁻¹]) * T (-1) = 1 := by rw [← T_add]; simp
  have t2 : (T 2 : K[T;T⁻¹]) = T 1 * T 1 := by rw [← T_add]; rfl
  have t3 : (T (-2) : K[T;T⁻¹]) = T (-1) * T (-1) := by rw [← T_add]; rfl
  rw [he, Function.update_self] at hw'
  rw [hu] at h
  cases hεx : ε x
  · rw [hεx] at hw hw' h
    simp only [Bool.not_false, if_true, Bool.false_eq_true, if_false] at hw hw' ⊢
    have e : F A (Function.update ε x true) = C 1 * T 2 * F A (Function.update ε x false) +
        C z * T 1 * F (A.erase x) ε := by
      rw [t2, map_one]
      linear_combination T 1 * hs - F A (Function.update ε x true) * t1
    rw [e]
    refine ((h.single_mul Φ.one_mem).mono ?_ ?_).add ((h0.single_mul hz).mono ?_ ?_) <;> omega
  · rw [hεx] at hw hw' h
    simp only [Bool.not_true, if_true, Bool.false_eq_true, if_false] at hw hw' ⊢
    have e : F A (Function.update ε x false) = C 1 * T (-2) * F A (Function.update ε x true) +
        -(C z * T (-1) * F (A.erase x) ε) := by
      rw [t3, map_one]
      linear_combination -T (-1) * hs - F A (Function.update ε x false) * t1
    rw [e]
    refine ((h.single_mul Φ.one_mem).mono ?_ ?_).add ((h0.single_mul hz).mono ?_ ?_).neg <;> omega

/-- **Morton's two bounds for every state of a diagram.** -/
theorem stateBounds {S : Finset X → Perm V} {a c : X → V} (hS : Smoothing S a c) (he : EvenCrossings S a c)
    (hF : IsStateSkein z F) (hz : z ∈ Φ.F 1)
    (hU : ∀ A, ∃ ε, InWindow Φ (1 - numCycles (S A)) (numCycles (S A) - 1) (F A ε) ∧
      InWindow Φ (1 - numCycles (S A)) (numCycles (S A) - 1) (F A fun x => !ε x))
    (A : Finset X) (ε : X → Bool) :
    InWindow Φ (A.card - numCycles (S ∅) + 1) (stateWrithe A ε + numCycles (S ∅) - 1) (F A ε) := by
  induction hn : A.card using Nat.strong_induction_on generalizing A ε with
  | _ n ih =>
  subst hn
  -- one choice of signs
  obtain ⟨ε₀, h₀⟩ : ∃ ε₀, InWindow Φ (A.card - numCycles (S ∅) + 1)
      (stateWrithe A ε₀ + numCycles (S ∅) - 1) (F A ε₀) := by
    obtain ⟨ε₀, h1, h2⟩ := hU A
    have k1 := hS.numCycles_empty_le A
    have k2 := hS.numCycles_le_empty he A
    rcases le_total 0 (stateWrithe A ε₀) with hw | hw
    · exact ⟨ε₀, h1.mono (by omega) (by omega)⟩
    · refine ⟨_, h2.mono (by omega) ?_⟩
      rw [stateWrithe_not]; omega
  -- switch the others
  have key : ∀ D : Finset X, D ⊆ A → InWindow Φ (A.card - numCycles (S ∅) + 1)
      (stateWrithe A (fun x => if x ∈ D then ε x else ε₀ x) + numCycles (S ∅) - 1)
      (F A fun x => if x ∈ D then ε x else ε₀ x) := by
    intro D
    induction D using Finset.induction_on with
    | empty => intro _; simpa using h₀
    | insert x D hx ihD =>
      intro hD
      have hxA := hD (Finset.mem_insert_self x D)
      have h := ihD ((Finset.subset_insert x D).trans hD)
      set η : X → Bool := fun x => if x ∈ D then ε x else ε₀ x with hη
      have hηx : η x = ε₀ x := by simp [hη, hx]
      by_cases hsame : ε x = ε₀ x
      · have : (fun y => if y ∈ insert x D then ε y else ε₀ y) = η := by
          funext y
          by_cases hy : y = x
          · subst hy; simp [hη, hx, hsame]
          · simp [hη, hy]
        rwa [this]
      · have : (fun y => if y ∈ insert x D then ε y else ε₀ y) = Function.update η x (!η x) := by
          funext y
          by_cases hy : y = x
          · subst hy
            rw [Function.update_self, hηx, if_pos (Finset.mem_insert_self _ _)]
            cases h1 : ε y <;> cases h2 : ε₀ y <;> simp_all
          · simp [hη, hy]
        rw [this]
        exact hF.switch hz hxA (ih _ (Finset.card_erase_lt_of_mem hxA) _ η rfl) h
  have h := key A subset_rfl
  have hc : ∀ x ∈ A, (fun x => if x ∈ A then ε x else ε₀ x) x = ε x := fun x hx => if_pos hx
  rwa [hF.congr A _ ε hc, stateWrithe_congr hc] at h

end QOU.SchurWeyl.HomflyDegree
