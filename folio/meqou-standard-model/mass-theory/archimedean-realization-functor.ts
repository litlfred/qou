import { definition } from "../../schema/builders";

export default definition({
  label: "def:archimedean-realization-functor",
  defines: ["archimedean-realization-functor"],
  title: "Archimedean realization functor $\\mathcal{R}_{\\mathrm{top}}$",
  tags: ["realization-functor", "archimedean", "motivic", "observable", "macroscopic-limit"],
  uses: [
    "meqou-foundations:def:adelic-base-ring",
    "def:motivic-mass-measure",
    "meqou-foundations:def:spatial-realization-functor",
    "meqou-geometry-and-mass:def:algebraic-quantum-volume",
  ],
  cites: ["tate1967", "kashaev1997", "murakami-murakami2001"],
  lean: {
    ref: "qou:QOU.BraidsKnots.ArchimedeanRealizationFunctor",
    validation: "not_checked",
  },
});
