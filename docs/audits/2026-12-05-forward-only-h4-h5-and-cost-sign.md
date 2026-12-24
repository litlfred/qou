# Forward-only letters on H4 and H5, and the cost-sign check (2026-12-05)

Scope (a), nothing wired. Issue 12124, PR 12145, beans qou-jn4w, qou-brng.
Preregistration (pushed before the run): computations/probes/forward_only_reading3/PREREGISTRATION-H4H5.md.
Probe and witness: forward_only_h4h5_probe.py, forward-only-h4h5.witness.json. Follows docs/audits/2026-12-05-forward-only-ilp.md (H3).

## Setup
Seminormal irreps of H_n(q) for all two-row shapes (n=4: (4),(3,1),(2,2); n=5: (5),(4,1),(3,2)); shapes with 3 or more rows have y=0 under convention D. y_lambda = [n-2k+1]_q / (q+1/q)^n, which reproduces the n=3 weights. Controls all passed (Hecke and braid relations ~6e-51, tr(1)=1, cyclicity, Markov property at z_D ~1e-52). Words of length 2 to 4 on every generator, exhaustive. The native-free tr_at engine was not used for n>3; the controls above replace it.

## Results (min O'Hara E over feasible words)
| n | L | A+ (forward) | A- (backward only) | A+- (both) | backward in A+- optimum |
|---|---|---|---|---|---|
| 3 | 2 | 1.12809 | 0.91562 | 0.91562 | yes |
| 3 | 3 | 1.87886 | 1.24145 | 1.24145 | yes |
| 3 | 4 | 3.19464 | 2.23852 | 2.23852 | yes |
| 4 | 2 | 1.12809 | 0.91562 | 0.91562 | yes |
| 4 | 3 | 1.87886 | 1.24145 | 1.24145 | yes |
| 4 | 4 | 2.06559 | 1.10947 | 1.10947 | yes |
| 5 | 2 | 0.37539 | 0.91562 | 0.37539 | no |
| 5 | 3 | 1.87886 | 1.24145 | 1.24145 | yes |
| 5 | 4 | 1.87742 | 1.10947 | 1.10947 | yes |

T-A: REFUTED. In 5 of the 6 (n,L) cases for n=4,5, backward letters strictly lower the optimum. The sixth (n=5, L=2) is a tie: the best word uses two commuting generators and needs no backward letter.

## Cost-sign check
T-S1 (backward-only vs forward-only): A- is lower than A+ at 8 of 9 (n,L) cases; the exception is n=5, L=2. So the preference for backward letters is a property of tr_M at convention D being not symmetric under swapping sigma and sigma^-1. Under the bar-symmetrised cost, A+ and A- tie exactly (identical min E_sym at every n, L), which confirms that the A+ versus A- gap is entirely this asymmetry and not a feature of the words.

T-S2 (bar-symmetrised cost, both alphabets): the A+- optimum is still lower than the A+ optimum in 8 cases (n=3: 1.0218 vs 1.0000 at L=2, etc.), by mixed words using both forward and backward letters. This is weaker evidence than it looks: a larger alphabet cannot raise a minimum, and the preregistered test asked only whether the optimum drops. It does, so forward-only is not forced even under the symmetric cost.

## Reading
Two separate things. (1) With the corpus cost, the cheap direction is backward; this is the trace asymmetry (z_D is the convention-D root, not bar-symmetric), so it is not by itself a physical preference. (2) Even when that asymmetry is removed, forward-only is not the cost optimum. No tested ILP singles out forward letters. The forward-only reading remains a reading choice, consistent with the owner rulings "record both time orientations, adopt neither".

## Caveats
Length at most 4 only. The 11-letter elements and shapes with 3 or more rows are not tested (y=0). No contact term between adjacent tetrahedra exists in the corpus ILP, so the owner's "acts only forward at the tetrahedron" is not directly testable here. Preregistered rule T-S1 required A- < A+ everywhere, which fails at one case, reported as is.
