# Pre-registration: does the matrix-test minimizer jump inside the confinement window? (route R8, step 2)

Written 2026-11-29, before any computation, at the owner's "Go" on option (2).

**Object.** For q = 1 + t on a grid, compute the pass set of the reading-2 matrix test, restricted to the
states that could undercut the minimizer at q0:
- family k_i >= 1: states of cost <= 34 (q0 minimizer (3,3,3;2,2), cost 34);
- family k_i in 0..6: states of cost <= 16 (q0 minimizer (0,0,0;2,2), cost 16).

828 states in total. Grid: t = t0 * r, r = 0.10, 0.15, ..., 3.25 (64 points), each t rounded to a dyadic with
16 fractional bits. Verdicts are exact: PD by the signs of the leading principal minors (fraction-free
elimination), and the alone conditions by exact scalar polynomials.

**Predictions.**
- P9a: at the grid point nearest t0, the minimizers are (3,3,3;2,2) and (0,0,0;2,2) (consistency).
- P9b: if no cheaper state passes at any grid point where the q0 minimizer passes, the minimizer is
  constant on the grid. That is a scope-(a) negative: the minimizer carries no q-information at this resolution.
- P9c: if a cheaper state starts passing at some grid point, bisect that edge exactly. The point q* is then
  a derived candidate. It is compared with q0 only afterwards, in a marked comparison.

**Limitations stated in advance.** A pass interval narrower than the grid spacing (0.05*t0) can be missed. No
experimental value is used. q0 is the 50-digit pin, used only to set the grid scale.
