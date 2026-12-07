# Preregistration: does convention D sit in the Jones-Ocneanu family of arXiv 1105.0091? (2026-12-05)
Issue litlfred/qou#12194 follow-up. Scope (a), nothing wired, no measured value used. sympy exact for D; mpmath 50 dps for C. No float64.
Source: library `arxiv-1105.0091v1` section 7 (Prop. on tau_z; hook formula for s_lambda(X_{q,z})). Paper: (T-Q)(T+1)=0, tau_z(T_k a)=z tau_z(a),
tau_z = sum_lambda s_lambda(X_{Q,z}) zeta^lambda, s_lambda = Q^{n(lambda)} prod_box [(1-Q)+z(1-Q^c)]/(1-Q^h), c = i-j (content), h hook.
Corpus: (sigma-q)(sigma+q^-1)=0, Markov z with tau(sigma_k a)=z tau(a); weights y_lambda with tr_M = sum y_lambda chi_lambda,
D: z=q^3/(q^2+1), y=((q^4+1)/(q^2+1)^2, q^2/(q^2+1)^2, 0) on (3),(2,1),(1^3); C: z=sqrt(q)/(q+1) (registry `trace-convention-registry.json`).
Two candidate dictionaries, both written before running: M1 T = q sigma, Q = q^2. M2 T = -q sigma^-1, Q = q^2 (z_paper = -q (z - (q - 1/q))).
Both send the corpus Hecke relation to the paper's; they differ by the orientation of the crossing.
Predictions (n=3, and the vanishing pattern for all n):
P1 Exactly one of M1, M2 reproduces BOTH the D weights (symbolically) and the C weights at the proton pin (50 digits, registry values 0.4153958, 0.2809296, 0.0227449 to 7 dp). If neither does, the dictionary is not fixed and the family test is not interpretable.
P2 Under the dictionary of P1, z_paper(D) = -1/(1+Q), s_(1^3)=0 exactly, and s_lambda = 0 for every lambda with >= 3 rows (n <= 6 checked).
P3 Under that dictionary z_paper(D) is NOT in the paper's stated range z = -(1-Q)(1-t), t in [0,1] (Q = q^2 > 1 makes that range z >= 0, while z_paper(D) < 0); t(D) = 1 + 1/(Q^2 - 1) > 1. Reported as scope (a): the stated sufficient range does not contain D; D is a positive character of the finite-row-cap kind, and positivity of s_lambda for all rows <= 2 is checked for n <= 8.
P4 The corpus claim y_(1^3)=0 is the c=2 factor of the hook numerator vanishing: z_paper = -(1-Q)/(1-Q^2) = -1/(1+Q).
Failure of P1 is the informative outcome: it would mean the corpus z is not the tau(sigma_k a) parameter.
The other families (1202.5547 Gomi, 1403.4021 BMW, generalised-markov-traces, 2507.19896) are NOT tested here; their normalisations are not converted.

## Addendum, written after run 1 (output kept as `probe_run1_as_preregistered.out.txt`)
Run 1 used the hook formula exactly as printed (prefactor Q^{n(lambda)}). P1 failed for both dictionaries, but for a reason independent of D and C: with that prefactor sum_lambda f^lambda s_lambda is not 1 (it must be, tau(1)=1). The prefactor that gives sum f s = 1 is Q^{n(lambda')} (the paper's own next display writes q^{b(lambda)}, b = n(lambda')); the printed n(lambda) is a transcription slip or a content convention difference. The correction is fixed by the normalisation tau(1)=1 alone, not by matching D or C. Run 2 uses it; P1 to P4 are unchanged.
