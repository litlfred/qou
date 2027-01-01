import MathlibExt.HomogeneousRelationGrowth
import MathlibExt.SerreCriticalRing
import MathlibExt.VolumeFormRing
import QOU.BraidsAndKnots.ColourRankThreeHecke
import QOU.BraidsAndKnots.ColourRingNoetherian

/-!
# Why the strands stop at degree three

Two statements about a strand `Y` of degree `k` whose volume form is the `q`-antisymmetric one.

* `pair_eq_antistrand_iff`: for a strand of Hecke type, two strands have as many states as one
  antistrand, `dim Λ² = dim Λ¹`, exactly when the degree is three. So `Λ² Y ≅ Y*` up to a line
  repeats "degree three" and cannot be the reason for it.
* `noetherian_iff_le_three`: the ring of critical points of the volume form, cut out by its first
  derivatives, is Noetherian exactly when `k ≤ 3`. The condition does not mention three.
* `derivatives_bound_degree`: the same bound for every form on three or more letters, so for the
  volume form of every Hecke symmetry of rank at least three; and an example on two letters, the
  quantum Serre relations, where it fails.

The first derivatives are labelled by the antistrand and are sums of words of `k - 1` letters. For
`k = 3` they are relations between two strands; from `k = 4` on two strands have no relation. For
`k = 1` the ring is zero, for `k = 2` it is the base ring, for `k = 3` it is quantum three-space.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.DegreeThreeReason

open ColourRankThreeHecke ColourVacuumRingGrowth FreeAlgebra.VolumeFormRing

section Hecke

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- From degree four on, two strands have more states than one antistrand. -/
theorem one_lt_two_of_four_le {m : ℕ} {a : ℕ → R} (h : Factored m a) (hm : 4 ≤ m) :
    a 1 < a 2 := by
  cases h with
  | unit => omega
  | @lin m a h =>
    have h0 := h.mountain.zero
    have h2 := h.mountain.interior 2 (by omega)
    have h2' : 1 ≤ a 2 := h.mountain.one_le (by omega)
    rcases Nat.lt_or_ge 2 m with h3 | h3
    · have := h2 h3
      show a 1 + a 0 < a 2 + a 1
      linarith
    · omega
  | @quad m a c hc h =>
    have h0 := h.mountain.zero
    have h2 : 1 ≤ a 2 := h.mountain.one_le (by omega)
    have h1 : ((m : ℕ) : R) ≤ a 1 := h.degree_le_one
    have hm' : (2 : R) ≤ m := by exact_mod_cast (show 2 ≤ m by omega)
    simp only [mulQuad, shift, h0]
    nlinarith

/-- In degree three two strands have as many states as one antistrand. -/
theorem two_eq_one_of_three {a : ℕ → R} (h : Factored 3 a) : a 2 = a 1 := by
  cases h with
  | @lin _ a h =>
    have h0 := h.mountain.zero
    have h2 := h.mountain.top
    show a 2 + a 1 = a 1 + a 0
    rw [h0, h2]; ring
  | @quad _ a c hc h =>
    have h0 := h.mountain.zero
    have h1 := h.mountain.top
    have h2 := h.mountain.vanish 2 (by omega)
    simp only [mulQuad, shift, h0, h1, h2]; ring

/-- **`Λ² Y ≅ Y*` repeats "degree three".** For the exterior series of a strand of Hecke type and
degree `m ≥ 1`, two strands have as many states as one antistrand exactly when `m = 3`. -/
theorem pair_eq_antistrand_iff {m : ℕ} {a : ℕ → R} (h : Factored m a) (hm : 1 ≤ m) :
    a 2 = a 1 ↔ m = 3 := by
  constructor
  · intro e
    rcases Nat.lt_or_ge m 4 with h4 | h4
    · interval_cases m
      · have h1 := h.mountain.top
        have h2 := h.mountain.vanish 2 (by omega)
        rw [h1, h2] at e
        exact absurd e zero_ne_one
      · have h2 := h.mountain.top
        have h1 := h.mountain.interior 1 (by omega) (by omega)
        rw [← e, h2] at h1
        norm_num at h1
      · rfl
    · exact absurd e (one_lt_two_of_four_le h h4).ne'
  · rintro rfl
    exact two_eq_one_of_three h

end Hecke

section Volume

variable {R : Type*} [CommRing R]

/-- The number of inversions of a word. -/
def inversions {k : ℕ} (v : Fin k → Fin k) : ℕ :=
  (Finset.univ.filter fun p : Fin k × Fin k => p.1 < p.2 ∧ v p.2 < v p.1).card

