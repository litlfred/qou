import { proof } from "../../schema/builders";

export default proof({
  label: "prf:confined-knot-binding",
  title: "Proof of Confined knot binding mechanism: character ratio decomposition per jet level",
  uses: ["prop:confined-knot-binding"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Witness: `computations/confined-knot-binding.witness.json`." },
  ],
});
