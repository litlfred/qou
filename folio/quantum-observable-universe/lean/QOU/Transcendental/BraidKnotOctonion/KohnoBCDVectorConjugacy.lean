import QOU.Transcendental.BraidKnotOctonion.KohnoBCDConjugationAdjoint
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDVectorAdjoint
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDVectorKernel
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDVectorParameter
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDVectorRange

/-!
# The KZ monodromy of a vector family is conjugate to the `R`-matrix representation

For all `κ` near `0`, on `n + 2` strands, one invertible operator `U_κ`, analytic in `κ`,
conjugates the KZ monodromy with
residues `½(P_ab - K_ab)` to the action of `Ř` with `q = e^{πiκ}`, and the tangle generators to the
contractions. The two families agree at `κ = 0`, where the image is closed under adjoints; the KZ
family stays in this image (`kzFam_mem_range`), and at imaginary `κ` its kernel is contained in that
of the `R`-matrix (`eventually_ker`). So `eventually_conj_of_adjoint` applies.

Archimedean step: T3 `eventually_conj_kzFam`
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open Filter Topology KZHolonomy QOU.MathlibExt.Braid Intertwiner
open TensorProduct PairExtension RMatrixBraid HeckeTemperleyLieb.YangBaxterBraidAction

/-- **The KZ monodromy is conjugate to the `R`-matrix representation**, for a vector family. -/
theorem eventually_conj_kzFam {N : ℕ} {ε : ℤˣ} {d : ℂˣ → Fin N → ℂˣ} (h : IsVectorFamily ε d)
    {dR : ℝˣ → Fin N → ℝˣ} (hR : IsVectorFamily ε dR)
    (hd : ∀ s i, d (Units.map (algebraMap ℝ ℂ).toMonoidHom s) i =
      Units.map (algebraMap ℝ ℂ).toMonoidHom (dR s i)) (n : ℕ) :
    ∃ U : ℂ → Op N n, AnalyticAt ℂ U 0 ∧ ∀ᶠ κ in 𝓝 (0 : ℂ), IsUnit (U κ) ∧ ∀ x,
      opA N n (vecRep (sPar κ ^ 2 : ℂˣ).1 ((sPar κ ^ 2)⁻¹ : ℂˣ).1 (d (sPar κ)) n x) * U κ =
        U κ * kzFam h n κ x := by
  let ρ (κ : ℂ) := (opA N n).comp
    (vecRep (sPar κ ^ 2 : ℂˣ).1 ((sPar κ ^ 2)⁻¹ : ℂˣ).1 (d (sPar κ)) n)
  have hB := h.isBrauer (opA N n)
  have h0 : ρ 0 = kzFam h n 0 := by
    refine FreeAlgebra.hom_ext (funext fun i => ?_)
    rcases i with j | j
    · change opA N n (vecRep _ _ _ n (FreeAlgebra.ι ℂ _)) = kzFam h n 0 (FreeAlgebra.ι ℂ _)
      rw [vecRep_t, kzFam, FreeAlgebra.lift_ι_apply, Sum.elim_inl]
      simp only [sPar_zero, one_pow, inv_one, Units.val_one, rMat_one]
      exact ((kzBraidRepOf_zero_σ (hB.brauerRes_fourT (2 : ℂ)⁻¹) (hB.brauerRes_equivariant _)
        j).trans (permIn_adjSwap _ j)).symm
    · change opA N n (vecRep _ _ _ n (FreeAlgebra.ι ℂ _)) = kzFam h n 0 (FreeAlgebra.ι ℂ _)
      rw [vecRep_e, kzFam, FreeAlgebra.lift_ι_apply, Sum.elim_inr, kzTangle, if_pos rfl, sPar_zero]
  have axis : Tendsto (fun y : ℝ => (y * Complex.I : ℂ)) (𝓝[≠] 0) (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : Continuous fun y : ℝ => (y * Complex.I : ℂ) := by fun_prop
      have h0 := this.tendsto 0
      rw [Complex.ofReal_zero, zero_mul] at h0
      exact h0.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with y hy
      exact mul_ne_zero (Complex.ofReal_ne_zero.2 hy) Complex.I_ne_zero
  refine eventually_conj_of_adjoint (θ := kzFam h n) (ρ := ρ) (s := Set.range (FreeAlgebra.ι ℂ))
    axis (analyticAt_kzFam h n) (fun x => analyticAt_vecRep_sPar h.form n x 0) h0 (fun x => ?_)
    (.of_forall fun κ x => kzFam_mem_range h n κ x) ?_ (Set.finite_range _)
    (FreeAlgebra.adjoin_range_ι ℂ _)
  · have real (i) : starRingEnd ℂ (d 1 i) = d 1 i := by
      obtain ⟨u, k, hu⟩ := h.form i
      rw [hu, one_zpow, mul_one]
      exact map_intCast (starRingEnd ℂ) _
    obtain ⟨y, hy⟩ := exists_adjoint_vecRep (map_one _) (map_one _) real (h.rev 1) n x
    refine ⟨y, ?_⟩
    have e (x) : kzFam h n 0 x = opE N (n + 2) (vecRep 1 1 (d 1) n x) := by
      rw [← h0]
      change opE N (n + 2) (vecRep _ _ _ n x) = _
      simp only [sPar_zero, one_pow, inv_one, Units.val_one]
    rw [e, e, hy]
  · rw [eventually_map]
    filter_upwards [eventually_ker h hR hd n, self_mem_nhdsWithin] with y hy h0 x hx
    have hκ : (y * Complex.I : ℂ) ≠ 0 :=
      mul_ne_zero (Complex.ofReal_ne_zero.2 h0) Complex.I_ne_zero
    refine (congrArg (opA N n) (hy x ?_)).trans (map_zero _)
    rw [← hx, kzFam]
    congr 3
    exact funext fun j => (if_neg hκ).symm

end QOU.KohnoBCD.BMWTensor
