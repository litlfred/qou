import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:atom-knot-exists",
  title: "Existence of the atom-knot for any (Z, N)",
  lean: { ref: "qou:QOU.BraidKnot.AtomKnotExists.atom_knot_exists_borromean",
    validation: "not_checked",
  },
  uses: [
    "def:atom-knot",
    "def:borromean-baryon",
    "def:atomic-braid",
  ],
  tags: ["existence", "atom-knot", "borromean"],
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Lean: atom_knot_exists_borromean in atom-knot-exists.lean. Block inclusions braidShift (B_3 into B_{3(Z+N)}) and heckeShift (H_3 into H_{3(Z+N)}) are homomorphisms (relations checked); blockEmbed is the block-diagonal algebra map from the tensor power of H_3(q), built with Algebra.TensorProduct.lift from far commutation; for every (Z, N) with Z + N >= 1 and every choice of exponent for each connector crossing separately (interPart M eps; the def:atomic-braid type table is the instance typeTable Z chi), the braid w_{q^Z} w_{qbar^N} w_inter on 3(Z+N) strands with Borromean blocks has Hecke image equal to the block-diagonal image of the Borromean image to the tensor power Z+N, times the connector image. Not formalised and not part of the statement: injectivity of the block-diagonal map, the closure as a topological link, and uniqueness (prop:atom-knot-unique). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
});
