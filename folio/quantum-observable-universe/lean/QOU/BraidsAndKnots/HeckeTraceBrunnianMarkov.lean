/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.HeckeTraceCommutator
import HeckeTemperleyLieb.SymmetricCoxeter
import Mathlib.Data.Fintype.Perm
import Mathlib.RingTheory.Congruence.Basic

/-!
# The `S₄` Markov reduction of a trace, derived

`HeckeTraceCommutator.trace_brunnian4_exact` assumes `hw`: modulo `h`, the trace of every word in
`σ₁, σ₂, σ₃` is `z^{4 − #cycles}` of its permutation. This file derives `hw` (`markov_hw`) from
the algebra relations and five trace values, and restates the exact order without it
(`trace_brunnian4_exact_markov`).

**Hypotheses.** `σᵢ² = 1 + h σᵢ` (`h` central), the braid relations `σ₂σ₁σ₂ = σ₁σ₂σ₁`,
`σ₃σ₂σ₃ = σ₂σ₃σ₂`, `σ₁σ₃ = σ₃σ₁`, and, modulo `h`, `τ(1) = 1`, `τ(σ₁) = z`, `τ(σ₁σ₂) = z²`,
`τ(σ₁σ₃) = z²`, `τ(σ₁σ₂σ₃) = z³`: the values the Markov property `τ(x σₖ) = z τ(x)` gives on
the five cycle types of `S₄`.

## Proof

* `A/(h)` is a ring (`hcon`, the congruence `x ≡ y ⟺ x − y ∈ hA`), in which each `σᵢ` is an
  involution. With the braid relations the `σᵢ` satisfy the type-`A₃` Coxeter relations, so
  `σᵢ ↦ σᵢ` is a hom `φ : W(A₃) → (A/h)ˣ` (`phi`), and a word's class is `φ` of its Coxeter word
  (`mk_wordProd`).
* `π ∘ τ` kills `hA`, so it descends to `A/(h)` as a cyclic functional (`tbar`, `tbar_comm`).
  Hence `w ↦ τ̄(φ w)` is a class function on `W(A₃)`.
* `W(A₃) ≅ S₄` (`SymmetricCoxeter.toPerm_bijective`), and every permutation of `Fin 4` is
  conjugate to one of `1, (01), (01)(12), (01)(23), (01)(12)(23)` with the same number of
  cycles (`conj_rep`, by `decide`). The five values above finish it.

-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. 126 (1987), §5 (the Markov trace modulo `h`).
-/

namespace QOU.BraidsAndKnots.HeckeTraceBrunnianMarkov

open QOU.BraidsAndKnots.HeckeLowerCentralFiltration QOU.BraidsAndKnots.HeckeTraceCommutator
open QOU.Hecke.SymmetricCoxeter CoxeterMatrix

/-! ## Five conjugacy-class representatives of `S₄` -/

/-- The cycle-type representatives, as Coxeter words in `Fin 3`. -/
def repWords : List (List (Fin 3)) := [[], [0], [0, 1], [0, 2], [0, 1, 2]]

/-- The permutation of a word. -/
def wperm (l : List (Fin 3)) : Equiv.Perm (Fin 4) := (l.map (s 3)).prod

theorem conj_rep : ∀ p : Equiv.Perm (Fin 4), ∃ g : Equiv.Perm (Fin 4), ∃ r ∈ repWords,
    p = g * wperm r * g⁻¹ ∧ ncyc ⇑p = ncyc ⇑(wperm r) := by decide

theorem permOf_eq (l : List (Fin 3)) : permOf l = ⇑(wperm l) := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    rw [permOf, ih]; simp only [wperm, List.map_cons, List.prod_cons, Equiv.Perm.coe_mul]; rfl

variable {A R R₀ : Type*} [Ring A] [CommRing R] [CommRing R₀]

/-! ## The ring `A/(h)` -/

