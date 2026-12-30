import { definition } from "../../schema/builders";

export default definition({
  label: "def:higgs-field",
  title: "Higgs mass mechanism",
  tags: ["higgs", "figure-eight-knot", "amphichiral", "braid-word", "hyperbolic"],
  defines: ["higgs-field"],
  lean: { ref: "qou:QOU.StandardModel.Particles.higgsFieldWord", validation: "not_checked" },
  uses: ["rem:knot-particle-dictionary", "def:higgs-boson"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim option \"Restate both definitions\" on \"Restate the Higgs boson and Higgs field definitions to match the ruling?\"; follows the 13:12:03Z ruling (T(2,8) carries the doublet H, h is its A+ part, 4_1 the mass mechanism). def:higgs-boson is now the bar-even A+ part of the T(2,8) word sigma_0^8; def:higgs-field (label kept) now defines the Higgs mass mechanism, the 4_1 word, with symbol \\mathfrak{K}_H (as in the knot-notation table), so Phi names only the N12 bidoublet. No number changed. Former wording: title \"Higgs field\"; \"The **:defterm[Higgs field]{#higgs-field}** is the braid word\n\n$$\n  \\Phi = \\sigma_0\\sigma_1^{-1}\\sigma_0\\sigma_1^{-1} \\in B_3 ,\n$$\n\nwhose closure is the figure-eight knot $4_1$. The knot is amphichiral, so the word's [antiparticle](#def:antiparticle) closes to the same knot. It is the Higgs mass mechanism, distinct from the carrier of the Higgs doublet, the two-component torus link $T(2,8)$, whose bar-even part is the [Higgs boson](#def:higgs-boson). That this word is the Higgs field is open: the [knot–particle dictionary](#rem:knot-particle-dictionary) proposes it, and nothing in the paper yet supports it beyond that proposal.\"." },
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 13:12:03Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4ZtW16ujmMHUm2HxYRrynC), verbatim option \"The doublet; h is its A+ part\" on \"What does the Higgs carrier knot stand for: the doublet or the boson h?\"; supersedes the 2026-12-04 \"Leave both open\" ruling. Basis: docs/audits/2026-12-26-higgs-carrier-criterion.md; Lean QOU.StandardModel.HiggsCarrierCriterion (t28_unique_K2_K3_K4x, survivors, no_candidate_h_two_comp_budget, doublet_never_cp_fixed). Former wording: \"It is distinct from the [Higgs boson](#def:higgs-boson), the two-component torus link $T(2,8)$.\"" },
  ],
});
