import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:modular-s-transform-q-q-tilde",
  title:
    "Modular $S$-transform $q \\leftrightarrow \\tilde q = \\exp(-2\\pi i / \\tau)$ for Hecke parameter analytic continuation",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.ModularSTransformQQTilde",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:def:bar-involution",
    "meqou-foundations:def:hecke-normal-form",
    "meqou-standard-model:rem:vol-as-motivic-period",
    "meqou-geometry-and-mass:prop:descartes-elliptic-curve",
    "meqou-standard-model:rem:borromean-bloch-group-element-significance",
    "meqou-standard-model:conj:kashaev-volume-conjecture",
  ],
  cites: [
    "garoufalidis-kashaev2017",
    "kashaev1997",
    "neumann-zagier1985",
    "kashaev-tirkkonen2014",
  ],
  tags: [
    "tier:S",
    "modular-s-transform",
    "duality-d14",
    "q-tilde",
    "root-of-unity",
    "tqft",
    "axiom-class",
    "open-problem",
  ],
});
