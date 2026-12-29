import { remark } from "../../schema/builders";

export default remark({
  label: "rem:skein-mass-linking-coefficient",
  title: "The linking coefficient $Q(q)$ and the scope of linearity in the skein-mass lemma",
  interprets: "lem:skein-mass-from-linking",
  uses: ["lem:skein-mass-from-linking", "meqou-geometry-and-mass:prop:torus-link-simplicial-volume-zero"],
  tags: ["skein", "linking", "hadron-mass"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from lem:skein-mass-from-linking and its proof by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 3). The Lean skein_mass_from_linking_of_resolution takes Q as a real number and the mass as a linear map on a real module; that Q is a Laurent polynomial in Z[q^{+-1}], the torus-knot case (cited: Seifert-fibred complements have volume 0) and the discussion of why (L) is restricted are not formalised and moved here.",
    },
  ],
});
