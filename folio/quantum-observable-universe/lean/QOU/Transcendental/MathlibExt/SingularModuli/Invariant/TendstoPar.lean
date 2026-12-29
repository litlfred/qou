import QOU.Transcendental.MathlibExt.SingularModuli.Invariant.ParRules

/-!
# Invariant functions are polynomials in `j`: `tendsto_par`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `tendsto_par`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology ModularForm ModularGroup CongruenceSubgroup Polynomial
open scoped Real MatrixGroups Manifold

namespace MathlibExt.SingularModuli

noncomputable section

variable {f g : ℂ → ℂ}

theorem tendsto_par {n : ℕ} (hn : 0 < n) {A : Subring ℂ} {S T : ℂ → ℂ} (hS : IsSer A S)
    (hT : IsSer A T) (h : ∀ τ : ℂ, 0 < τ.im → S (par n τ) = T (par n τ)) : S 0 = T 0 := by
  refine tendsto_nhds_unique (hS.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := {0}ᶜ)))
    ((hT.continuousAt.tendsto.mono_left nhdsWithin_le_nhds).congr' ?_)
  filter_upwards [self_mem_nhdsWithin,
    nhdsWithin_le_nhds (Metric.ball_mem_nhds 0 one_pos)] with z hz hz'
  obtain ⟨τ, hτ, rfl⟩ := par_surj hn hz (by simpa using hz')
  exact (h τ hτ).symm

end

end MathlibExt.SingularModuli
