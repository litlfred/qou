import QOU.Transcendental.MassTheory.KohnoThm128.U2Zero

/-!
# `KohnoThm128`, step 6 of 6: `kohnoTypeA_two`

Split from `QOU.Transcendental.MassTheory.KohnoThm128` so that each module carries one
archimedean step (per-theorem strangler, issue #13939). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 kohnoTypeA_two
-/

namespace QOU.Mass.KohnoThm128

open Complex Set
open QOU.IwahoriHecke.TensorEmbedGL
open _root_.KZHolonomy QOU.Mass.KohnoAssemblyGL QOU.MathlibExt.Braid

variable {d : ℕ}

/-- **Kohno's Theorem 1.2.8, type A, two strands (`n = 2`), every `d`: proved.** -/
theorem kohnoTypeA_two (d : ℕ) : KohnoTypeA d 1 := by
  have hev : ∀ᶠ κ in nhds (0 : ℂ), 1 + qK κ ^ 2 ≠ 0 ∧ IsUnit (U2 d κ) := by
    have h1 := one_add_qK_sq_ne_zero_nhds
    have hc : ContinuousAt (U2 d) 0 := (analyticAt_U2 (by rw [qK_zero]; norm_num)).continuousAt
    have hu : IsUnit (U2 d 0) := by
      rw [U2_zero, ← Algebra.algebraMap_eq_smul_one]
      exact (isUnit_iff_ne_zero.mpr two_ne_zero).map _
    exact h1.and (hc.eventually (Units.isOpen.mem_nhds hu))
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff_ball.mp hev
  refine ⟨ε, hε, U2 d, fun κ hκ => analyticAt_U2 (hball κ hκ).1, fun κ hκ => ⟨(hball κ hκ).2, ?_⟩⟩
  intro j
  have hj : j = 0 := Subsingleton.elim _ _
  subst hj
  have hq0 : qK κ ≠ 0 := Complex.exp_ne_zero _
  have hθ := QOU.Mass.KZTwoStrandHecke.kzBraidRep_two_σ (A := MatN d 1) (permRepN (R := ℂ) (d := d) (k := 2)) κ
    (1 / (d : ℂ))
  have hs : Complex.exp (-(2 * κ * (Real.pi * I) * (1 + 1 / (d : ℂ)))) = scal d κ * qK κ ^ 2 := by
    rw [scal, qK, ← Complex.exp_nat_mul, ← Complex.exp_add]
    congr 1; push_cast; ring
  rw [hθ, hs]
  have hT := kohnoT_sq (d := d) hq0
  have hTs : Tsite (d := d) 1 0 (qK κ) * Tsite 1 0 (qK κ) =
      (1 - qK κ ^ 2) • Tsite 1 0 (qK κ) + qK κ ^ 2 • (1 : MatN d 1) := by
    have hij : (0 : Fin 1).castSucc ≠ (0 : Fin 1).succ := by decide
    rw [Tsite, embedPair_mul hij, hT, embedPair_add, embedPair_smul, embedPair_smul,
      embedPair_one hij]
  exact intertwine (hball κ hκ).1 (QOU.Mass.KZTwoStrandHecke.rho_adjSwap_sq _) hTs

end QOU.Mass.KohnoThm128
