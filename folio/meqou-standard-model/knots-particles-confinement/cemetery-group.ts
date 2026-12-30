import { definition } from "../../schema/builders";

export default definition({
  label: "def:cemetery-group",
  title: "Cemetery group (modules annihilated by $\\tau$ on every residue sequence)",
  lean: { ref: "qou:QOU.BraidsAndKnots.CemeteryGroupInduction.Cemetery" },
  uses: [
    "meqou-foundations:def:observation",
    "meqou-foundations:def:hecke-normal-form",
  ],
  cites: [
    "khovanovlauda2009",
    "brundankleshchev2009",
  ],
  tags: [
    "cemetery-group",
    "subcategory",
    "decoupling",
    "klr",
    "observation-frame",
  ],
  defines: ["cemetery-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Owner card 2026-12-22, verbatim \"Refine, then prove it\": the definition now asks tau to vanish on every residue sequence, over finite-dimensional graded modules. The former wording (ker tau on graded projectives, called a localising Serre subcategory) was false twice: tau diverges on graded projective KLR modules, and R + R<1> has tau = 0 with a summand of tau = 1 (Lean: coarse_kernel_not_summand_closed). Old text in the fsh-guts bin (retired-blocks/knots-particles-confinement/2026-12-22-cemetery-refined); bean qou-mmes." },
  ],
});
