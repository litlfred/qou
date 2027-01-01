import { definition } from "../../schema/builders";

export default definition({
  label: "def:quartet-cell-term",
  renamedFrom: ["conj:quartet-cell-term"],
  title: "The quartet cell term: half the bond energy of a complete quartet",
  lean: { ref: "qou:QOU.Nuclear.QuartetK4Share.QuartetCellTerm" },
  uses: ["prop:quartet-weight-not-port-share"],
  tags: ["nuclear-binding", "wigner-quartet"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a choice of the model becomes a definition, and the accuracy rows that rest on it are Selected (rule of 2026-12-10). Kind conjecture -> definition; no number changed. Whether the closed loops of `conj:quartet-bonds-close-loop` produce such a term stays a conjecture there. The Lean class holds only 2 w_4 = (4 + 2w) b; the count n_q is not in it. That the term equals the step from share 1/2 to share 1 on the six bonds is `cell_eq_k4_increment`. Bean qou-h1e0. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-density/`." },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Tracked by bean qou-h1e0: what proves, refutes or supersedes this conjecture. Probe computations/probes/quartet_count_shape/ (PREREGISTRATION-quartet-weight.md, commit 67daac2207, NOT blind: the level was seen before the candidate was written). Audit docs/audits/2026-12-18-quartet-k4-share.md.",
    },
  ],
});
