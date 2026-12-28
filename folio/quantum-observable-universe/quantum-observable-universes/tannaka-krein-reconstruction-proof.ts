import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tannaka-krein-reconstruction",
  title: "Proof of Tannaka--Krein reconstruction of the quantum gauge group",
  uses: [
    "prop:tannaka-krein-reconstruction",
    "prop:braiding-eigenvalue-extraction",
    "def:quantum-observable-universe",
    "def:quantum-su2",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): Lean's `pointEquiv` builds the bijection from the universal property of the quotient ring; `Intertwines.tmul` proves closure under the tensor-matrix product; `instBialgebraCoend` packages the bialgebra structure on $H_D$." },
  ],
  lean: { ref: "qou:QOU.tannaka_krein_every_item" },
});
