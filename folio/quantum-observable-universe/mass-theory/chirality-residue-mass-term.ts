import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chirality-residue-mass-term",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration chirality_residue_mass_term rewrites the mass as a sum of achiral and chiral stratum terms using fields of the context class ChiralityResidueMassTermContext, so the split is assumed; the definition of the chiral branch as the $c_\\lambda = 0$ Wedderburn blocks is not formalised." },
  ],
  title: "Chirality / non-chirality split: $\\mathfrak{m} = \\mathfrak{m}^{\\mathrm{chir}} + \\mathfrak{m}^{\\neg\\mathrm{chir}}$ refining the unified mass formula",
  lean: {
    ref: "qou:QOU.MassTheory.chirality_residue_mass_term",
    validation: "not_checked",
  },
  // rem:confinement-curvature-rank dropped from uses[] 2026-11-20 (owner choice, bean qou-tm3c):
  // not cited in the statement or proof. A remark carries no premise; the edge only put this block
  // downstream of a conjecture.
  uses: ["prop:mass-tower-coefficient-stratification"],
});
