import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-redei-triple-symbol",
  title: "Speculative $q$-deformed Rédei triple symbol from continued-fraction links",
  uses: ["quantum-observable-universe:prop:stern-brocot-lawvere-cuts"],
  cites: [
    "kim2020-arith-cs1",
    "chung-kim-kim-park-yoo2024",
    "balasubramanian-fliss-leigh-parrikar2017",
    "cochran1985",
    "hoste1984",
    "murakami1986",
    "morishita2002",
  ],
  tags: ["tier:speculative", "arithmetic-topology", "continued-fractions", "redei-symbol", "borromean"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-02",
      body: "Moved here from the main monograph on owner instruction (bean qou-fvl2, issue #10849). Two-prime baseline checked exactly on all 120 prime pairs below 60 (classical; script not committed). Enriched with arithmetic Chern–Simons and multi-boundary link-entanglement prior art (kim2020-arith-cs1, chung-kim-kim-park-yoo2024, balasubramanian-fliss-leigh-parrikar2017). No Lean; no empirical inputs.",
    },
    {
      kind: "status",
      date: "2026-12-27",
      body: "Restated with a fixed three-slot diagram: as first worded, any computable rule could encode the Rédei symbol, so the conjecture could not be refuted. Old wording in the fsh-guts Recycle Bin (retired-blocks/speculative-open-problems/q-redei-triple-symbol-2026-12-27). A Rédei-symbol calculator (Stevenhagen's normalisation) is symmetric under all six permutations on the 802 admissible prime triples below 400, as Rédei reciprocity requires. Owner card 2026-12-27: \"Restate it as drafted\".",
    },
  ],
});
