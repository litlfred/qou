# B2 colour: general-k cabled stabilisation weight (core theorem)

Scope (a), unconditional theorem, nothing wired, no Conditional row. Preregistration: `computations/probes/colour_general_k_stabilisation/PREREGISTRATION.md`. Follows PR 13768 (audit `2026-12-12-colour-k2-stabilisation-weight.md`).

## Literature
Wenzl 1987, Aiston–Morton, Turaev cabling, as in the k=2 audit. No new literature claim.

## Result
`QOU/MassTheory/MTower/CableStabilisationWeightGeneral.lean` (generic commutative ring, no reals, no fractions). For the k-layer cable word `cabL g n l = Π_{j<n} (g(j+l-1)…g j)` and `Z` absorbing `n'` generators as `q`:
`tr(Z · cabL g (n'+1) l) = z^l q^(l n') tr Z`; at l = n'+1 = k this is `z^k q^(k(k-1)) tr Z`. Inverse word: `zinv^l qi^(l n')` (via the swap of the tower). Recovers the k=2 (z²q²) and k=3 (z³q⁶) theorems by `simpa`. Corollary with the corpus symmetriser `Sym`: `tr(y·Sym·C_k) = z^k q^(k(k-1)) tr(y·Sym)` for k ≥ 2.

lean-direct exit 0 (`-DautoImplicit=false -s 65536`), no sorry, no native_decide, no axiom declarations; `#print axioms`: propext, Classical.choice, Quot.sound. Negative controls fail: q² → q¹ at k=2, exponent l·n' → l·n'+1. Checked against restored oleans plus a scratch-built parent, not a rebuilt cone; the merge steward should rerun.

## Not proved (preregistered PASS only partly met)
The full form `tr(y·S_A·C_k·S_B) = z^k q^(k(k-1)) [k]! tr(y·S_A)` needs three lemmas not yet proved for general k: (1) square naturality `C·g_{k+j} = g_j·C`, (2) its lift to `Sym`, (3) the scalar μ in `S·S = μ S` equal to `[k]!` (the corpus gives only existence of μ). The formal link between the descending Lean word and the probe's `cable_word_k` is also still argued, not formalised (the ascending=descending identity is proved for k=3 in K3Neg).
