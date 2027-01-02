import QOU.Transcendental.MathlibExt.StokesLie.Proposition41.ClsInjOnAnnulus

/-!
# Sauloy, Proposition 4.1

The sheaf `λ_I(M₀)` of the Lie algebras of the Stokes sheaf is the sheaf of sections of the vector
bundle associated with `End^{>0}(M₀)`, and its filtration by flatness comes from the slopes.

-- Ref: [sauloy2004] https://arxiv.org/abs/math/0409393 (Prop 4.1)

Archimedean step: T2 sauloy_proposition_4_1
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {ι : Type*} [LinearOrder ι] {V : ι → Type*} [∀ i, NormedAddCommGroup (V i)]
  [∀ i, NormedSpace ℂ (V i)]

namespace Graded

variable (M : Graded ℂ ι V)

/-- **Sauloy 2004, Proposition 4.1.** Let `|q| > 1`, and let `M₀ = P₁ ⊕ ⋯ ⊕ P_k` be tamely
irregular, with `P_i` pure of integral slope `μ_i` and `μ₁ > ⋯ > μ_k`. Let `λ_I(M₀)` be the sheaf on
`E_q = ℂ* / q^ℤ` of the Lie algebras of the Stokes sheaf: its sections over an open set `D` are the
germs at `0` of strictly upper triangular, infinitely flat, holomorphic `f` with
`(σ_q f) A₀ = A₀ f`, on the sectors with horizon `D`.

1. A section on a sector `U` extends uniquely to the full preimage of its horizon, so germs are
   sections on the preimage of `D` in `ℂ*`.
2. `λ_I(M₀)` is the sheaf of holomorphic sections of the vector bundle associated with
   `End^{>0}(M₀) = ⊕_{μ_i > μ_j} Hom(P_j, P_i)`, by `f ↦ (z ↦ [z, f(z)])`.
3. The filtration by the level of flatness, defined by any theta function, is the decreasing
   filtration of the grading by the slopes `d = μ_i - μ_j`: a section is `t`-flat exactly when its
   components of slope `d < t` vanish.
4. The component of slope `d` is a section of `λ_I(M₀)`, it is a holomorphic section of the bundle
   of `End^{(d)}(M₀)`, and a section is the sum of its components.

