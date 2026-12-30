import { remark } from "../../schema/builders";

/**
 * Mass comparison table Z = 1-20.
 */
export default remark({
  label: "rem:mass-table-z1-20",
  title: "Predicted vs observed masses, $Z = 1$--$20$",
  interprets: "rem:wedderburn-functional-atomic-reading",
  uses: ["rem:kashaev-volume-density", "rem:wedderburn-functional-atomic-reading"],
  authorNotes: [
    { kind: "note", date: "2026-12-03", body: "Moved from the prose by the old-language sweep (#11104): These values supersede an earlier table computed with a third coefficient\nof $0.0499$ in place of $h_{\\mathrm{A}}^{2}$. That coefficient has no\nalgebraic derivation, and it is inconsistent with the same table's\nsecond coefficient: since\n$[3]_{q} - 3 = q^{2} - 2 + q^{-2} = h_{\\mathrm{A}}^{2}$, the two are locked\nas $-2[3]_{q} = -6 - 2h_{\\mathrm{A}}^{2}$, and the recorded\n$-2[3]_{q} = -6.087415$ agrees with $h_{\\mathrm{A}}^{2} = 0.0437$, not with\n$0.0499$. Every row moved, by at most $1.206\\;\\mathrm{MeV}$; agreement with\nAME2020 \\cite{ame2020} is materially unchanged (mean $0.075\\%$, max $0.191\\%$, against\n$0.074\\%$ and $0.192\\%$), because $\\Phi_{3}$ enters roughly fifty times more\nweakly than $\\Phi_{1}$. The correction is one of provenance, not of fit." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): reproduced by\n[`wedderburn_mass_table_z1_20.py`](https://github.com/litlfred/qou/blob/main/computations/wedderburn_mass_table_z1_20.py)\nfrom the committed witness `wedderburn-mass-table-z1-20`, evaluating\n\ndeterminants and ratios they rest on are proved in Lean\n(`QOU.BraidKnot.detT_*`, `symAltRatio_*`, `chiralityCount_collapse`)." },
  ],
});
