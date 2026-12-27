import MathlibExt.ComplexIm
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogAltFive
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FluxSimplex
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.RogAltSwap.RogAltSwapFirst

/-!
# The order of four labelled points

The corrected Rogers dilogarithm of four vectors changes its sign when two neighbours change places, up to a constant. The case of a real cross
ratio follows from the five-term relation with a further vector.

Archimedean step: T3 rogAlt_swap_all
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex ExtendedBloch MathlibExt.FlagTetrahedron

/-- **The second and the third point change places.** -/
theorem rogAlt_swap_second {A : Type*} {x : A → Fin 2 → ℂ} {c : A → A → ℂ} (hc : ∀ a b, c b a = c a b) {i j k l : A} (h01 : IsLogPair (labelP x) c i j)
    (h02 : IsLogPair (labelP x) c i k) (h03 : IsLogPair (labelP x) c i l) (h12 : IsLogPair (labelP x) c j k) (h13 : IsLogPair (labelP x) c j l)
    (h23 : IsLogPair (labelP x) c k l) : rogAlt (labelP x) c i k j l = -rogAlt (labelP x) c i j k l - cls (Real.pi ^ 2 / 3) := by
  obtain ⟨y, d, hd, hr, up, mi, mj, mk, ml, k2, -⟩ := exists_generic_label hc h01 h02 h03 h12 h13
  have P := labelP_plucker y
  have hs := fun {a b} => isLogPair_symm (x := y) (i := a) (j := b) hd
  have f1 := rogAlt_five (up _ _ h01) (up _ _ h02) (up _ _ h03) mi (up _ _ h12) (up _ _ h13) mj (up _ _ h23) mk ml (P _ _ _ _) (P _ _ _ _) (P _ _ _ _)
  have f2 := rogAlt_five (up _ _ h02) (up _ _ h01) (up _ _ h03) mi (hs (up _ _ h12)) (up _ _ h23) mk (up _ _ h13) mj ml (P _ _ _ _) (P _ _ _ _) (P _ _ _ _)
  have s1 := (rogAlt_swap (labelP_swap y) hd (up _ _ h01) (up _ _ h02) mi (up _ _ h12) mj mk (P _ _ _ _) k2).1
  have s2 := (rogAlt_swap (labelP_swap y) hd (hs (up _ _ h01)) (up _ _ h12) mj (up _ _ h02) mi mk (P _ _ _ _) (by
    rw [mul_comm (labelP y (some j) none), mul_comm (labelP y (some j) (some k)), ← inv_div, inv_im]
    exact div_ne_zero (neg_ne_zero.2 k2) (normSq_pos.2 fun h => k2 (by rw [h, zero_im])).ne')).2
  have s3 := rogAlt_swap_first hd (hs (up _ _ h02)) (hs (up _ _ h12)) mk (up _ _ h01) mi mj
  have s4 := rogAlt_swap_first hd (up _ _ h12) (up _ _ h13) mj (up _ _ h23) mk ml
  unfold Five at f1 f2
  rw [s4, s3, s2, s1] at f2
  rw [← hr, ← hr]
  linear_combination (norm := module) (1 : ℤ) • f1 + (1 : ℤ) • f2

end QOU.HyperbolicVolume.Neumann
