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
    "quantum-observable-universe:def:bar-involution",
    "quantum-observable-universe:def:hecke-normal-form",
    "quantum-observable-universe:rem:vol-as-motivic-period",
    "quantum-observable-universe:prop:descartes-elliptic-curve",
    "quantum-observable-universe:conj:borromean-bloch-group-element",
    "quantum-observable-universe:conj:kashaev-volume-conjecture",
  ],
  cites: [
    "garoufalidis2013",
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
