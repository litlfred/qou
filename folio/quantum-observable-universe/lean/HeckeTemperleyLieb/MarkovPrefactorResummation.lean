import HeckeTemperleyLieb.MarkovTraceUnique
import QOU.MassTheory.SketchSpecialCases

/-!
# The Markov trace of a product of distinct generators, and its generating series

* `tr_prod_distinct`: on every `H_{n+1}(R, q)` the Markov trace of a product of `k` distinct
  generators, in any order, is `z ^ k`. The words of the cycle types, which span the cocentre, are
  products of this kind.
* `prefactorSeries_mul`: the series `∑ z ^ k x ^ k` is the inverse of `1 - z x`.
* `prefactorSeries_eq_geometric_iff`: it is `1 / (1 - x)` exactly when `z = 1`. For
  `z (q² + 1) = q³` this says `q³ = q² + 1` (`param_eq_one_iff`).
* `prefactorSeries_ne_dilog`: over a nonzero `ℚ`-algebra, with `z (q² + 1) = q³`, it is never
  `1 - Li₂^q(-x)`.

Everything is over a commutative ring.

LaTeX label: `prop:markov-prefactor-resummation`
-/

namespace HeckeTemperleyLieb.MarkovPrefactorResummation

open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.HeckeInclusion QOU.MassTheory.SketchSpecialCases PowerSeries
open scoped PowerSeries

section Words

variable {K : Type*} [CommRing K] {q qi z : K}

/-- The word of a list of generators. -/
noncomputable def word (q qi : K) (n : ℕ) (l : List (Fin n)) : Hecke K q qi n :=
  (l.map (Hecke.σ K q qi n)).prod

theorem word_append (n : ℕ) (l m : List (Fin n)) :
    word q qi n (l ++ m) = word q qi n l * word q qi n m := by simp [word]

theorem heckeIncl_word (n : ℕ) (l : List (Fin n)) :
    heckeIncl K q qi n (word q qi n l) = word q qi (n + 1) (l.map Fin.castSucc) := by
  induction l with
  | nil => simp [word]
  | cons a l ih =>
    simp only [word, List.map_cons, List.prod_cons, map_mul, heckeIncl_σ] at ih ⊢
    rw [ih]

/-- A list of generators that avoids the last one comes from the smaller algebra. -/
theorem exists_map_castSucc {n : ℕ} (l : List (Fin (n + 1))) (h : Fin.last n ∉ l) :
    ∃ m : List (Fin n), m.map Fin.castSucc = l := by
  induction l with
  | nil => exact ⟨[], rfl⟩
  | cons a l ih =>
    obtain ⟨m, rfl⟩ := ih fun hm => h (List.mem_cons_of_mem _ hm)
    have ha : a ≠ Fin.last n := fun e => h (e ▸ List.mem_cons_self)
    exact ⟨a.castPred ha :: m, by simp⟩

