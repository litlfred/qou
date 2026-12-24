# Is the Dirac operator a mixed-degree operator whose degree-change cost carries the binding gaps? (scope a, negative as tested)

Date 2026-12-06. Preregistration (committed before any number): `computations/probes/mixed_degree_dirac/PREREGISTRATION.md`. Probes: `algebra_probe.py` (exact sympy, `algebra_probe.out.txt`), `lattice_probe.py` (mpmath 30 dps, `lattice_probe.out.txt`, `mixed-degree-lattice.witness.json`). Nothing wired, nothing Derived, no Lean class. AME enters only as the size of the gaps being compared.

## Literature first
Held in the corpus: Dabrowski, Landi, Sitarz, van Suijlekom, Varilly, *The Dirac operator on SU_q(2)* (math/0411609): spinors `W_j^up (dim (2j+1)(2j+2)) + W_j^down (dim 2j(2j+1))`, D isospectral to the classical Dirac operator, q enters only through the algebra and the U_q-action (audits 2026-12-05-n12-dirac-sector-grading, -dirac-induced-characters). Kostant cubic Dirac operator (D^2 = Casimir difference). Chirality audit 2026-12-05 (V^3 mirror-even, mirror-odd terms odd in h). Forward-only audits (PR 12145). Outside: the lattice Dirac operator splits into a chirality-reversing hopping term (sin, off-diagonal in chiral blocks) and a chirality-preserving Wilson term (diagonal, removes doublers; Wilson 1977, Nielsen-Ninomiya, Ginsparg-Wilson; e.g. [hep-lat/9410008](https://arxiv.org/pdf/hep-lat/9410008)); named from memory, not re-read.

## Terms I could not resolve from the repo (please confirm)
"card roll / increases in power" (read: a degree lift, length or power of the generator); "mask calculation" (read: chirality projectors and the contact/edge mask of the evaluator); "4.8 vs 11.67 MeV" (read: lattice asymmetry coefficient 4.79 MeV vs continuum a_kin 11.67 MeV, ratio 0.410, PR on the discrete ladder).

## Result 1 (exact): the handedness split is a scalar, and the cost is even in h
Hecke algebra, sigma^2 = h sigma + 1, 2-dim regular rep on (1, sigma) (degree 0, 1): L_sigma = [[0,1],[1,h]], L_{sigma^-1} = L_sigma - h.
* Lift is the off-diagonal entry; preserving is the diagonal h. The two handednesses lift identically except for a degree-0 admixture -h: **sigma lifts 1 to sigma, sigma^-1 lifts 1 to sigma - h**.
* sigma - sigma^-1 = h*identity (P2), also on H_3 (6-dim, asserted): the odd part of the generator is a scalar of degree 0. A sibling thread reports the same for D+ and D- (PR 12394: D+ - D- = (number of generators) h, commuting in the (2,1) block); consistent, not independently checked here.
* D = sigma + sigma^-1 satisfies **D^2 = h^2 + 4 on H_2** (exact). The whole degree-change cost over classical is h^2 = (q-1)^2 (q+1)^2/q^2, even in h (bar-even). On H_3 the trace of D^2 over 6 is 4(q^4+4q^2+1)/(3 q^2), classical 8; excess (4/3) h^2.
* Hence (P2) no handedness-reversing (mirror-odd) piece can carry a classical q = 1 gap; the even cost h^2 is the only candidate and it vanishes at q = 1.

## Result 2: size (P3 held)
h^2 = 0.043706 at the proton pin; 6 degree changes per nucleon give 6 h^2 = 0.262, and the excess of H_3 is 0.058. Needed factors: 4He 1.403 (28.296 / 20.167), asymmetry coefficient 1.85 (model 0.54 of AME), lattice a_A 2.44 (1/0.410), alpha-multiple excess about 57 % of D(20Ne). A cost of order h^2 per lift is one to two orders too small unless the number of lifts per nucleus is of order 10-50 per nucleon; the corpus word has 6 per nucleon plus bond letters.

## Result 3: lattice Dirac split (P4 held)
FCC six pair directions psi = phi_i +- phi_j; D = reversing (sin psi, off-diagonal) + preserving (r * sum(1 - cos psi), diagonal); D^dagger D = sum sin^2 psi + (r sum(1-cos psi))^2, normalised to 4|phi|^2 at low k. Baseline reproduced: mu(1/4) = 10.32 (audit 10.33), rho = 0.408 (audit 0.410). Grid M = 60 with permutation symmetry.

| case (r declared before the run) | mu(1/4) | rho vs two-valley continuum | note |
|---|---|---|---|
| baseline nn band | 10.32 | 0.408 | reproduces audit |
| r = 0 (reversing only) | 2.58 | 0.094 (0.378 against its true 16 valleys) | 8x doublers; extra states, not a physical closure |
| r = h/2 = 0.105 | 2.99 | 0.102 | doublers survive (r^2 W^2 small) |
| r = h = 0.209 (Hecke amplitude ratio) | 4.03 | 0.113 | same |
| r = 1 (Wilson) | 29.9 | 2.05 | band too stiff |
| scan r = 0.25 / 0.4 / 0.5 / 0.6 / 0.75 / 0.9 | 4.59 / 7.15 / 9.61 / 12.70 / 18.19 / 24.82 | 0.127 / 0.266 / 0.375 / 0.600 / **1.059** / 1.593 | |

So the algebra-derived preserving weight (r = h/2, h) does not lift the doublers, and every such value is far from 1. Only r near 0.73 gives rho = 1; that is a needed value (reported, not adopted). It is not h, h/2, z_D = 0.613, 1/2, or q-1; I found no corpus quantity at 0.73. **Numerology flag, not a claim:** 1/h = 4.783 is within 0.1 % of the lattice coefficient 4.788 MeV; it is a dimensionless number against a coefficient in MeV, no mechanism, and the lattice coefficient depends on the band, not on h.

## Result 4: SU(2) content and where each enters (P5 held)
Printed in `algebra_probe.out.txt` for 2j = 0..6 (dimension, dim_q = [2j+1]_q, Casimir q^(2j+1)+q^-(2j+1), twist q^(j(j+1)), W_j^up/down dimensions). All of dim_q, Casimir, twist are bar-even (asserted). Entry points: dim_q in the Markov weights y_lambda and Molien weights (even); Casimir in the Dirac squared spectrum of Kostant/DLSSV (D^2 = Casimir difference); ribbon twist in the spin-orbit ratio (PR on twist); the Dirac eigenspaces W_j^up/down carry the only chirality grading and are classically isospectral, so the spectral triple has **zero** degree-change cost. Cost exists only in the Hecke realisation, and there it is h^2.


## Result 5 (exact, added 03:15Z): the semidirect structure from the quantum involution
Probe `semidirect_probe.py` (sympy, exact, output `semidirect_probe.out.txt`). Owner idea: a semidirect product, the quantum involution acting on the degree-lifting parts. Setting: the linear automorphism theta: sigma_i -> -sigma_i^-1 of H_n(q) (the bare swap sigma <-> sigma^-1 is not an automorphism: it sends the relation to x^2 = -h x + 1 and needs q -> 1/q).
* **theta on the lifts.** theta(D+) = -D-, theta(D-) = -D+. So D+ - D- = n h (scalar) is theta-even, and the Dirac operator D = D+ + D- is theta-**odd**. This is the structure the split needs, and it comes from the involution's action, not from a commutator (the commutator [D+, D-] is the scalar's, trivial in the abelian sum, as the sibling reported).
* **theta on H_3 = C + M_2 + C.** It swaps the two one-dimensional blocks ((3) <-> (1^3), the symmetric/antisymmetric channels) and preserves the 2-dim block (2,1). Hence no element of H_3 implements theta; theta is outer, and the smash product H_3 x| Z2 is genuinely larger. On the (2,1) block theta is inner: J = [[0, -(q^2+1)^2/(q^4+q^2+1)], [1, 0]] with J s_i = -s_i^-1 J, J^2 a scalar.
* **Two-dimensional representation.** J anticommutes with D (J D + D J = 0, exact) and D^2 = (q + 1/q)^2 is scalar: (D, J) is a Clifford pair, J the chirality operator. This is the owner's "Dirac operator in a two-dimensional representation" with the handed split, exactly.
* **Z3 x| Z2.** c = s0 s1 has c^3 = 1 exactly on the block (full twist is the scalar 1 here). K = s0 J satisfies K c K^-1 = c^-1 (exact, zero matrix) and K^2 is a scalar, so for every generic q the image of <c, K> in **PGL_2** is S3 = Z3 x| Z2, with Z2 the theta-twisted reflection. *Corrected 04:16Z (semidirect thread, `2026-12-06-hecke-quantum-involution-semidirect-s3.md`):* inside GL_2 the group is not S3. K^2 = (q^2+1)^2/(q^4+q^2+1) is a central scalar, not 1 and not -1, so <c, K> is Z3 x| Z (K of infinite order, K^2 central) for generic q; S3 holds only projectively, and if K^2 = -1 the group would be the dicyclic group Dic3 (order 12), not S3. Neither S3 nor Dic3 is the group here. Not Delta = s0 s1 s0: Delta c Delta^-1 = s1 s0, which is not c^-1, and <c, Delta> generates the free product Z3 * Z2 = PSL_2(Z), not S3. So the S3 comes from theta, not from the braid group alone.
* **Degree level.** theta negates the exponent sum, so on the Z-graded braid group the structure is Z x| Z2 (infinite dihedral); the finite S3 appears only after the full-twist (central) quotient on a block. Not computed beyond the definition.
* Classical limit: at q = 1, theta = sigma -> -sigma and S3 is the symmetric group acting on the 2-dim block; everything above is q-independent in structure, so it supplies no q-dependent energy by itself. The only q-dependent scale remains h^2 (Result 1).
Verdict for the semidirect idea: **the structure exists and is exact (projectively Z3 x| Z2 = S3 on the 2-dim block, Z3 x| Z in GL_2, theta outer on H_3, D theta-odd)**; it organises the handed split, but it carries no new energy scale, so by itself it cannot account for a gap. What it does constrain: a cost must be theta-even to be mirror-symmetric; D itself (odd) enters only squared. Scope (a); no wiring.

## Result 6: the Dirac operator on S^3 = SU(2), in plain words with a worked example (03:17Z question)
Probe `dirac_s3_worked_example.py` (exact sympy). Unit S^3 in the left-invariant frame: **D = 2 sigma.J + 3/2**, sigma/2 the two-dimensional spinor (the SU(2) doublet), J the angular momentum of the function (spin j, charge Jz = -j..j), the Hopf-fibre charge being the right action K_z = J_z + sigma_z/2 (conserved).
* Split: D = [2 sigma_z J_z] (diagonal in the doublet: **handedness-preserving**, keeps the spin component) + [sigma_+ J_- + sigma_- J_+] (off-diagonal: **handedness-reversing**, flips the doublet component and shifts the fibre charge by -+1, so the total K_z is kept) + 3/2. Both parts commute with K_z (asserted). The 3/2 is a scalar shift, like the h-scalar of the Hecke split.
* Spectrum from K = j +- 1/2: aligned (K = j+1/2) eigenvalue 2j + 3/2, anti-aligned (K = j-1/2) eigenvalue -(2j + 1/2); on S^3 (odd dimension) there is no gamma_5, so the "handedness" is the sign of the eigenvalue and orientation reversal sends D to -D, matching the corpus facts (DLSSV, math/0411609).
* Small table (counts inside the doublet x spin-j block; times (2j+1) left copies; "Z3 survivors" = states with 2K_z = 0 mod 3, the invariants of the Z3 in the Hopf fibre, i.e. on the lens space L(3,1) if the spin structure adds no twist, which I did not check):
| 2j | eigenvalue (states, Z3 survivors) |
|---|---|
| 0 | 3/2 (2, 0) |
| 1 | -3/2 (1, 1); 5/2 (3, 1) |
| 2 | -5/2 (2, 0); 7/2 (4, 2) |
| 3 | -7/2 (3, 1); 9/2 (5, 1) |
| 4 | -9/2 (4, 2); 11/2 (6, 2) |
| 5 | -11/2 (5, 1); 13/2 (7, 3) |
The Z3 cover keeps about a third of the states and removes the j = 0 doublet entirely (K_z = +-1/2 is not 0 mod 3 in these units), so on the 3-fold cover the lowest mode is not the constant spinor; which survivors carry the three-fold structure depends on the spin-structure choice. Picture: the reversing part is a ladder that trades fibre charge for doublet orientation; the preserving part just counts alignment. This is a restatement of known Dirac-on-S^3 structure and gives no energy by itself.

## Result 7: hidden-U(1) thread input (03:21Z, PR 12401, relayed, not independently checked)
That thread reports that the only continuous symmetry commuting with SU(2) and the binary icosahedral group 2I is the Hopf phase, generator K_z, but K_z is not a symmetry of the Bring curve (only the finite S5 is). Effect on this analysis: **no change to any result.** K_z was already the conserved fibre charge in Result 6 (both D parts commute with it), so K_z is a symmetry of D on S^3 and of the lattice-free Dirac split, not of the Bring curve. Three different "3"s must not be conflated: (i) the Z3 in the Hopf fibre (L(3,1) cover, Result 6: keeps 2K_z = 0 mod 3); (ii) the Bring trigonal cover (3 in the base direction, other thread); (iii) the Z3 of c = sigma0 sigma1 in the Hecke 2-dim block (Result 5, a braid-group rotation of order 3, with theta-reflection K giving S3). I did not relate (iii) to (i) or (ii); they are three distinct groups; nothing proved here or elsewhere identifies them, and any identification is a Reading to be tested.

## Verdict
Scope (a): a degree-change cost in the Hecke/braid realisation of the Dirac operator, D^2 - D^2_classical = h^2 per generator, is exact but too small by one to two orders for the 4He, asymmetry and lattice gaps; the handedness-reversing piece is a scalar odd in h and cannot touch classical values; the lattice Dirac split with the Hecke amplitude ratio does not close the 0.41 band mismatch, and the only closing weight (about 0.73) is a needed value with no corpus source. This does not exclude a word-ordered or position-weighted lift (the sibling report points the same way) or a cost multiplied by lift counts far above 6 per nucleon; neither was tested. Not tested: the tetrated folding and non-abelian Stokes polylogarithm route (needs the production folding word and a Stokes coefficient; no cost functional exists in the corpus to evaluate).
## Next steps (suggested)
1. Count lifts per nucleus in the production folding words and test the cost h^2 * n_lifts(A) against the 4He and alpha-multiple excess (needs the production word list).
2. State the cost as a Lean class on H_2 (D^2 = h^2 + 4 is a one-line ring identity) before any wiring.
