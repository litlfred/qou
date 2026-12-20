# Preregistration: Pauli witnesses in characters (N26 family 1)

Date: 2026-12-19, written before the probe first runs. Owner card 2026-12-19 03:20Z, "Restate 1 and 3, retire 2".

## Object

The hecke-engine nucleus element (crates/hecke-engine/src/main.rs, `build_nucleus_pauli`) is the product
E(Z,N) = prod_{k=1}^{A-1} prod_{i<k} (sigma_i + d_{ik}), with strand types p^Z n^N and
d = 0 (pp), -h (nn), -h/2 (pn), h = q - q^{-1}.

The one-dimensional characters chi_(A) (sigma -> q) and chi_(1^A) (sigma -> -q^{-1}) are algebra maps, so
on the unprojected element they factor over the crossings.

## Prediction (fixed before running)

P1. chi_(A)(E) = q^{C(Z,2)} q^{-C(N,2)} ((q+q^{-1})/2)^{ZN}.
P2. chi_(1^A)(E) = (-1)^{C(A,2)} q^{-C(Z,2)} q^{C(N,2)} ((q+q^{-1})/2)^{ZN}.
P3. Their ratio is (-1)^{C(A,2)} q^{2(C(N,2)-C(Z,2))}; for Z = N it is +-1 exactly.
P4. The recorded witness values F_Pauli(4He) ~ 0.812, F(8Be) ~ 0.368, F(12C) ~ 0.129 are NOT this ratio;
    they come from the I8 + I9 projection, which does not commute with chi_(A) (chi_(A)(sigma_i sigma_{i+1}) = q^2,
    while the absorbed single-generator term has q).

## Test

Exact sympy: build E(Z,N) for A <= 6 by explicit Hecke reduction on reduced words, evaluate both characters
term by term (sum c_w q^{l(w)}, sum c_w (-q^{-1})^{l(w)}), compare with P1-P2 symbolically. Then evaluate P3
at the proton q0 for the 24 Lean witness nuclei and list it beside the recorded stripped value.

Pass: P1-P3 hold identically for every A <= 6 tested. Fail: any mismatch, reported as is.
No measured value enters the identity; q0 enters only the comparison table.
