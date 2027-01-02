import { proof } from "../../schema/builders";

export default proof({
  label: "prf:crossing-application-chains",
  title: "Proof of the crossing-application chain lemma",
  lean: { ref: "qou:QOU.Chronology.crossing_application_chains" },
  uses: [
    "lem:crossing-application-chains",
    "prop:braiding-induced-ordering",
    "def:braid-group",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «The Lean file `QOU/Core/NoClosedCausalChains.lean` proves (b) as `QOU.Chronology.not_closedChainAt_tick`, via the strict increase of the degree along chains (`tick_transGen_degree`); (c) as `closedChainAt_of_pow_eq_one` and its symmetric case; and the two examples as `braid_no_closedChainAt` and `perm_closedChainAt`. Part (a) is»" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): link on \"braid group\" to [braid group](#def:braid-group), a definition later in reading order; the braid relations are stated in the same sentence." },
  ],
});
