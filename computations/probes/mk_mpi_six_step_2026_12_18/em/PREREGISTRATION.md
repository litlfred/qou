# PREREGISTRATION — q-side tests of the meson EM factor F(q) = 1 + log(1 + hbar_q), hbar_q = 1 - 1/q

Written 2026-12-18 BEFORE any evaluation. Repo read-only at /tmp/qou @57934ec33.
Rule: every test is an EXACT test (symbolic identity, or equality of exact rational Taylor
coefficients in eps = q - 1 to order 12, or an exact algebraic argument). No test uses a
measured number; no candidate is chosen by closeness to data. All outcomes are reported.

Notation: x := 1 + hbar_q = 2 - 1/q = (2q-1)/q. Unbalanced [n] = (q^n - 1)/(q - 1);
balanced [n]_bal = (q^n - q^-n)/(q - q^-1).

| id | candidate natural object | exact test | "natural" if |
|---|---|---|---|
| A | log of a quantum-dimension ratio (repo 7b, re-check) | can x = c q^k * prod [a_i] / prod [b_j] (balanced or unbalanced)? root test: x vanishes at q = 1/2, [n] vanish only at roots of unity | identity exists |
| B | Li_1 (first polylog) | log x == Li_1(y) with y = (q-1)/(2q-1) symbolically; then ask whether y is a corpus/standard object | identity holds AND y is a named object |
| C | q-logarithm L_q(z) = sum_{n>=1} z^n/[n] (unbalanced and balanced), the q-analogue of -log(1-z) | jets in eps of log x vs -L_q(-hbar), L_q(hbar/(1+hbar)), with both [n] conventions, to O(eps^12) | jets agree exactly to all computed orders |
| D | dilogarithm jet: Li_2(z)/z, (Li_2(z) - Li_2(-z))/(2z), z = hbar, and d/dz Li_2 | jet of F vs 1 + (each) to O(eps^12) | exact agreement |
| E | Morier-Genoud–Ovsienko q-deformed rationals [r]_q, r = a/b with |a|<=12, 1<=b<=6, with q or 1/q | does x == q^k [r]_q (k in -4..4) as rational functions | any exact hit |
| F | Jackson q-logarithm J(t) = int^{Jackson}_1^t ds/s on the lattice q^Z | J(q^n) closed form; is x or log x a J-value at a natural point | identity |
| G | Tsallis / Box–Cox deformed log ln_k(t) = (t^{1-k} - 1)/(1-k) | check hbar_q == ln_2(q); whether log(1+hbar) is itself a deformed log at a natural point | identity |
| H | Mahler measure of an integer/q-polynomial | is log x the Mahler measure of a natural polynomial (Jensen) | non-trivial identity (not merely log|lead coeff ratio|) |
| I | proper-time / Schwinger interval reading: 1 + log x = int_{1/e}^{x} dt/t | symbolic check; and whether standard regulated self-energies produce constant exactly "1" with log of an endpoint (compare literature constants, structural only) | constant and log argument both standard |
| J | q-exponential / q-Pochhammer: x == (a; p)_n or ratio of such with a, p in {q, 1/q, -1, -q, ...}, n <= 3 | exhaustive small search, exact | hit with a, p natural (not a = p - 1 tautology) |

Decision rule (fixed now): an object counts as "natural" only if the identity is exact AND its
argument/parameters are fixed without reference to the meson residual. Jet agreement to 2nd
order only (the part the corpus matched) is reported but does NOT count.
