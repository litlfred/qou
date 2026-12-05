# Preregistration: alpha-cluster overbinding vs the share rule (written before any run)

Context: coordinator relay 22:07Z, 10-paper review (PR 12225): production fold gives D(8Be)=B(8Be)-2B(4He)=+4.39 MeV vs AME -0.092; 12C +12.88 vs +7.27; 16O +37.03 vs +14.44; 20Ne +40.72 vs +19.17.
Question: is the sign error in the edge share, the contact budget cap, or a missing inter-quartet term?
Method: for share rules S0 (1/2), S4 (z_D), S6, S8 and the cell-free-complex strong part, compute D(nα) = B(nα) - n B(4He), split into strong and corpus coulomb_energy_mev (shell excluded and included), with the edge/cell split of the strong part.
Predictions (stated now): (P1) no share rule changes the sign of D(8Be): the inter-alpha edges are real edges of the complex, so a share on them cannot be negative. (P2) D's strong part is carried mostly by cell terms (face, tet, hinge) that the share rule never touches, so share variants move D by <1 MeV. (P3) If P1 and P2 hold, the error is not the edge share; it is either the cell weights or a missing inter-quartet (saturation) term; this probe does not decide between those two.
Falsifier of P2: any variant moving D(8Be) by >=2 MeV. Scope (a): these four share rules only. Corpus Coulomb column only.

## Amendment 1 (follow-up, written before running; coordinator ask 22:09Z)

Structural finding from inspecting the complexes first (no energies): the 8Be complex is NOT two alphas plus bonds. Its two tetrahedra (0,1,2,3) and (0,1,4,5) share the edge (0,1); nodes 6,7 are extra. 18 edges, 14 triangles, 2 tets, 1 hinge, node degrees 3,3,4,4,5,5,6,6. "Inter-alpha edges" are therefore not a well-defined subset; the tests below act on all edges.
T1: degree cap with the production budget 3 on every edge: share = min(1/2, 3/max deg) (T1a); and the old production share min(1, 3/max deg) as a reference (T1b). Prediction: T1a barely binds (3/d >= 1/2 only fails for d>6) and moves D(8Be) by <0.5 MeV; T1b has D(8Be) larger than S0.
T2 (cell weights): D with all cell terms (face, tet, hinge) set to 0 vs AME, reported as a sensitivity, not a rule. Prediction: cells-off lowers D at 12C/16O/20Ne but leaves D(12C), D(16O) above AME (9.95, 27.3 from the S0 numbers), so no cell weight change alone repairs the alpha multiples; 8Be unchanged.
T3 (descriptive, a label not a rule): the flat edge share s* (same on every edge and on 4He) that makes D(8Be) = AME and then D(12C),D(16O),D(20Ne); if s* differs by more than 20% between nuclei, no single flat share repairs D.
T4 (budget): per-node total share Sum_e s*c_e over the node's edges at S0, versus 3 (production strand budget) and 6 (W6), for 4He, 8Be, 16O: report fullness ratios; the contact-budget thread's definition of "98% full" is requested and will be used if provided.
Corpus Coulomb column throughout; scope (a); no new fit parameter is introduced (T3 is a descriptive solve).
