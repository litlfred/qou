# Preregistration: can any energy that sees only the total spin j give the magic ladder?

Written 2026-12-23, before any run of `total_spin_probe.py`. Work items: the missing shell term
in production binding, the regime-switch item and `conj:magic-numbers-from-q`. No measured value
and no value of q enters. The integers 2, 8, 20, 28, 50, 82, 126 are the target being tested, not
an input to any energy.

## Setting

Shell N of the oscillator with spin 1/2 contains each j = 1/2, ..., N + 1/2 exactly once
(Sym^N(C^3) tensor C^2 restricted to SU(2)). So "depends only on the shell and the total spin"
means e(N, j) = w(N) + f(j), or an unrestricted F(N, j). The single ribbon (twist on J) is
f(j) = -t j(j+1). The question is whether ANY f works, not which one.

Criterion (weaker than the audits' seven-largest-gaps test, so an exclusion is stronger): there is
m > 0 such that the seven gaps at 2, 8, 20, 28, 50, 82, 126 are all >= m, and every other gap below
126 is < m.

## Hand argument found before the run

In the Mayer-Jensen filling, let x = max(f(1/2), f(3/2), f(5/2)). The gap at 40 is not magic, so
w(4) + f(9/2) < w(3) + x + m. The gap at 82 is magic, so w(5) + f(9/2) >= w(4) + x + m. Hence
w(5) - w(4) > w(4) - w(3). Equal or shrinking shell spacing is impossible for every f.

## Questions and predictions (fixed now)

- T1. w(N) = N, any f, Mayer-Jensen filling: infeasible (the hand argument).
- T2. w(N) = N, any f, ANY filling with the right counts, levels N <= 9: infeasible.
- T3. w arbitrary and increasing, any f, Mayer-Jensen filling: feasible.
- T4. The centroid family w(N) = N + t N(N+3)/2, any f, any t >= 0, Mayer-Jensen filling: no
  prediction. Report the infimum of t if feasible.
- T5. e = N + f(j) + a(l), any f and a: feasible, and only with a(5) > a(4).

Tool: z3 over exact rationals. Every outcome is reported. Nothing is wired.

## Second part: framing numbers

In the proved chamber of `prop:framing-spin-orbit-belt-scale` write the energy as a twist on J
with strength a*u and a twist on L with strength -b*u, so C = a*u and D = (a - b)*u.
- T6. Which integer pairs (a, b) with a <= 8 meet the chamber for some unit u > 0? Prediction:
  none with a <= 2, and only (3, 2) at a = 3.
- T7. With the unit u = ln q (one log-twist), q >= 43/39: none for any integers. Prediction holds.
These are exact statements about the chamber. No unit is proposed or searched for.

## Addendum 1 (after the first run; exploratory)

First run: T1 and T4 infeasible, T2 FEASIBLE (prediction wrong: a filling that is not
Mayer-Jensen), T3 and T5 INFEASIBLE (both predictions wrong). T6 and T7 as predicted.
Before trusting T3 and T5, controls: (c1) the checker must accept a point inside the proved
chamber with centroid; (c2) minimal unsat cores of T3 and T5, to be turned into hand proofs.

## Addendum 2 (written before its run)

Family: any shell energy w(N), pure orbit-spin double braiding, e = w(N) - c (2 l.s), no l(l+1)
term (D = 0). In ribbon language, twist on J with strength c and on L with strength -c.
- T8. Does some increasing w and c > 0 give the ladder (Mayer-Jensen filling)? No prediction.
- T9. With an added -D l(l+1), D/c = r: which r in [0, 1) are feasible for some w? r = 1 is the
  total-spin case, already infeasible. Report the end points.
Nothing is evaluated at q0.

## Addendum 3 (2026-12-23, second round; written before its run)

One-object family. The first-order u_q(3) oscillator (Raychev et al. 1998) gives the shell energy
and the orbital term from one deformation t: N + t(N(N+1) - l(l+1)). Add k whole double braidings
of L with S in the same unit: - k t (2 l.s), k a positive integer. So D = t, C = k t, D/C = 1/k,
and the spacing grows by 2t per shell. No free number except t.
- U1. For which k = 1..6 is some t > 0 feasible (Mayer-Jensen filling)? By `nilsson_window`,
  1/4 < 1/k < 4/5, so only k = 2 and 3 can be. Prediction: at least one of them is.
- U2. The exact t-interval for each feasible k. Prediction: ln q0 lies above it (the 2026-12-20
  round 2 found no strength C at t = ln q0). q0 is compared only after the interval is known.

Filling order. Only the counts 2, 8, 20, 28, 50, 82, 126 are imposed; levels N <= 8.
- V1. Total spin, any increasing w, f nonincreasing in j: feasible? No prediction.
- V2. The same with f nondecreasing in j. No prediction.
- V3. l.s and l(l+1) family, any increasing w: is D = C feasible? is D = 0? No prediction.

## Addendum 4 (written before its run)

Addendum 3 gave: U1 k = 2 and 3 only; U2 t in (1/36, 1/28) and (1/44, 1/36); V2 and V3 (D = 0)
infeasible for every filling; V1 and V3 (D = C) feasible, with fillings where shell 2 or 5 enters
before shell 1 is full.
- W1. V1 and V3a again with one input less than Mayer-Jensen: only that 2, 8, 20 are the first
  three oscillator shells. Prediction: infeasible.
- W2. The one-object family scored to the cut-offs 140, 168 and 184 (no other gap as large as the
  smallest magic one). No prediction.

## Addendum 5 (written before its run)

Addendum 4 gave: W1 WRONG, both feasible, with 0d5/2 filled before shell 1; W2: k = 3 keeps the
whole interval at every cut-off, k = 2 is cut to (1/36, 1/32) from 168 on.
- X1. V1 and V3a with 2, 8 and 20 all whole oscillator shells. Prediction: infeasible.
- X2. One-object shell energy N + t N(N+1), D = t, any C, any filling with the right counts, any
  t > 0. Queries: C <= t; C >= 4t; C = 2t outside [1/36, 1/28]; C = 3t outside [1/44, 1/36].
  Prediction: all infeasible, so the filling order is not an input for this family.
- X3. The family with exact q-numbers, Raychev et al.: [N] p^(N+1) - c [l][l+1]
  - k c ([j][j+1] - [l][l+1] - [1/2][3/2] - ((p - 1/p)^2/[2]) [l][l+1][1/2][3/2]),
  c = p(p - 1/p)/[2], for k = 2, 3 at p = q0, q0^(1/2), q0^(1/4), cut-offs 126, 140, 168, 184.
  Six scored points. WARNING, selection: q0^(1/4) = A (the Kauffman bracket variable, A^4 = q) is on
  this list because ln(q0)/4 = 0.02609 was seen to lie in the k = 3 window after the window was
  known. A pass is a lead, not evidence. Prediction: only (k = 3, q0^(1/4)) passes at all cut-offs.

# Addendum 6 (2026-12-23, third round, written before any run)

Question: which premises would give the level energy, the integer k, and the size of t/ω. No
measured value enters the first two probes. The last uses only the interval 1.10 < q < 1.12.

Energy: `ω N + b t N(N+1) - t l(l+1) - κ t (2 l.s)`, t > 0, κ real. Property: MagicGaps in the
Mayer-Jensen filling, as before.

- **Y1.** b = 1, κ real: the exact set of (κ, ω/t). Known before: at κ = 2 it is (28, 36), at
  κ = 3 it is (36, 44); 5/4 < κ < 4 is necessary. Prediction: one connected region and
  ω/t > 25 everywhere.
- **Y2.** b real as well: the infimum of ω/t. Prediction: no positive lower bound, because b can
  carry the shell spacing.
- **Y3.** The orbital and braiding terms in whole units T of ln q (whole ribbon twists on integer
  l), ω = 1, b = 1. By Y1 this needs a T < 1/25. Prediction: impossible for q > 1.10.
- **Y4.** Units T = r ln q with r = 1/n: list every (n, k), n = 1..12, k = 2, 3, for which the
  first-order interval holds for some q in (1.10, 1.12), and for all q in it. Purpose: to see
  whether the lead "a quarter twist with k = 3" is singled out. Prediction: it is not; (3, 2) also
  passes for some q.
- **Y5.** Pseudospin: the orbital part of (l, l+1/2) equals that of (l+n, l+n-1/2) exactly when
  n = k. Known by hand calculation before this note, so it is not a prediction.

A pass in Y4 is not evidence for a value of r or k. No result here selects k or r.
