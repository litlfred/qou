import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Conjecture to remark (card cmsg_01CLiYvjTLE97k3bqmy2GDQMBjvCYijFwVBJ5Dw7VYHYcJ): a requirement for agreement with an observed bound, with no mechanism defined. No content removed.", see: "docs/audits/2027-01-02-particle-and-molecule-conjectures.md" },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **EMPIRICAL-IN-STATEMENT; NOT-A-CONJECTURE.** A phenomenological requirement (E_QG at or above the Planck energy, GRB bound) with no defined projection mechanism. The Lean Prop takes the fractional variation as a free function, satisfied by 0. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
  ],
  label: "rem:dispersion-suppression-scale",
  renamedFrom: ["conj:dispersion-suppression-scale"],
  title:
    "Archimedean suppression of the aether $q$-dispersion below the gamma-ray-burst bounds",
  uses: [
    "meqou-foundations:def:information-speed-of-light",
    "meqou-geometry-and-mass:def:one-dim-qou-channel",
    "rem:dsr-planck-scale-phenomenology",
  ],
  cites: ["abdo2009"],
  lean: {
    ref: "qou:QOU.Information.DispersionSuppressionScale.dispersion_suppression_scale"
  },
  tags: [
    "dispersion",
    "lorentz-invariance",
    "planck-scale",
    "falsifiability",
    "information-theory",
  ],
});
