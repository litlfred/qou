import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:reeb-linking-cwf-normalization",
  title:
    "CWF linking normalization: the pn-bond amplitude is the unit-normalized exchange-channel component, $\\ell(z)^2\\,(1+z^2)=z^2$",
  lean: {
    ref: "qou:QOU.MassTheory.ReebLinkingCWF",
  },
  uses: [
    "prop:reeb-pn-magnitude-criticality",
  ],
  cites: [
    "jones1987",
  ],
  computation: {
    engine: "python",
    script:
      "computations/probes/reeb_5g_unit_anchor_scan.py",
    witness:
      "computations/probes/reeb-5g-unit-anchor-scan.witness.json",
    status: "experimental",
  },
  tags: [
    "exchange-sector",
    "pn-bond",
    "cwf",
    "reeb-flow",
    "open-postulate",
    "gap-a4",
  ],
  authorNotes: [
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
