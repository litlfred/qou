import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:trefoil-in-degree-three",
  title: "A solution for the trefoil in degree three from permutations",
  lean: { ref: "qou:MathlibExt.TileIntegral.Degree.trefoil_degreeThree", validation: "leanok" },
  proofs: ["prf:trefoil-in-degree-three"],
  uses: ["thm:solutions-from-representations", "thm:link-diagram-of-degree-k"],
  cites: [],
  tags: ["nahm-equation", "link-diagram", "trefoil", "reflection"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, standard axioms: `trefoil_degreeThree` in `MathlibExt/TileIntegral/DegreeTrefoil.lean`. The matrices, the relations at the crossings and all determinants are integers and are computed by the kernel (`trefoilColouring`, `trefoil_dets`), and then mapped to R. The factorisation of the matrices in the text was computed by a script and is not a separate Lean statement. The two fixed matrices were chosen by a search for small primes only." },
  ],
});
