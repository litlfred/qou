# Preregistration: recursive 1→3 facet subdivision with energy shared by area

Written 2026-12-03 before running `probe.py`. Thread: "Test recursive facet subdivision with energy by area".

## Setting
One facet of the chiral q-tetrahedron of `prop:high-energy-impact-folding-rebound`: a triangle a,b,c with side
conductances c(a,b)=1, c(b,c)=q, c(c,a)=q⁻¹ (q symbolic, q>0; spot value q=11/10 is a sample point, not q₀).
Reading used: the facet's conductances are κ times the cotangent weights of a Euclidean triangle
(any positive triple x,y,z is, with cot(angle opposite side) = side/√s, s = xy+yz+zx, κ = 2√s).
Two refinements of the facet at an interior centre P:
- (G) geometric: cotangent (P1 finite-element) weights of the three child triangles, times κ.
- (K) corpus Kennelly star (`prop:kennelly-stellar-exact`): full Δ→Y transfer, legs s/(opposite side), old sides 0.
Centres: centroid, circumcentre.

## Predictions
P1. (G) is Kron-exact: eliminating P returns (1, q, q⁻¹) exactly, for both centres.
P2. (G): for every corner potential, the energy of each child triangle equals (child area / facet area) × facet energy, exactly.
P3. (K): the harmonic energy carried by each child (each leg's energy split half–half between its two children) is NOT
    proportional to area and depends on the corner potential (at least one of three test potentials shows a different split).
P4. (G): at least two of the three old sides get a negative child conductance (two angles at P are obtuse), for both centres.
P5. Circumcentre area fractions, child on side (a,b) : (b,c) : (c,a), are proportional to
    x/(s+x²) : y/(s+y²) : z/(s+z²), i.e. with v=√q: 1/[2]_v² : q^{1/2}/[4]_v : q^{-1/2}/[4]_v (symmetric q-integers in v).
    Centroid fractions are 1/3 each, independent of q.

Fail criteria: any of P1, P2, P5 not exactly zero residual; P3 shows area-proportional split for all three test potentials;
P4 fewer than two negative sides at q=1 or q=11/10.

## Addendum (2026-12-03 20:40Z, before any probe output was seen)
Owner chose "test all three" centres. Centres tested: Kennelly q-barycentre (barycentric weights ∝ 1/(opposite side conductance),
i.e. (q⁻¹ : q : 1)/[3]_q), centroid, circumcentre. The first symbolic-q run was too slow and was stopped with no output;
geometry is now evaluated with mpmath at 60 digits at q ∈ {1, 11/10, 2} (agreement means "to the limit of the arithmetic";
the exact statements are the Lean identities). P3 and the q-barycentre weights stay exact (sympy, rational in q).
P6 (exploratory, NOT preregistered as a prediction): for the Kennelly star, average each child's energy over all directions
of a unit gradient field and compare to the area fractions of the chosen centre.
