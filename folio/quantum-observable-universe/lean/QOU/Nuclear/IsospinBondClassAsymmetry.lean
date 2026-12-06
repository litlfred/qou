import Mathlib.Tactic

/-!
# QOU.Nuclear.IsospinBondClassAsymmetry — the asymmetry term carried by the bond classes

Bean `qou-o16c`. Exact algebra over a generic commutative ring; no energy map and no measured
value. Audit: `docs/audits/2026-12-05-isospin-bond-classes.md`; probe
`computations/probes/isospin_bond_classes/isospin_bond_class_probe.py`.

The production strong part of the nuclear bond network weighs four isospin classes of simplices:
pn edges (weight `we`, the pn excess over a like edge), faces that are not all-proton or
all-neutron (`wf`), tetrahedra with two protons and two neutrons (`wt`), and pairs of such
tetrahedra sharing an edge (hinges). Write `x`, `y` for the proton and neutron fractions, so
`x + y = 1`, and `t = x − y = (Z − N)/A` for the asymmetry. If every site is a proton with the
same chance (the bulk, exchangeable reading), the class probabilities are `2xy`, `3xy` and
`6x²y²`, and:

* `four_xy`: `4xy = 1 − t²`;
* `mixed_face`: `1 − x³ − y³ = 3xy`;
* `bond_mix_expansion`: with `e`, `f`, `τ` the edge, face and tetrahedron capacities per nucleon,
  `16·(we·e·2xy + wf·f·3xy + wt·τ·6x²y²)
     = (8·we·e + 12·wf·f + 6·wt·τ) − (8·we·e + 12·wf·f + 12·wt·τ)·t² + 6·wt·τ·t⁴`.

So the bond classes carry a symmetry energy `a_bond·A·t²` with
`a_bond = we·e/2 + 3·wf·f/4 + 3·wt·τ/4` (plus the small hinge piece). A β⁻ swap changes `A·t²`
by `4(N − Z − 1)/A`, so the per-swap strong step has slope `4·a_bond` in `(N − Z − 1)/A`.

`ordered_swap_step` records the other reading: when the placement is fixed in advance (protons on
preferred sites), a swap changes only the classes at the flipped site, so the step is that site's
local class weight, whatever `N − Z` is. That reading gives an `|N − Z|`-linear term and no
`(N − Z)²/A` term.
-/

namespace QOU.Nuclear.IsospinBondClassAsymmetry

variable {R : Type*} [CommRing R]

/-- `4xy = 1 − t²` when `x + y = 1` and `t = x − y`. -/
theorem four_xy (x y t : R) (hs : x + y = 1) (ht : t = x - y) : 4 * x * y = 1 - t ^ 2 := by
  subst ht
  linear_combination (x + y + 1) * hs

/-- A face is mixed unless all three vertices are the same species: `1 − x³ − y³ = 3xy`. -/
theorem mixed_face (x y : R) (hs : x + y = 1) : 1 - x ^ 3 - y ^ 3 = 3 * x * y := by
  have hy : y = 1 - x := by linear_combination hs
  subst hy; ring

/-- Exchangeable class energy per nucleon (edge, face and tetrahedron classes). -/
def bondMix (we wf wt e f τ x y : R) : R :=
  we * e * (2 * x * y) + wf * f * (3 * x * y) + wt * τ * (6 * x ^ 2 * y ^ 2)

/-- Expansion of the exchangeable class energy in the asymmetry `t`. -/
theorem bond_mix_expansion (we wf wt e f τ x y t : R) (hs : x + y = 1) (ht : t = x - y) :
    16 * bondMix we wf wt e f τ x y
      = (8 * we * e + 12 * wf * f + 6 * wt * τ)
        - (8 * we * e + 12 * wf * f + 12 * wt * τ) * t ^ 2 + 6 * wt * τ * t ^ 4 := by
  have h4 : 4 * x * y = 1 - t ^ 2 := four_xy x y t hs ht
  unfold bondMix
  linear_combination (8 * we * e + 12 * wf * f + 6 * wt * τ * (4 * x * y + 1 - t ^ 2)) * h4

/-- Fixed placement: a swap at site `i` changes the class energy by the difference of that
site's incident class weights, `Δ = after − before`, independent of the global asymmetry.
Recorded as the trivial bookkeeping identity on a split `E = E_far + E_site`. -/
theorem ordered_swap_step (Efar before after : R) :
    (Efar + after) - (Efar + before) = after - before := by ring

end QOU.Nuclear.IsospinBondClassAsymmetry
