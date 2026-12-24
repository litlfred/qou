# Preregistration: square naturality, symmetriser lift and mu = [k]! for the cabled stabilisation weight

Written before any proof attempt. Scope (a)/unconditional Lean; generic commutative ring; nothing wired; no Conditional row. Follows PR 13782 (`CableStabilisationWeightGeneral.lean`) and issue 13778.

## Statements to prove
(1) Square naturality, general k: with C = cabL g k k, `C * g(k+j) = g j * C` for j+2 <= k (the other direction of `cabL_nat`).
(2) Symmetriser lift: `C * Sym(b+k) = Sym(b) * C` (Sym as in `CableSymmetriser.lean`).
(3) Scalar: `Sym * Sym = [k]! * Sym` over the ring with the Hecke quadratic (the corpus has only existence of mu).
(4) Combination: `tr(y * S_A * C * S_B) = z^k q^(k(k-1)) [k]! tr(y * S_A)`.
(5) Word link: the descending Lean word `cabL g k k` equals the probe's `cable_word_k` word as a braid (ascending/descending identity for general k).

## Pass / fail
PASS per item: Lean theorem for every k, lean-direct exit 0, no sorry, no native_decide, standard axioms, negative control fails (exponent or factorial off by one at k=2). FAIL: report the exact missing lemma; no hypothesis added to force the statement. Items are independent; partial results are reported as such.

## Literature
Wenzl 1987 (symmetriser idempotent, S^2 = [k]! S), Aiston-Morton; k=2,3 hand proofs in the existing audit.
