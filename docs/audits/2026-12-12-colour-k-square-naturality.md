# B2 colour general k: square naturality, symmetriser lift, symmetriser scalar, word link

Scope (a), unconditional Lean, generic commutative ring, nothing wired, no Conditional row. Preregistration `computations/probes/colour_k_square_naturality/PREREGISTRATION.md` (committed before the proof attempt). Follows PR 13782 and its audit `2026-12-12-colour-general-k-stabilisation.md`.

## Literature
Wenzl 1987/1988 (symmetriser idempotent), Aiston-Morton 1997 (keys `wenzl1987`, `wenzl1988`, `aiston-morton-1997` exist in `folio/references/`). Not re-derived beyond the Lean statements.

## Result
`QOU/MassTheory/MTower/CableSquareNaturality.lean`: lean-direct exit 0 (`-DautoImplicit=false -s 65536`), no sorry, no native_decide, no axiom declarations; `#print axioms` propext, Classical.choice, Quot.sound (word-link theorems: propext, Quot.sound).
1. Square naturality: `cabL_square : j+2 <= k -> cabL g k k * g(k+j) = g j * cabL g k k` (braid + far commutation only). The general-`l` version is false; the correct window is `j+2 <= l` with shift `n`.
2. Symmetriser lift: `sym_cabL_lift`: `C * Sym(m+k) = Sym(m) * C` (k = r+2).
3. Scalar: `sym_mul_self_scalar : Sym*Sym = symScalar q n • Sym`, with `symScalar q n = q^(C(n+1,2)) * prod_{i<n} [i+2]`. CORRECTION to the preregistered statement: the true scalar for this symmetriser is `q^(k(k-1)/2) [k]!`, not `[k]!` (k=2: (1+qg)^2 = (1+q^2)(1+qg), and 1+q^2 = q[2]). The preregistered form was false; no hypothesis was added, the statement was corrected, and the new k=2 hand check agrees. Consequence: the earlier shorthand "[k]!" in the PR 13768/13782 audits is, for this `Sym`, `q^(k(k-1)/2)[k]!` (the k=2,3 theorems there already carry the correct explicit `[2][3]`-type factors as proved; check any use that quoted `[k]!` as `S*S`).
4. Combination: `tr_sym_cabL_sym`: tr(y Sym C Sym') = symScalar * z^k q^(k(k-1)) tr(y Sym).
5. Word link: `probeWord_eq_cabL`, `probeWordRev_eq_cabL`, `probeNeg_mul_cabL`: the probe's `cable_word_k` word equals `cabL g k k` (both reading orders) and the negative word is a two-sided inverse.
Negative controls fail (j+1 window, exponent k^2, factorial off by one, balanced [2] without the q power); positive twins pass.

## Caveat
Checked against the restored olean snapshot plus scratch-built parents (CableCut ... CableStabilisationWeightGeneral), not a rebuilt import cone; the merge steward should rerun. No sidecar or KG node generated (no content block).
