import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra

/-!
# QOU.Confinement.PnCrossingTraceAverage — the pn weight is a trace average

A proton–neutron pair of the atom is one crossing `σ_k^{±1}`, so the atom is
a closed braid. Table 1 of `def:atomic-braid` records for it the mixed element
`m` with `2·m = σ_k + σ_k⁻¹`. This file proves that `m` is the averaged weight
of that crossing: for any linear functional `tr` (in particular a Markov
trace, which is linear) and any braids `β, β'`,

  `2 · tr(β · m · β') = tr(β · σ_k · β') + tr(β · σ_k⁻¹ · β')`.

Ring-first (qou-lean-rules §7c): the base ring is any `CommRing`, the inverse
of `q` is the scalar `qi` with `q * qi = 1`, the inverse generator is
`σ_k - (q - qi)·1`, and no `1/2` appears; the mixed element is characterised
by `2 • m = σ_k + σ_k⁻¹`. Where `2` is invertible the mixed element exists and
equals `σ_k - ⅟2·(q - qi)·1` (`mixed_two_smul`).

LaTeX: `\label{lem:pn-crossing-trace-average}`

Ref: [jones1987] (the Markov trace on `H_n(q)` is a linear functional).
-/

namespace QOU.Confinement.PnCrossing

section Linear

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **Linearity of a trace in one crossing.** If `2 • m = s + s'` then, for any
    `R`-linear functional `tr` and any `β, β'`,
    `2 · tr(β m β') = tr(β s β') + tr(β s' β')`. -/
theorem two_mul_trace_mixed (tr : A →ₗ[R] R) (s s' m β β' : A)
    (hm : (2 : R) • m = s + s') :
    2 * tr (β * m * β') = tr (β * s * β') + tr (β * s' * β') := by
  have h : (2 : R) • (β * m * β') = β * s * β' + β * s' * β' := by
    rw [← smul_mul_assoc, ← mul_smul_comm, hm, mul_add, add_mul]
  rw [← smul_eq_mul, ← map_smul, h, map_add]

end Linear

section Hecke

open QOU.SchurWeyl

variable {K : Type*} [CommRing K] (q qi : K) (n : ℕ)

/-- The inverse generator `σ_k⁻¹ = σ_k - (q - qi)·1` of `H_n(q)`. -/
noncomputable def σinv (i : Fin n) : Hecke K q qi n :=
  Hecke.σ K q qi n i - (q - qi) • (1 : Hecke K q qi n)

/-- `σ_k · σ_k⁻¹ = 1` when `q * qi = 1`. -/
theorem σ_mul_σinv (hq : q * qi = 1) (i : Fin n) :
    Hecke.σ K q qi n i * σinv q qi n i = 1 := by
  unfold σinv
  rw [mul_sub, mul_smul_comm, mul_one, Hecke.σ_quadratic, hq, one_smul,
    add_sub_cancel_left]

/-- `σ_k⁻¹ · σ_k = 1` when `q * qi = 1`. -/
theorem σinv_mul_σ (hq : q * qi = 1) (i : Fin n) :
    σinv q qi n i * Hecke.σ K q qi n i = 1 := by
  unfold σinv
  rw [sub_mul, smul_mul_assoc, one_mul, Hecke.σ_quadratic, hq, one_smul,
    add_sub_cancel_left]

/-- Where `2` is invertible, the mixed element `σ_k - ⅟2·(q - qi)·1` satisfies
    `2 • m = σ_k + σ_k⁻¹` (Table 1: `½(σ + σ⁻¹) = σ - ½(q - q⁻¹)`). -/
theorem mixed_two_smul [Invertible (2 : K)] (i : Fin n) :
    (2 : K) • (Hecke.σ K q qi n i - (⅟2 * (q - qi)) • (1 : Hecke K q qi n))
      = Hecke.σ K q qi n i + σinv q qi n i := by
  unfold σinv
  rw [smul_sub, smul_smul, ← mul_assoc, mul_invOf_self, one_mul, two_smul]
  abel

-- Ref: [jones1987] Markov trace on H_n(q) is linear
/-- **The pn weight is the trace average of the two closed braids.** In
    `H_n(q)` with `q * qi = 1`, let `m` satisfy `2 • m = σ_k + σ_k⁻¹`. For any
    linear functional `tr` (a Markov trace in particular) and any `β, β'`,
    `2 · tr(β m β') = tr(β σ_k β') + tr(β σ_k⁻¹ β')`, where `σ_k⁻¹` is a
    two-sided inverse of `σ_k` (`σ_mul_σinv`, `σinv_mul_σ`). -/
theorem pn_trace_average (tr : Hecke K q qi n →ₗ[K] K) (i : Fin n)
    (m β β' : Hecke K q qi n) (hm : (2 : K) • m = Hecke.σ K q qi n i + σinv q qi n i) :
    2 * tr (β * m * β')
      = tr (β * Hecke.σ K q qi n i * β') + tr (β * σinv q qi n i * β') :=
  two_mul_trace_mixed tr _ _ m β β' hm

end Hecke


open QOU.SchurWeyl

/-- **`lem:pn-crossing-trace-average`, every item.** In `H_n(q)` with `q * qi = 1`:
`σ_k − (q − qi)` is the two-sided inverse of `σ_k`; where `2` is invertible, the mixed element
`m` with `2 m = σ_k + σ_k⁻¹` is unique and equals `⅟2 (σ_k + σ_k⁻¹) = σ_k − ⅟2 (q − qi)`; and for
every linear functional `tr` and all `β, β'` twice the value at `m` is the sum of the values at
`σ_k` and at `σ_k⁻¹`. -/
theorem pn_crossing_every_item {K : Type*} [CommRing K] (q qi : K) (n : ℕ) (hq : q * qi = 1)
    (i : Fin n) :
    (Hecke.σ K q qi n i * σinv q qi n i = 1 ∧ σinv q qi n i * Hecke.σ K q qi n i = 1) ∧
    (∀ [Invertible (2 : K)] (m : Hecke K q qi n),
      ((2 : K) • m = Hecke.σ K q qi n i + σinv q qi n i ↔
        m = ⅟(2 : K) • (Hecke.σ K q qi n i + σinv q qi n i)) ∧
      ⅟(2 : K) • (Hecke.σ K q qi n i + σinv q qi n i) =
        Hecke.σ K q qi n i - (⅟(2 : K) * (q - qi)) • (1 : Hecke K q qi n)) ∧
    ∀ (tr : Hecke K q qi n →ₗ[K] K) (m β β' : Hecke K q qi n),
      (2 : K) • m = Hecke.σ K q qi n i + σinv q qi n i →
      2 * tr (β * m * β') =
        tr (β * Hecke.σ K q qi n i * β') + tr (β * σinv q qi n i * β') := by
  refine ⟨⟨σ_mul_σinv q qi n hq i, σinv_mul_σ q qi n hq i⟩, ?_,
    fun tr m β β' hm => pn_trace_average q qi n tr i m β β' hm⟩
  intro _ m
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, ?_⟩
  · rw [← h, smul_smul, invOf_mul_self, one_smul]
  · rw [h, smul_smul, mul_invOf_self, one_smul]
  · rw [← mixed_two_smul, smul_smul, invOf_mul_self, one_smul]



end QOU.Confinement.PnCrossing
