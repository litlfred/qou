import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photons-cannot-hear-tl-kernel",
  title: "Under the two-row Markov trace the photons cannot hear the Temperley–Lieb kernel",
  lean: { ref: "qou:QOU.PhotonInaudibleTL.trace_factors_through_TL" },
  uses: ["def:photon", "prop:photon-response-determines-q", "prop:q-integers-over-vacuum-ring"],
  cites: ["jones1985", "goodman-delaharpe-jones1989"],
  tags: ["photon", "markov-trace", "two-row-markov-trace", "temperley-lieb", "isospectral", "vacuum-ring", "ring-first"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-14",
      body: "Step 2 of the drum restatement (owner card 2026-12-14, \"All four, in order\"). Lean `QOU.PhotonInaudibleTL` over any commutative ring, abstract Hecke relations, no coordinates: `a_mul_antisym`, `b_mul_antisym`, `adjoin_mul_antisym`, `trace_antisym_eq_zero`, `photons_cannot_hear_antisym`, `trace_factors_through_TL`. Replaces the coordinate statement `QOU.PhotonAudibility.sign_inaudible_D` (Fin 6, field) as the carrier of rem:bring-isospectrality-question item 3. The closing converse (non-degeneracy on TL_3 at generic q) is cited, not proved here.",
    },
    { kind: "note", date: "2026-12-14", body: "Lean statement pending for the cited identification H_3(q)/(e) = TL_3 (moved from prose)." },
    { kind: "note", date: "2026-12-14", body: "Lean statement pending for the cited converse (non-degeneracy of the Jones trace form on TL_3) (moved from prose)." },
  ],
});
