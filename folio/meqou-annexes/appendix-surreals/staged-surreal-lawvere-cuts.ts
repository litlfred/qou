import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:staged-surreal-lawvere-cuts",
  title:
    "Laurent pole-jet grades, staged rational Lawvere cuts, and the " +
    "$W_0$-to-$W_2$ morphism obstruction",
  tags: [
    "surreals",
    "lawvere-cuts",
    "laurent-polynomials",
    "figure-eight-knot",
    "mahler-measure",
    "liouville-bound",
    "kashaev-invariant",
  ],
  lean: {
    ref: "qou:QOU.Core.StagedSurrealLawvereCut.staged_surreal_lawvere_cuts",
    validation: "leanok",
  },
  computation: {
    engine: "python",
    script: "computations/probes/kashaev_weil_height_and_staged_cut_probe.py",
    witness:
      "computations/probes/kashaev-weil-height-and-staged-cut-probe.witness.json",
    status: "verified",
  },
  uses: [
    "meqou-geometry-and-mass:thm:hyperreal-standard-part-transfer",
    "meqou-geometry-and-mass:thm:abel-catalan-ballot-period-bridge",
  ],
  cites: [
    "lawvere1973",
    "conway1976",
    "bugeaud2004",
    "bettin-drappeau2019",
    "mahler1960",
    "mahler1964",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Exposition block unifying QOU.Core.StagedSurrealLawvereCut (PR #10037) and the exponential Catalan StagedCut towers of QOU.Core.CatalanConstantTermPeriodResidues (PR #10050): pachnerLaurentPentagon_extreme_grades_nonzero_at_two, StagedCut.cross_stage_sound, StagedCut.staged_liouville_rat_exclusion, StagedCut.no_hom_w0_to_w2, vol41CatalanStagedCut (width < 10^{-80} at N = 133), and kashaev_galois_norms_certified (13, 27, 2096, 1332731 at N = 3, 4, 5, 7).",
    },
  ],
});
