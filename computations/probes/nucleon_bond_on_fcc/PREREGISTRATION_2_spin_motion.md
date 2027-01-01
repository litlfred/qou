# Why two predictions failed: triangles, spin, motion

Written 2026-12-27 before any script here ran. Exploratory. No measured value is used in any run; measured nuclei may be named afterwards for comparison. K (hopping) and g (bond strength) belong to the energies thread; results are functions of V/K.

## Candidates for the bond at a contact (each is a CHOICE), written as pair projectors, q = 1
- **B1** isospin 0, spin ignored: e/2. The ruled bond.
- **B2** isospin 0 and spin 1.
- **B3** isospin 0 and spin 1, or isospin 1 and spin 0, equally (symmetric under all four nucleon states).
- **B4** as B3, with the second channel weaker by the factor r = 0.736 (the ratio in the audit 2026-12-27-spin-isospin-pair-ratio, from today's code weights).

## By hand, before running
- H1 (Lieb-Mattis theorem). -B1 summed over contacts is the Heisenberg antiferromagnet. On a connected two-colourable graph with n1 and n2 sites of each colour the winner has isospin |n1 - n2|/2. So the lowest isospin wins when the colours are balanced (n1 - n2 = 0 or +-1), and NOT otherwise.
- H2. On fixed sites B2 gives exactly the numbers of B1: B2 <= B1 as operators, with equality when all spins are parallel. So the B2 winner can have the largest spin, and B2 alone repairs nothing.
- H3. On a tetrahedron the state antisymmetric in all four nucleon states has all 6 pairs bonded under B3, and 3 under B1 and B2.
- H4. With motion and the exchange rule, for A <= 4 under B3 the winner has a symmetric position wave and S = T = 0 at A = 4 (all off-diagonal hops lower the energy, and every contact is fully bonded).

## Expectations to be scored
- F1. Among all connected FCC clusters with A <= 7: no failure of "lowest isospin wins" on a balanced two-colourable graph; every failure is on a graph with a triangle or on an unbalanced two-colourable graph. (Contact graphs with an odd cycle but no triangle, if any, are listed.)
- F2. Fixed sites, code's order, B3: the step into A = 4 is the largest up to A = 7, and A = 4, 8 have S = T = 0.
- F3. Fixed sites, code's order, B4: odd-even staggering is regular (each step into even A larger than the steps before and after) for A = 3 to 9.
- F4. Motion, B2, A = 4: spin 0 lies below spin 1 and spin 2 at every V/K tried. A = 3: spin 1/2 lies below 3/2.
- F5. Motion, B3: A = 4 is bound at a V/K where A = 2 is not.
- F6. Motion, B2: at V/K where A = 2 is just bound, A = 4 is bound against two deuterons.
- F7. Motion, B3: at the smallest V/K where A = 4 is bound against 2 + 2, a fifth nucleon is not bound to it.

## Addition, written before five moving nucleons were run with B4
- F8. In the box n = 4 there is a range of V/K, inside 7.8 to 10.6 (deuteron bound, two neutrons not), where four nucleons lie below two pairs and the fifth does not lie below four (E5 > E4). This is checked at V/K = 8, 9, 10. The program must first reproduce A = 4 B4 (n = 4, V/K = 8: -7.5919) and, at r = 1, A = 5 B3 (n = 3, V/K = 8: -11.5730).

## Second addition (16:05 UTC), after A = 5 B4 n = 4 V/K = 10 was seen (-9.3598), before any other five-nucleon run below
- **B5** (choice, from the alpha-beta thread, second-channel.md): one contact gives V on isospin 0 and rV on isospin 1, whatever the spin, r = 2/3 at q = 1.
- H5, by hand. A filled block of neutrons costs 12K each and has 6 contacts each, so with many neutrons E/A <= 12K - 6rV under B5. Under B4 the state with spins up and down in alternate layers has 4 unlike contacts per neutron, each half bonded, so E/A <= 12K - 2rV. Neutron matter is then bound for V/K > 2/r = 3 (B5) and V/K > 6/r = 8.15 (B4). Under the ruled bond it is never bound.
- F9. Under B5 the fifth nucleon binds in the box n = 4 at V/K = 9 (E5 < E4).
- F10. Three and four neutrons alone are not bound under B4 at V/K = 9 (energy above 0, or falling to 0 as the box grows).
