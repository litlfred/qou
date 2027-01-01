import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:garoufalidis-zagier-torsion-denominators",
  title:
    "Reidemeister-torsion rescaling, the $24^k$ von Staudt–Clausen " +
    "denominator law, and the exponential–cumulant bridge for $4_1$",
  tags: [
    "surreals",
    "kashaev-invariant",
    "figure-eight-knot",
    "reidemeister-torsion",
    "bernoulli-numbers",
    "asymptotic-expansion",
    "cumulants",
  ],
  lean: {
    ref: "qou:QOU.Core.GaroufalidisZagierTorsionDenominators.garoufalidis_zagier_torsion_denominators",
    validation: "leanok",
  },
  computation: {
    engine: "python",
    script:
      "computations/probes/garoufalidis_zagier_torsion_denominators_probe.py",
    witness:
      "computations/probes/garoufalidis_zagier_torsion_denominators_probe.witness.json",
    status: "verified",
  },
  uses: ["meqou-geometry-and-mass:thm:torsion-rescaling-24k-denominators", "thm:all-orders-saddle-and-knot-cut-separation"],
  cites: [
    "garoufalidis2018",
    "garoufalidis-zagier2023",
    "dimofte-garoufalidis-2013",
    "zagier2010",
    "bettin-drappeau2019",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Exposition block for QOU.Core.GaroufalidisZagierTorsionDenominators (PR #10068): omega41QuadNine_eq_z41_torsionUnit, z41_one_feynman_euler_maclaurin_split, scaled24_z41_den_coprime_six, even_rung_factorial_integral, oeis_A301732_A301733_bridge, and oeis_A301732_k2_cumulant_iff.",
    },
  ],
});
