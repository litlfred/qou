import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:wenzl-bridge-applicability-qou",
  proofs: ["prf:wenzl-bridge-applicability-qou-sketch"],
  renamedFrom: ["prop:wenzl-bridge-applicability-qou"],
  tracking: ["qou-11n7"],
  title:
    "Applicability of the Wenzl bridge in QOU: Temperley--Lieb fullness",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.wenzl_bridge_applicability_qou",
    validation: "not_checked",
  },
  uses: ["prop:y-lambda-closed-form-wenzl-bridge", "prop:wenzl-bridge-jimbo-model", "prop:wenzl-bridge-ribbon-trace", "def:quantum-observable-universe", "prop:transcription-fibre-rank-two"],
  cites: ["chlouveraki2016", "wenzl1988", "juyumaya2004", "kauffman1987", "bichon2003", "goodman-delaharpe-jones1989"],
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
    { kind: "status", date: "2026-12-27", body: "Narrowed on the owner's card of 2026-12-27 (bean qou-11n7, audit docs/audits/2026-12-27-wenzl-bridge-applicability-tl-fullness.md): the open content is now Temperley-Lieb fullness of End(A⊗A) alone. Ribbon, End(1) = R, scalar twist and unit dimension are axioms; the Hecke relation and the parameter z_2 follow from fullness by QOU.BraidsAndKnots.KauffmanTLReduction (sorry-free), and the rescaled ribbon-trace theorem wenzl_bridge_ribbon_trace_scaled (sorry-free) gives uniqueness." },
    { kind: "status", date: "2026-12-25", body: "Narrowed again (bean qou-11n7): Steps 1-3 of the argument (the braiding gives a Hecke action, the normalised ribbon trace is a Markov trace with parameter twist/dimension, and it is the unique one) are proved for every linear ribbon category in prop:wenzl-bridge-ribbon-trace (Lean wenzl_bridge_ribbon_trace). What stays open is that the QOU aether meets that proposition's hypotheses with twist/dimension equal to z_d: linear ribbon structure with End(1) = R, the Hecke relation for the self-braiding of A, scalar twist and dimension, and their ratio." },
    { kind: "status", date: "2026-12-19", body: "Narrowed on the owner's card of 2026-12-19 (bean qou-11n7). Uniqueness of the Markov trace and its agreement with the Wenzl closed form are now proved for the Jimbo model in prop:wenzl-bridge-jimbo-model. What stays open is that the fibre-functor trace of an arbitrary aether is the Jimbo trace (the Tannaka-Krein identification of Step 1 of the sketch)." },
    { kind: "status", date: "2026-12-11", body: "Fill-lean pass (bean qou-11n7): the uniqueness of the Markov trace with a given parameter on H_n(K,q) and its hook-content closed form at z = q^3/(q^2+1) are proved in Lean, bundled as QOU.SchurWeyl.SeminormalRep.markov_trace_unique_wenzl (HeckeCoset.markovTrace_unique, SeminormalRep.ocneanuMarkovTrace, SeminormalRep.eq_wtrace_of_markov); this covers Steps 3-4 of the argument except the identification of the hook-content weights with the y_lambda formula of prop:y-lambda-closed-form-wenzl-bridge. What stays open is Steps 1-2 of the argument: that the aether's categorical trace through the fibre functor, pulled back along the Schur-Weyl map, is a normalised Markov trace with parameter q^3/(q^2+1). That needs the Schur-Weyl surjection and the fibre-functor trace formalised for a concrete aether, which the Lean tree does not have (SchurWeylSetup, FibreFunctorMarkovTrace have no instance)." },
    { kind: "status", date: "2026-12-11", body: "Restated as a conjecture (result-completeness standing rule 1, bean qou-11n7): the Lean theorem only re-applies the unique field of the assumed class MarkovTraceFamilyOneDim, and SchurWeylSetup and FibreFunctorMarkovTrace are classes with no instance and no link to an aether, H_n(R,q) or the Wenzl closed form. The argument (Schur-Weyl, Tannaka-Krein reconstruction, uniqueness of a Markov trace with given parameter, Wenzl's formula) is kept as prf:wenzl-bridge-applicability-qou-sketch." },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration wenzl_bridge_applicability_qou derives that every normalised Markov trace at $z$ equals the fibre-functor trace from an assumed one-dimensionality of the space of such traces; the uniqueness itself and the agreement with the Wenzl-bridge closed form are not formalised.",
    },
  ],
});
