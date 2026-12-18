import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:convention-d-is-hecke-twist",
  title: "The two-row Markov parameter is the ribbon twist of the Hecke crossing",
  lean: { ref: "qou:QOU.ConventionDRibbon.convention_d_of_markov" },
  uses: ["rem:exclusion-forces-convention-d", "conj:vacuum-ring-sqrt-q"],
  cites: ["turaev1994", "kassel1995", "jones1985", "goodman-delaharpe-jones1989"],
  tags: ["two-row-markov-trace", "ribbon", "twist", "markov-trace", "temperley-lieb", "vacuum-ring", "ring-first"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-14",
      body: "Step 4 of the drum restatement (owner card 2026-12-14, \"All four, in order\"). Lean `QOU.ConventionDRibbon` over any commutative ring with an abstract partial trace (loop and zigzag rules), no matrices: `hecke_of_tl`, `curl_hecke`, `convention_d_of_markov`, `curl_rescaled`. The categorical kink lemma (curl of the braiding = twist) is `QOU.PreTranscription.T0KinkLemma.ptrRight_braiding_eq_twist`, and `T2KinkTwistDimension` has z_N = q^N/[N]; neither had a content block. Here they are cited from the literature, not re-proved.",
    },
    { kind: "note", date: "2026-12-14", body: "Lean statement pending for the two cited facts (curl of the braiding is the twist; q - e is the Hecke generator of Temperley-Lieb) (moved from prose)." },
  ],
});
