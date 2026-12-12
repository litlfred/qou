import QOU.Transcendental.MassTheory.KohnoWeightedAllCouplings.WeightedTraceKzEqJimboAll

set_option autoImplicit false

/-!
# `KohnoWeightedAllCouplings`, step 3 of 8: `siteWeight_trace_kz_eq_jimbo_all`

Split so that each module carries one archimedean step (owner card 2026-12-11, "Core moves,
then split per precedent"). The overview is in the root file
`QOU.Transcendental.MassTheory.KohnoWeightedAllCouplings`, which holds step 1.

Archimedean step: T3 siteWeight_trace_kz_eq_jimbo_all
-/

namespace QOU.Mass.KohnoWeighted

open QOU.Mass.KohnoAssembly QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix
open QOU.SchurWeyl _root_.KZHolonomy QOU.Mass.BraidHeckeFactor QOU.MathlibExt.Braid
open Complex Set Matrix

section AllCouplings

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable {m : ℕ}

/-- **The site-weighted trace of the KZ holonomy is that of Jimbo's R-matrix action, at every
coupling.** -/
theorem siteWeight_trace_kz_eq_jimbo_all (c κ : ℂ) (w : Fin 2 → ℂ)
    (x : Hecke ℂ (qC κ) (qC κ)⁻¹ m) :
    (QOU.IwahoriHecke.QuantumTrace.siteWeight w * kzHeckeC m c κ x).trace =
      (QOU.IwahoriHecke.QuantumTrace.siteWeight w * jimboRep (qC κ) (qC_ne_zero κ) m x).trace := by
  rw [siteWeight_eq_diag_cnt (N := m + 1)]
  exact weighted_trace_kz_eq_jimbo_all c κ (fun k => w 0 ^ (m + 1 - k) * w 1 ^ k) x

end AllCouplings

end QOU.Mass.KohnoWeighted
