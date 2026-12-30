import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jet-prolongation-categorical-jet",
  title: "Proof that the base algebra is a direct summand of $J^1(S)$",
  lean: { ref: "qou:JetModuleSplitting.jet_every_item" },
  uses: ["lem:jet-prolongation-categorical-jet"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): The Lean declaration `JetModuleSplitting.jetRetract_comp_jetSection` proves $r \\circ \\ell = \\mathrm{id}$ for every commutative $R$-algebra $S$, and `ker_jetRetract` with `kaehlerEquivKerJetRetract` identifies $\\ker r$ with $I/I^2 = \\Omega^1_{S/R}$, with no hypothesis beyond commutativity." },
  ],
});
