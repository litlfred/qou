# One spin 1/2 strand near one loop: rules written before the runs (2026-12-29)

Wilson fermions, `r = 1`, `E(b) = -log Z(b)` per time step or per site, free photon of strength `t`. Notation of `docs/audits/2026-12-29-fine-structure-spin-half-negative-mass.md`.

- L1 (stability). Claim: `log|det M(A)| - log|det M(0)| <= C Σ_p F_p(A)^2` with one `C` for all boxes and all `|m| <= 1/2`. Periodic boxes in 2, 3, 4 dimensions, random and smooth fields of many sizes. Report the largest ratio per box and mass. Refuted if it keeps growing with the box.
- L2 (filled sea is neutral). Claim: for every spatial field the filled state of `τ > 1` has exactly half filling at every site.
- L3 (one slice). Claim: `log <f|S(A)^{-1}|f> + log λ(0)`, averaged over `A` and `-A`, is at most `C Σ_l A_l^2` in every box and for `|m| <= 1/2`, `f` the filled state at `A = 0`, `λ` its eigenvalue. Refuted if the ratio keeps growing with the box.
- L4 (upper side, exact). Two dimensions, open space: `-log(λ_t/λ_0) <= (t/2) <q G q>_f`. One violation refutes it.

No measured value enters. Passing proves nothing in general.

Added after L1 to L4, before their own runs:

- L5 (stability around a background). `½[log|det M(b+A)| + log|det M(b-A)|] - log|det M(b)| <= C Σ_p F_p(A)^2`, `b` a long wave of moderate strength, `m` with a gap at `b`. Refuted if the ratio keeps growing with the box.
- L6 (the comparison itself). Three dimensions, periodic boxes 4^3 and 6^3, sampled: `δ(b) = [E_t(b) - E_t(0)] - [E_0(b) - E_0(0)]`, `b` one wave, `m` = 0.3, 0, -0.3. Claim: `|δ| <= C t V` with `C` not growing with the box. Photon without constant modes except a uniform angle along time.
- L7 (added after an independent check, before its run). For `m > -1`: `|det M(A)| <= Π_s det M(A_s)^{1/N}`, `A_s` the field that repeats slice `s` at all times with nothing on the time links, and `|det M(A)| <= det M(0)`. Random fields of all sizes, 2 and 3 dimensions, `m` from -0.95 to 0.5, odd and even sides. One violation refutes it.
