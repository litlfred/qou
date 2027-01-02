import MathlibExt.ComplexIm
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogAltFive
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FluxSimplex
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.RogAltSwap.IsLogPairSymm

/-!
# The order of four labelled points: `rogAlt_swap_first`

Archimedean step: T3 rogAlt_swap_first
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex ExtendedBloch MathlibExt.FlagTetrahedron

/-- **The first two points change places.** -/
theorem rogAlt_swap_first {A : Type*} {x : A → Fin 2 → ℂ} {c : A → A → ℂ} (hc : ∀ a b, c b a = c a b) {i j k l : A} (h01 : IsLogPair (labelP x) c i j)
    (h02 : IsLogPair (labelP x) c i k) (h03 : IsLogPair (labelP x) c i l) (h12 : IsLogPair (labelP x) c j k) (h13 : IsLogPair (labelP x) c j l)
    (h23 : IsLogPair (labelP x) c k l) : rogAlt (labelP x) c j i k l = -rogAlt (labelP x) c i j k l := by
  obtain ⟨y, d, hd, hr, up, mi, mj, mk, ml, k2, l2⟩ := exists_generic_label hc h01 h02 h03 h12 h13
  have P := labelP_plucker y
  have f1 := rogAlt_five (up _ _ h01) (up _ _ h02) (up _ _ h03) mi (up _ _ h12) (up _ _ h13) mj (up _ _ h23) mk ml (P _ _ _ _) (P _ _ _ _) (P _ _ _ _)
  have f2 := rogAlt_five (isLogPair_symm hd (up _ _ h01)) (up _ _ h12) (up _ _ h13) mj (up _ _ h02) (up _ _ h03) mi (up _ _ h23) mk ml
    (P _ _ _ _) (P _ _ _ _) (P _ _ _ _)
  have s1 := (rogAlt_swap (labelP_swap y) hd (up _ _ h01) (up _ _ h02) mi (up _ _ h12) mj mk (P _ _ _ _) k2).1
  have s2 := (rogAlt_swap (labelP_swap y) hd (up _ _ h01) (up _ _ h03) mi (up _ _ h13) mj ml (P _ _ _ _) l2).1
  unfold Five at f1 f2
  rw [s1, s2] at f2
  rw [← hr, ← hr]
  linear_combination (norm := module) (1 : ℤ) • f1 + (1 : ℤ) • f2

end QOU.HyperbolicVolume.Neumann
