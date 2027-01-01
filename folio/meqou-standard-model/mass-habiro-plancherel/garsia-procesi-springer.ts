import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:garsia-procesi-springer",
  title: "The Garsia–Procesi ring carries Springer's representation",
  proofs: ["prf:garsia-procesi-springer"],
  lean: { ref: "qou:QOU.Springer.springer_gp_ring" },
  uses: ["meqou-foundations:prop:nilpotent-fixed-flag-point-count", "thm:specht-module-recognition"],
  cites: ["garsia-procesi1992", "deconcini-procesi1981", "tanisaki1982"],
  tags: ["springer-correspondence", "springer-fibre", "specht-module"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Issue #20744, bean qou-gpsr. The Lean is from PR #18604. Item 1: GarsiaProcesi.GP.basis and GP.degBasis (MathlibExt/GarsiaProcesi/Ring.lean). Item 2: QOU.Springer.flagCount_eq. Item 3: GP.deg_eq_bot, QOU.Springer.gpTop_dual, QOU.Springer.finrank_top_deg. Item 4: QOU.Springer.gpTop_specht and springer_gp_ring. The identification with the cohomology of the Springer fibre is cited from the literature and is not formalised. Sorry-free." },
  ],
});
