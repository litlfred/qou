# F10n pre-registration: minimal q-holonomic recursions of the nucleon coloured Jones (F12f H7, route (a))

Lead task 2026-12-01 ~09:38Z (owner: "work all tractable"). Committed before any guess on the new data.

## Engine (validated before use)

`f10n_jk_engine.c`: the F12f recoupling multisum (`f12f_jones_modp.py`) compiled in C with OpenMP. It works
over GF(P) with P = 1073741789 (< 2³⁰, so no 64-bit overflow) and exact integer arithmetic only (no floating
point). The (σ₀σ₁⁻¹)³ prefix shared by all 6 lift words is formed once per channel m. Validation: identical to the
Python engine for k = 1..12 on all 6 lift words and on the controls trefoil (σ₀³σ₁), Hopf (σ₀²σ₁) and T # T (σ₀³σ₁³).
Cost ~ k⁴ per colour (1.9 s at k = 200 on 4 cores).

## What is computed

J_k for the lift words a–f (`f12f_jk_table.WORDS`), with p = (a+b+c+d)/4 and n = (b+d+e+f)/4, for k = 1..K, K ≈ 400
(more if time allows). Two independent evaluations: q = 2 mod P, and q = 3 mod a second prime P₂ < 2³⁰.

## Acceptance rule (unchanged from F12f, fixed now)

A recursion Σ_{j≤r} a_j(z) y_{k+j} = 0 (a_j ∈ GF(P)[z], deg ≤ D, z = q^k) is accepted only if:
- (i) its nullity is 1;
- (ii) the system is over-determined by ≥ 10 held-out rows;
- (iii) the same (r, D) is found at the second (q, P).

Minimality is the first (r, then D) found in the guesser's order. If none is found for r ≤ r_max within K, the
result is a LOWER BOUND: no recursion with (r+1)(D+1) ≤ K − r − 10. Slopes come from the Newton polygon at z = ∞
(and z = 0). The question "second slope c ≠ 0" is answered only from an accepted recursion.

Controls first: trefoil (order 2, slopes {6, 0}), Hopf (order 2), T # T (order 3, z-degree 34). An engine or
guesser that fails a control voids the nucleon result.

## Anti-fit

Nothing is fitted: the guesser solves an exact linear system, and acceptance is by held-out rows and a second
prime. No physical comparison is made in this front.
