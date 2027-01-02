import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:em-coupling-projection",
  title:
    "The bare electromagnetic coupling and the torus knots of genus $4$",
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
  uses: ["meqou-geometry-and-mass:rem:two-strand-singlet-unit-trace", "meqou-geometry-and-mass:prop:torus-knot-generators", "meqou-foundations:def:aether-parameter"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-01, \"A Keep it as an assumption (Recommended)\": the form q[9][10] stays and its factor q is a named assumption. The former derivation of the numerator q^-1 as the square of the eigenvalue -1/s on the singlet is no longer given: its two rules hold together only at q = 1. The formula and all numbers stay. Derivation note: docs/audits/2027-01-01-factor-in-the-fine-structure-formula.md." },
    { kind: "status", date: "2027-01-01", body: "Owner card 2027-01-01 (21:43:55Z), \"A Name the assumption (Recommended)\": that the two torus knots of genus 4 set the electromagnetic coupling is an assumption of the model. prop:force-carrier-bring-uniqueness is no longer given as the reason for 9 and 10. The formula and all numbers stay." },
  ],
  computation: {
    engine: "python",
    script: "computations/probes/em_coupling_projection_probe.py",
    witness: "computations/probes/em-coupling-projection-probe.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
});
