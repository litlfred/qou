import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:window-keeps-partner",
  title: "A window factors over parts that do not meet, and keeps the partner of a pair",
  lean: { ref: "qou:MathlibExt.KeptPartner.pairState_bijective", validation: "leanok" },
  uses: ["def:rigid-monoidal-category"],
  proofs: ["prf:window-keeps-partner"],
  tags: ["entanglement", "duality", "causal", "antimatter", "window"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Proved in Lean, `MathlibExt/KeptPartner.lean`: item 1 is `Window.val_eq`, item 2 is `pairState_bijective`, item 3 is `eq_of_pairState`. Owner card answer 2027-01-02, verbatim option \"Yes, both (Recommended)\". Item 2 is standard for a rigid category; it is the algebra behind keeping the partner of a pair (bean qou-vwl3, docs/audits/2027-01-02-causal-past-and-kept-partners.md)." },
  ],
});
