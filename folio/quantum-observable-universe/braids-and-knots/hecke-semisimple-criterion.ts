import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-semisimple-criterion",
  title: "When the Hecke algebra $H_n(q)$ is semisimple",
  proofs: ["prf:hecke-semisimple-criterion"],
  lean: { ref: "qou:QOU.SchurWeyl.SemisimpleCriterion.isSemisimpleRing_hecke_iff" },
  uses: ["prop:hoefsmit-seminormal-form"],
  cites: ["dipper-james1987", "wenzl1988"],
  tags: ["hecke-algebra", "semisimple", "seminormal", "root-of-unity", "wedderburn"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Proved in Lean for every n, over a commutative ring, with exactly the hypotheses of the statement, in `BraidKnotOctonion/HeckeSemisimpleCriterion.lean`: (i) is `isSemisimpleRing_hecke_iff`, its form over a field `isSemisimpleRing_hecke_iff_of_isField`, and (ii) is `heckeSplitting`, whose components are the seminormal representations by definition (`repAll`). The seminormal relations at the axial distances that n cells need are `QOU/BraidsAndKnots/SeminormalGeneral.lean` (`SeminormalScalars.Bounded`). Lean numbers the algebra by its generators: `Hecke R q q⁻¹ m` is H_{m+1}(q). Axioms propext, Classical.choice, Quot.sound only.",
    },
  ],
});
