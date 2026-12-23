import { definition } from "../../schema/builders";

export default definition({
  label: "def:dequantised-action",
  title: "Dequantised action",
  uses: ["def:categorical-action", "lem:degree-max-plus-homomorphism"],
  defines: ["dequantised-action"],
  cites: ["lawvere1973", "viro2001", "baez-fong2018"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body:
        "Owner card 2026-12-23, \"Theorem with the action\": the definition covers every endomorphism with nonzero trace, so every braid word with nonzero trace, and positivity is asked only where degrees are optimised. Former wording: every structure constant, every trace and every nonzero coefficient was required to have positive leading coefficient.",
    },
  ],
  tags: ["least-action", "categorical-action", "tropical", "dequantisation", "enriched-category"],
});
