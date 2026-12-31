import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exterior-states-of-a-sum",
  title: "The exterior states of a sum split",
  tags: ["exterior-power", "ladder", "charge", "pre-transcription"],
  proofs: ["prf:exterior-states-of-a-sum"],
  lean: { ref: "qou:MathlibExt.ForceOfAStrand.exterior_states_of_a_sum_complete", validation: "leanok" },
  uses: ["def:exterior-states-of-a-sum", "prop:raising-maps", "def:strand-degree", "def:rigid-monoidal-category", "def:independent-strands", "def:elementary-strand"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "General theory of strands of degree k. Owner card tap 2026-12-29 17:26:30Z, option \"Plan and prove\"; owner message 17:34:33Z, \"go ahead and make the changes assume all lean works\". Lean: MathlibExt/ExteriorStatesOfASum.lean, exterior_states_of_a_sum (the universal property for each pair i, j, the top level, the phases) and sum_splits (the direct sum), mixed_rule_unique and mixed_rule_unit (item 4). That independence gives scalar endomorphisms of the product is on the branch of PR 21559 (def:independent-strands)." },
  ],
});
