import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:thurston-volume-additivity",
  title:
    "Thurston additivity of hyperbolic volume over ideal tetrahedra",
  computation: {
    engine: "mpmath",
    script: "computations/q_pinning_50_digit.py",
    witness: "computations/q-pinning-50-digit.witness.json",
    status: "verified",
  },
  tags: [
    "thurston",
    "hyperbolic-volume",
    "ideal-tetrahedron",
    "bloch-wigner",
    "dilogarithm",
    "crossing",
  ],
  lean: { ref: "qou:QOU.ParticleInteractions.thurstonVolumeAdditivity",
    validation: "not_checked",
  },
  uses: ["thm:wedderburn-mass-formula"],
  proofs: ["prf:thurston-volume-additivity"],
  cites: ["francaviglia2003", "thurston1978", "milnor1982", "gromov1982"],
  tracking: ["qou-9xlm"],
  provedIn: {
    cite: "thurston1978",
    locator:
      "Ch. 4 and Ch. 7 (Milnor's appendix: ideal-tetrahedron hyperbolic volume via the Lobachevsky/Bloch–Wigner function, unique maximum at regular shape e^{iπ/3}, and Vol(S³ \\ 4_1) = 2 v_3); triangulation-independence via Gromov simplicial volume in francaviglia2003, §2",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Hyperbolic ideal-tetrahedron volume additivity, Bloch–Wigner formula, maximality at $e^{i\\pi/3}$, and $\\mathrm{Vol}(S^3\\setminus 4_1)=2v_3$ are cited (`provedIn`) to Thurston Ch. 4 and Ch. 7 (Milnor's appendix) and Francaviglia §2; the Lean declaration `thurstonVolumeAdditivity` encodes only the finite-sum skeleton.",
    },
  ],
});
