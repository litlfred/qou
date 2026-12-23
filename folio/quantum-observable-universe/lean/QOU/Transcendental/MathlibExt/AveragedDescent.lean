import QOU.Transcendental.MathlibExt.AveragedDescent.ExistsInvariantPrimitive

/-!
# A limit of exact invariant forms is exact

Let `Γ` act by continuous linear maps on a convex open set `U`, with a cutoff function, let `K` be a
compact set of measure `1`, and let `v(γ)` be linear maps that take `K` to `U`, with
`v(g γ) = g v(γ)`.  An example is a compact subset `K` of `U`, with `v(γ) = γ`.  The mean `J(ω)` of
the integrals of a form `ω` over the straight simplices with vertices `v(γ₀) p₀, …, v(γ_q) p_q`,
for `p₀, …, p_q ∈ K`, is a homogeneous cochain of `Γ`.  Then

* `J(dφ)` is the coboundary of `J(φ)`;
* if `ω` is closed and invariant, and `J(ω)` is the coboundary of an equivariant cochain, then
  `ω` is the derivative of an invariant form;
* if `J(ω)` is a pointwise limit of cochains `J(dφ)` with `φ` invariant, then `ω` is the derivative
  of an invariant form.

The mean over the vertices makes `J` continuous for convergence of forms in the mean, which the
integral over one simplex is not.

* `SmoothForms.AveragedCones`: the data.
* `SmoothForms.AveragedCones.cochain`: the cochain `J`.
* `SmoothForms.AveragedCones.cochain_totalD`: Stokes' formula.
* `SmoothForms.AveragedCones.exists_invariant_primitive`: the primitive.
* `SmoothForms.AveragedCones.exists_primitive_of_tendsto`: limits.

Archimedean step: T3 `SmoothForms.AveragedCones.exists_primitive_of_tendsto`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory Filter
open scoped ContDiff Topology

variable {Γ E F P : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}
  [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P]

namespace AveragedCones

variable {A : SmoothAction Γ U} {μ : Measure P} [IsFiniteMeasureOnCompacts μ]
  (B : AveragedCones A μ) (σ : Γ →* (F →L[ℝ] F))

/-- **A limit of exact invariant forms is exact.**  The convergence is that of the mean values of the
integrals over simplices, and the coefficients are trivial. -/
theorem exists_primitive_of_tendsto (c : Cutoff A) (q : ℕ) (η : smoothForms F U (q + 1))
    (hη : d η = 0) (hηΓ : η ∈ (A.formsρ (1 : Γ →* (F →L[ℝ] F)) (q + 1)).invariants) {ι : Type*}
    {l : Filter ι} [l.NeBot] (φ : ι → smoothForms F U q)
    (hφ : ∀ i, φ i ∈ (A.formsρ (1 : Γ →* (F →L[ℝ] F)) q).invariants)
    (hlim : ∀ γ : Fin (q + 2) → Γ, Tendsto
      (fun i => B.cochain (μ := μ) (q + 1) (homog U (q + 1) (d (φ i))) γ) l
        (𝓝 (B.cochain (μ := μ) (q + 1) (homog U (q + 1) η) γ))) :
    ∃ ξ ∈ (A.formsρ (1 : Γ →* (F →L[ℝ] F)) q).invariants, η = d ξ := by
  have h₂ (i : ι) : B.cochain (μ := μ) (q + 1) (homog U (q + 1) (d (φ i))) =
      cobd (R := ℝ) (q + 1) (B.cochain (μ := μ) q (homog U q (φ i))) := by
    rw [← totalD_homog, B.cochain_totalD]
  obtain ⟨b, hbΓ, hb⟩ := exists_invariant_cobd_eq (K := ℝ) (q + 1)
    (B.cochain (μ := μ) (q + 1) (homog U (q + 1) η)) fun z hz => by
      have h₃ : Tendsto (fun i => Finsupp.linearCombination ℝ
          (B.cochain (μ := μ) (q + 1) (homog U (q + 1) (d (φ i)))) z) l
          (𝓝 (Finsupp.linearCombination ℝ (B.cochain (μ := μ) (q + 1) (homog U (q + 1) η)) z)) := by
        simp only [Finsupp.linearCombination_apply, Finsupp.sum]
        exact tendsto_finset_sum _ fun γ _ => (hlim γ).const_smul (z γ)
      refine tendsto_nhds_unique h₃ (tendsto_const_nhds.congr fun i => ?_)
      rw [h₂]
      refine (hz _ fun g γ => ?_).symm
      have h₄ := B.cochain_totalRho (μ := μ) 1 q g γ (homog U q (φ i))
      rwa [A.totalRho_homog, hφ i g] at h₄
  exact B.exists_invariant_primitive 1 c q η hη hηΓ b hbΓ hb

end AveragedCones

end MathlibExt.SmoothForms
