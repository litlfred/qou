import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-deformed-nuclear-models-comparison",
  computation: {
    engine: "mpmath",
    script: "computations/q_pinning_50_digit.py",
    witness: "computations/q-pinning-50-digit.witness.json",
    status: "verified",
  },
  title:
    "$q$-deformed nuclear and atomic models ($\\mathrm{SU}_q(2)$ rotor, $q$-oscillator, Elliott $\\mathrm{SU}(3)$)",
  interprets: "conj:magic-numbers-from-q",
  uses: ["meqou-geometry-and-mass:def:q-angular-momentum", "meqou-standard-model:prop:shell-schur-weyl-self-duality"],
  cites: ["minkov1996", "raychev1998", "mayer1955", "elliott1958", "negadi1992"],
  tags: [
    "magic-numbers",
    "quantum-groups",
    "su_q_2-rotor",
    "q-deformed-oscillator",
    "elliott-su3",
    "atomic-aufbau",
    "literature-comparison",
    "interpretation",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-9 integration of PR #21983 (QOU.Nuclear.GiantQuadrupoleResonanceEffectiveMassAndPygmyDipoleBridge; " +
        "witness gqr-effective-mass-and-pygmy-dipole.witness.json): completes the giant-resonance " +
        "triad, cutting bare-nucleon ISGQR error 6.85x to 1.92% median (40Ca -0.03 sigma), exact " +
        "4 pi m_1(E2) = 25 m_1(E0) (0 residual), and Tamii 2011 208Pb PDR (-0.60 sigma).",
    },
  ],
});
