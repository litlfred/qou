import { remark } from "../../schema/builders";

export default remark({
  label: "rem:landauer-kms-duality-and-tier1-refutation",
  interprets: "def:quantum-entropy",
  title:
    "Macroscopic KMS passivity and Landauer erasure work versus single-bond and single-crossing non-thermodynamic algebra",
  uses: [
    "def:quantum-entropy",
    "def:quantum-temperature",
    "def:quantum-pressure",
    "prop:q-game-of-life",
    "rem:markov-trace-gibbs-free-energy",
    "prop:weak-kms-passivity-and-neutron-lifetime",
  ],
  cites: [
    "landauer1970",
    "bennett1973",
    "pusz-woronowicz1978",
    "jones1987",
    "wenzl1988",
  ],
  tags: [
    "landauer-erasure",
    "kms-passivity",
    "quantum-entropy",
    "free-energy",
    "markov-trace",
    "reversible-computation",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-16",
      body: "Synthesises the corpus's Tier-2 thermodynamic entropy (def:quantum-entropy, 2026-12-07 ruling), Pusz–Woronowicz KMS ground-state passivity (thm:weak-kms-passivity-and-neutron-lifetime), and N24 slot-cost sign bit (2026-12-14 audit: chart sign M(W) <= 0 is derived for all q > 0, coupling sign sgn lambda is one Z/2 bit) while recording the two proved structural boundaries: single-bond H_2 negative state-sum summand (rem:markov-trace-gibbs-free-energy) and the 42x scale separation refuting naive Tier-1 per-crossing Landauer identification (beans exal, egor, nhyq; 2026-07-04 audit).",
    },
  ],
});
