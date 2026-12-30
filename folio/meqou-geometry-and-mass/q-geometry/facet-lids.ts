import { definition } from "../../schema/builders";

export default definition({
  label: "def:facet-lids",
  title: "Lids over a face of Bring's surface",
  defines: ["facet-lids"],
  tags: ["bring", "network", "named-choice"],
  uses: ["meqou-foundations:def:brings-surface"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "The definition behind row N72 of the named choices, in the words of that row. Owner card tap by Carl 2026-12-29 19:40:36Z, relayed by the coordinator: \"Yes, and split the mixed ones\" on \"Turn the name-only rows N5, N74 and N72 into definitions too?\". No Lean declaration of this paper is attached to it." },
  ],
});
