import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:homfly-skein-of-the-annulus",
  title: "The Homfly skein of the annulus is a polynomial algebra",
  lean: { ref: "qou:QOU.OrientedSkein.OS.annulus_polynomial_turns" },
  proofs: ["prf:homfly-skein-of-the-annulus"],
  uses: [],
  cites: ["morton-2001-skein-murphy", "turaev1988-solid-torus", "hoste-kidwell1990"],
  tags: ["homfly", "skein-module", "annulus", "solid-torus"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 1). Lean: BraidKnotOctonion/OS/AnnulusPolynomial.lean, annulus_polynomial_turns (part 2, every ring); morton_annulus_comm in OS/MortonAnnulus.lean (part 1). In Lean oriented tangles are the morphisms of a category given by the generators and relations of Brundan, not diagrams up to Reidemeister moves. OS/Diagram/Iso.lean has his Theorem 1.1, that the two agree, when s - 1/s is a unit; for other s, for example s = 1, Lean proves the theorem for the presented category. The annulus is the horizontal trace of this category; that this is the same as diagrams in the annulus is a modelling step that is not proved in Lean. The proof of the generators on this page, by descending diagrams, is not the one in Lean. The sentence on satellites is not in Lean." },
  ],
});
