import { definition } from "../../schema/builders";

export default definition({
  label: "def:site-packed-charge",
  renamedFrom: ["conj:site-packed-charge"],
  title: "Nuclear charge sits on packed sites one bond apart",
  lean: { ref: "qou:QOU.Nuclear.CoulombSiteSum.SitePackedCharge" },
  uses: ["prop:equal-occupation-mirror-law"],
  tags: ["coulomb", "nuclear-radius", "mirror-nuclei"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a choice of the model becomes a definition, and the accuracy rows that rest on it are Selected (rule of 2026-12-10). Kind conjecture -> definition; no number changed. The Lean class is kept as the formal record of the two lengths and the mirror formula, and has no instance; it does not contain the sites, the potential V or the placements. Its field `mirror_eq` is not a further choice: it follows when every site is occupied equally often (`prop:equal-occupation-mirror-law`). The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-coulomb-lattice/`." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `SitePackedCharge` and theorems `pairProb_mul`, `mirror_disp`, `SitePackedCharge.mirror_eq_diff` in [`CoulombSiteSum.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/CoulombSiteSum.lean). The pair-count identity and the mirror difference are proved; the class has no instance." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-ii93: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
