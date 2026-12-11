# Preregistration: bulk and surface energy of the Temperley-Lieb chain at q0

Written 2026-12-03, committed before the probe runs. Survey context:
project file `discrete-analogs/survey.md`, lead 1. Owner chose to pursue it.

## Object
H_n = -sum_{i=1}^{n-1} e_i on V^{tensor n}, V two-dimensional, e_i the
Temperley-Lieb generator with e_i^2 = [2]_q e_i, [2]_q = q + q^-1, at the
proton pin q0 = 1.10997858275138... (`qou_substrate.constants.Q_50_DIGIT_STR`).
The corpus proves -2 sum e_i is the open U_q(sl2) XXZ chain with
Delta = cosh(lambda) > 1, lambda = ln q0 (`tl-is-the-xxz-chain`,
`prop:aether-massive-regime`). E_0(n) is the lowest eigenvalue of H_n.

Method: lowest eigenvalue in the TL standard module with 0 through-lines
(n even) or 1 (n odd), dimension at most 132 at n = 12; cross-checked against
the full 2^n space for n <= 8. mpmath at 40 digits, no float.

## Expectations (stated before running)
E1. The full-space ground state lies in the lowest-through-line module for
    every n tested.
E2. Bulk: E_0(n) - E_0(n-1) (same parity, halved step) approaches
    f_bulk = -2 sinh(lambda) [1/2 + 2 sum_{m>=1} 1/(1 + e^{2 m lambda})],
    the des Cloizeaux-Gaudin / Baxter XXZ value rewritten through the corpus
    identity. q -> 1 limit is -2 ln 2. Because the gap is about 1e-21
    (corpus remark), finite-size corrections are critical-like (power law in
    1/n), not exponential, so agreement at n = 12 is expected only to about
    1e-2 relative, improving with n.
E3. Surface: f_surf = lim (E_0(n) - n f_bulk) exists; I expect it positive
    (cutting the chain costs energy). I do not have the closed form in hand
    and will not claim a match to one.
E4. Binding test (named choice: a nucleus with A nucleons is 3A strands,
    nuclear energy = E_0 of the joined chain, binding = A E_0(3) - E_0(3A)).
    Since E_0(n) ~ n f_bulk + f_surf, binding ~ (A - 1) f_surf, so
    B(2H) : B(3H) : B(4He) ~ 1 : 2 : 3, against AME 1 : 3.82 : 12.74.
    Expected verdict: scope-(a) negative for light nuclei. B/A saturates at
    f_surf for large A (qualitative only). No measured value enters anything
    but this final comparison; no energy unit is set.

A result against E1-E4 is reported as found.
