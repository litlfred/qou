import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:generic-qou-flavor-yukawa-fcnc-and-jarlskog",
  title:
    "$(N_g, N_H)$ Yukawa parameter-counting identities, single- vs two-doublet FCNC commutator relations, and Jarlskog $3 \\times 3$ determinant factorization",
  lean: {
    ref: "qou:QOU.StandardModel.GenericQOUFlavorYukawaParameterExhaustionAndFCNCBridge.generic_qou_flavor_yukawa_fcnc_and_jarlskog_package",
  },
  uses: [
    "def:standard-model",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "kobayashi-maskawa1973",
    "glashow-iliopoulos-maiani1970",
    "jarlskog1985",
    "weinberg1979",
  ],
  proofs: ["prf:generic-qou-flavor-yukawa-fcnc-and-jarlskog"],
  tags: [
    "flavor-physics",
    "yukawa-couplings",
    "fcnc",
    "jarlskog-invariant",
    "cp-violation",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Machine-checked over any commutative ring `R` and finite generation index type `ι` (`0 sorry`, standard Lean axioms `[propext, Classical.choice, Quot.sound]`, zero `[Field]` or `Matrix` binders) in `QOU/StandardModel/GenericQOUFlavorYukawaParameterExhaustionAndFCNCBridge.lean` (`generic_qou_flavor_yukawa_fcnc_and_jarlskog_package`). Companion 85-dps `(N_g, N_H)` grid, PDG 2024 Jarlskog scale, and multi-Higgs FCNC bounds live in Volume IV (`rem:generic-qou-flavor-yukawa-fcnc-and-jarlskog-comparison`).",
    },
  ],
});
