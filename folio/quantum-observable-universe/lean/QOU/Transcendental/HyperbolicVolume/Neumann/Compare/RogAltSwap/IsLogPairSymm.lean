import MathlibExt.ComplexIm
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogAltFive
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FluxSimplex
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.RogAltSwap.ExistsGenericLabel

/-!
# The order of four labelled points: `isLogPair_symm`

Archimedean step: T3 isLogPair_symm
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex ExtendedBloch MathlibExt.FlagTetrahedron

theorem isLogPair_symm {A : Type*} {x : A → Fin 2 → ℂ} {c : A → A → ℂ} (hc : ∀ a b, c b a = c a b) {i j : A} (h : IsLogPair (labelP x) c i j) :
    IsLogPair (labelP x) c j i :=
  ⟨by rw [labelP_swap]; exact neg_ne_zero.2 h.1, by rw [hc, labelP_swap, neg_sq]; exact h.2⟩

end QOU.HyperbolicVolume.Neumann
