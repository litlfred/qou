import QOU.BraidsAndKnots.ColourVacuumRingGrowth
import MathlibExt.GAlgebraNoetherian

/-!
# The colour ring of the `q`-volume form is Noetherian

Clause 4 of the flavoured universe asks that the colour vacuum ring
`R⟨x₀, x₁, x₂⟩ / (∂₀ w, ∂₁ w, ∂₂ w)` be Noetherian. For the `q`-antisymmetric
form `w_q` (`epsq`) with `q` a unit, the three relations `∂ᵢ w_q = 0` say
exactly `x_k x_j = q⁻¹ x_j x_k` for `j < k`: the colour ring is quantum
three-space (Dubois-Violette §6.3 at `q = 1`). These are G-algebra relations
with no lower terms, so the ring is left Noetherian over any Noetherian
commutative ring (`GAlgebra.isNoetherianRing`, MathlibExt). So clause 4 has a
model at every unit `q`, not only at `q = 1`.
-/

namespace QOU.BraidsAndKnots.ColourVacuumRingGrowth

open Finsupp

variable {R : Type*} [CommRing R]

/-- `w_q` as a form on `Fin 3`. -/
def epsqW (q : R) : Fin 3 → Fin 3 → Fin 3 → R := epsq q

/-- **The colour ring of `w_q` is quantum three-space:** for `j < k`,
`x_k x_j = q⁻¹ x_j x_k`. -/
theorem epsqW_gen_qcomm (q qi : R) (hq : q * qi = 1) :
    gen (epsqW q) 2 * gen (epsqW q) 1 = qi • (gen (epsqW q) 1 * gen (epsqW q) 2) ∧
    gen (epsqW q) 2 * gen (epsqW q) 0 = qi • (gen (epsqW q) 0 * gen (epsqW q) 2) ∧
    gen (epsqW q) 1 * gen (epsqW q) 0 = qi • (gen (epsqW q) 0 * gen (epsqW q) 1) := by
  have h0 := partialRel_eq_zero (epsqW q) 0
  have h1 := partialRel_eq_zero (epsqW q) 1
  have h2 := partialRel_eq_zero (epsqW q) 2
  have e : ∀ a b c, epsqW q a b c = epsq q a b c := fun _ _ _ => rfl
  simp only [Fin.sum_univ_three, e] at h0 h1 h2
  simp [epsq] at h0 h1 h2
  set x0 := gen (epsqW q) 0
  set x1 := gen (epsqW q) 1
  set x2 := gen (epsqW q) 2
  have hq' : qi * q = 1 := by rw [mul_comm]; exact hq
  have E0 : q • (x2 * x1) = x1 * x2 := by
    rw [← sub_eq_zero, ← neg_eq_zero]; convert h0 using 1; module
  have E1 : q ^ 2 • (x2 * x0) = q • (x0 * x2) := by
    rw [← sub_eq_zero]; convert h1 using 1; module
  have E2 : q ^ 3 • (x1 * x0) = q ^ 2 • (x0 * x1) := by
    rw [← sub_eq_zero, ← neg_eq_zero]; convert h2 using 1; module
  have u : ∀ (k : ℕ) (X : ColourRing R (epsqW q)), X = qi ^ k • (q ^ k • X) := by
    intro k X; rw [smul_smul, ← mul_pow, hq', one_pow, one_smul]
  refine ⟨?_, ?_, ?_⟩
  · rw [u 1 (x2 * x1), pow_one, pow_one, E0]
  · rw [u 2 (x2 * x0), E1, smul_smul]; congr 1
    linear_combination (qi) * hq'
  · rw [u 3 (x1 * x0), E2, smul_smul]; congr 1
    linear_combination (qi + qi ^ 2 * q) * hq'

/-- The generators generate the colour ring, for every form `w`. -/
theorem adjoin_gen {m : ℕ} (w : Fin m → Fin m → Fin m → R) :
    Algebra.adjoin R (Set.range (gen w)) = ⊤ := by
  have hr : Set.range (gen w) =
      RingQuot.mkAlgHom R (ColourRel R w) '' Set.range (FreeAlgebra.ι R) := by
    rw [← Set.range_comp]; rfl
  rw [hr, ← AlgHom.map_adjoin, FreeAlgebra.adjoin_range_ι, Algebra.map_top,
    AlgHom.range_eq_top]
  exact RingQuot.mkAlgHom_surjective R (ColourRel R w)

/-- **Clause 4 has a model at every unit `q`:** the colour ring of `w_q` is left
Noetherian over any Noetherian commutative ring. -/
theorem epsqW_isNoetherianRing [IsNoetherianRing R] (q qi : R) (hq : q * qi = 1) :
    IsNoetherianRing (ColourRing R (epsqW q)) := by
  obtain ⟨E21, E20, E10⟩ := epsqW_gen_qcomm q qi hq
  have hq' : qi * q = 1 := by rw [mul_comm]; exact hq
  let c : Rˣ := ⟨qi, q, hq', hq⟩
  refine GAlgebra.isNoetherianRing (x := gen (epsqW q)) (ord := MonomialOrder.lex) ?_
    (adjoin_gen _)
  intro i j hij
  refine ⟨c, ?_⟩
  have h : gen (epsqW q) j * gen (epsqW q) i - (c : R) • (gen (epsqW q) i * gen (epsqW q) j)
      = 0 := by
    show _ - qi • _ = 0
    rw [sub_eq_zero]
    fin_cases i <;> fin_cases j <;> simp at hij <;> assumption
  rw [h]; exact Submodule.zero_mem _

end QOU.BraidsAndKnots.ColourVacuumRingGrowth
