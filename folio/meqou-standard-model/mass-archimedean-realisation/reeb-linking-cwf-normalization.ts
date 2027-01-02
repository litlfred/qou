import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:reeb-linking-cwf-normalization",
  renamedFrom: ["conj:reeb-linking-cwf-normalization"],
  title: "The normalisation $\\ell(z)^2(1+z^2) = z^2$ has a solution over $\\mathbb{R}$, none over $\\mathbb{Q}$, and forces criticality",
  proofs: ["prf:reeb-linking-cwf-normalization"],
  lean: { ref: "qou:QOU.MassTheory.linking_normalization", validation: "not_checked" },
  uses: [
    "prop:reeb-pn-magnitude-criticality",
  ],
  tags: [
    "exchange-sector",
    "pn-bond",
    "cwf",
    "reeb-flow",
    "gap-a4",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Conjecture to proposition and reading. The equation is solvable over the reals, not over the rationals, and implies the criticality equation (Lean: QOU.MassTheory.linking_normalization). That the amplitude is the physical linking amplitude of the pn bond is a reading and moved to rem:reeb-linking-amplitude-reading (owner card tap 2027-01-02 10:11:57Z, \"Yes, apply all the verdicts\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM4mGEnYANhS3N9qbzbSZH32; verdicts in docs/audits/2027-01-02-archimedean-mass-conjectures.md). No number changed. Old text in fsh-guts/retired-blocks/one-rule-2027-01-02-mass-archimedean/." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"**Lean statement.** `reebLinkingCWF_real` says the class `ReebLinkingCWF ℝ` is inhabited, by the amplitude $\\ell(z) = z/\\sqrt{1+z^2}$. `not_nonempty_reebLinkingCWF_rat` says `ReebLinkingCWF ℚ` is empty, because at $z = 1$ it would need a rational square root of $2$. So the class is a normalisation equation whose solvability depends only on the base ring; the physical identification of $\\ell$ with the Reeb linking amplitude is not formalised (conjecture audit M2, 2026-11-28).\"" },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict VACUOUS-LEAN. Inhabited over R by z/sqrt(1+z^2) and empty over Q (theorems reebLinkingCWF_real, not_nonempty_reebLinkingCWF_rat); the physical identification is unformalized and rests on a near-match.",
    },
    {
      kind: "status",
      date: "2026-07-07",
      body:
        "Primary conjecture (no instance; content-bearing class per §3b-tax). " +
        "Per the Anti-Laundering rule this class does NOT prove the ²H linear " +
        "law and does NOT authorize production wiring: the MeV unit anchor " +
        "remains open (audit §2f constraint ledger; §3d single-factor scan " +
        "negative), and the ²H tier carries a NEAR-MATCH label by owner " +
        "ruling (audit §3f, 2026-07-07).",
    },
  ],
});
