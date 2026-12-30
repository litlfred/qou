import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-semisimple-criterion",
  title: "When the Hecke algebra $H_n(q)$ is semisimple",
  proofs: ["prf:hecke-semisimple-criterion"],
  lean: { ref: "qou:QOU.SchurWeyl.UniformSplitting.hecke_semisimple_criterion" },
  uses: ["prop:hoefsmit-seminormal-form"],
  cites: ["dipper-james1987", "wenzl1988"],
  tags: ["hecke-algebra", "semisimple", "seminormal", "root-of-unity", "wedderburn"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Proved in Lean for every n, every commutative ring R and every unit q, as `hecke_semisimple_criterion` in `BraidKnotOctonion/HeckeSplittingUniform.lean`: its first part is (i), its second part is (ii), with the isomorphism given by the seminormal representations. Necessity in (i), the separation of tableaux by contents and the form over a field (`isSemisimpleRing_hecke_iff_of_isField`) are in `BraidKnotOctonion/HeckeSemisimpleCriterion.lean`. The seminormal relations at the axial distances that n cells need are `QOU/BraidsAndKnots/SeminormalGeneral.lean` (`SeminormalScalars.Bounded`). Lean numbers the algebra by its generators: `Hecke R q q⁻¹ m` is H_{m+1}(q). Axioms propext, Classical.choice, Quot.sound only.",
    },
  ],
});
