import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:vertex-algebra-jet-presentation",
  title: "Presentation of the QOU vertex algebra on the jet bundle",
  tracking: ["qou-0krv"],
  uses: [
    "conj:vertex-algebra-presentation",
    "rem:vertex-algebra-jet-relations-catalogue",
    "prop:vertex-algebra-jet-relations",
    "def:recursive-brane-tower",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Split from prop:vertex-algebra-jet-relations by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rules 1 and 4), tracked by qou-0krv. The proposition keeps the proved parts (idempotence of the descent projection, J-5); the claim that the 24 relations present the jet algebra had no proof and its Lean reference was an Euler-characteristic constant." },
  ],
  cites: ["kassel1995", "jones1987", "yekutieli2010"],
  tags: ["vertex-operator", "jet-prolongation", "brane-tower", "presentation", "conjecture"],
});
