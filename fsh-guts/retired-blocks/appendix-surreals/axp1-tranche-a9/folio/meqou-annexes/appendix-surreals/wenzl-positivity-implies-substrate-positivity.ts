import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:haploid-aether-q-system",
  renamedFrom: [
    "conj:wenzl-positivity-implies-aether-positivity",
    "conj:wenzl-positivity-implies-substrate-positivity",
  ],
  title:
    "A haploid aether in $\\mathrm{Rep}\\,\\mathrm{SU}_q(2)$ at real $q$ is equivalent to a Q-system",
  uses: ["meqou-geometry-and-mass:prop:haploid-aether-q-system-uqrep", 
    "meqou-foundations:def:frobenius-hopf-aether",
    "prop:thermal-reflection-positivity-haar",
  ],
  cites: [
    "carpi-gaudio-giorgetti-hillier2023",
    "giorgetti-yuan-zhao2024",
    "woronowicz1988",
    "wenzl1988",
  ],
  lean: {
    ref: "qou:QOU.OperatorAlgebra.haploid_exists_isStandardQSystem_uqRep",
    validation: "leanok",
  },
  tracking: ["qou-t3wz"],
  tags: [
    "archimedean-bridge",
    "c-star-frobenius",
    "q-system",
    "wenzl-positivity",
    "yang-mills",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-15",
      body:
        "Restated from the conjecture that Wenzl positivity implies aether $C^*$-Frobenius positivity. Owner card tap 17:27:31Z 2026-12-15, option \"Cite unitarizability\" (thread \"Define and report the T3 braid conjectures\", issue #14939). The earlier text and its 2026-11-28 audit note (a Frobenius algebra in a unitary category need not be positive) are in fsh-guts under retired-blocks/t3-braid-pullback-2026-12-15. Two inputs stay open and are tracked by bean qou-t3wz: that the aether is haploid, and that the Q-system form agrees with the Reeb-reflection form. The sibling .lean still holds the old implication class; it is no longer referenced and has no consumers.",
    },
    {
      kind: "status",
      date: "2026-12-23",
      body:
        "Proved in Lean (owner card tap 09:12Z 2026-12-23, option \"Lean and mark proved\"): `haploid_exists_isStandardQSystem_uqRep` in `QOU.Transcendental.OperatorAlgebra.HaploidAetherQSystemUqRep`, from `haploid_exists_isQSystem` (Carpi–Gaudio–Giorgetti–Hillier Theorem 3.2) and `IsQSystem.isStandard`, applied to the C*-tensor category `UqRep ℂ q FinHilb`. Axioms: propext, Classical.choice, Quot.sound. The two open inputs (haploidy at q₀, the Reeb-form identification) are unchanged and still tracked by qou-t3wz.",
    },
  ],
});
