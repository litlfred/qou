import QOU.Core.AngledGluingDual
import QOU.Core.FigureEightCusp
import QOU.Core.GluingOrder
import QOU.Core.GluingSignParity.Reference

/-!
# The order, the signs and a solution for the figure-eight knot complement

The finite data that give the exact constant in the formula for the Chern–Simons invariant of the complement of the figure-eight knot:

* `figOrder`: an order of the vertices of the two tetrahedra of `figGluing` that agrees across the faces, with number `1` modulo three;
* `isSolution_fig`: the integers `p = (1, 0)`, `q = (0, -1)` solve the gluing equations of Neumann, over every commutative ring;
* `figSigns`: a system of signs with the parity of `p` and `q`, with number `1` modulo two.

Each statement is a finite check.

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for hyperbolic 3-manifolds*, §2.
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.RileyIdealTriangulations QOU.Core.GluingFlags QOU.Core.GluingSignParity
open QOU.Core.NeumannGluing MathlibExt.PermFourWeight Finset

/-- **An order of the vertices** that agrees across the faces. -/
def figOrder : VertexOrder figGluing where
  r := ![![0, 3, 1, 2], ![1, 0, 2, 3]]
  inj := by decide
  mono := by decide

theorem figOrder_number : ∑ i, orderNumber (figOrder.r i) = 1 := by decide

/-- The signs of the edges. -/
def figS : Fin 2 → Fin 4 → Fin 4 → ZMod 2 :=
  ![![![0, 1, 0, 1], ![0, 0, 0, 0], ![1, 1, 0, 1], ![0, 1, 0, 0]], ![![0, 0, 0, 0], ![1, 0, 0, 0], ![1, 1, 0, 0], ![1, 1, 1, 0]]]

/-- The changes at the faces. -/
def figχ : Fin 2 → Fin 4 → Fin 4 → ZMod 2 :=
  ![![![0, 0, 1, 1], ![1, 0, 1, 0], ![0, 1, 0, 0], ![0, 1, 0, 0]], ![![0, 1, 1, 0], ![0, 0, 0, 1], ![1, 1, 0, 0], ![0, 0, 1, 0]]]

/-- The numbers at the starts of the directed edges, from which the changes come. -/
def figK : Fin 2 → Fin 4 → Fin 4 → ZMod 2 :=
  ![![![0, 0, 1, 0], ![0, 0, 0, 1], ![0, 0, 0, 1], ![0, 1, 1, 0]], ![![0, 0, 1, 0], ![0, 0, 0, 1], ![0, 1, 0, 0], ![1, 0, 1, 0]]]

theorem figK_flat : ∀ i a b k, a ≠ k → b ≠ k → a ≠ b →
    figχ i k a = figK (figGluing.partner i k).1 (figGluing.perm i k a) (figGluing.perm i k b) + figK i a b := by decide +kernel

/-- **A system of signs** on the gluing. -/
def figSigns : Signs figGluing_wellFormed where
  s := figS
  χ := figχ
  K x := figK x.1 (x.2 0) (x.2 1)
  swap := by decide +kernel
  cross := by decide +kernel
  K_two x := by
    show figK x.1 (x.2 (Equiv.swap (2 : Fin 4) 3 0)) (x.2 (Equiv.swap (2 : Fin 4) 3 1)) = _
    rw [show Equiv.swap (2 : Fin 4) 3 0 = 0 by decide, show Equiv.swap (2 : Fin 4) 3 1 = 1 by decide]
  flat x := figK_flat _ _ _ _ (fun e => absurd (x.2.injective e) (by decide)) (fun e => absurd (x.2.injective e) (by decide))
    fun e => absurd (x.2.injective e) (by decide)

theorem figSigns_number : figSigns.number = 1 := by decide +kernel

/-- The first number of each tetrahedron. -/
def figP : Fin 2 → ℤ := ![1, 0]

/-- The second number of each tetrahedron. -/
def figQ : Fin 2 → ℤ := ![0, -1]

theorem figP_parity : ∀ i, (figP i : ZMod 2) = numA (figSigns.s i) := by decide

theorem figQ_parity : ∀ i, (figQ i : ZMod 2) = numB (figSigns.s i) := by decide

/-- **An integral solution of the gluing equations.** -/
theorem isSolution_fig_int : IsSolution figGluing_wellFormed (fun _ : Unit => cuspL) (fun _ => cuspM) figP figQ where
  edge φ hφ := by
    rw [edgeSum, cycleSum_eq_sum_range, minimalPeriod_figGluing hφ]
    revert φ
    decide +kernel
  l _ := by decide +kernel
  m _ := by decide +kernel

/-- **The solution over a commutative ring.** -/
theorem isSolution_fig (R : Type*) [CommRing R] :
    IsSolution figGluing_wellFormed (fun _ : Unit => cuspL) (fun _ => cuspM) (fun i => (figP i : R)) fun i => (figQ i : R) :=
  isSolution_fig_int.map (Int.castRingHom R)

end QOU.Core.FigureEightComplement
