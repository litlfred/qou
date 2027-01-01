import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:averaged-crossing-is-not-a-braid",
  title: "The mean of a crossing and its inverse is not a braid",
  lean: { ref: "qou:QOU.Nuclear.EpCanonicalB3HeckeObstruction.no_hom_maps_averaged_to_braid_image" },
  proofs: ["prf:averaged-crossing-is-not-a-braid"],
  uses: ["def:typed-crossing-operator"],
  tags: ["hecke-algebra", "braid-group", "typed-crossing", "nucleon"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-v1a8, mean crossings, mirror traces and colour cluster). Lean, sorry-free, in `EpCanonicalB3HeckeObstruction`: `no_hom_maps_averaged_to_braid_image` (a, for any ring with a homomorphism that sends the crossing to q and its inverse to 1/q, and any element whose value is a power of q), from the inequality `averaged_letter_not_braid_image_orderedRing`. Part (b) with the second character is on paper only; `coprime_rational_multi_averaged_not_braid_power` has the inequality behind it for rational q, by another argument. The characters of the Hecke algebra are not built in this file." },
  ],
});
