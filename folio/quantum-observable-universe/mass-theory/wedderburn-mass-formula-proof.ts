import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wedderburn-mass-formula",
  title: "Proof of Three-invariant atomic mass formula",
  uses: ["thm:wedderburn-mass-formula"],
  authorNotes: [
    {
      kind: "caveat",
      body: "The nuclide-table cross-check has no certifying witness: atom-mass-complete-wedderburn.witness.json is not in computations/ and needs to be regenerated.",
    },
  ],
});
