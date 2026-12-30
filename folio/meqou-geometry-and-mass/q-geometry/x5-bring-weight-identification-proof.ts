import { proof } from "../../schema/builders";

export default proof({
  label: "prf:x5-bring-weight-identification",
  title: "Proof of $\\mathbb{Z}_5$-weight identification: $x$ on $\\mathcal{X}_5$ matches $w_1$ on Bring",
  lean: { ref: "qou:QOU.BraidKnotOctonion.QuinticBringWeight.weight_match_every_item" },
  uses: [
    "prop:x5-bring-weight-identification",
    "prop:x5-z5-automorphism",
    "meqou-foundations:prop:lagrange-resolvent-transform",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration named by the result proves the root-of-unity identity $\\zeta_5^4=\\zeta_5^{-1}$ that makes the two weight conventions agree; the same file proves the eigenvalue of the coordinate pullback on $\\mathcal{X}_5$ and the shift eigenvalue of the Lagrange resolvent on coefficient vectors. The independence of the powers and the isomorphism of spans are not formalised." },
    { kind: "note", date: "2026-12-14", body: "Formal counterpart (moved from prose): last step = weight_match_iso; eigenvalue = lagrangeResolvent_shift_eigenvalue" },
  ],
});
