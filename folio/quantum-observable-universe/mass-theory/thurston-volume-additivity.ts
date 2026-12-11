import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:thurston-volume-additivity",
  tracking: ["qou-6cbt"],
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
  provedIn: {
    cite: "thurston1978",
    locator:
      "Ch. 4 and Ch. 7 (Milnor's appendix: ideal-tetrahedron hyperbolic volume via the Lobachevsky/Bloch–Wigner function, unique maximum at regular shape e^{iπ/3}, and Vol(S³ \\ 4_1) = 2 v_3); triangulation-independence via Gromov simplicial volume in francaviglia2003, §2",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Cited result (owner card 2026-12-11, verbatim option \"Cite + Lean bean (Recommended)\"): the result is proved in thurston1978 (see provedIn), and this paper does not re-prove it in Lean. The lean.ref `QOU.ParticleInteractions.thurstonVolumeAdditivity` encodes only the finite-sum skeleton; it is a wrapper around the cited theorem. Formalising the cited theorem in Lean is bean qou-6cbt." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "Hyperbolic ideal-tetrahedron volume additivity, Bloch–Wigner formula, maximality at $e^{i\\pi/3}$, and $\\mathrm{Vol}(S^3\\setminus 4_1)=2v_3$ are cited (`provedIn`) to Thurston Ch. 4 and Ch. 7 (Milnor's appendix) and Francaviglia §2; the Lean declaration `thurstonVolumeAdditivity` encodes only the finite-sum skeleton.",
    },
  ],
});
