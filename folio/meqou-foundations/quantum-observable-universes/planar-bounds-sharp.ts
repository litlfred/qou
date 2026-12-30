import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:planar-bounds-sharp",
  title: "The conditions for planar strands cannot be weakened",
  proofs: ["prf:planar-bounds-sharp"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.planar_bounds_sharp",
    validation: "not_checked",
  },
  uses: ["thm:strands-are-planar"],
  tags: ["temperley-lieb", "quantum-group", "root-of-unity"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Proved over any nonzero commutative ring, with an explicit map. Lean: MathlibExt/QuantumSL2/NonPlanar.lean (block, equivariant_block, block_bot). The statement concerns maps that commute with K, E and F. It does not construct a braided category in which the map is a morphism.",
    },
  ],
});
