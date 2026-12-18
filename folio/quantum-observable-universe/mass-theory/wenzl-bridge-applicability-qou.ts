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
    { kind: "status", date: "2026-12-11", body: "Restated as a conjecture (result-completeness standing rule 1, bean qou-11n7): the Lean theorem only re-applies the unique field of the assumed class MarkovTraceFamilyOneDim, and SchurWeylSetup and FibreFunctorMarkovTrace are classes with no instance and no link to an aether, H_n(R,q) or the Wenzl closed form. The argument (Schur-Weyl, Tannaka-Krein reconstruction, uniqueness of a Markov trace with given parameter, Wenzl's formula) is kept as prf:wenzl-bridge-applicability-qou-sketch." },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration wenzl_bridge_applicability_qou derives that every normalised Markov trace at $z$ equals the fibre-functor trace from an assumed one-dimensionality of the space of such traces; the uniqueness itself and the agreement with the Wenzl-bridge closed form are not formalised.",
    },
  ],
});
