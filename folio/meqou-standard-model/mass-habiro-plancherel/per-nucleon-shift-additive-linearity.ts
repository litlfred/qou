import { proposition } from "../../schema/builders";

/**
 * Per-nucleon additivity of the pole order of the atom-word Markov trace.
 *
 * The trace factorises over nucleons and bonds (AtomTraceFactorisation.
 * tr_atomWord); an additive valuation turns the product into a sum
 * (AtomTracePoleOrder.v_tr_atomWord_canonical). In convention D the five
 * factor orders at q = 0 are -9, -9 (nucleons; NucleonWordTraceClosedForm)
 * and 3, -5, -1 (pp, pn, nn bonds; AtomTracePoleOrder.bond_*_conventionD).
 * AtomTracePoleOrderCleared proves the cleared identity, so both pole orders
 * (12Z + 20N + 14 at u = 0 and 3Z + N - 1 at the roots of u^4 + 1) are Lean.
 */
export default proposition({
  label: "prop:per-nucleon-shift-additive-linearity",
  renamedFrom: ["conj:per-nucleon-shift-additive-linearity"],
  proofs: ["prf:per-nucleon-shift-additive-linearity"],
  lean: { ref: "qou:QOU.Mass.AtomTracePoleOrderCleared.per_nucleon_shift_additive_linearity" },
  title:
    "Per-nucleon additivity of the pole order of the atom trace: $12Z + 20N + 14$ in $u$",
  uses: ["prop:alpha-shift-torus-knot"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Proved and restated as a proposition (bean qou-ihlj). Owner card tap 19:34:20Z 2026-12-15, verbatim option \"Proposition, 12Z+20N+14\" on \"Restate the per-nucleon pole-order conjecture how?\" (thread \"Prove the nuclear pole-order pullbacks\"). The former closed form 18Z + 21N + 1 was computed on a word and a Markov parameter that have since been replaced; under the production word and convention D it fails already at the deuteron (46, not 40). It and its two tables are in fsh-guts. Lean: QOU.Mass.AtomTracePoleOrder (v_tr_atomWord, v_tr_atomWord_canonical, the per-nucleon increments and the convention-D bond factors), with the nucleon closed forms of QOU.Mass.NucleonWordTraceClosedForm." },
    { kind: "status", date: "2026-12-23", body: "Both pole orders are now proved in Lean for every Z, N >= 1 (work item qou-p0l3). Owner card tap 07:08:35Z 2026-12-23, verbatim option \"Open the full PR\" on \"Open the math PR that makes the atom-trace pole orders fully Lean-proved?\" (thread \"Drain the stability backlog chores\"). lean.ref moved from QOU.MassTheory.AtomTracePoleOrder (affine order only; factor orders read off in prose) to QOU.MassTheory.AtomTracePoleOrderCleared (atomTrace_cleared, tr_atomWord_cleared, atomNumerator_at_zero, atomNumerator_at_i, atomNumerator_ne_zero). The statement gains the second law, pole order 3Z + N - 1 at each root of u^4 + 1, which QOU/Nuclear/DFrameClosedFormExponents.lean had read off four atoms as A + 2Z - 1." },
    { kind: "status", date: "2026-12-25", body: "lean.ref now names one theorem, QOU.Mass.AtomTracePoleOrderCleared.per_nucleon_shift_additive_linearity, which bundles the valuation law (v_tr_atomWord_canonical with d_pp = 0, d_nn = -h), the cleared identity (tr_atomWord_cleared) and the two non-vanishing facts (atomNumerator_ne_zero). Statement unchanged. Owner card tap 15:57:55Z 2026-12-25, verbatim option \"Admit 4 defs, add 1 theorem\" on \"Settle the last 5 findings behind #13447 how?\" (thread \"QOU beans/PRs merge management\")." },
  ],
  tags: [
    "atomic-markov-trace",
    "pole-order",
    "per-nucleon-decomposition",
    "additive-linearity",
    "canonical-pppnnn-ordering",
    "valuation",
  ],
});
