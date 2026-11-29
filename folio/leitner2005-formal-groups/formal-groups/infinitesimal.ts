import { definition } from "../../schema/builders";

export default definition({
  label: "def:infinitesimal",
  title: "Definition 4.1.5 (Infinitesimal)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.IsInfinitesimal", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc`; no `sorry`): `IsInfinitesimal A` says $A$ is a local ring and $k\\to A\\to A/\\mathfrak{m}$ is bijective. The profinite topology is not part of the Lean statement." },
  ],
  tags: ["infinitesimal", "profinite-algebra"],
  uses: [],
  cites: ["leitner2005"],
});
