import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electrical-braid-relation",
  lean: { ref: "qou:MathlibExt.Electrical.electrical_braid" },
  title: "The electrical braid relation: a T-section equals a Π-section",
  uses: ["def:electrical-network", "prop:ohm-local-yang-baxter"],
  cites: ["lam-pylyavskyy2015", "kennelly1899"],
  proofs: ["prf:electrical-braid-relation"],
  tags: ["electrical-network", "braid-relation", "kennelly", "star-mesh", "two-port"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Braid interactions plan, research R1 (owner tap 2026-12-18 \"Yes, Lean first\"; \"Yes, one PR each\"). Lean, sorry-free and already on main: `MathlibExt/Electrical/NonabelianKron.lean` (`electrical_braid` for item 1, `electrical_braid_matrix` for item 2); item 3 `MathlibExt/Electrical/ElectricalBraidFamily.lean` (`electrical_braid_deformed`, added 2026-12-18 after the owner upload of arXiv:1103.3475v3, Remark 4.1; owner tap \"Add to PR 15517 + library ingest\"). Commutative k and any k-algebra A; no order, no division beyond the one unit S. Vacuum-ring tier: needs neither transcription nor observability.",
    },
  ],
});
