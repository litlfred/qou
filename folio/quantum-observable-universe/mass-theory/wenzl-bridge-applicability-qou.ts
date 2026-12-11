import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:wenzl-bridge-applicability-qou",
  renamedFrom: ["prop:wenzl-bridge-applicability-qou"],
  tracking: ["qou-11n7"],
  title:
    "Applicability of the Wenzl-bridge $y_\\lambda$ formula in QOU: Schur--Weyl + 1-dim trace space",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.wenzl_bridge_applicability_qou_unique",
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
    { kind: "status", date: "2026-12-11", body: "Restated as a conjecture (result-completeness standing rule 1, bean qou-11n7): the Lean theorem only re-applies the unique field of the assumed class MarkovTraceFamilyOneDim, and SchurWeylSetup and FibreFunctorMarkovTrace are classes with no instance and no link to an aether, H_n(R,q) or the Wenzl closed form. The argument (Schur-Weyl, Tannaka-Krein reconstruction, uniqueness of a Markov trace with given parameter, Wenzl's formula) is kept as rem:wenzl-bridge-applicability-qou-argument." },
    {
      kind: "note",
      date: "2026-12-11",
      body: "Formalised on the genuine objects (owner ruling 2026-12-11, formalise now). `fibreFunctorMarkovTrace` packages the normalised quantum trace of Jimbo's $U_q(\\mathfrak{gl}_d)$ representation on $V^{\\otimes(n+1)}$, $V = R^d$, as a Markov trace on the Hecke tower $H_{n+1}(q)$ with $z = q^{2d-1}/[d]$ ($z = q^3/(1+q^2)$ at $d = 2$, `fibreFunctor_parameter_d2`), and `wenzl_bridge_applicability_qou_unique` proves that every Markov trace on the tower with that $z$ equals it on every $H_{n+1}(q)$, over any commutative ring with $q\\,q^{-1} = 1$ and $[d]$ a unit. Not formalised: that this trace is the Wenzl-bridge closed form $\\sum_\\lambda y_\\lambda \\chi_\\lambda$; that needs the weighted seminormal trace packaged as a Markov trace family (bean qou-uer7), after which `wenzl_bridge_agreement_of_markov` gives the agreement. The earlier class-based declaration `wenzl_bridge_applicability_qou` is kept.",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration wenzl_bridge_applicability_qou derives that every normalised Markov trace at $z$ equals the fibre-functor trace from an assumed one-dimensionality of the space of such traces; the uniqueness itself and the agreement with the Wenzl-bridge closed form are not formalised.",
    },
  ],
});
