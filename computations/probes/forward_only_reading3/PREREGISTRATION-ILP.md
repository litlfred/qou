# Preregistration part 2: forward-only versus forward plus backward in the knot-operator ILP (qou-jn4w). Pushed before running.

Setup: the corpus ILP (qbeta_knot_operator_ilp_ohara_cost_probe.py): catalogue of knot operators (letters (gen,d), operator
sigma_gen + d h I; d = 0 is sigma, d = -1 is sigma^-1), lengths 1..4, x_K in {0,1}, exactly one fires, constraint reading 3
(chi_lambda >= 0 on every block with y_lambda > 0, tolerance 1e-30), cost O'Hara E(w) = sum_{i<j} tr_M(w_i w_j)/d_arc^2 with tr_M at
the convention-D root. Blocks of H_3 are the 1-dim (3), the 2-dim (2,1) and the 1-dim (1,1,1) (there is no 3-dim block of H_3;
"3-dim and 1-dim" in the request is read as these). y_(1,1,1) = 0 under convention D, so (1,1,1) is reported, not constraining.
The native character kernel is not installed; characters are computed from the explicit reps (sigma -> q on (3); -1/q on (1,1,1);
the 2x2 matrices s1, s2 of PR 12129 on (2,1)), validated first against tr_M = sum_lambda y_lambda chi_lambda on 6 words (control:
agreement to 1e-30, else the run stops and nothing is reported).
Two alphabets: A+ = {s0, s1} (forward only), A+- = {s0, s1, s0i, s1i}.
Trials (fixed, 4): for L = 2, 3, 4: argmin over the feasible set of E, within A+ and within A+- (cyclic-orbit ties reported,
tolerance 1e-30); and the number of feasible words in A+ against A+-.
Outcome rule: "forward-only forced" is SUPPORTED iff for every L = 2..4 the A+- optimum contains no backward letter in at least
one representative of its tie class AND the A+- optimum cost equals the A+ optimum cost; REFUTED iff for some L the A+- optimum
has strictly lower cost than A+ (a backward letter strictly helps) or A+ has no feasible word at some L. Otherwise reported as
"not decided by the cost". No accuracy target is used. Scope (a); the catalogue is short operators only.
