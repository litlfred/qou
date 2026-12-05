# m_K/m_π strand route, round 2: γγ words and any-word traces (2026-12-05)

Bean `qou-mk34`. Follows the clasp-word strands result in
[`2026-12-05-mk-mpi-fusion-and-gmor-routes.md`](2026-12-05-mk-mpi-fusion-and-gmor-routes.md) §3,
and runs the route the outside card "Which strand route next?" recommended: other K/π
words via the γγ rule, or a mass functional that is not a trace. Pre-registered in
[`computations/probes/mk_mpi_strand_words/PREREGISTRATION.md`](../../computations/probes/mk_mpi_strand_words/PREREGISTRATION.md)
before anything was computed.

**Verdict: the row stays Selected.** The word side of the strands route is now closed for
the convention-D trace on every word pair, and empty for the γγ rule.

## Literature

Gavrilik's q-deformed mass relations (`gavrilik2001`, §6 eq. (20)) are linear relations
among `m_π²`, `m_η₈²` and `m_K²` with `q`-integer coefficients. None is a kaon-to-pion ratio
and none gives `[3]_q[4]_q`. Jones's `V_L(1) = (−2)^{c−1}` is the classical fact behind §2.

## 1. Other K/π words via the γγ rule: there are none

The named choice N26 (`def:categorical-meson`, audit
[`2026-12-01-gluon-meson-selection.md`](2026-12-01-gluon-meson-selection.md)) forces the
meson word to the Hopf class `σ₀^{±2}`: a quark and an antiquark give a closure with two
linked components, and the Hopf link is the least-crossing such link. Flavour does not enter
the criterion, so **the pion and the kaon carry the same word.** Any function of the word
gives the ratio 1 (same chirality), or for the convention-D trace `q^{±2}` (mirror pair:
`T_D(σ₀^{±2}) = (q²+1)(q⁴+1)/q^{2}` or `/q^{4}`). Neither is `[3]_q[4]_q`. The γγ rule
cannot supply a second word without dropping N26, which is the owner's ruling.

## 2. Any pair of words with the convention-D trace: excluded, scope (b)

At `q = 1`, `H_n(q)` becomes `ℚ[S_n]` and each braid word becomes its permutation `w`. The
convention-D trace `Σ_{λ ≤ 2 rows} [λ₁−λ₂+1]_q χ_λ` then equals the Schur–Weyl character of
`(ℂ²)^{⊗n}`, which is `2^{c(w)}`. Checked on every class of `S₃` and `S₄` (probe; Lean
`jonesD_classical_S3/S4`). So for **any** K word and π word, `T_K(1)/T_π(1)` is `±2^m`,
including any Markov normalisation by powers of `[2]_q` or `z_D`, while `[3]_1[4]_1 = 12`.

Lean `QOU.EightfoldWay.MesonJonesTraceUnitRatio.trace_reading_ne_p34`: if the kaon and pion
readings take the values `±2^a`, `±2^b` at `q = 1`, then `q^k N ≠ q⁵[3]_q[4]_q · D` for every
`k`. Applied to `N²`, `D²` it covers the square; swapping covers the inverse; `√12` is
irrational. Invariant: the `q = 1` value `±2^m` against 12. This generalises the clasp-word
result (#11726) and `MesonRatioSelectionStatus.unit_ratio_reading_ne_p34` from specific words
to all words.

## 3. Non-trace functionals of the word

Any function of the word's image in `H_n(q)` that specialises at `q = 1` (block determinants,
eigenvalues, norms) is a function of the permutation there. With one meson word (§1) it gives
equal values. The only functionals that see more are the `q`-derivatives, such as the energy
`U = −q d/dq log T`. At `q = 1` these are integer combinations of writhe and linking number
(Murakami), so a ratio of 12 would need a chosen word pair, which §1 says the corpus does not
have.

## What is left

The flavour difference between K and π is not on the word. It can only enter through the
module, that is, a channel or label assignment. The channel route (#9477: four coloured
isotypes of classical dimension 12 all have `dim_q = [3][4]`) and the fusion route (#11726) are
both choices. So the open question in `qou-mk34` is now exactly: **derive which module the
kaon and the pion carry**, or derive `μ_s/μ_d` independently (GMOR iff). Not excluded: a
non-trace functional with an independently defined module.

## Files

- `folio/quantum-observable-universe/lean/QOU/EightfoldWay/MesonJonesTraceUnitRatio.lean`
  (lean-direct exit 0, sorry-free; `#print axioms`: `propext`, `Classical.choice`, `Quot.sound`).
- `computations/probes/mk_mpi_strand_words/jones_trace_q1_power_of_two_probe.py` and `.out.txt`
  (exact integer and sympy arithmetic, no floats).
