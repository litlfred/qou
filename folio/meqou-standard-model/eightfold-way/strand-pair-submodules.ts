import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strand-pair-submodules",
  title: "Two coloured strands split into exactly two simple parts",
  lean: {
    ref: "qou:MathlibExt.QuantumTensorSquare.strand_pair_submodules_every_item",
  },
  uses: ["meqou-foundations:prop:jimbo-braiding-commutes-with-coproducts", "prop:sl-n-color-framing", "meqou-foundations:prop:quantum-schur-weyl-duality"],
  cites: [],
  tags: ["quantum-group", "colour", "braid-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: MathlibExt.QuantumTensorSquare.strand_pair_submodules_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21223." },
    { kind: "status", date: "2026-12-27", body: "Issue #20727, bean qou-w2sm. Modules MathlibExt.QuantumTensorSquare.{Basic, Paths, Coefficients, StablePieces, Classification}. The operators are raise and lower on tables of coefficients; raise_e and lower_e give them on basis tensors. Main statement: stable_iff; the ideals and inclusions: piece_le_iff. The basis: eq_sum_part with symCoeff_sym, altCoeff_alt, altCoeff_sym, symCoeff_alt. Base ring: every commutative ring in which q and q^2+1 are units. Sorry-free." },
  ],
});
