import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:em-coupling-projection",
  title:
    "Electromagnetic coupling from the antisymmetric braiding and force-carrier crossings",
  tags: [
    "electromagnetic",
    "fine-structure-constant",
    "coupling",
    "braiding",
    "q-integer",
    "crossing",
    "involution",
    "fibre-functor",
    "chern-simons",
    "descent-decomposition",
    "exceptional-divisor",
  ],
  lean: { ref: "qou:QOU.Archimedean.EmCouplingProjectionStatement.em_coupling_projection_statement",
    validation: "not_checked",
  },
  uses: ["thm:em-spectral-completeness", "rem:em-spectral-singlet-unit-object", "prop:force-carrier-bring-uniqueness"],
  computation: {
    engine: "python",
    script: "computations/probes/em_coupling_projection_probe.py",
    witness: "computations/probes/em-coupling-projection-probe.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
});
