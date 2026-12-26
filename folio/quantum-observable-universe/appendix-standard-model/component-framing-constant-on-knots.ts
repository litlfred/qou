import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:component-framing-constant-on-knots",
  title: "A per-strand framing that is constant along each closed component is constant on a knot closure, so a knot word with total twist 3Q carries Q on every strand",
  lean: { ref: "qou:QOU.StandardModel.ComponentFraming.constant_of_transitive" },
  uses: ["def:strand-twist-datum"],
  tags: ["framing", "braid-closure", "twist-multiset"],
  proofs: ["prf:component-framing-constant-on-knots"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers ComponentFraming. Integer framings on Fin n. Sorry-free, no measured value." },
  ],
});
