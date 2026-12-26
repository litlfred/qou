import { definition } from "../../schema/builders";

export default definition({
  label: "def:higgs-field",
  title: "Higgs field",
  tags: ["higgs", "figure-eight-knot", "amphichiral", "braid-word", "hyperbolic"],
  defines: ["higgs-field"],
  lean: { ref: "qou:QOU.StandardModel.Particles.higgsFieldWord", validation: "not_checked" },
  uses: ["rem:knot-particle-dictionary", "def:higgs-boson"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 13:12:03Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4ZtW16ujmMHUm2HxYRrynC), verbatim option \"The doublet; h is its A+ part\" on \"What does the Higgs carrier knot stand for: the doublet or the boson h?\"; supersedes the 2026-12-04 \"Leave both open\" ruling. Basis: docs/audits/2026-12-26-higgs-carrier-criterion.md; Lean QOU.StandardModel.HiggsCarrierCriterion (t28_unique_K2_K3_K4x, survivors, no_candidate_h_two_comp_budget, doublet_never_cp_fixed). Former wording: \"It is distinct from the [Higgs boson](#def:higgs-boson), the two-component torus link $T(2,8)$.\"" },
  ],
});
