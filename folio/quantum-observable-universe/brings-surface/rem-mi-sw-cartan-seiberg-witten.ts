import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mi-sw-cartan-seiberg-witten",
  title: "Triviality of the SU(2)-bundle and the Cartan component as the SW differential",
  interprets: "lem:mi-sw-abelianisation-cartan",
  uses: ["lem:mi-sw-abelianisation-cartan", "prop:su2-bundle-sphere-trivial", "prop:principal-bundle-smooth-section", "rem:color-bundles"],
  tags: ["seiberg-witten", "abelianisation", "cartan-reduction", "open-derivation"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The smoothing step is proved: `prop:principal-bundle-smooth-section`. The notes below that call it open are superseded." },
    { kind: "status", date: "2026-12-11", body: "Moved here from `lem:mi-sw-abelianisation-cartan` (its former item 1 argument and item 3, kept verbatim) by the result-completeness drain (owner standing rule 2026-12-11, rule 3). The bundle classification over $S^2$ is standard but has no checked source in folio/references; the identification $A^0 = X\\,dz$ is an assumption, which `conj:mi-sw-abelianisation` states as part of its abelianisation hypothesis." },
    { kind: "note", date: "2026-12-22", body: "The triviality is now `prop:su2-bundle-sphere-trivial`, proved in Lean for continuous bundles. This closes the note of 2026-12-14 below; the smoothing of a continuous section stays unformalised." },
    { kind: "note", date: "2026-12-14", body: "Lean statement pending for the triviality of principal SU(2)-bundles over S^2 (moved from prose)." },
  ],
});
