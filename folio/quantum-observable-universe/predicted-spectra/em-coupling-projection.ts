import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:em-coupling-projection",
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Setup wording fixed (owner card 2026-12-07, 'Draft all fixes as PRs'): alpha_EM = q^-1/([9]_q[10]_q) lies in Frac(R), not R, since [9]_q[10]_q is not a unit; only the cleared relation lies in R. The numerator q^-1 is tr_tau(c^2 e_-), not tr_tau(e_-) = 1." },
  ],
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
  lean: { ref: "qou:QOU.Archimedean.isEmCoupling_iff",
    validation: "not_checked",
  },
  uses: ["thm:em-spectral-completeness", "prop:force-carrier-bring-uniqueness"],
  computation: {
    engine: "python",
    script: "computations/probes/em_coupling_projection_probe.py",
    witness: "computations/probes/em-coupling-projection-probe.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
});
