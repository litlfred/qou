import { definition } from "../../schema/builders";

export default definition({
  label: "def:motivic-base-ring",
  defines: ["motivic-base-ring"],
  renamedFrom: ["def:motivic-substrate"],
  title:
    "The motivic base ring $(K_0(\\mathrm{Var}_k), \\mathbb{L}, \\{\\rho_v\\})$",
  tags: [
    "motivic",
    "substrate",
    "grothendieck-ring",
    "lefschetz",
    "realization-tower",
    "axiom",
  ],
  uses: ["def:frobenius-hopf-aether", "def:adelic-base-ring"],
  cites: ["kontsevich1995", "denef-loeser2001", "tate1967"],
  lean: {
    ref: "qou:QOU.AlgebraicSubstrate.MotivicBaseRing",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "note", date: "2026-11-21", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: break each loop): The QOU framework's algebraic substrate appears through two faces: the [Frobenius–Hopf substrate](#def:frobenius-hopf-aether) and the [adelic substrate](#def:adelic-base-ring). Both realize a single underlying object: the **motivic substrate**, a Grothendieck-ring datum equipped with a tower of realization functors." },
    {
      kind: "note",
      body:
        "Lean: the substrate is axiomatised as a `class MotivicBaseRing` " +
        "(AGENTS.md §3b) whose fields encode $K_0(\\mathrm{Var}_k)$, " +
        "$\\mathbb{L}$, the localization $\\widehat{\\mathcal{M}}$, and the " +
        "realization functors; the `sorry` in any concrete instance is the " +
        "substrate axiom (not a missing proof), and downstream results take " +
        "a `[MotivicBaseRing]` instance as an explicit hypothesis.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([motivic mass measure](#def:motivic-mass-measure))" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): One assigns one realization functor per place $v$ of $\\mathbb{Q}$ ([adelic substrate](#def:adelic-base-ring))." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The archimedean realization $\\rho_\\infty$ is the [archimedean realization functor](#def:archimedean-realization-functor), landing in $\\mathbb{R}$." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Habiro completion](#prop:full-pole-structure-mass-trace))" },
  ],
});
