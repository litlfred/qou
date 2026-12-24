import QOU.Transcendental.MassTheory.KohnoThm128.AnalyticAtU2

/-!
# `KohnoThm128`, step 5 of 6: `U2_zero`

Split from `QOU.Transcendental.MassTheory.KohnoThm128` so that each module carries one
archimedean step (per-theorem strangler, issue #13939). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 U2_zero
-/

namespace QOU.Mass.KohnoThm128

open Complex Set
open QOU.IwahoriHecke.TensorEmbedGL
open _root_.KZHolonomy QOU.Mass.KohnoAssemblyGL QOU.MathlibExt.Braid

variable {d : ℕ}

lemma U2_zero : U2 d 0 = (2 : ℂ) • (1 : MatN d 1) := by
  have hP : (permRepN (R := ℂ) (d := d) (k := 2) (adjSwap (0 : Fin 1)) : MatN d 1) =
      Tsite (d := d) 1 0 1 := by
    rw [permRepN_adjSwap, Tsite, kohnoT_one]; rfl
  have hPP : (permRepN (R := ℂ) (d := d) (k := 2) (adjSwap (0 : Fin 1)) : MatN d 1) *
      permRepN (adjSwap (0 : Fin 1)) = 1 := by
    rw [← map_mul, adjSwap, Equiv.swap_mul_self, map_one]
  unfold U2
  rw [qK_zero, ← hP, invol]
  norm_num
  rw [hPP]
  module

end QOU.Mass.KohnoThm128
