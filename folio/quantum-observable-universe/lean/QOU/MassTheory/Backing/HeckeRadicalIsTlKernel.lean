import BraidKnotOctonion.TLKernelEquality

/-!
# The Hecke trace radical is the Temperley–Lieb kernel, after the twist `θ`

Backs `thm:hecke-radical-is-tl-kernel`, over any field `K` of characteristic zero and
`q ≠ 0` not a root of unity.  `rad` is the radical of `wtrace`, the seminormal Markov trace
at `z = q³/(q²+1)`; `π = skeinToTL` is the skein quotient `H_n(q) → TL_{n+1}(q + q⁻¹)`, with
`π(σ_i) = e_i - q⁻¹` (i.e. `π(qσ_i + 1) = q e_i`); `θ` is the involution
`σ_i ↦ (q - q⁻¹) - σ_i`.  The three parts:

1. `ker π = θ(rad)`, as `y ∈ ker π ↔ θ y ∈ rad` (`θ` is an involution);
2. `H_n(q)/rad ≃ₐ TL_{n+1}(q + q⁻¹)`, sending the class of `σ_i` to `q - e_i`;
3. at `n = 2`, `ker π ⊄ rad` — proved here over every such `K` (the corpus proves it over `ℝ`).

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/hecke-radical-is-tl-kernel.md
-/

namespace QOU.MassTheory.Backing.HeckeRadicalIsTlKernel

open QOU.Mathlib (StandardYoungTableau)
open QOU.SchurWeyl QOU.SchurWeyl.JimboKernelGeneric
open QOU.MathlibExt.TemperleyLieb QOU.IwahoriHecke.TLCarrierBridge
open QOU.IwahoriHecke.TLKernelConvention QOU.IwahoriHecke.TLKernelEquality
open QOU.QBeta.TemperleyLiebTower QOU.QBeta.MarkovTraceQuotient

variable {K : Type*} [Field K] [CharZero K]

omit [CharZero K] in
/-- `q · (q + q⁻¹) = q² + 1`: the loop value `δ = q + q⁻¹` in the cleared form the skein
quotient takes. -/
theorem q_mul_delta {q : K} (hq0 : q ≠ 0) : q * (q + q⁻¹) = q ^ 2 + 1 := by
  rw [mul_add, mul_inv_cancel₀ hq0, sq]

/-- **Part 3 over any `CharZero` field**: the skein relator `U₁U₂U₁ - q²U₁` lies in `ker π`
but not in the trace radical. -/
theorem ker_not_le_rad_two {q : K} (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    {δ : K} (hδ : q * δ = q ^ 2 + 1) :
    ∃ x ∈ tlKernelPulled hq0 2 hδ,
      x ∉ traceRadical (⇑(SeminormalRep.wtrace q hq0 hq2 2)) := by
  refine ⟨skeinRelator q hq0, skeinRelator_mem q δ hq0 hδ, fun hx => ?_⟩
  have hvan := (TraceQuotGeneric.mem_rad_iff_twoRow_blocks_vanish hq0 hq2 2
    (skeinRelator q hq0)).mp hx threeRow threeRow_card threeRow_rowLen_two
  rw [seminormalRep_skeinRelator_oneRow q hq0 hq2 threeRow_card threeRow_rowLen_one] at hvan
  obtain ⟨T⟩ : Nonempty (StandardYoungTableau threeRow) := inferInstance
  have h0 := congrFun (congrFun hvan T) T
  rw [Algebra.algebraMap_eq_smul_one, Matrix.smul_apply, Matrix.one_apply_eq, smul_eq_mul,
    mul_one, Matrix.zero_apply] at h0
  have h4 : q ^ 4 ≠ 1 := hq2 4 (by norm_num)
  have h6 : q ^ 6 ≠ 1 := hq2 6 (by norm_num)
  have ha : q ^ 2 + 1 ≠ 0 := fun h => h4 (by linear_combination (q ^ 2 - 1) * h)
  have hb : (q ^ 2 + 1) ^ 2 - q ^ 2 ≠ 0 := fun h => h6 (by linear_combination (q ^ 2 - 1) * h)
  exact mul_ne_zero ha hb h0

/-- **Theorem (`thm:hecke-radical-is-tl-kernel`).**  With `δ = q + q⁻¹`:
`π(σ_i) = e_i - q⁻¹`; `y ∈ ker π ↔ θ y ∈ rad` and `θ ∘ θ = id` (so `ker π = θ(rad)`);
an algebra isomorphism `H_n(q)/rad ≃ₐ TL_{n+1}(δ)` sends `σ_i + rad ↦ q - e_i`, where the
quotient map kills exactly `rad`; and at `n = 2` some element of `ker π` is not in `rad`. -/
theorem hecke_radical_is_tl_kernel {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    (∀ i : Fin n, skeinToTL hq0 n (δ := q + q⁻¹) (q_mul_delta hq0) (Hecke.σ K q q⁻¹ n i)
        = e K (q + q⁻¹) adjFin i - algebraMap K _ q⁻¹)
    ∧ (∀ y : Hecke K q q⁻¹ n, y ∈ tlKernelPulled hq0 n (δ := q + q⁻¹) (q_mul_delta hq0)
        ↔ theta q hq0 n y ∈ traceRadical (⇑(SeminormalRep.wtrace q hq0 hq2 n)))
    ∧ (∀ x : Hecke K q q⁻¹ n, theta q hq0 n (theta q hq0 n x) = x)
    ∧ (∀ x : Hecke K q q⁻¹ n,
        proj q hq0 hq2 n x = 0 ↔ x ∈ traceRadical (⇑(SeminormalRep.wtrace q hq0 hq2 n)))
    ∧ (∃ Φ : Quot q hq0 hq2 n ≃ₐ[K] TLFin K (q + q⁻¹) n, ∀ i : Fin n,
        Φ (proj q hq0 hq2 n (Hecke.σ K q q⁻¹ n i)) = algebraMap K _ q - e K (q + q⁻¹) adjFin i)
    ∧ (∃ x ∈ tlKernelPulled hq0 2 (δ := q + q⁻¹) (q_mul_delta hq0),
        x ∉ traceRadical (⇑(SeminormalRep.wtrace q hq0 hq2 2))) :=
  ⟨skeinToTL_σ hq0 n, mem_tlKernelPulled_iff hq0 hq2 _ n, theta_theta q hq0 n,
    proj_eq_zero_iff hq0 hq2 n, ⟨traceQuotTLEquiv hq0 hq2 n, traceQuotTLEquiv_σ hq0 hq2 n⟩,
    ker_not_le_rad_two hq0 hq2 _⟩

end QOU.MassTheory.Backing.HeckeRadicalIsTlKernel
