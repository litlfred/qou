import { proof } from "../../schema/builders";

export default proof({
  label: "prf:beta-decay-transfer-matrix",
  title: "Proof of Beta decay as a universal matrix-valued polynomial in $q$",
  uses: ["prop:beta-decay-transfer-matrix"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "The decay formula at a generator and its $1/z$ normalisation onto $E_0$ lie outside this proof: the proposition claims only the scalar decay matrix, and the normalisation is a choice, not derived." },
  ],
});
