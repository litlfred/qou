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

## Amendment 1 (09:55Z, before computing): the slope question via q-degrees

Status at the time of writing (q = 2): no recursion of order ≤ 8 for p, n (K = 210) or for any of a–f (K = 247).
At ~k⁴ per colour, K ≈ 1000 is out of reach. The slope question is therefore also attacked through the q-degree.

- Theorem cited, not proved here: Garoufalidis, "The degree of a q-holonomic sequence is a quadratic
  quasi-polynomial" (Electron. J. Combin. 18(2), 2011). For any q-holonomic J_k, δ_max(k) and δ_min(k)
  (the max and min q-degree of the Laurent polynomial J_k) are quadratic quasi-polynomials for k ≫ 0, and
  their leading coefficients are slopes of the Newton polygon of every recursion.
- Computation: the exact coefficients of J_k(q) mod P₂ = 998244353 (an NTT prime) by a length-N inverse DFT
  of the values at q = g·ω^j (N a power of 2 above the span, g generic). The true exponents are recovered
  from the ratio of the transforms at g and 2g.
- Readout: δ_max and δ_min for k = 1..K₂, for a–f, p, n and the controls. The quadratic quasi-polynomial
  (period 1 or 2) is IDENTIFIED from early k and VERIFIED on all later k; this is exact, not a fit. Its
  map to the recursion slopes is calibrated on the controls first (trefoil {6, 0}, Hopf {4, 0}).
- Verdict "second slope c ≠ 0 shown" only if a nonzero quadratic coefficient is verified exactly on held-out
  k AND the calibration on the controls agrees.
