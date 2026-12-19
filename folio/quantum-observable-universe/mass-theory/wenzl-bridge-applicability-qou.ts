import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:wenzl-bridge-applicability-qou",
  proofs: ["prf:wenzl-bridge-applicability-qou-sketch"],
  renamedFrom: ["prop:wenzl-bridge-applicability-qou"],
  tracking: ["qou-11n7"],
  title:
    "Applicability of the Wenzl-bridge $y_\\lambda$ formula in QOU: Schur--Weyl + 1-dim trace space",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.wenzl_bridge_applicability_qou",
    validation: "not_checked",
  },
  uses: ["prop:y-lambda-closed-form-wenzl-bridge"],
  cites: ["chlouveraki2016", "wenzl1988", "juyumaya2004"],
  tags: [
    "wenzl-bridge",
    "applicability",
    "schur-weyl-duality",
    "tannaka-krein",
    "markov-trace",
    "uniqueness",
    "qou-axioms",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Fill-lean pass (bean qou-11n7): the uniqueness of the Markov trace with a given parameter on H_n(K,q) and its hook-content closed form at z = q^3/(q^2+1) are proved in Lean, bundled as QOU.SchurWeyl.SeminormalRep.markov_trace_unique_wenzl (HeckeCoset.markovTrace_unique, SeminormalRep.ocneanuMarkovTrace, SeminormalRep.eq_wtrace_of_markov); this covers Steps 3-4 of the argument except the identification of the hook-content weights with the y_lambda formula of prop:y-lambda-closed-form-wenzl-bridge. What stays open is Steps 1-2 of the argument: that the aether's categorical trace through the fibre functor, pulled back along the Schur-Weyl map, is a normalised Markov trace with parameter q^3/(q^2+1). That needs the Schur-Weyl surjection and the fibre-functor trace formalised for a concrete aether, which the Lean tree does not have (SchurWeylSetup, FibreFunctorMarkovTrace have no instance)." },
    { kind: "status", date: "2026-12-11", body: "Restated as a conjecture (result-completeness standing rule 1, bean qou-11n7): the Lean theorem only re-applies the unique field of the assumed class MarkovTraceFamilyOneDim, and SchurWeylSetup and FibreFunctorMarkovTrace are classes with no instance and no link to an aether, H_n(R,q) or the Wenzl closed form. The argument (Schur-Weyl, Tannaka-Krein reconstruction, uniqueness of a Markov trace with given parameter, Wenzl's formula) is kept as prf:wenzl-bridge-applicability-qou-sketch." },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration wenzl_bridge_applicability_qou derives that every normalised Markov trace at $z$ equals the fibre-functor trace from an assumed one-dimensionality of the space of such traces; the uniqueness itself and the agreement with the Wenzl-bridge closed form are not formalised.",
    },
  ],
});
