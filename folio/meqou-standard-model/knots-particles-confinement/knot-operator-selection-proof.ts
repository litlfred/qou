import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-operator-selection",
  title: "Proof of Knot operator selection via Frobenius dual",
  uses: ["prop:knot-operator-selection", "meqou-geometry-and-mass:prop:rosso-jones-hecke-canonical-bilinear-form", "meqou-foundations:def:frobenius-pairing", "meqou-geometry-and-mass:def:frobenius-dual-h3", "def:demand-profile"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"The formal check is `QOU.Archimedean.KnotOperatorSelection.knot_operator_selection_iii`, which proves the four items for every real $q$. $\\square$\"" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): — [`MarkovGramDegenerate.lean`](../../quantum-observable-universe/lean/QOU/QBeta/MarkovGramDegenerate.lean) (cited for: on $H_n$ itself $\\det G = 0$ exactly, the $(1^3)$ block being the radical)" },
    {
      kind: "note",
      date: "2026-09-15",
      body:
        "**🟧 OWNER RULING 2026-09-15 settles the symbol: `tr(id_A)` is the quantum dimension `dim_q(A)`, the Euler characteristic of an object IN THE QOU CATEGORY — so it is q-DEPENDENT.** **This block's reading is the one the owner selected.** `[2]_q = q + q^-1 = 2.0108968667` at the proton `q_0` is `dim_q` of the fundamental `V_1`, and under the ruling that IS the categorical Euler characteristic. Nothing here changes; the note is recorded so a reader meeting `-6` or `2` elsewhere knows those are topological Euler characteristics of a state bundle, a different object. Register entry in `notation/notation-collisions.md`; bean `qou-2uf0`.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): [RJ interpretation](#rem:rj-inner-product-interpretation)" },
  ],
});
