import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vacuum-network-principles",
  of: "prop:vacuum-network-principles",
  title: "Proof of the vacuum network principles",
  uses: ["prop:vacuum-network-principles"],
  lean: { ref: "qou:MathlibExt.Electrical.VacuumPrinciples.vacuum_network_principles" },
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Lean, sorry-free: `tellegen`, `tellegen_closed`, `thomson_split`, `thomson_min`, `rayleigh_variation`, `mean_value`, `maximum_principle` in `MathlibExt/Electrical/VacuumPrinciples.lean`." },
  ],
});
