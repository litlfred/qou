import { definition } from "../../schema/builders";

export default definition({
  label: "def:qbeta-d-frame-ck-ladder",
  defines: ["qbeta-d-frame-ck-ladder"],
  title:
    "$\\mathfrak{Q}_\\beta$ product ladder at the canonical Markov parameter $z = q^3/(q^2+1)$",
  lean: {
    ref: "qou:QOU.QBeta.DFrameCkLadder.sixRungs",
    validation: "not_checked",
  },
  uses: [],
  cites: [],
  tags: [
    "precision-ladder",
    "markov-trace",
    "convention-d",
    "q-beta",
  ],
  computation: {
    engine: "python",
    script: "computations/probes/qbeta_d_frame_ck_ladder_exact_probe.py",
    witness: "computations/probes/qbeta-d-frame-ck-ladder-exact.witness.json",
    status: "experimental",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-19",
      body:
        "Added on the owner's card answer of 2026-12-19 (\"Add both\", bean `qou-t3ck`). " +
        "The rungs are exact elements of $\\mathbb{Z}[1/6]$. $c_1$ to $c_6$ are proved over any " +
        "commutative ring by `QOU.QBeta.DFrameCkLadder.ladder_six_rungs` " +
        "(lean/QOU/Nuclear/DFrameCkLadderExact.lean, sorry-free); $c_7$ and $c_8$ come from the exact " +
        "rational expansion in the probe (16/16). The ladder inherits the conditional status of the " +
        "scored $\\mathfrak{Q}_\\beta$ row (hypotheses C2 to C3 of `QOU.QBeta.DecayConjectures`). " +
        "It reproduces the dashboard value $0.349878974933$ MeV; the $-55.3\\,\\%$ miss is unchanged. " +
        "Audit: docs/audits/2026-12-04-qbeta-d-frame-ck-ladder-exact.md (bean `qou-cds1`).",
    },
  ],
});
