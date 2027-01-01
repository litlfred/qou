import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:per-braid-mass-tower",
  title:
    "Per-braid mass tower",
  tags: [
    "mass-tower",
    "per-braid",
    "sub-braid",
    "markov-trace",
    "schur-weyl",
    "JSJ",
    "phi-q",
    "wedderburn",
  ],
  uses: [
    "meqou-geometry-and-mass:prop:graded-quantum-torus-adjacent-level-lifts",
    "meqou-foundations:rem:markov-moves-brane-tower",
    "prop:pieri-photon-shift",
  ],
  cites: ["jones1985", "wenzl1988", "kassel1995"],
  computation: {
    engine: "python",
    script: "computations/per_braid_tower.py",
    witness: "docs/audits/2026-05-01-per-braid-tower.witness.json",
    status: "verified",
  },
  lean: { ref: "qou:QOU.BraidKnot.perBraidMassTower" },
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "Owner, 2026-11-30: \"be honest in paper. if needs to be a conj. make it so\"; the lead applied option 1 of the F9 card (demote conj:descended-level-zero, audit its users one level down). Was conj:per-braid-mass-tower. CONJECTURE: the Lean `perBraidMassTower` returns the class field `mass_factorisation`, the self-assuming projection shape of qou-lean-rules §3b-cond item 5, so the decomposition is assumed, not derived. It rests on prop:pentagon-uv-commutation, and its descended-at-level-0 clause is conj:descended-level-zero. The pair weight $z^2$ is the disconnected moment (see ident:mass-endomorphism-tower). Its own user ident:lepton-bring-surface-h3-3channel (two levels down) is NOT changed in this pass; it is listed as a follow-up." },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** The " +
        "`PerBraidMassTower` class types `trM`, `phiQ`, `mark_z` and `mass` " +
        "over `ℝ`. Two constructs force it and neither has a generic-`CommRing` " +
        "form: the absolute values $|\\mathrm{tr}_M(\\xi)|$ in every summand " +
        "(an order-theoretic operation) and the quantum dilogarithm $\\Phi_q$ " +
        "(transcendental). The tower is a " +
        "statement about evaluated MeV masses, so it sits on the archimedean " +
        "side of the wall by construction.",
    },
    {
      kind: "note",
      date: "2026-08-09",
      body:
        "**Corrected: the third reason was convention C.** This note previously " +
        "listed a *third* construct forcing `ℝ` — the Markov weight " +
        "$z = 1/(q^{1/2} + q^{-1/2})$, \"a real square root\". That is the " +
        "excised convention C. Production is **convention D**, " +
        "$z = q^{3}/(q^{2}+1)$, which is a rational function of $q$ and needs " +
        "no square root: it does not leave $\\mathbb{Q}(q)$, let alone force " +
        "the archimedean side. " +
        "[`markov-trace-frobenius-selection-proof`](#prf:markov-trace-frobenius-selection) " +
        "already made exactly this correction for its own base ring (\"the older " +
        "$\\mathbb{Q}(q^{1/2})$ hypothesis was an artefact of convention C\"); " +
        "this note is the same correction, propagated. " +
        "The conclusion is unchanged — the class still needs `ℝ`, for two " +
        "reasons rather than three — so no Lean signature moves.",
    },
  ],
});
