import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-parameters-wedderburn",
  tracking: ["qou-t2t6"],
  lean: { ref: "qou:HeckeTemperleyLieb.three_parameters_wedderburn", validation: "not_checked" },
  title: "Wedderburn-Artin decomposition of $H_3(q)$",
  uses: ["rem:calibration-inputs"],
  cites: ["geckpfeiffer2000", "wedderburn1908"],
  provedIn: {
    cite: "geckpfeiffer2000",
    locator:
      "Ch. 7–8 (Tits's deformation theorem and Wedderburn–Artin decomposition H_n(q) ≅ ⊕_{λ⊢n} M_{f^λ}(K) of split semisimple Iwahori–Hecke algebras, specialised to n = 3: K ⊕ M_2(K) ⊕ K of dimension 1² + 2² + 1² = 6 with dim Z(H_3(q)) = 3)",
  },
  proofs: ["prf:three-parameters-wedderburn"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Cited result (owner card 2026-12-11, verbatim option \"Cite + Lean bean (Recommended)\"): the result is proved in geckpfeiffer2000 (see provedIn), and this paper does not re-prove it in Lean. The lean.ref `HeckeTemperleyLieb.three_parameters_wedderburn` does not construct the isomorphism; it is a wrapper around the cited theorem. Formalising the cited theorem in Lean is bean qou-t2t6." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "The split-semisimple Wedderburn–Artin decomposition $H_3(q) \\cong K \\oplus M_2(K) \\oplus K$ and $\\dim Z(H_3(q)) = 3$ at generic $q$ are cited (`provedIn`) to Geck–Pfeiffer Ch. 7–8.",
    },
  ],
  tags: [
    "wedderburn",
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
