/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.PsiMemSimplex

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `ψ_mapsTo`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `ψ_mapsTo`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

variable (m)

variable {m}

theorem ψ_mapsTo (hm : 3 ≤ m) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    ψ m z ∈ realization (faces m (by omega)) := by
  obtain ⟨k, s, h0, h1, harg⟩ := sector_decomp (m := m) (by omega) (Complex.arg z)
  exact Set.mem_biUnion (Finset.mem_coe.2 (Finset.mem_image_of_mem _ (Finset.mem_univ k)))
    (ψ_mem_simplex hm hz h0 h1.le harg)

end Fan

end MathlibExt.Rado
