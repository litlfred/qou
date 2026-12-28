# Confinement (S6): SU(3) at every coupling, on a lattice of fixed width

Date: 2026-12-28. Lean: `MathlibExt/CentralFluxSum.lean`, `QOU/StandardModel/SlabCentralFlux.lean`, `QOU/Transcendental/Confinement/{CompactGaugeSlabAreaLaw,SU3SlabAreaLaw}.lean`. No `sorry`, standard axioms only.

The earlier area laws of this series hold only at strong coupling, β ≤ 1/12. This one has no condition on β. The price is that the lattice has a fixed width, and the rate of decay depends on that width.

## Statement

The lattice is (ℤ × ℤ) × T, in any dimension. Λ is any finite set of plaquettes, and the plaquettes of Λ that are parallel to the Wilson loop sit at heights in a finite set S ⊆ T. For example, T is a finite torus of n sites and S = T. The gauge group is SU(3), with Haar measure on the links and Wilson weight exp((β/3) Re tr U). Then for every β ≥ 0 (`su3_slab_area_law`)

    |⟨Re tr U_C⟩| ≤ 3 · (1 − e^{−3β n/2})^{Rt·Rx},   n = #S.

The base is less than 1 for every β and every n. The bound does not depend on the extent of Λ in the two long directions, and it has no factor that grows with the perimeter. For n = 1 this includes the two-dimensional theory at every coupling.

`slab_area_law` is the same for any compact group with a central ℤ/p, any continuous nonnegative plaquette weight f with δ f(g) ≤ f(zg) for central z, and any observable of nonzero central charge. The base is then 1 − δⁿ.

## Why it holds

**Fluxes that can be changed one at a time.** Choose a number k(x) in ℤ/3 for each unit square x of the rectangle. There is a way to multiply the links by central elements, the same at every height, so that a plaquette above x picks up the central element k(x), all other plaquettes are unchanged, and the Wilson loop picks up the sum of all k(x) (`pair_fluxLinks_bd`, `pair_fluxLinks_loop`). Haar measure does not see this change. So the integral may be averaged over all choices of k, and at a fixed gauge field the average is a sum over independent variables k(x).

**The sum over independent fluxes** (`flux_sum_le`). Let F_x(k) be the product of the weights of the plaquettes above x, and let m_x be the least value of F_x. Write F_x = m_x + r_x. A term that contains some m_x does not depend on k(x), and the sum of the loop over k(x) is zero because 1 + ω + ω² = 0. So only the product of the r_x survives. Changing k(x) changes F_x by at most the factor δⁿ, and therefore Σ_k r_x(k) ≤ (1 − δⁿ) Σ_k F_x(k). Each of the Rt·Rx squares gives one such factor.

**The value of δ.** On SU(3) one has −3/2 ≤ Re tr U ≤ 3, so a central rotation costs at most δ = e^{−3β/2}.

In physical words: a thin centre vortex through one square of the rectangle costs a finite amount, because it runs through n plaquettes only. So vortices have a positive density at every coupling, and they disorder the loop.

## What this does not say

* It is not confinement in four infinite directions. The vortex that is used here is straight and thin, and it costs an amount proportional to n. As n grows, the bound tends to 3 and says nothing.
* For the full lattice one would need a bound on the cost of a vortex that does not grow with the width. That is the vortex condensation criterion of Mack and Petkova. At weak coupling it is open for SU(3), and this argument does not touch it.
* No continuum limit is taken.
* The compact directions may be small. Decay of a loop in the two long directions is compatible with deconfinement seen by a loop that winds around a compact direction.

## Literature

* G. Mack and V. B. Petkova, Ann. Phys. 123 (1979) 442 and 125 (1980) 117: vortices of the centre as a sufficient condition for confinement.
* L. G. Yaffe, Phys. Rev. D 21 (1980) 1574: thin and thick vortices.
* E. T. Tomboulis and L. G. Yaffe, Comm. Math. Phys. 100 (1985) 313: a bound on the Wilson loop by the free energy of a vortex.
* S. Chatterjee, "A probabilistic mechanism for quark confinement", arXiv 2006.16229: an area law from strong decay of correlations, through unbroken centre symmetry.

The idea that independent central fluxes disorder the loop is in the first of these. We did not find the statement for fixed width written out, and we do not claim that it is new.
