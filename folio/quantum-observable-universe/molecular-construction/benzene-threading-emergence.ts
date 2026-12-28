import { proposition } from "../../schema/builders";

/**
 * The threading link T(2,6) lies below three separate pairs and below chains
 * of up to five bonds; Kekulé and Dewar arrangements tie.
 */
export default proposition({
  label: "prop:benzene-threading-emergence",
  proofs: ["prf:benzene-threading-emergence"],
  renamedFrom: ["conj:benzene-threading-emergence"],
  lean: {
    ref: "qou:QOU.Molecular.SelectionStatements.benzene_ring_below_pairs",
    validation: "not_checked",
  },
  title: "The threading link $T(2,6)$ lies below three separate pairs",
  uses: ["def:benzene-molecular-braid"],
  tags: [
    "benzene",
    "threading-link",
    "delocalization",
    "LP-dual",
    "aromatic",
    "emergence",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "Replaces the selection conjecture (bean `qou-vg0g`, `docs/audits/2026-12-27-benzene-ring-selection.md`). " +
        "Owner card 2026-12-27: \"Change all five, merge when green\".",
    },
    {
      kind: "caveat",
      date: "2026-12-27",
      body:
        "The statement compares named words only. It does not extend to all words made of shared pairs: for the two pairs $\\sigma_1^{-2}$ and $\\sigma_2^{k}\\sigma_1^{-2}\\sigma_2^{-k}$ on three strands, " +
        "a numerical evaluation at $q = 1.11$ gives the traces $0.838$, $0.773$, $0.203$, $-4.4$, $-41.5$ at $k = 1, 11, 21, 31, 41$, so the trace is not bounded below there.",
    },
  ],
});
