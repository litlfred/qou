# Preregistration: is the Dirac operator a mixed-degree operator whose degree-change cost carries the binding gaps? (2026-12-06)

Written and committed before any number below was computed. Scope (a). Nothing wired, nothing Derived, no Lean class. No measured value enters any
algebraic step; AME2020 numbers appear only as the comparison side (gap sizes quoted from audits 2026-12-06-discrete-ladder-heavy-drift,
-he4-binding-deficit, -alpha-multiple-excess, -heavy-asymmetry-a-shape).

## Reading of the hypothesis (owner, 2026-12-06 03:08Z and 03:09Z)
D is mixed-degree. It splits into a handedness-preserving part D_p and a handedness-reversing part D_r, each lifting degree, seen in a
two-dimensional representation. The missing binding is the cost of the degree change.
Terms I could not resolve from the repo and read as follows (to be confirmed by the owner): "card roll / increases in power" = a degree lift
(length of a braid word, or power of the generator); "mask calculation" = the chirality projectors P+- = (1 +- gamma)/2 and the contact/edge mask of the
binding evaluator; "4.8 vs 11.67 MeV" = the lattice asymmetry coefficient 4.79 MeV against the continuum a_kin 11.67 MeV (ratio 0.410, PR on discrete ladder).

## Setting
(A) Algebra. Hecke algebra, sigma^2 = h sigma + 1, h = q - 1/q. Two-dimensional regular representation of H_2 in the basis (1, sigma), degree 0 and 1:
L_sigma = [[0,1],[1,h]]; L_{sigma^-1} = L_sigma - h. Lift = the off-diagonal part, preserving = the diagonal part. Mirror = sigma <-> sigma^-1.
D := sigma + sigma^-1 (mirror-even); D_odd := sigma - sigma^-1 = h (a scalar, degree 0). Also H_3 (6-dim regular rep, length grading 0..3).
(B) Lattice. The binding evaluator's FCC band (nearest-neighbour, mu = 4(3 - sum cx cy), 1/4 filling per species) has asymmetry coefficient ratio
rho = a_lattice / a_continuum = 0.410 (discrete-ladder audit). A lattice Dirac operator on the same six pair-directions psi in {phi_i +- phi_j}:
D = (reversing: sin psi in the off-diagonal chirality blocks) + (preserving: r * sum (1 - cos psi) on the diagonal). D^dagger D = sum sin^2 psi + (r sum(1-cos psi))^2,
normalised so the low-k limit is 4|phi|^2 like the baseline. Preserving weight r from the algebra of (A): the preserving/reversing amplitude ratio of L_sigma is h : 1.
r in {0 (control), h/2, h, 1 (Wilson control)}, declared now; none is chosen by score.

## Predictions
P1 (exact). On H_2, D^2 = (h^2 + 4) * 1; the entire degree-change cost in D^2 over its classical value (q = 1) is h^2, even in h, and equals h(sigma - sigma^-1).
P2 (exact). The handedness-reversing generator part is odd in h and vanishes at q = 1; the cost term is even; hence no mirror-odd term (consistent with the
    2026-12-05 chirality audit: V^3 is mirror-even) can carry a classical (q = 1) gap.
P3 (size). h^2 at the proton pin is about 0.0436. The gaps to be explained are factors of 1.40 (4He), 1.85 (asymmetry coefficient), 2.44 (lattice a_A), and an alpha-multiple excess of about 25 MeV
    on D ~ 44. Predict that one degree change per crossing (6 per nucleon) cannot reach them: 6 h^2 about 0.26, below every needed factor.
P4 (lattice). With r = h the lattice ratio rho stays within 0.41 +- 0.05, i.e. the preserving part is too small to matter; r = 0 (pure reversing)
    produces extra zeros of D^dagger D (doublers), so its ratio against a one-valley continuum is not near 1; r = 1 (Wilson) changes rho by more than 0.05.
    The decisive reading: rho reaches [0.85, 1.15] for some declared r not chosen by fit. Prediction: none does.
P5 (SU(2) content). The q-dimension [2j+1]_q, Casimir q^(2j+1)+q^-(2j+1), and ribbon twist are even in h (bar-even), and the Dirac eigenspaces W_j^up/down of SU_q(2)
    are isospectral to the classical Dirac operator (Dabrowski et al. 2005), so the quantum Dirac spectrum carries no degree-change cost; any cost
    is a statement about the Hecke/braid realisation (A), not the spectral triple.

## Falsifiers
Hypothesis "a degree-change cost accounts for the gaps" is falsified (scope a, this construction alone) if P3 and P4 hold. It is supported if some
declared r (not fitted) brings rho into [0.85, 1.15], or the cost per word exceeds the needed factors. Report negatives as found.
Fitting rule: r is never tuned; a needed r is reported as "needed value", not adopted.
