import { remark } from "../../schema/builders";

export default remark({
  label: "rem:vertex-algebra-jet-relations-catalogue",
  title: "The QU/QUO and cohomological relations on the jet bundle",
  uses: [
    "prop:vertex-algebra-jet-relations",
    "rem:vertex-algebra-relations-catalogue",
    "meqou-foundations:rem:prolongation-categorical",
  ],
  cites: ["kassel1995", "jones1987", "yekutieli2010"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "J-5 is imposed level by level: centrality does not propagate from level 0, because the jet embedding does not preserve the centre." },
  ],
  tags: ["vertex-operator", "jet-prolongation", "brane-tower", "hecke-algebra", "relations", "catalogue"],
});
