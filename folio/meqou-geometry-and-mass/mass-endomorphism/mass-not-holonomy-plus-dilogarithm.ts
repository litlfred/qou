import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mass-not-holonomy-plus-dilogarithm",
  title: "The mass is not a core holonomy plus quantum dilogarithms",
  uses: [
    "def:mass-identity",
    "def:quantum-dilogarithm-disambiguation",
    "prop:transient-trace-not-dilogarithm",
  ],
  lean: { ref: "qou:QOU.Torsion.MassNotHolonomyPlusDilog.trefoil_not_split" },
  tags: ["mass", "topological-decomposition", "quantum-dilogarithm", "holonomy", "trefoil"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Bean qou-tm3c, first part. Lean: QOU/LiftingDescent/MassNotHolonomyPlusDilog.lean. Item 1 is reversal_not_split, item 2 is trefoil_not_split; the masses are mass_unknot, mass_trefoil and mass_mirror_trefoil, proved over any commutative ring from the quadratic relation and the two values tr 1 = 1, tr σ = z with z(q²+1) = q³ (structure TwoStrandTrace, writhe exponents written as natural numbers). Positivity of the dilogarithms is IsQuantumDilog.pos. The figure-eight knot has mass t² - t + 1 - t⁻¹ + t⁻² > 1, so it gives no contradiction by itself. Literature: the trefoil value t + t³ - t⁴ is the Jones polynomial of the trefoil (V. F. R. Jones, 1985), derived here from the trace.",
    },
  ],
});
