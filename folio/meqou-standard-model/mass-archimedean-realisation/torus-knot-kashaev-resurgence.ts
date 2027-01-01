import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:torus-knot-kashaev-resurgence",
  title: "The conjecture of Costin and Garoufalidis for torus knots",
  lean: {
    ref: "qou:QOU.MassTheory.CrewPartialTheta.costin_garoufalidis_all_torus_knots",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:thm:torus-knot-costin-garoufalidis-resurgence", "thm:knot-cyclotomic-expansion", "thm:torus-knot-coloured-jones"],
  cites: ["crew2023"],
  proofs: ["prf:torus-knot-kashaev-resurgence"],
  tags: ["resurgence", "median-resummation", "kashaev", "torus-knot", "partial-theta", "habiro-ring", "classical"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Lean (bean qou-hbcy, issue 20974): `costin_garoufalidis_all_torus_knots` in `QOU/Transcendental/MassTheory/CrewPartialTheta/Corollary15/AllTorusKnots.lean`, with s = n + 1 and the braid `torusBraid n t`. It applies `costin_garoufalidis_torus_knot` (which takes an element of the Habiro ring as a hypothesis) to the element of `exists_habiro_element`. Steps: `toExp_jet_torus` (the expansion at q = 1), `formalSeries_eq`, `isResurgentGerm_borelFn`, `EvenPeriodic.isMedianResummation`, `EvenPeriodic.not_analytic`, `value_eq`.",
    },
  ],
});
