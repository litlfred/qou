import HeckeTemperleyLieb.ThreeStrandCharacters
import HeckeTemperleyLieb.HeckeDim3Dim

/-!
# Three strands: vertex sum, characters and Markov trace in one statement

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace HeckeTemperleyLieb.ThreeStrandCharacters

open Finset QOU.SchurWeyl HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.MassTheory.BridgeASl3Tower
  HeckeTemperleyLieb.Sl3JimboTower QOU.SchurWeyl.HeckeWedderburn3Ring

variable {R : Type*} [CommRing R] {q qi : R}

/-- The words are the basis of reduced words. -/
theorem word_eq_sixBasis (hqi : q * qi = 1) (i : Fin 6) : word q qi i = sixBasis hqi i := by
  simp only [sixBasis, Module.Basis.mk_apply]
  fin_cases i <;> rfl

/-- **The vertex sum, the characters and the Markov trace agree on three strands.** The functional `t` with
the values `v` on the six words `1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀` exists and is unique. (1) If `t` is the
Markov trace with parameter `z`, then `[2][3] t` is the stated combination of the three characters. (2) The
trace weighted by `diag(k)^{⊗3}` is the combination with the Schur polynomials, for every `k`. (3) For the
balanced weights in two and three colours the coefficients are the quantum dimensions, the weighted trace is
`[2]^3 t` if `[2] z = q^2`, and `[3]^3 t` if `[3] z = q^3`. The formulas with the denominator of `z` cleared
hold with no condition on `[2]` and `[3]`. -/
theorem vertex_sum_is_weighted_character_sum (hqi : q * qi = 1) :
    (∀ v : Fin 6 → R, ∃! t : Hecke R q qi 2 →ₗ[R] R, ∀ i, t (word q qi i) = v i) ∧
    (∀ (z : R) (t : Hecke R q qi 2 →ₗ[R] R),
      (∀ i, t (word q qi i) = ![1, z, z, z ^ 2, z ^ 2, (q - qi) * z ^ 2 + z] i) →
      (∀ x, (q + qi) * ((q - qi) ^ 2 + 3) * t x =
        (qi + z) * (qi ^ 2 + (q + qi) * z) * (rho q qi hqi x).1 +
          (q + qi) * (1 + (q - qi) * z - z ^ 2) * tr2 (rho q qi hqi x).2.1 +
          (q - z) * (q ^ 2 - (q + qi) * z) * (rho q qi hqi x).2.2) ∧
      ((q + qi) * z = q ^ 2 → ∀ x, wtrace ![qi, q] (jHom R hqi 2 2 x) = (q + qi) ^ 3 * t x) ∧
      (((q - qi) ^ 2 + 3) * z = q ^ 3 → ∀ x,
        wtrace ![qi ^ 2, 1, q ^ 2] (jHom R hqi 2 3 x) = ((q - qi) ^ 2 + 3) ^ 3 * t x)) ∧
    (∀ {N : ℕ} (k : Fin N → R) (x : Hecke R q qi 2),
      wtrace k (jHom R hqi 2 N x) = schur3 k * (rho q qi hqi x).1 + schur21 k * tr2 (rho q qi hqi x).2.1 +
        schur111 k * (rho q qi hqi x).2.2) ∧
    (∀ x : Hecke R q qi 2,
      wtrace ![qi, q] (jHom R hqi 2 2 x) = (q + qi) * ((q + qi) ^ 2 - 2) * (rho q qi hqi x).1 +
        (q + qi) * tr2 (rho q qi hqi x).2.1 ∧
      wtrace ![qi ^ 2, 1, q ^ 2] (jHom R hqi 2 3 x) =
        ((q - qi) ^ 2 + 2) * ((q - qi) ^ 4 + 5 * (q - qi) ^ 2 + 5) * (rho q qi hqi x).1 +
        (q + qi) ^ 2 * ((q - qi) ^ 2 + 2) * tr2 (rho q qi hqi x).2.1 + (rho q qi hqi x).2.2) ∧
    ∀ i : Fin 6,
      wtrace ![qi, q] (jHom R hqi 2 2 (word q qi i)) =
        ![(q + qi) ^ 3, q ^ 2 * (q + qi) ^ 2, q ^ 2 * (q + qi) ^ 2, q ^ 4 * (q + qi), q ^ 4 * (q + qi),
          (q - qi) * q ^ 4 * (q + qi) + q ^ 2 * (q + qi) ^ 2] i ∧
      wtrace ![qi ^ 2, 1, q ^ 2] (jHom R hqi 2 3 (word q qi i)) =
        ![((q - qi) ^ 2 + 3) ^ 3, q ^ 3 * ((q - qi) ^ 2 + 3) ^ 2, q ^ 3 * ((q - qi) ^ 2 + 3) ^ 2,
          q ^ 6 * ((q - qi) ^ 2 + 3), q ^ 6 * ((q - qi) ^ 2 + 3),
          (q - qi) * q ^ 6 * ((q - qi) ^ 2 + 3) + q ^ 3 * ((q - qi) ^ 2 + 3) ^ 2] i := by
  have hext : ∀ {f g : Hecke R q qi 2 →ₗ[R] R}, (∀ i, f (word q qi i) = g (word q qi i)) → f = g :=
    fun h => (sixBasis hqi).ext fun i => by rw [← word_eq_sixBasis]; exact h i
  let c1 : Hecke R q qi 2 →ₗ[R] R := LinearMap.fst R R _ ∘ₗ (rho q qi hqi).toLinearMap
  let c2 : Hecke R q qi 2 →ₗ[R] R :=
    tr2 ∘ₗ LinearMap.fst R _ R ∘ₗ LinearMap.snd R R _ ∘ₗ (rho q qi hqi).toLinearMap
  let c3 : Hecke R q qi 2 →ₗ[R] R := LinearMap.snd R _ R ∘ₗ LinearMap.snd R R _ ∘ₗ (rho q qi hqi).toLinearMap
  have hw : ∀ i : Fin 6,
      wtrace ![qi, q] (jHom R hqi 2 2 (word q qi i)) =
        ![(q + qi) ^ 3, q ^ 2 * (q + qi) ^ 2, q ^ 2 * (q + qi) ^ 2, q ^ 4 * (q + qi), q ^ 4 * (q + qi),
          (q - qi) * q ^ 4 * (q + qi) + q ^ 2 * (q + qi) ^ 2] i := fun i => by
    rw [wtrace_two, (rho_word hqi i).1, (rho_word hqi i).2.1]
    fin_cases i <;> simp
    · linear_combination (0) * hqi
    · linear_combination (q^2 + 2*q*qi + qi^2) * hqi
    · linear_combination (q^2 + 2*q*qi + qi^2) * hqi
    · linear_combination (2*q^3 + 3*q^2*qi + q*qi^2 + q + qi) * hqi
    · linear_combination (2*q^3 + 3*q^2*qi + q*qi^2 + q + qi) * hqi
    · linear_combination (3*q^4 + 4*q^3*qi + q^2*qi^2) * hqi
  have hw' : ∀ i : Fin 6,
      wtrace ![qi ^ 2, 1, q ^ 2] (jHom R hqi 2 3 (word q qi i)) =
        ![((q - qi) ^ 2 + 3) ^ 3, q ^ 3 * ((q - qi) ^ 2 + 3) ^ 2, q ^ 3 * ((q - qi) ^ 2 + 3) ^ 2,
          q ^ 6 * ((q - qi) ^ 2 + 3), q ^ 6 * ((q - qi) ^ 2 + 3),
          (q - qi) * q ^ 6 * ((q - qi) ^ 2 + 3) + q ^ 3 * ((q - qi) ^ 2 + 3) ^ 2] i := fun i => by
    rw [wtrace_three, (rho_word hqi i).1, (rho_word hqi i).2.1, (rho_word hqi i).2.2]
    fin_cases i <;> simp
    · linear_combination (8*q^2 - 16*q*qi + 8*qi^2 + 16) * hqi
    · linear_combination (-2*q^5 + 9*q^4*qi - 16*q^3*qi^2 - 8*q^3 + 14*q^2*qi^3 + 18*q^2*qi -
        6*q*qi^4 - 12*q*qi^2 - 10*q + qi^5 + 2*qi^3 + qi) * hqi
    · linear_combination (-2*q^5 + 9*q^4*qi - 16*q^3*qi^2 - 8*q^3 + 14*q^2*qi^3 + 18*q^2*qi -
        6*q*qi^4 - 12*q*qi^2 - 10*q + qi^5 + 2*qi^3 + qi) * hqi
    · linear_combination (-4*q^6 + 14*q^5*qi - 20*q^4*qi^2 - 14*q^4 + 15*q^3*qi^3 + 22*q^3*qi -
        6*q^2*qi^4 - 13*q^2*qi^2 - 8*q^2 + q*qi^5 + q*qi^3 + 4*q*qi + qi^4 + qi^2) * hqi
    · linear_combination (-4*q^6 + 14*q^5*qi - 20*q^4*qi^2 - 14*q^4 + 15*q^3*qi^3 + 22*q^3*qi -
        6*q^2*qi^4 - 13*q^2*qi^2 - 8*q^2 + q*qi^5 + q*qi^3 + 4*q*qi + qi^4 + qi^2) * hqi
    · linear_combination (-3*q^7 + 12*q^6*qi - 19*q^5*qi^2 - 9*q^5 + 15*q^4*qi^3 + 17*q^4*qi -
        6*q^3*qi^4 - 9*q^3*qi^2 - q^3 + q^2*qi^5 + q*qi^4 + qi^3) * hqi
  refine ⟨fun v => ⟨(sixBasis hqi).constr R v, fun i => ?_, fun t ht => hext fun i => ?_⟩,
    fun z t ht => ⟨fun x => ?_, fun hz x => ?_, fun hz x => ?_⟩, fun k x => wtrace_eq_characters hqi k x,
    fun x => ⟨wtrace_two hqi x, wtrace_three hqi x⟩, fun i => ⟨hw i, hw' i⟩⟩
  · rw [word_eq_sixBasis hqi, Module.Basis.constr_basis]
  · rw [ht, word_eq_sixBasis hqi, Module.Basis.constr_basis]
  · refine LinearMap.congr_fun (hext (f := ((q + qi) * ((q - qi) ^ 2 + 3)) • t)
      (g := ((qi + z) * (qi ^ 2 + (q + qi) * z)) • c1 + ((q + qi) * (1 + (q - qi) * z - z ^ 2)) • c2 +
        ((q - z) * (q ^ 2 - (q + qi) * z)) • c3) fun i => ?_) x
    show _ * t (word q qi i) = _ * (rho q qi hqi (word q qi i)).1 + _ * tr2 (rho q qi hqi (word q qi i)).2.1 +
      _ * (rho q qi hqi (word q qi i)).2.2
    rw [ht, (rho_word hqi i).1, (rho_word hqi i).2.1, (rho_word hqi i).2.2]
    fin_cases i <;> simp
    · linear_combination (-q - qi) * hqi
    · linear_combination (q^2 - 3*q*z - qi^2 - 3*qi*z) * hqi
    · linear_combination (q^2 - 3*q*z - qi^2 - 3*qi*z) * hqi
    · linear_combination (-q^2*qi - q^2*z - q*qi^2 - 2*q*z^2 - q + qi^2*z - 2*qi*z^2 - qi) * hqi
    · linear_combination (-q^2*qi - q^2*z - q*qi^2 - 2*q*z^2 - q + qi^2*z - 2*qi*z^2 - qi) * hqi
    · linear_combination (-q^3*z - 2*q^2*qi*z - 3*q^2*z^2 - 2*q*qi^2*z - 3*q*z - qi^3*z + 3*qi^2*z^2
        - 3*qi*z) * hqi
  · refine LinearMap.congr_fun (hext (f := wtrace ![qi, q] ∘ₗ (jHom R hqi 2 2).toLinearMap)
      (g := ((q + qi) ^ 3) • t) fun i => ?_) x
    show wtrace ![qi, q] (jHom R hqi 2 2 (word q qi i)) = (q + qi) ^ 3 * t (word q qi i)
    rw [hw, ht, ← hz]
    have h4 : q ^ 4 = ((q + qi) * z) ^ 2 := by rw [hz]; ring
    rw [h4]
    fin_cases i <;> simp <;> ring
  · refine LinearMap.congr_fun (hext (f := wtrace ![qi ^ 2, 1, q ^ 2] ∘ₗ (jHom R hqi 2 3).toLinearMap)
      (g := (((q - qi) ^ 2 + 3) ^ 3) • t) fun i => ?_) x
    show wtrace ![qi ^ 2, 1, q ^ 2] (jHom R hqi 2 3 (word q qi i)) = ((q - qi) ^ 2 + 3) ^ 3 * t (word q qi i)
    have h6 : q ^ 6 = (((q - qi) ^ 2 + 3) * z) ^ 2 := by rw [hz]; ring
    rw [hw', ht, h6, ← hz]
    fin_cases i <;> simp <;> ring

end HeckeTemperleyLieb.ThreeStrandCharacters
