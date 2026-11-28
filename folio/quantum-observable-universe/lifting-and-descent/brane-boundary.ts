import { definition } from "../../schema/builders";

export default definition({
  label: "def:brane-boundary",
  defines: ["brane-boundary"],
  examples: ["ex:brane-boundary-su2"],
  lean: { ref: "qou:QOU.LiftingDescent.Descent.BraneBoundary", validation: "not_checked" },
  title: "Defining boundary of the brane",
  tags: ["brane-boundary", "kernel", "degeneracy-locus"],
  uses: ["lem:descent"],
});
