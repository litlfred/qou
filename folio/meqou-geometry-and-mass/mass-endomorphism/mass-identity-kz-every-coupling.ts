import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mass-identity-kz-every-coupling",
  title: "The framing-corrected braid trace is a limit of multiplicative integrals of the KZ connection at every coupling",
  lean: {
    ref: "qou:QOU.Mass.BridgeAMultiplicativeIntegral.exists_tendsto_massClass_all",
    validation: "not_checked",
  },
  uses: ["def:mass-identity", "def:kz-connection-sl2"],
  proofs: ["prf:mass-identity-kz-every-coupling"],
  tags: ["mass-identity", "kz-connection", "multiplicative-integral", "root-of-unity", "drinfeld-kohno"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-24",
      body:
        "Statement matched to def:mass-identity (owner card 2026-12-24 01:25Z, \"Yes, correct the text\"): the definition divides " +
        "by the loop value [2] once per component of the closure, and the earlier formula did not (it gave [2] for the unknot, " +
        "whose mass is 1). The Lean massClass is the framing-corrected trace jonesFn, before that division; the division by " +
        "$[2]^{c}$ is a remark of the statement and is not in the Lean declaration.",
    },
    {
      kind: "status",
      date: "2026-12-12",
      body:
        "Goal milestone qou-ywyq, owner card 2026-12-12 (\"PR: Lean and prose\"). Lean: " +
        "QOU/Transcendental/MassTheory/KohnoWeightedAllCouplings.lean and its chain under KohnoWeightedAllCouplings/ (one theorem per module), sorry-free, axioms propext, " +
        "Classical.choice, Quot.sound. Main declarations: weighted_trace_word_kz_eq_jimbo (density step), " +
        "weighted_trace_kz_eq_jimbo_all, braidTrace_eq_kz_all, massClass_kz_all, tendsto_siteWeight_trace_all, " +
        "tendsto_massClass_all, exists_tendsto_massClass_all. Removes the hypothesis that q is not a root of " +
        "unity from the earlier KZ-side results (KohnoWeighted.braidTrace_eq_kz, KohnoWeightedClass.massClass_kz, " +
        "BridgeAMultiplicativeIntegral.tendsto_massClass). Only trace equality is claimed at a root of unity; " +
        "conjugacy of the KZ and Jimbo representations is not.",
    },
  ],
});
