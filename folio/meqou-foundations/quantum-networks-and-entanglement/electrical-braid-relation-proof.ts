import { proof } from "../../schema/builders";

export default proof({
  label: "prf:electrical-braid-relation",
  of: "prop:electrical-braid-relation",
  title: "Proof of the electrical braid relation",
  uses: ["prop:electrical-braid-relation"],
  lean: { ref: "qou:MathlibExt.Electrical.electrical_braid_relation" },
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Lean, sorry-free: item 1 `electrical_braid` (both sides expanded to 1 + S e + b f + ab ef + bc fe), item 2 `electrical_braid_matrix` (the four relations checked entrywise, then item 1), item 3 `electrical_braid_deformed` (same expansion with the factor t)." },
  ],
});
