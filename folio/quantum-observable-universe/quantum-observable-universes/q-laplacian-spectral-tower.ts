import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-laplacian-spectral-tower",
  title:
    "The $q$-Laplacian spectral tower $[k]_q^2$ and its " +
    "root-of-unity (Verlinde/ADE) truncation",
  uses: ["def:q-harmonic-form"],
  cites: ["verlinde1988", "reshetikhin1991", "kassel1995", "kazhdan-lusztig1993-tensor-i"],
  computation: {
    engine: "sympy",
    script:
      "computations/q_spectral_truncation_tower.py",
    witness:
      "computations/q-spectral-truncation-tower.witness.json",
    status: "verified",
  },
  proofs: ["prf:q-laplacian-spectral-tower"],
  lean: {
    ref:
      "qou:QOU.QLaplacianSpectralTower.q_laplacian_spectral_tower",
  },
  tags: [
    "q-laplacian",
    "q-integer",
    "spectral-tower",
    "root-of-unity",
    "verlinde",
    "ade-quantum-dimension",
    "fibre-level",
    "unifying",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "(Resolved 2026-12-07: the Lean module is now ring-first (q, q⁻¹ with qq⁻¹ = 1, no Real.pi or Complex); QOU.QLaplacianSpectralTower.q_laplacian_spectral_tower proves the truncation for any q with q^{2r} = 1.) **§7c base-ring note (archimedean specialisation).** " +
        "The Lean module " +
        "`quantum-observable-universes/q-laplacian-spectral-tower.lean` " +
        "uses `Real.pi`, `Complex.*`. These are real-analytic constructs " +
        "with no generic-`CommRing` counterpart, so the `ℝ` " +
        "specialisation is forced by the statement itself rather than " +
        "chosen. The block therefore sits on the archimedean side of the " +
        "§7c wall by construction.",
    },
  ],
});
