import { definition } from "../../schema/builders";

export default definition({
  label: "def:higgs-boson",
  title: "Higgs boson",
  tags: ["higgs", "boson", "torus-link", "braid-word"],
  defines: ["higgs-boson"],
  lean: { ref: "qou:QOU.StandardModel.Particles.higgsBosonWord", validation: "not_checked" },
  uses: ["ident:electroweak-higgs-torus-link-triplet"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim option \"Restate both definitions\" on \"Restate the Higgs boson and Higgs field definitions to match the ruling?\"; follows the 13:12:03Z ruling (T(2,8) carries the doublet H, h is its A+ part, 4_1 the mass mechanism). def:higgs-boson is now the bar-even A+ part of the T(2,8) word sigma_0^8; def:higgs-field (label kept) now defines the Higgs mass mechanism, the 4_1 word, with symbol \\mathfrak{K}_H (as in the knot-notation table), so Phi names only the N12 bidoublet. No number changed. Former wording: \"The **:defterm[Higgs boson]{#higgs-boson}** is the braid word\n\n$$\n  H = \\sigma_0^8 \\in B_2 ,\n$$\n\nwhose closure is the two-component torus link $T(2,8)$ with linking number $4$. The word carries the Higgs doublet $H$, and the boson is its bar-even part $A_+$; that part, not the chiral word, is its own antiparticle. It is distinct from the figure-eight knot $4_1$, the Higgs mass mechanism. Among $4_1$, $T(2,8)$ and the amphichiral link L10n36, only $T(2,8)$ has two components, Seifert surface of $-\\chi = 6$ and a symmetry exchanging its components. That this word is the Higgs carrier rests on the electroweak torus-link identification, which stays conjectural.\"." },
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 13:12:03Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4ZtW16ujmMHUm2HxYRrynC), verbatim option \"The doublet; h is its A+ part\" on \"What does the Higgs carrier knot stand for: the doublet or the boson h?\"; supersedes the 2026-12-04 \"Leave both open\" ruling. Basis: docs/audits/2026-12-26-higgs-carrier-criterion.md; Lean QOU.StandardModel.HiggsCarrierCriterion (t28_unique_K2_K3_K4x, survivors, no_candidate_h_two_comp_budget, doublet_never_cp_fixed). Former wording: \"It is distinct from the figure-eight knot $4_1$, which the dictionary assigns to the Higgs field. That this word is the Higgs boson is open: the electroweak torus-link conjecture proposes it, and nothing in the paper yet supports it beyond that conjecture.\"" },
  ],
});
