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
    { kind: "status", date: "2026-12-07", body: "Backed by real Lean (owner ruling 2026-12-07: keep the statement, fund the construction; closes bean qou-jg3y). Lean ref repointed to atom_knot_exists_borromean in atom-knot-exists.lean, which supersedes the two caveats below: block inclusions braidShift (B_3 into B_{3(Z+N)}) and heckeShift (H_3 into H_{3(Z+N)}) are homomorphisms (relations checked); blockEmbed is the block-diagonal algebra map from the tensor power of H_3(q), built with Algebra.TensorProduct.lift from far commutation; atom_knot_exists constructs the braid w_{q^Z} w_{qbar^N} w_inter on 3(Z+N) strands for any proton and neutron braids and any connector exponents, and proves its Hecke image equals the block-diagonal image of T_p^{Z} tensor T_n^{N} times the connector image. Not formalised and not part of the statement: injectivity of the block-diagonal map, and the closure as a topological link. Sorry-free; axioms propext, Classical.choice, Quot.sound." },
    { kind: "caveat", date: "2026-12-07", body: "Lean ref repointed to the declaration that exists, QOU.BraidKnot.AtomKnot.exists (namespace drift). It remains vacuous (see the 2026-11-29 caveat): the statement is not backed by Lean. Open: an owner decision on the statement kind; bean qou-jg3y." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration AtomKnot.exists proves only that the structure AtomKnot has a term with the given $Z$ and $N$, witnessed by empty braid blocks; existence of a closed braid in $H_{3(Z+N)}(q)$ of atom type $(Z,N)$ is not formalised." },
  ],
});