/-- `x ≡ y` iff `x − y ∈ hA`. -/
def hcon (hA : A) (hc : ∀ x : A, hA * x = x * hA) : RingCon A where
  r x y := ∃ a, x - y = hA * a
  iseqv := ⟨fun x => ⟨0, by simp⟩, fun ⟨a, h⟩ => ⟨-a, by rw [mul_neg, ← h]; abel⟩,
    fun ⟨a, h⟩ ⟨b, h'⟩ => ⟨a + b, by rw [mul_add, ← h, ← h']; abel⟩⟩
  add' := fun ⟨a, h⟩ ⟨b, h'⟩ => ⟨a + b, by rw [mul_add, ← h, ← h']; abel⟩
  mul' := by
    rintro w x y z ⟨a, h⟩ ⟨b, h'⟩
    refine ⟨a * y + x * b, ?_⟩
    have e : w * y - x * z = (w - x) * y + x * (y - z) := by noncomm_ring
    rw [e, h, h', mul_add, mul_assoc, ← mul_assoc x hA, ← hc x, mul_assoc]

section Quot

variable (hA : A) (hc : ∀ x : A, hA * x = x * hA)

/-- `A/(h)`. -/
abbrev Q := (hcon hA hc).Quotient

/-- The class map. -/
abbrev mk : A →+* Q hA hc := (hcon hA hc).mk'

theorem mk_eq_iff {x y : A} : mk hA hc x = mk hA hc y ↔ ∃ a, x - y = hA * a :=
  (hcon hA hc).eq

theorem mk_sq {s : A} (q : s * s = 1 + hA * s) : mk hA hc s * mk hA hc s = 1 := by
  rw [← map_mul, ← map_one (mk hA hc), mk_eq_iff]; exact ⟨s, by rw [q]; abel⟩

/-- An involution of `A/(h)`, as a unit. -/
def invol {s : A} (q : s * s = 1 + hA * s) : (Q hA hc)ˣ :=
  ⟨mk hA hc s, mk hA hc s, mk_sq hA hc q, mk_sq hA hc q⟩

/-- `π ∘ τ`, descended to `A/(h)`. -/
def tbar (h : R) (T : TraceData A R hA h) (π : R →+* R₀) (hπ : π h = 0) : Q hA hc → R₀ :=
  Quotient.lift (fun x => π (T.τ x)) (fun x y ⟨a, e⟩ => by
    have hx : x = y + hA * a := by rw [← e]; abel
    show π (T.τ x) = π (T.τ y)
    rw [hx, T.map_add, T.map_h, map_add, map_mul, hπ, zero_mul, add_zero])

theorem tbar_mk (h : R) (T : TraceData A R hA h) (π : R →+* R₀) (hπ : π h = 0) (x : A) :
    tbar hA hc h T π hπ (mk hA hc x) = π (T.τ x) := rfl

theorem tbar_comm (h : R) (T : TraceData A R hA h) (π : R →+* R₀) (hπ : π h = 0)
    (u v : Q hA hc) : tbar hA hc h T π hπ (u * v) = tbar hA hc h T π hπ (v * u) := by
  induction u using Quotient.inductionOn with
  | h x => induction v using Quotient.inductionOn with
    | h y => exact congrArg π (T.cyclic x y)

end Quot

/-! ## The Coxeter hom `W(A₃) → (A/h)ˣ` -/

section Coxeter

variable {G : Type*} [Group G]

theorem cube_of_braid {a b : G} (ha : a * a = 1) (hb : b * b = 1) (h : a * b * a = b * a * b) :
    (a * b) ^ 3 = 1 := by
  have e : (a * b) ^ 3 = (a * b * a) * (b * a * b) := by
    simp only [pow_succ, pow_zero, one_mul, mul_assoc]
  rw [e, ← h]
  calc a * b * a * (a * b * a) = a * b * (a * a) * b * a := by simp only [mul_assoc]
    _ = 1 := by rw [ha, mul_one, mul_assoc a b b, hb, mul_one, ha]

theorem sq_of_comm {a b : G} (ha : a * a = 1) (hb : b * b = 1) (h : a * b = b * a) :
    (a * b) ^ 2 = 1 := by
  rw [pow_two]
  calc a * b * (a * b) = a * (b * a) * b := by simp only [mul_assoc]
    _ = 1 := by rw [← h, mul_assoc, mul_assoc, hb, mul_one, ha]

/-- Three involutions with the `A₃` braid relations satisfy the `A₃` Coxeter relations. -/
theorem A3_rel (u : Fin 3 → G) (hu : ∀ i, u i * u i = 1)
    (b01 : u 0 * u 1 * u 0 = u 1 * u 0 * u 1) (b12 : u 1 * u 2 * u 1 = u 2 * u 1 * u 2)
    (c02 : u 0 * u 2 = u 2 * u 0) (i j : Fin 3) : (u i * u j) ^ (Aₙ 3 i j) = 1 := by
  rw [An_val]
  fin_cases i <;> fin_cases j <;> simp only [Fin.isValue, Fin.zero_eta, Fin.mk_one,
    Fin.reduceFinMk] <;> norm_num
  all_goals first
    | exact hu _
    | exact cube_of_braid (hu _) (hu _) b01
    | exact cube_of_braid (hu _) (hu _) b01.symm
    | exact cube_of_braid (hu _) (hu _) b12
    | exact cube_of_braid (hu _) (hu _) b12.symm
    | exact sq_of_comm (hu _) (hu _) c02
    | exact sq_of_comm (hu _) (hu _) c02.symm

end Coxeter

section Main

variable (hA : A) (hc : ∀ x : A, hA * x = x * hA) (s₁ s₂ s₃ : A)
  (q₁ : s₁ * s₁ = 1 + hA * s₁) (q₂ : s₂ * s₂ = 1 + hA * s₂) (q₃ : s₃ * s₃ = 1 + hA * s₃)
  (br : s₂ * s₁ * s₂ = s₁ * s₂ * s₁) (br₂₃ : s₃ * s₂ * s₃ = s₂ * s₃ * s₂)
  (c₁₃ : s₁ * s₃ = s₃ * s₁)

/-- The three involutions of `A/(h)`. -/
def uu (i : Fin 3) : (Q hA hc)ˣ :=
  match i with
  | 0 => invol hA hc q₁
  | 1 => invol hA hc q₂
  | 2 => invol hA hc q₃

theorem uu_val (i : Fin 3) : ((uu hA hc s₁ s₂ s₃ q₁ q₂ q₃ i : (Q hA hc)ˣ) : Q hA hc) =
    mk hA hc (gen s₁ s₂ s₃ i) := by
  fin_cases i <;> rfl

include br br₂₃ c₁₃ in
theorem uu_rel (i j : Fin 3) :
    (uu hA hc s₁ s₂ s₃ q₁ q₂ q₃ i * uu hA hc s₁ s₂ s₃ q₁ q₂ q₃ j) ^ (Aₙ 3 i j) = 1 := by
  have key : ∀ x y : A, x = y → mk hA hc x = mk hA hc y := fun _ _ h => by rw [h]
  refine A3_rel _ (fun i => by fin_cases i <;> exact Units.ext (mk_sq hA hc ‹_›)) ?_ ?_ ?_ i j
  · ext; simp only [Units.val_mul]; rw [uu_val, uu_val]
    show mk hA hc s₁ * mk hA hc s₂ * mk hA hc s₁ = mk hA hc s₂ * mk hA hc s₁ * mk hA hc s₂
    simp only [← map_mul]; exact key _ _ br.symm
  · ext; simp only [Units.val_mul]; rw [uu_val, uu_val]
    show mk hA hc s₂ * mk hA hc s₃ * mk hA hc s₂ = mk hA hc s₃ * mk hA hc s₂ * mk hA hc s₃
    simp only [← map_mul]; exact key _ _ br₂₃.symm
  · ext; simp only [Units.val_mul]; rw [uu_val, uu_val]
    show mk hA hc s₁ * mk hA hc s₃ = mk hA hc s₃ * mk hA hc s₁
    simp only [← map_mul]; exact key _ _ c₁₃

include br br₂₃ c₁₃ in
/-- `σᵢ ↦ σᵢ`, `W(A₃) → (A/h)ˣ`. -/
def phi : (Aₙ 3).Group →* (Q hA hc)ˣ :=
  PresentedGroup.toGroup (f := uu hA hc s₁ s₂ s₃ q₁ q₂ q₃) (by
    rintro r ⟨⟨i, j⟩, rfl⟩
    simpa [CoxeterMatrix.relation] using uu_rel hA hc s₁ s₂ s₃ q₁ q₂ q₃ br br₂₃ c₁₃ i j)

/-- The Coxeter word of a list. -/
def cw (l : List (Fin 3)) : (Aₙ 3).Group := (l.map (CoxeterMatrix.simple (Aₙ 3))).prod

theorem toPerm_cw (l : List (Fin 3)) : toPerm 3 (cw l) = wperm l := by
  induction l with
  | nil => simp [cw, wperm]
  | cons i l ih =>
    have e : cw (i :: l) = CoxeterMatrix.simple (Aₙ 3) i * cw l := by
      simp only [cw, List.map_cons, List.prod_cons]
    rw [e, map_mul, toPerm_simple, ih]
    simp only [wperm, List.map_cons, List.prod_cons]

theorem mk_wordProd (l : List (Fin 3)) :
    mk hA hc (wordProd s₁ s₂ s₃ l) =
      ((phi hA hc s₁ s₂ s₃ q₁ q₂ q₃ br br₂₃ c₁₃ (cw l) : (Q hA hc)ˣ) : Q hA hc) := by
  induction l with
  | nil => simp [wordProd, cw]
  | cons i l ih =>
    have e : cw (i :: l) = CoxeterMatrix.simple (Aₙ 3) i * cw l := by
      simp only [cw, List.map_cons, List.prod_cons]
    rw [wordProd, map_mul, ih, e, map_mul, Units.val_mul]
    congr 1
    rw [← uu_val hA hc s₁ s₂ s₃ q₁ q₂ q₃ i]
    exact congrArg Units.val (PresentedGroup.toGroup.of _).symm

include hc q₁ q₂ q₃ br br₂₃ c₁₃ in
/-- **The `S₄` Markov reduction, derived.** -/
theorem markov_hw (h : R) (T : TraceData A R hA h) (π : R →+* R₀) (hπ : π h = 0) (z₀ : R₀)
    (τ0 : π (T.τ 1) = 1) (τ1 : π (T.τ s₁) = z₀) (τ2 : π (T.τ (s₁ * s₂)) = z₀ ^ 2)
    (τ3 : π (T.τ (s₁ * s₃)) = z₀ ^ 2) (τ4 : π (T.τ (s₁ * s₂ * s₃)) = z₀ ^ 3)
    (l : List (Fin 3)) :
    π (T.τ (wordProd s₁ s₂ s₃ l)) = z₀ ^ (4 - ncyc (permOf l)) := by
  set φ := phi hA hc s₁ s₂ s₃ q₁ q₂ q₃ br br₂₃ c₁₃
  set tb := tbar hA hc h T π hπ
  -- the value on a Coxeter word
  have val : ∀ l, π (T.τ (wordProd s₁ s₂ s₃ l)) = tb ((φ (cw l) : (Q hA hc)ˣ) : Q hA hc) :=
    fun l => by rw [← tbar_mk hA hc h T π hπ, mk_wordProd]
  -- class function
  have cls : ∀ g w : (Aₙ 3).Group, tb ((φ (g * w * g⁻¹) : (Q hA hc)ˣ) : Q hA hc) =
      tb ((φ w : (Q hA hc)ˣ) : Q hA hc) := by
    intro g w
    rw [map_mul, map_mul, map_inv, Units.val_mul, Units.val_mul]
    refine (tbar_comm hA hc h T π hπ _ _).trans ?_
    rw [← mul_assoc, ← Units.val_mul, inv_mul_cancel, Units.val_one, one_mul]
  -- the five representatives
  have reps : ∀ r ∈ repWords, π (T.τ (wordProd s₁ s₂ s₃ r)) = z₀ ^ (4 - ncyc (permOf r)) := by
    intro r hr
    simp only [repWords, List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · rw [show ncyc (permOf []) = 4 by decide]; simpa [wordProd] using τ0
    · rw [show ncyc (permOf [0]) = 3 by decide]
      simpa [wordProd, HeckeTraceCommutator.gen] using τ1
    · rw [show ncyc (permOf [0, 1]) = 2 by decide]
      simpa [wordProd, HeckeTraceCommutator.gen] using τ2
    · rw [show ncyc (permOf [0, 2]) = 2 by decide]
      simpa [wordProd, HeckeTraceCommutator.gen] using τ3
    · rw [show ncyc (permOf [0, 1, 2]) = 1 by decide]
      simpa [wordProd, HeckeTraceCommutator.gen, mul_assoc] using τ4
  obtain ⟨g, r, hr, hp, hn⟩ := conj_rep (wperm l)
  obtain ⟨g', hg'⟩ := toPerm_surjective 3 g
  have hw : cw l = g' * cw r * g'⁻¹ := by
    apply (toPerm_bijective 3).1
    rw [map_mul, map_mul, map_inv, hg', toPerm_cw, toPerm_cw, hp]
  rw [val, hw, cls, ← val, reps r hr, permOf_eq, permOf_eq, hn]

include hc q₁ q₂ q₃ br br₂₃ c₁₃ in
/-- **The exact `h`-adic order of `τ(β₄) − τ(1)`, from the Markov values alone**:
`trace_brunnian4_exact` with its word hypothesis derived by `markov_hw`. -/
theorem trace_brunnian4_exact_markov (h : R) (T : TraceData A R hA h) (π : R →+* R₀)
    (hπ : π h = 0) (z₀ : R₀)
    (τ0 : π (T.τ 1) = 1) (τ1 : π (T.τ s₁) = z₀) (τ2 : π (T.τ (s₁ * s₂)) = z₀ ^ 2)
    (τ3 : π (T.τ (s₁ * s₃)) = z₀ ^ 2) (τ4 : π (T.τ (s₁ * s₂ * s₃)) = z₀ ^ 3)
    (hz : 2 * (1 - z₀ ^ 2) ≠ 0) (hreg : ∀ x y : R, h * x = h * y → x = y) :
    let β := (s₁ * s₁) * (s₂ * s₂) * ((s₁ - hA) * (s₁ - hA)) * ((s₂ - hA) * (s₂ - hA)) *
        (s₃ * s₃) * ((s₂ * s₂) * (s₁ * s₁) * ((s₂ - hA) * (s₂ - hA)) * ((s₁ - hA) * (s₁ - hA))) *
        ((s₃ - hA) * (s₃ - hA))
    (∃ s : R, T.τ β - T.τ 1 = h ^ 6 * s) ∧ ¬ ∃ t : R, T.τ β - T.τ 1 = h ^ 7 * t :=
  trace_brunnian4_exact hA hc s₁ s₂ s₃ q₁ q₂ q₃ h T br π hπ z₀
    (markov_hw hA hc s₁ s₂ s₃ q₁ q₂ q₃ br br₂₃ c₁₃ h T π hπ z₀ τ0 τ1 τ2 τ3 τ4) hz hreg

end Main

end QOU.BraidsAndKnots.HeckeTraceBrunnianMarkov
