# Preregistration: where is chirality (mirror-odd content) missing? (2026-12-05)

Written before running `chirality_audit_probe.py`. Exact sympy over Q(q). No measured value enters.
Nothing wired. Scope (a).

## Setting
H_3(q) with sigma^2 = h sigma + 1, h = q - 1/q, Ocneanu trace tr(1)=1, tr(sigma_i)=z,
tr(x sigma_2)=z tr(x) for x in H_2. Markov-invariant normalisation
f(beta) = tr(beta) (a/b)^(-e/2) (a b)^(-(n-1)/2), a = z, b = z - h, e = exponent sum, n = 3.
Mirror: sigma_i -> sigma_i^{-1} (e -> -e), same algebra, same trace parameter z.
Trace parameters: z_D = q^3/(q^2+1) (convention D, canonical), z_S = 1/(q^(1/2)+q^(-1/2)) (bar-symmetric control,
written with u = q^(1/2)).
Words: trefoil sigma0^3 sigma1; Hopf sigma0^2 sigma1; electron sigma0 sigma1 sigma0; figure-eight (sigma0 sigma1^-1)^2;
Borromean V^3 = (sigma0 sigma1^-1)^3.

## Predictions
P1. At the bar-symmetric z_S, the amphichiral words (figure-eight, Borromean) have f(mirror) = f exactly, and the chiral
    words (trefoil, Hopf, electron) have f(mirror) != f.
P2. At z_D, the same amphichiral words have f(mirror) != f (the trace parameter is not bar-symmetric: z_D(1/q) = q^-4 z_D(q)),
    so a chirality-blind word becomes mirror-odd under the canonical trace.
P3. For every word, f(beta) - f(mirror beta) vanishes at q = 1 (h = 0). So a mirror-odd term cannot change any classical
    (q = 1) value. Consequence for Q_beta: of the x2.236 gap, the x2.041 classical part is out of reach of chirality.
P4. Exchanging the Hecke letters sigma <-> sigma^-1 at the level of the exponent sum gives f(mirror)/f = (b/a)^e at fixed
    word shape for pure-power words: check the trefoil.

## Falsifiers
P1 false if any amphichiral word differs at z_S or any chiral word is equal. P2 false if all amphichiral words are equal at z_D.
P3 false if any difference is nonzero at q = 1. Report negatives as found.

## Outcome (appended after the run; predictions above not edited)
P1 held. P3 held. **P2 FALSIFIED**: the amphichiral words (figure-eight, Borromean V^3) stay mirror-equal at z_D, exactly.
So z_D being non-bar-symmetric does not make a link invariant of an amphichiral word mirror-odd. P4 (trefoil ratio) is not
the simple (b/a)^e form: f(mirror)/f = -u^20 (u^12 - u^8 - 1)/(u^12 + u^4 - 1), u = q^(1/2); recorded, prediction P4 not held.
Also: Hopf s0^2 s1 and electron s0 s1 s0 give identical values (same closure), both mirror-odd.
