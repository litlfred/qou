import QOU.Transcendental.HyperbolicVolume.Cusped.CuspTranslation
import QOU.Transcendental.HyperbolicVolume.Cusped.FiniteVolume
import QOU.Transcendental.HyperbolicVolume.CyclicQuotient.VolSlab

/-!
# The stabilizer of a cusp is not trivial

A horoball has infinite volume. The translates of the horoball at a cusp `c` are disjoint, and a set of finite volume meets every orbit. So `c` is fixed
by an element of `Γ` that is not `1`.

Archimedean step: T3 CuspSystem.exists_stabilizer
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MeasureTheory QOU.FluidDynamics MathlibExt.CuspChains

/-- **The horoball at a cusp has infinite volume, and the cusp is fixed by an element that is not `1`.** -/
theorem CuspSystem.exists_stabilizer {Γ S : Type} [Group Γ] [Countable Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2} {pt : S → Option ℂ}
    {κ : S → ℝ} (h : CuspSystem φ pt κ) (c : S) :
    H3.vol {y | horo (cuspVec pt κ c) y < 0} = ⊤ ∧ ∃ γ : Γ, γ ≠ 1 ∧ γ • c = c := by
  set B : S → Set H3 := fun c => {y | horo (cuspVec pt κ c) y < 0} with hB
  have hvol : H3.vol (B c) = ⊤ := by
    obtain ⟨g, hg⟩ := exists_smulB_none (pt c)
    obtain ⟨r, hr, e⟩ := liftB_smulB g none
    rw [hg] at e
    have hκ : 0 < κ c * r := mul_pos (h.pos c) hr
    have h1 : smulH g '' {p : H3 | p.z ∈ (univ : Set ℂ) ∧ p.t ∈ Ico (κ c * r + 1) (κ c * r + 2)} ⊆ B c := by
      rintro _ ⟨p, ⟨-, hp, -⟩, rfl⟩
      show horo (cuspVec pt κ c) (smulH g p) < 0
      rw [cuspVec, e, smul_smul, ← hermAct_smul, horo_smulH, horo, Bf_smul_left, mul_left_comm, two_mul_Bf_liftB]
      have := p.pos
      refine Real.log_neg (by positivity) ?_
      rw [mul_one_div, div_lt_one p.pos]
      linarith
    refine top_le_iff.1 (le_trans (le_of_eq ?_) (measure_mono h1))
    rw [vol_image_smulH, vol_slab MeasurableSet.univ (by simp) (by linarith) (by linarith)]
  refine ⟨hvol, ?_⟩
  by_contra hne
  push_neg at hne
  obtain ⟨F, hF, hFt, hcov⟩ := h.exists_finite_volume
  have hcont : Continuous fun y => horo (cuspVec pt κ c) y := (LipschitzWith.of_le_add fun y y' => h.toHoro.1.lip c y y').continuous
  have hBm : MeasurableSet (B c) := (isOpen_Iio.preimage hcont).measurableSet
  have hinj : ∀ γ γ' : Γ, γ • c = γ' • c → γ = γ' := fun γ γ' e => by
    by_contra hn
    refine hne (γ'⁻¹ * γ) (fun h1 => hn (inv_mul_eq_one.1 h1).symm) ?_
    rw [mul_smul, e, inv_smul_smul]
  have hsub : ∀ γ : Γ, Continuous (smulH (φ γ)) := fun γ => continuous_smulH _
  have himg : ∀ γ : Γ, smulH (φ γ) '' (B c ∩ smulH (φ γ) ⁻¹' F) ⊆ B (γ • c) ∩ F := fun γ => by
    rintro _ ⟨y, ⟨h1, h2⟩, rfl⟩
    refine ⟨?_, h2⟩
    show horo (cuspVec pt κ (γ • c)) _ < 0
    rw [h.equi, horo_smulH]
    exact h1
  have hme : ∀ γ : Γ, MeasurableSet (smulH (φ γ) '' (B c ∩ smulH (φ γ) ⁻¹' F)) := fun γ => by
    have h1 : MeasurableSet (B c ∩ smulH (φ γ) ⁻¹' F) := hBm.inter ((hsub γ).measurable hF)
    exact (isom (φ γ)).toHomeomorph.measurableEmbedding.measurableSet_image.2 h1
  have key : H3.vol (B c) ≤ H3.vol F := by
    calc H3.vol (B c) ≤ H3.vol (⋃ γ : Γ, B c ∩ smulH (φ γ) ⁻¹' F) := measure_mono fun y hy => by
          obtain ⟨γ, hγ⟩ := hcov y
          exact mem_iUnion.2 ⟨γ, hy, by rw [mem_preimage, h.act]; exact hγ⟩
      _ ≤ ∑' γ : Γ, H3.vol (B c ∩ smulH (φ γ) ⁻¹' F) := measure_iUnion_le _
      _ = ∑' γ : Γ, H3.vol (smulH (φ γ) '' (B c ∩ smulH (φ γ) ⁻¹' F)) := by simp only [vol_image_smulH]
      _ = H3.vol (⋃ γ : Γ, smulH (φ γ) '' (B c ∩ smulH (φ γ) ⁻¹' F)) := by
          refine (measure_iUnion (fun γ γ' hn => ?_) hme).symm
          refine Set.disjoint_left.2 fun y h1 h2 => hn (hinj _ _ (h.disj _ _ y (himg _ h1).1 (himg _ h2).1))
      _ ≤ H3.vol F := measure_mono (iUnion_subset fun γ => (himg γ).trans inter_subset_right)
  rw [hvol] at key
  exact hFt (top_le_iff.1 key)

end QOU.HyperbolicVolume

end
