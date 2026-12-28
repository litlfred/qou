import QOU.Transcendental.HyperbolicVolume.Neumann.ExactValue.ExistsEqOfSigns
import QOU.Transcendental.HyperbolicVolume.Neumann.ExtendedClass.TetrahedronValue

/-!
# The complex volume from one symbol for each tetrahedron, exactly

`complexVolume_eq_rogers` gives the complex volume from one symbol for each tetrahedron modulo `π²/6`. If the vertices of the tetrahedra have an order that
agrees across the faces, then the constant is known modulo `π²`.

The steps are in the folder `ExactValue`:

1. `exists_sum_rogQuad_of_order`: the constant of the faces modulo three, from the order.
2. `Surgery.exists_eq_of_signs`: the Chern–Simons invariant with its constant. The part modulo two comes from a system of signs with the parity of the
   solution.
3. `complexVolume_eq_rogers_exact`, in this file.

Archimedean step: T3 complexVolume_eq_rogers_exact

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §14
-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for hyperbolic 3-manifolds*, Theorem 1.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.NeumannGluing QOU.Core.GluingFlags QOU.Core.GluingSignParity ExtendedBloch
open MathlibExt.PermFourWeight

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {ι : Type*} [Fintype ι] {B : Cusps h ι}

/-- **The complex volume from one symbol for each tetrahedron, modulo `π²`.** The integral solution `p`, `q` has the parity of a system of signs `T`, and the
vertices have an order `W`. The integers `c` modulo three and `e` modulo two are the numbers of `W` and `T`. -/
theorem complexVolume_eq_rogers_exact (M : Surgery B) (W : VertexOrder G) (T : Signs h) {p q : Fin n → ℤ}
    (hc : IsSolution h B.l B.m (fun i => (p i : ℂ)) fun i => (q i : ℂ)) (hp : ∀ i, (p i : ZMod 2) = numA (T.s i))
    (hq : ∀ i, (q i : ZMod 2) = numB (T.s i)) {c e : ℤ} (hW : (c : ZMod 3) = ∑ i, orderNumber (W.r i)) (hT : (e : ZMod 2) = T.number) {x : ℝ}
    (hx : IsChernSimons M.Γ x) :
    cls (I * (M.vol + x * I) + Real.pi * I / 2 * ∑ j, M.lam j + (c / 3 + e / 2) * Real.pi ^ 2) = (extendedClass M.tiling.shape M.mem.1 p q).rogers := by
  obtain ⟨m, hm⟩ := M.exists_eq_of_signs W T hc hp hq hW hT hx
  obtain ⟨k, hk⟩ := M.exists_eq_of_integral hc hx
  rw [← rogers_extendedClass]
  set S := simplicialSum (fun i => (p i : ℂ)) (fun i => (q i : ℂ)) M.tiling.shape
  have h1 := congrArg im hk
  have e1 : (Real.pi / 2 * ∑ j, M.lam j : ℂ).im = Real.pi / 2 * ∑ j, (M.lam j).im := by
    rw [show (Real.pi / 2 : ℂ) = ((Real.pi / 2 : ℝ) : ℂ) by push_cast; ring, im_ofReal_mul, im_sum]
  have e2 : ((k : ℂ) * (Real.pi ^ 2 / 6 * I)).im = k * (Real.pi ^ 2 / 6) := by
    rw [show (k : ℂ) * (Real.pi ^ 2 / 6 * I) = ((k * (Real.pi ^ 2 / 6) : ℝ) : ℂ) * I by push_cast; ring, im_ofReal_mul, I_im, mul_one]
  rw [add_im, ofReal_im, zero_add, im_ofReal_mul, I_im, mul_one, add_im, sub_im, neg_im, e1, e2, I_mul_im] at h1
  have h2 : ((k * (Real.pi ^ 2 / 6) : ℝ) : ℂ) = ((n / 6 + c / 3 + e / 2 + m) * Real.pi ^ 2 : ℝ) := congrArg _ (by linarith)
  push_cast at h2
  refine cls_eq (-m) ?_
  rw [hk]
  push_cast
  linear_combination (-S + k * (Real.pi ^ 2 / 6)) * I_sq - h2

end QOU.HyperbolicVolume.Neumann