/-- **The Markov trace of a product of `k` distinct generators, in any order, is `z ^ k`.** -/
theorem tr_prod_distinct (T : MarkovTraceFamily K q qi z) :
    ∀ (n : ℕ) (l : List (Fin n)), l.Nodup → T.tr n (word q qi n l) = z ^ l.length
  | 0, [], _ => by simp [word, T.tr_one]
  | 0, a :: _, _ => a.elim0
  | n + 1, l, hl => by
    by_cases h : Fin.last n ∈ l
    · obtain ⟨a, b, rfl⟩ := List.append_of_mem h
      have hnd := List.nodup_middle.1 hl
      have hab := (List.nodup_cons.1 hnd).1
      obtain ⟨a', rfl⟩ := exists_map_castSucc a fun h => hab (List.mem_append_left _ h)
      obtain ⟨b', rfl⟩ := exists_map_castSucc b fun h => hab (List.mem_append_right _ h)
      have hnd' : (b' ++ a').Nodup := by
        have := (List.nodup_cons.1 hnd).2
        rw [← List.map_append] at this
        exact List.nodup_append_comm.1 (List.Nodup.of_map _ this)
      have e : word q qi (n + 1) (a'.map Fin.castSucc ++ Fin.last n :: b'.map Fin.castSucc)
          = heckeIncl K q qi n (word q qi n a')
            * (Hecke.σ K q qi (n + 1) (Fin.last n) * heckeIncl K q qi n (word q qi n b')) := by
        rw [word_append, heckeIncl_word, heckeIncl_word]; simp [word]
      rw [e, T.tr_coset, ← word_append, tr_prod_distinct T n _ hnd']
      simp only [List.length_append, List.length_map, List.length_cons]; ring
    · obtain ⟨m, rfl⟩ := exists_map_castSucc l h
      rw [← heckeIncl_word, T.tr_incl, tr_prod_distinct T n m (List.Nodup.of_map _ hl),
        List.length_map]

end Words

section Series

variable {R : Type*} [CommRing R]

/-- The generating series of the traces `z ^ k`. -/
noncomputable def prefactorSeries (z : R) : R⟦X⟧ := PowerSeries.mk fun k => z ^ k

/-- `∑ z ^ k x ^ k = 1 / (1 - z x)`. -/
theorem prefactorSeries_mul (z : R) : prefactorSeries z * (1 - C z * X) = 1 := by
  ext n
  rw [mul_sub, mul_one, map_sub, ← mul_assoc, mul_comm (prefactorSeries z) (C z), mul_assoc]
  cases n with
  | zero => simp [prefactorSeries]
  | succ n => simp [prefactorSeries, coeff_one, pow_succ, mul_comm]

/-- The geometric candidate holds exactly when `z = 1`. -/
theorem prefactorSeries_eq_geometric_iff (z : R) :
    prefactorSeries z = PowerSeries.mk (fun _ => (1 : R)) ↔ z = 1 := by
  refine ⟨fun h => ?_, by rintro rfl; simp [prefactorSeries]⟩
  simpa [prefactorSeries] using congrArg (coeff 1) h

/-- For the Markov parameter `z (q² + 1) = q³`: `z = 1` exactly when `q³ = q² + 1`. -/
theorem param_eq_one_iff {q z : R} (hu : IsUnit (q ^ 2 + 1)) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    z = 1 ↔ q ^ 3 = q ^ 2 + 1 := by
  refine ⟨by rintro rfl; rw [← hz, one_mul], fun h => hu.mul_right_cancel (by rw [hz, h, one_mul])⟩

variable [Algebra ℚ R] [Nontrivial R]

/-- **The symmetric `q`-dilogarithm candidate never holds.** The first coefficient would give
`z = 1` and the second `2 [2]_q = -1`; no `q` satisfies both. -/
theorem prefactorSeries_ne_dilog (q : Rˣ) {z : R} (hz : z * ((q : R) ^ 2 + 1) = (q : R) ^ 3) :
    prefactorSeries z ≠ 1 + negLi2qNeg q := by
  intro h
  have h1 : z = 1 := by
    have := congrArg (coeff 1) h
    simpa [prefactorSeries, negLi2qNeg, coeff_one] using this
  subst h1
  have h2 : (1 : R) = -Ring.inverse (2 * QStep.qIntSym (q : R) (↑q⁻¹ : R) 2) := by
    have := congrArg (coeff 2) h
    simpa [prefactorSeries, negLi2qNeg, coeff_one, pow_succ] using this
  have hu : IsUnit (2 * QStep.qIntSym (q : R) (↑q⁻¹ : R) 2) := by
    by_contra hn
    rw [Ring.inverse_non_unit _ hn, neg_zero] at h2
    exact one_ne_zero h2
  have h3 : 2 * QStep.qIntSym (q : R) (↑q⁻¹ : R) 2 = -1 := by
    have := Ring.mul_inverse_cancel _ hu
    linear_combination (2 * QStep.qIntSym (q : R) (↑q⁻¹ : R) 2) * h2 - this
  rw [QStep.qIntSym_two] at h3
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have h4 : 2 * (q : R) ^ 2 + q + 2 = 0 := by linear_combination (q : R) * h3 - 2 * hq
  have h5 : (q : R) = 2 := by
    linear_combination (4 : R) * hz + (2 * (q : R) - 3) * h4
  have h6 : (12 : R) = 0 := by rw [h5] at h4; linear_combination h4
  have h7 : IsUnit (12 : R) := by
    have : IsUnit (12 : ℚ) := IsUnit.mk0 _ (by norm_num)
    have h8 := this.map (algebraMap ℚ R)
    rwa [map_ofNat] at h8
  rw [h6] at h7
  exact not_isUnit_zero h7

/-- **The prefactors and their resummation.** For the Markov trace with parameter
`z (q² + 1) = q³`: the trace of a product of `k` distinct generators is `z ^ k` on every number of
strands; the series `∑ z ^ k x ^ k` is `1 / (1 - z x)`; it is `1 / (1 - x)` exactly when
`q³ = q² + 1`; and it is never `1 - Li₂^q(-x)`. -/
theorem markov_prefactor_resummation (q : Rˣ) {z : R} (hu : IsUnit ((q : R) ^ 2 + 1))
    (hz : z * ((q : R) ^ 2 + 1) = (q : R) ^ 3)
    (T : MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R) z) :
    (∀ (n : ℕ) (l : List (Fin n)), l.Nodup →
      T.tr n (word (q : R) ((q⁻¹ : Rˣ) : R) n l) = z ^ l.length) ∧
    prefactorSeries z * (1 - C z * X) = 1 ∧
    (prefactorSeries z = PowerSeries.mk (fun _ => (1 : R)) ↔ (q : R) ^ 3 = (q : R) ^ 2 + 1) ∧
    prefactorSeries z ≠ 1 + negLi2qNeg q :=
  ⟨tr_prod_distinct T, prefactorSeries_mul z,
    (prefactorSeries_eq_geometric_iff z).trans (param_eq_one_iff hu hz), prefactorSeries_ne_dilog q hz⟩

end Series

end HeckeTemperleyLieb.MarkovPrefactorResummation