/-- The `q`-antisymmetric volume form in degree `k`: `(-q)` to the number of inversions on
permutations, zero on words with a repeated letter. -/
def volumeForm (q : R) (k : ℕ) (v : Fin k → Fin k) : R :=
  if Function.Injective v then (-q) ^ inversions v else 0

theorem volumeForm_distinct (q : R) (k : ℕ) : DistinctLetters (volumeForm q k) :=
  fun _ h => ite_eq_right h

/-- The ring of critical points of the volume form of degree `1 + m`. -/
abbrev CriticalRing (q : R) (m : ℕ) := DerivRing (j := 1) (m := m) (volumeForm q (1 + m))

/-- In degree three the form is the colour form of clause 4. -/
theorem volumeForm_three (q : R) (i a b : Fin 3) :
    volumeForm q 3 ![i, a, b] = epsqW q i a b := by
  have key : ∀ i a b : Fin 3, (Function.Injective ![i, a, b] ↔ (i ≠ a ∧ i ≠ b ∧ a ≠ b)) := by
    decide
  have h1 : inversions ![(0 : Fin 3), 1, 2] = 0 := by decide
  have h2 : inversions ![(0 : Fin 3), 2, 1] = 1 := by decide
  have h3 : inversions ![(1 : Fin 3), 0, 2] = 1 := by decide
  have h4 : inversions ![(1 : Fin 3), 2, 0] = 2 := by decide
  have h5 : inversions ![(2 : Fin 3), 0, 1] = 2 := by decide
  have h6 : inversions ![(2 : Fin 3), 1, 0] = 3 := by decide
  unfold volumeForm epsqW epsq
  fin_cases i <;> fin_cases a <;> fin_cases b <;> simp [key, h1, h2, h3, h4, h5, h6]
  ring

/-- Degree one: the derivative of the form is `1`, so the ring is zero. -/
theorem criticalRing_one (q : R) : IsNoetherianRing (CriticalRing q 0) := by
  have h : (1 : CriticalRing q 0) = 0 := by
    have r := RingQuot.mkAlgHom_rel R
      (DerivRel.mk (j := 1) (m := 0) (w := volumeForm q (1 + 0)) (fun _ => 0))
    have e : relator (j := 1) (m := 0) (volumeForm q (1 + 0)) (fun _ => 0) = 1 := by
      have i : ∀ v : Fin (1 + 0) → Fin (1 + 0), volumeForm q (1 + 0) v = 1 := fun v => by
        have : Function.Injective v := fun x y _ => Subsingleton.elim (α := Fin 1) x y
        have n : inversions v = 0 := by revert v; decide
        rw [volumeForm, ite_eq_left this, n, pow_zero]
      simp [relator, i, mono]
    rwa [e, map_one, map_zero] at r
  have : Subsingleton (CriticalRing q 0) := subsingleton_of_zero_eq_one h.symm
  infer_instance

/-- Degree two: the derivatives are the letters, so the ring is a quotient of the base ring. -/
theorem criticalRing_two [IsNoetherianRing R] (q : Rˣ) :
    IsNoetherianRing (CriticalRing (q : R) 1) := by
  apply isNoetherianRing_of_letters
  have E : ∀ (u : Fin 1 → Fin 2), relator (j := 1) (m := 1) (volumeForm (q : R) (1 + 1)) u =
      volumeForm (q : R) 2 ![u 0, 0] • FreeAlgebra.ι R 0 +
      volumeForm (q : R) 2 ![u 0, 1] • FreeAlgebra.ι R 1 := by
    intro u
    rw [relator, ← (Equiv.funUnique (Fin 1) (Fin 2)).symm.sum_comp, Fin.sum_univ_two]
    have a : ∀ x : Fin 2, Fin.append u ((Equiv.funUnique (Fin 1) (Fin 2)).symm x) = ![u 0, x] := by
      intro x; ext i; fin_cases i <;> rfl
    rw [a, a]
    simp [mono]
  have k : ∀ a b : Fin 2, (Function.Injective ![a, b] ↔ a ≠ b) := by decide
  have h1 : inversions ![(0 : Fin 2), 1] = 0 := by decide
  have h2 : inversions ![(1 : Fin 2), 0] = 1 := by decide
  intro i
  match i with
  | 0 => exact ⟨fun _ => 1, -q, by rw [E]; simp [volumeForm, k, h2]⟩
  | 1 => exact ⟨fun _ => 0, 1, by rw [E]; simp [volumeForm, k, h1]⟩

