import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:knot-cyclotomic-expansion",
  title: "Habiro's cyclotomic expansion of the coloured Jones polynomials of a knot",
  lean: {
    ref: "qou:QOU.BraidKnot.HabiroEveryKnot.habiro_theorem",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:thm:knot-habiro-cyclotomic-expansion", "prop:cyclotomic-expansion-criterion", "meqou-geometry-and-mass:thm:coloured-jones-twist-knots"],
  cites: ["habiro2008"],
  proofs: ["prf:knot-cyclotomic-expansion"],
  tags: ["cyclotomic-expansion", "coloured-jones", "habiro", "habiro-ring", "kashaev", "knot-invariant", "classical", "commutative-ring"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Lean (bean qou-hbcy, issue 20974): `habiro_theorem` in `BraidKnotOctonion/HabiroElementOfKnot.lean` states the three items for a braid whose permutation is one cycle, with N = d + 1, u = T and q = T^4 (`qT4` substitutes T^4 for the variable). Item 1 is `cyclotomic_expansion` in `BraidKnotOctonion/HabiroEveryKnot.lean`; it applies `exists_cyclotomic_expansion` to `interpolates` and `symmetric`. The steps are in `MathlibExt/HabiroKnot`: `Paths` (`amp`, `amp_eq_zero`, `amp_restrict`, `amp_shift`), `Integrality` (`nF_mem`, `periodic_of_mem`), `Operators` (`jonesPoly_eq`), `Lowering` (`co_step`, `rOp_comm_dE`, `cF_succ`), `Knot` (`amp_closed`, `cF_shift`, `even_wr_add`, `colouredJones_symm`). Item 2 is `exists_habiro_element`, item 3 uses `kashaevEnh_openInv`.",
    },
  ],
});
