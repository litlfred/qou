import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-parameters-wedderburn",
  lean: { ref: "qou:HeckeTemperleyLieb.three_parameters_wedderburn", validation: "not_checked" },
  title: "Wedderburn-Artin decomposition of $H_3(q)$ behind the three calibration parameters",
  uses: ["rem:calibration-inputs"],
  cites: ["geckpfeiffer2000"],
  provedIn: {
    cite: "geckpfeiffer2000",
    locator:
      "Ch. 7–8 (Tits's deformation theorem and Wedderburn–Artin decomposition H_n(q) ≅ ⊕_{λ⊢n} M_{f^λ}(K) of split semisimple Iwahori–Hecke algebras, specialised to n = 3: K ⊕ M_2(K) ⊕ K of dimension 1² + 2² + 1² = 6 with dim Z(H_3(q)) = 3)",
  },
  proofs: ["prf:three-parameters-wedderburn"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "The split-semisimple Wedderburn–Artin decomposition $H_3(q) \\cong K \\oplus M_2(K) \\oplus K$ and $\\dim Z(H_3(q)) = 3$ at generic $q$ are cited (`provedIn`) to Geck–Pfeiffer Ch. 7–8.",
    },
  ],
  tags: [
    "wedderburn",
    "calibration",
    "irrep",
    "hecke-algebra",
    "young-symmetrizer",
    "on-shell",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/three_parameters_wedderburn_probe.py",
    witness: "computations/probes/three-parameters-wedderburn-probe.witness.json",
    status: "verified",
  },
});