/-- Degree three: the ring is the colour ring of clause 4, quantum three-space. -/
theorem criticalRing_three [IsNoetherianRing R] (q : Rˣ) :
    IsNoetherianRing (CriticalRing (q : R) 2) := by
  have E : ∀ i : Fin 3, relator (j := 1) (m := 2) (volumeForm (q : R) (1 + 2)) (fun _ => i) =
      ∑ a, ∑ b, epsqW (q : R) i a b • (FreeAlgebra.ι R a * FreeAlgebra.ι R b) := by
    intro i
    rw [relator, ← (finTwoArrowEquiv (Fin 3)).symm.sum_comp, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
    have e : Fin.append (fun _ : Fin 1 => i) ((finTwoArrowEquiv (Fin 3)).symm (a, b))
        = ![i, a, b] := by
      ext x; fin_cases x <;> rfl
    rw [e]
    congr 1
    · exact volumeForm_three _ i a b
    · simp [mono, List.ofFn_succ]
  let f : ColourRing R (epsqW (q : R)) →ₐ[R] CriticalRing (q : R) 2 :=
    RingQuot.liftAlgHom R ⟨RingQuot.mkAlgHom R _, by
      rintro _ _ ⟨i⟩
      rw [← E]
      exact RingQuot.mkAlgHom_rel R (DerivRel.mk _)⟩
  have hf : Function.Surjective f := by
    intro x
    obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective R _ x
    exact ⟨RingQuot.mkAlgHom R _ y, by simp [f]⟩
  have := epsqW_isNoetherianRing (q : R) ((q⁻¹ : Rˣ) : R) (by simp)
  exact isNoetherianRing_of_surjective _ _ f.toRingHom hf

/-- **The critical points of the volume form single out the degrees one, two and three.** Over a
nonzero Noetherian commutative ring and for every unit `q`, the ring cut out by the first
derivatives of the volume form of degree `k = 1 + m` is Noetherian exactly when `k ≤ 3`. -/
theorem noetherian_iff_le_three [Nontrivial R] [IsNoetherianRing R] (q : Rˣ) (m : ℕ) :
    IsNoetherianRing (CriticalRing (q : R) m) ↔ 1 + m ≤ 3 := by
  constructor
  · intro h
    by_contra hc
    obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
    have : Nontrivial (Fin (1 + (n + 1))) := Fin.nontrivial_iff_two_le.2 (by omega)
    exact hc (degree_le_three (volumeForm_distinct _ _) h)
  · intro h
    obtain rfl | rfl | rfl : m = 0 ∨ m = 1 ∨ m = 2 := by omega
    · exact criticalRing_one _
    · exact criticalRing_two q
    · exact criticalRing_three q

/-- **How the derivatives bound the degree.**

1. The first derivatives of the `q`-antisymmetric volume form of degree `k = 1 + m` cut out a
   Noetherian ring exactly when `k ≤ 3`.
2. For a form that vanishes on words with a repeated letter, a Noetherian ring of `j`-fold
   derivatives forces the degree `j + m` to be at most `j + 2`.
3. For *every* form on three or more letters, a Noetherian ring of first derivatives forces the
   degree to be at most three.
4. On two letters this fails: some form of degree four has a Noetherian ring of first
   derivatives. -/
theorem derivatives_bound_degree [Nontrivial R] [IsNoetherianRing R] :
    (∀ (q : Rˣ) (m : ℕ), IsNoetherianRing (CriticalRing (q : R) m) ↔ 1 + m ≤ 3) ∧
    (∀ (n j m : ℕ) (w : (Fin (j + m) → Fin n) → R), 2 ≤ n → DistinctLetters w →
      IsNoetherianRing (DerivRing w) → j + m ≤ j + 2) ∧
    (∀ (n m : ℕ) (w : (Fin (1 + m) → Fin n) → R), 3 ≤ n →
      IsNoetherianRing (DerivRing w) → 1 + m ≤ 3) ∧
    ∀ v : Rˣ, IsNoetherianRing (DerivRing (j := 1) (m := 3) (serreForm v)) := by
  refine ⟨noetherian_iff_le_three, fun n j m w hn hw h => ?_, fun n m w hn h => ?_,
    isNoetherianRing_serreForm⟩
  · have : Nontrivial (Fin n) := Fin.nontrivial_iff_two_le.2 hn
    exact le_of_isNoetherianRing hw h
  · exact degree_le_three_of_three_letters (by simpa using hn) h

end Volume

end QOU.BraidsAndKnots.DegreeThreeReason
