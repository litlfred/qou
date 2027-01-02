import { proof } from "../../schema/builders";

export default proof({
  label: "prf:motivic-perpetual-obstruction",
  title: "Proof of the motivic perpetual obstruction",
  uses: ["thm:motivic-perpetual-obstruction", "def:motivic-galois-character"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): The Lean declaration `QOU.LiftingDescent.motivic_perpetual_obstruction_frobenius_ge` proves the theorem as stated, with the bound on $\\lvert\\varphi(F_p)\\rvert$ as an explicit hypothesis." },
  ],
});
