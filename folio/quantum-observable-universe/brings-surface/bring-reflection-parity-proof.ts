import { proof } from "../../schema/builders";

export default proof({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "The order 240 is now derived from the computed symmetry group of the map plus edge1978 (owner card tap 2026-12-11, \"All 9 (Recommended)\"); Riera–Rodríguez is corroboration." },
  ],
  label: "prf:bring-reflection-parity",
  title: "Proof of the reflection parity of the harmonics of Bring's surface",
  uses: ["prop:bring-reflection-parity"],
  cites: ["edge1978", "riera-rodriguez-1992"],
});