Cited result: arxiv-math-0409393v1#proposition:4.1 -/
theorem sauloy_proposition_4_1 [Fintype ι] {q : ℂˣ} (hq : 1 < ‖(q : ℂ)‖) :
    (∀ (U : Set ℂˣ), IsOpen U → Inv q U → ∀ f, M.LieSection q (· < ·) U f →
      ∃ g, M.LieSection q (· < ·) (QuotientGroup.mk ⁻¹'
          ((QuotientGroup.mk : ℂˣ → ℂˣ ⧸ Subgroup.zpowers q) '' U)) g ∧ Set.EqOn g f U ∧
        ∀ g', M.LieSection q (· < ·) (QuotientGroup.mk ⁻¹'
          ((QuotientGroup.mk : ℂˣ → ℂˣ ⧸ Subgroup.zpowers q) '' U)) g' → Set.EqOn g' f U →
          Set.EqOn g' g (QuotientGroup.mk ⁻¹'
            ((QuotientGroup.mk : ℂˣ → ℂˣ ⧸ Subgroup.zpowers q) '' U))) ∧
    (∀ (D : Set (ℂˣ ⧸ Subgroup.zpowers q)),
      (∀ f, M.LieSection q (fun i j => M.slope j < M.slope i) (QuotientGroup.mk ⁻¹' D) f ↔
        M.LieSection q (· < ·) (QuotientGroup.mk ⁻¹' D) f) ∧
      (∀ f, M.LieSection q (· < ·) (QuotientGroup.mk ⁻¹' D) f →
        ∃ s, M.IsSection q (fun i j => M.slope j < M.slope i) D s ∧
          ∀ z : ℂˣ, (z : ℂˣ ⧸ Subgroup.zpowers q) ∈ D → s z = M.cls q _ z (M.res _ (f z))) ∧
      (∀ s, M.IsSection q (fun i j => M.slope j < M.slope i) D s →
        ∃ f, M.LieSection q (· < ·) (QuotientGroup.mk ⁻¹' D) f ∧
          (∀ z : ℂˣ, (z : ℂˣ ⧸ Subgroup.zpowers q) ∈ D → s z = M.cls q _ z (M.res _ (f z))) ∧
          ∀ f', M.LieSection q (· < ·) (QuotientGroup.mk ⁻¹' D) f' →
            (∀ z : ℂˣ, (z : ℂˣ ⧸ Subgroup.zpowers q) ∈ D →
              s z = M.cls q _ z (M.res _ (f' z))) →
            Set.EqOn f' f (QuotientGroup.mk ⁻¹' D))) ∧
    (∀ (Θ : ℂ → ℂ), IsTheta q Θ → ∀ (c : ℂˣ) (U : Set ℂˣ), IsOpen U → Inv q U →
      ∀ f, M.LieSection q (· < ·) U f → ∀ t : ℝ, 0 ≤ t →
        ((∀ i j, TFlat q Θ c U t fun z => f z i j) ↔
          ∀ d : ℤ, (d : ℝ) < t → ∀ z ∈ U, M.level d (f z) = 0)) ∧
    (∀ (D : Set (ℂˣ ⧸ Subgroup.zpowers q)) (f), M.LieSection q (· < ·) (QuotientGroup.mk ⁻¹' D) f →
      (∀ d : ℤ, M.LieSection q (· < ·) (QuotientGroup.mk ⁻¹' D) (fun z => M.level d (f z)) ∧
        ∃ s, M.IsSection q (fun i j => i < j ∧ M.slope i - M.slope j = d) D s ∧
          ∀ z : ℂˣ, (z : ℂˣ ⧸ Subgroup.zpowers q) ∈ D →
            s z = M.cls q _ z (M.res _ (M.level d (f z)))) ∧
      ∀ z i j, f z i j = ∑ d ∈ Finset.univ.image fun p : ι × ι => M.slope p.1 - M.slope p.2,
        M.level d (f z) i j) := by
  have hS : (fun i j : ι => M.slope j < M.slope i) = (· < ·) := by
    funext i j
    exact propext M.slope_anti.lt_iff_gt
  rw [hS]
  refine ⟨fun U hUo hU f hf => ?_, fun D => ⟨fun f => Iff.rfl, fun f hf => M.exists_section q hf,
    fun s hs => ?_⟩, fun Θ hΘ c U hUo hU f hf t ht => ?_,
    fun D f hf => ⟨fun d => ?_, fun z i j => ?_⟩⟩
  · rw [← sat_eq_preimage hU]
    exact M.exists_unique_extension hq (fun _ _ h => h) hU hUo hf
  · obtain ⟨f, hf, h⟩ := M.exists_lieSection hq (fun _ _ h => h) hs
    exact ⟨f, hf, h, fun f' hf' h' => M.lieSection_unique hq hf' hf fun z hz =>
      (h' z hz).symm.trans (h z hz)⟩
  · rw [M.tFlat_iff hq hΘ c (fun _ _ h => h) hU hUo hf ht]
    constructor
    · intro h d hd z hz
      funext i j
      by_cases hij : M.slope i - M.slope j = d
      · simp only [level, if_pos hij]
        exact h z hz i j (by rw [hij]; exact hd)
      · simp only [level, if_neg hij]
        rfl
    · intro h z hz i j hd
      have := congrFun (congrFun (h _ hd z hz) i) j
      simpa only [level, if_true, Pi.zero_apply] using this
  · have h1 := M.level_lieSection hq (inv_preimage q D) hf d
    refine ⟨(M.lieSection_iff hq (fun _ _ h => h) (inv_preimage q D) _).2 ⟨fun z hz i j h =>
      h1.support z hz i j fun h' => h h'.1, h1.holo, fun i j => ?_⟩, M.exists_section q h1⟩
    exact ((M.lieSection_iff hq (fun _ _ h => h.1) (inv_preimage q D) _).1 h1).2.2 i j
  · simp only [level]
    rw [Finset.sum_ite_eq, if_pos (Finset.mem_image.2 ⟨(i, j), Finset.mem_univ _, rfl⟩)]

end Graded

end MathlibExt.StokesLie
