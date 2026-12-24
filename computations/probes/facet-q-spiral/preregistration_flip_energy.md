# Preregistration: the energy drop of the √3 hinge flip (bean qou-fvb0)

Written 2026-12-04 ~01:20Z, before `flip_energy_exact.py` was run. Prior input: the 60-digit exploratory
`computations/probes/facet-subdivision/flip_probe.out.txt` (drop 0.2857… at q = 1 for three unrelated data, and zero
drop for globally affine data).

Setting (as in `flip_probe.py`): two facets of the chiral q-tetrahedron on the hinge v1v2 (conductance 1), unfolded
flat; each refined at its q-barycentre P1, P2; then the hinge is flipped to P1P2. Boundary data φ on v0..v3; interior
nodes Kron-eliminated. E_c = coarse energy (equal to the refined energy, Lean `FacetStellarCotan`), E_f = flipped.

Literature: Rippa, *Minimal roughness property of the Delaunay triangulation*, CAGD 7 (1990); Bobenko–Springborn,
*A discrete Laplace–Beltrami operator for simplicial surfaces*, DCG 38 (2007), arXiv:math/0503219 (an edge flip toward
Delaunay does not increase the Dirichlet energy of the PL interpolant).

Predictions:
E1. E_c − E_f = λ(q)·ℓ(φ)² for every φ, where ℓ(φ) is the unique (up to scale) linear functional on R⁴ vanishing on
    the restrictions of affine functions (the kink across the hinge). Reason: both Kron-reduced Laplacians have linear
    precision, so their difference kills the 3-dimensional affine space; a symmetric form with a 3-dimensional kernel
    on R⁴ has rank ≤ 1.
E2. λ(q) > 0 for every q > 0.
E3. With ℓ normalised so that ℓ = 1 on the data (0,1,0,0), λ(1) = 2/7 exactly, and λ(q) is r⁻¹ times a rational
    function of q (r² = q + 1 + q⁻¹), bar-invariant (q ↦ q⁻¹).
Fail: any residual > 1e-50 against `flip_probe.py`, or a negative λ at some q > 0.
