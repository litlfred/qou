import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-pair-cubic",
  title: "Proof of the photon-pair cubic and the 27-word expansion",
  uses: ["prop:photon-pair-cubic"],
  lean: { ref: "qou:QOU.Confinement.photon_pair_cubic" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "Item 1 is proved in the Hecke algebra itself, from the relations of two neighbouring generators.",
    },
  ],
});
