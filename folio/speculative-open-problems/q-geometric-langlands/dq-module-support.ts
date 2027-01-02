import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dq-module-support",
  proofs: ["prf:dq-module-support"],
  title: "Where a $\\mathcal{D}_q$-module lives",
  lean: {
    ref: "qou:QOU.QGeometricLanglands.DqModule.dqModule_main",
    validation: "leanok",
  },
  uses: ["def:dq-module-bun-g"],
  cites: ["benzvi-nadler2016-betti"],
  tags: ["geometric-langlands", "betti", "twisted-sheaves", "classical-limit"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean: `QOU/QGeometricLanglands/DqModule.lean`. Items 1 to 3 are `dqModule_main`. Lean proves them for values in any category that is linear over R and has small colimits; the page takes R-modules. The algebra of the torus case is `torus_isEquivalence`: in each degree the D_q-modules are the representations of the Heisenberg group of `MathlibExt.BettiTorus` on which the loop acts as q and the weights act as 1. That these are the objects `TwLoc` with `IsAutomorphic` there is read off from the definitions and is not a Lean theorem. The geometry in the application (bundles on the projective line, the action on the line bundle, sheaves as functors on exit paths) is argued in the text and is not in Lean. Ordinary categories, not derived ones." },
  ],
});
