import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electron-higgs-conjugation",
  title: "The electron word conjugates the Higgs words",
  lean: { ref: "qou:QOU.ParticleSPolyRelations.electron_higgs_conjugation" },
  uses: ["def:electron-knot", "def:higgs-boson", "def:photon", "prop:lepton-ladder-relation"],
  cites: ["kassel2008"],
  tags: ["electron", "higgs", "figure-eight", "hecke-algebra", "wedderburn"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card taps by Carl, 2026-12-26: 13:12:03Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4ZtW16ujmMHUm2HxYRrynC), verbatim \"The doublet; h is its A+ part\" (the T(2,8) word carries the Higgs doublet H, the boson h is its bar-even A+ part, 4_1 is the Higgs mass mechanism); and 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim \"Restate both definitions\" (def:higgs-boson is the A+ part of the T(2,8) word; def:higgs-field is the Higgs mass mechanism, symbol \\mathfrak{K}_H). Under these taps the word $H = \\sigma_0^8$ that the statement calls \"the Higgs boson word\" is the Higgs doublet word, and the boson h is its bar-even part $A_+$; the 2026-12-04 status note's reading (4_1 the Higgs field, sigma_0^8 the Higgs boson) is superseded: 4_1 is the Higgs mass mechanism. The statement text is not reworded here, because it carries a current narrative-Lean agreement verdict that a .md edit would make stale; items 1-4 are about words and do not change. Wording only: no number, statement, label or Lean changed." },
    {
      kind: "status",
      date: "2026-12-26",
      body: "Statement reworded on the owner taps of 2026-12-26 (13:12:03Z \"The doublet; h is its A+ part\", decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4ZtW16ujmMHUm2HxYRrynC; 14:17:20Z \"Restate both definitions\", decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1): σ₀⁸ is the Higgs doublet word and the Higgs boson its bar-even part A₊ (no symbol h for the boson here, since h = q − q⁻¹). Former wording: \"H = σ₀⁸ the Higgs boson word\"; \"moves the boson word\". The mathematics of items 1–4 is unchanged.",
    },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward link to a later chapter; the word is given in place; original wording: \"Let $e = \\\\sigma_0\\\\sigma_1\\\\sigma_0$ be the [electron](#def:electron-knot) word\"." },
    {
      kind: "status",
      date: "2026-12-04",
      body: "Lean, sorry-free: the whole statement is `QOU.ParticleSPolyRelations.electron_higgs_conjugation`, in conjugation form $e X e^{-1} = Y$, from `electron_vtx`, `electron_figEight`, `electron_borromean`, `electron_higgs`, `electron_figEight_commutator` (any commutative ring, any $h$) and `QOU.ElectronTwoOneInvolution.s0_hecke`, `s1_hecke`, `braid`, `electron_sq`, `electron_trace` (the two-dimensional representation, any commutative ring with $q$, $q^2 + 1$ units). Following the 2026-11-29 ruling, $4_1$ is read as the Higgs field and $\\sigma_0^8$ as the Higgs boson; these readings are ansätze.",
    },
    { kind: "note", date: "2026-12-14", body: "Formal counterpart (moved from prose): QOU.ParticleSPolyRelations.electron_higgs_conjugation" },
    { kind: "note", date: "2026-12-14", body: "The vanishing (2,1) character of the electron word is not formalised (moved from prose)." },
  ],
});
