import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:solutions-from-representations",
  title: "Representations with pseudo-reflections as meridians solve the equations of any degree",
  lean: { ref: "qou:MathlibExt.TileIntegral.Degree.Colouring.colouring_peak", validation: "leanok" },
  proofs: ["prf:solutions-from-representations"],
  uses: ["thm:link-diagram-of-degree-k"],
  cites: ["cho2014-existence", "inoue-kabaya2010", "garoufalidis-thurston-zickert2011", "yoon2018-potential"],
  tags: ["nahm-equation", "link-diagram", "gluing-equations", "link-group"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, standard axioms: `Colouring.colouring_peak` in `MathlibExt/TileIntegral/DegreeTransvection.lean`, for any k, any closed diagram and any commutative ring. `Colouring` is the data of the statement, where an arc is the pair of its two regions; `Colouring.General` is general position, and the units are in `Colouring.solution`. The maps of the regions have any unit determinant; the first version had determinant one. The algebra of a crossing is `Local` and `Cell` in `DegreeLocal.lean` and `DegreeSolution.lean`; the rules for leading minors of g + y x are in `Elimination.lean`. Lean has linear maps of R^k and covectors in place of matrices and rows; `ofEnd` and `ofDual` give their coefficients. By hand only: that a homomorphism of the link group with pseudo-reflections as meridians gives such a colouring, and the remark on the flags. The formulas were first found and then tested modulo a prime for k = 2 to 5 with both signs." },
  ],
});
