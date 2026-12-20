import BraidKnotOctonion.OcneanuMarkovTraceEveryZ

/-!
# The Ocneanu trace: existence with both Markov stabilisations

For `q` generic in a field `K` and every `z ∈ K`, the Ocneanu trace exists on the Hecke tower
`H_n(q)` (`QOU.SchurWeyl.SeminormalRep.ocneanuMarkovTraceEveryZ`, built from the Wenzl
seminormal form) [jones1987]. This file adds the negative stabilisation: since
`σ_n⁻¹ = σ_n − (q − q⁻¹)` by the quadratic relation,

    tr_{n+1}(x σ_n)   = z · tr_n(x),
    tr_{n+1}(x σ_n⁻¹) = (z − (q − q⁻¹)) · tr_n(x).

Field-level and generic `q` (`q ≠ 0`, `q` and `q²` not roots of unity), as in the existence
theorem it uses.

-- Ref: [jones1987] Jones, "Hecke algebra representations of braid groups and link polynomials"
-/

namespace QOU.SchurWeyl.SeminormalRep

open QOU.SchurWeyl.HeckeInclusion

variable {K : Type*} [Field K]

/-- The two-sided inverse of a generator: `σ⁻¹ = σ − (q − q⁻¹)`. -/
theorem hecke_σ_inv {q : K} (hq0 : q ≠ 0) (n : ℕ) (i : Fin n) :
    (Hecke.σ K q q⁻¹ n i - (q - q⁻¹) • (1 : Hecke K q q⁻¹ n)) * Hecke.σ K q q⁻¹ n i = 1 ∧
      Hecke.σ K q q⁻¹ n i * (Hecke.σ K q q⁻¹ n i - (q - q⁻¹) • (1 : Hecke K q q⁻¹ n)) = 1 := by
  have h := Hecke.σ_quadratic K q q⁻¹ n i
  rw [mul_inv_cancel₀ hq0, one_smul] at h
  constructor
  · rw [sub_mul, h, smul_mul_assoc, one_mul, add_sub_cancel_left]
  · rw [mul_sub, h, mul_smul_comm, mul_one, add_sub_cancel_left]

/-- **The Ocneanu trace exists, with both Markov stabilisations** [jones1987]. For generic `q`
and every `z`, there is a Markov trace family on `H_n(q)` with parameter `z`, and for every
`x ∈ H_n(q)`, with `σ = σ_n` and `σ⁻¹ = σ − (q − q⁻¹)` its two-sided inverse,
`tr_{n+1}(x σ) = z tr_n(x)` and `tr_{n+1}(x σ⁻¹) = (z − (q − q⁻¹)) tr_n(x)`. -/
theorem ocneanu_trace_markov_pm (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q)
    (hgen : ∀ k : ℤ, k ≠ 0 → ((q ^ 2 : K)) ^ k ≠ 1) (z : K) :
    ∃ T : HeckeCoset.MarkovTraceFamily K q q⁻¹ z, ∀ (n : ℕ) (x : Hecke K q q⁻¹ n),
      (Hecke.σ K q q⁻¹ (n + 1) (Fin.last n) - (q - q⁻¹) • (1 : Hecke K q q⁻¹ (n + 1))) *
          Hecke.σ K q q⁻¹ (n + 1) (Fin.last n) = 1 ∧
      T.tr (n + 1) (heckeIncl K q q⁻¹ n x * Hecke.σ K q q⁻¹ (n + 1) (Fin.last n)) =
          z * T.tr n x ∧
      T.tr (n + 1) (heckeIncl K q q⁻¹ n x *
          (Hecke.σ K q q⁻¹ (n + 1) (Fin.last n) - (q - q⁻¹) • (1 : Hecke K q q⁻¹ (n + 1)))) =
          (z - (q - q⁻¹)) * T.tr n x := by
  refine ⟨ocneanuMarkovTraceEveryZ q hq0 hq2 hgen z, fun n x => ⟨(hecke_σ_inv hq0 _ _).1,
    (ocneanuMarkovTraceEveryZ q hq0 hq2 hgen z).tr_markov n x, ?_⟩⟩
  set T := ocneanuMarkovTraceEveryZ q hq0 hq2 hgen z
  rw [mul_sub, mul_smul_comm, mul_one, map_sub, map_smul, T.tr_markov, T.tr_incl, smul_eq_mul]
  ring

end QOU.SchurWeyl.SeminormalRep
