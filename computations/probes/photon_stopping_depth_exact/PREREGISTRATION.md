# Preregistration: exact five-strand photon stopping depth over Q(q)

Committed before the probe first runs (2026-12-15). Bean qou-80x0. Owner card (photon / Bring /
gravity theme, option A): "compute the five-strand stopping depth exactly over Q(q)".

## Question

Let `H_5(q)` be the Iwahori–Hecke algebra of S_5 over the field Q(q), with T-basis `{T_w}`,
`T_s² = h T_s + 1`, `h = q − q⁻¹`. Let `F_k` be the Q(q)-span of products of at most `k`
generators from `σᵢ = T_{sᵢ}` (i = 1..4) and the vertices `σᵢσᵢ₊₁⁻¹` (i = 1..3); `F_0 = Q(q)·1`.
The photon `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹` has its terms in `F_1`, so `F_1` is the span of
those pieces. `L(5)` is the least `k` with `F_k = H_5(q)`.

The existing probe (`photon_jet_spectral/photon_stopping_depth_probe.py`) finds `L(5) = 6`
modulo two primes at one random q each. Full rank there certifies `F_6 = H_5` over Q(q);
non-fullness of `F_5` is only probabilistic.

## Method (exact, no floating point, no measured input, never reads q₀)

1. **Upper bound, `F_6 = H_5`.** Pick 120 words of length ≤ 6 that are independent at one point
   (modular search). Build their T-basis coefficient vectors exactly in Z[q, q⁻¹]. Then evaluate
   at an integer q₀ and compute the 120×120 determinant exactly over Z. A nonzero value is a
   nonzero specialisation of a maximal minor, so the 120 words are independent over Q(q).
2. **Lower bound, `F_5 ≠ H_5`.** Find nonzero functionals `φ ∈ Z[q, q⁻¹]^120` with
   `φ · v_w = 0` as Laurent polynomials for every word `w` of length ≤ 5. Find them by a
   polynomial ansatz solved exactly over Q; any route that finds them is acceptable, because
   step 3 is the proof.
3. **Exact verification.** Check `φ · v_w = 0` identically in Z[q, q⁻¹] for **all** words of
   length ≤ 5 (all 19,608 of them, with no basis selection). Check that the functionals are
   linearly independent over Q(q) (exact determinant of a minor at an integer point).
4. In the same way, record exact dim F_k over Q(q) for k = 0..6. Use independent-word lower
   bounds (exact determinants) and annihilator upper bounds (exact identities) wherever both
   close.

## Predictions

- **P1.** `F_6 = H_5(q)` over Q(q) (certificate in step 1).
- **P2.** `dim F_5 = 116` over Q(q): an annihilator of dimension 4 exists and is verified
  exactly. So `L(5) = 6 = ⌊25/4⌋` over Q(q), for generic q.
- **P3.** The generic dimensions are 1, 8, 29, 64, 98, 116, 120, as in the modular runs.

## Pass / fail

P2 passes only on exact verification over all length ≤ 5 words. If the ansatz finds no
annihilator up to Laurent degree 30, P2 is reported **undecided** (not refuted), with the
modular evidence beside it. Every result is reported, whatever it is.

## Scope

This is a statement about the generic Hecke algebra (q transcendental, Q(q) coefficients). At
specialisations (e.g. roots of unity) F_k can be smaller; those are out of scope.
