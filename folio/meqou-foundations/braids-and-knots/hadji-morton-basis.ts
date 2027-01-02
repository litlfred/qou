import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hadji-morton-basis",
  title: "The basis of Hadji and Morton for the Homfly skein of the annulus",
  lean: { ref: "qou:QOU.OrientedSkein.OS.hadji_morton_basis_every_ring" },
  proofs: ["prf:hadji-morton-basis"],
  uses: ["prop:homfly-skein-of-the-annulus"],
  cites: ["morton-hadji2002", "hadji-morton-2009", "lukac-2001", "koike1989"],
  tags: ["homfly", "skein-module", "annulus", "schur-functions", "meridian"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 1). Lean: BraidKnotOctonion/OS/HadjiMortonEveryRing.lean, hadji_morton_basis_every_ring (parts 1 and 2); annulus_polynomial_rows in OS/AnnulusPolynomial.lean (part 3); hadji_morton_product in OS/HadjiMortonProduct.lean (part 4, one family of coefficients in N for all rings). The statement on characters of GL_N is not in these theorems. In Lean oriented tangles are the morphisms of a category given by the generators and relations of Brundan, not diagrams up to Reidemeister moves. OS/Diagram/Iso.lean has his Theorem 1.1, that the two agree, when s - 1/s is a unit; for other s, for example s = 1, Lean proves the theorem for the presented category. The annulus is the horizontal trace of this category; that this is the same as diagrams in the annulus is a modelling step that is not proved in Lean." },
  ],
});
