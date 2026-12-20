import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:baxterised-hecke-ybe",
  title: "The Baxterised Hecke generator satisfies the Yang-Baxter equation with spectral parameter",
  lean: { ref: "qou:QOU.TransferMatrixLie.baxter_ybe" },
  uses: ["def:transfer-matrix-operator", "def:braid-group"],
  cites: ["kohno1987", "kirillov-reshetikhin1989"],
  tags: ["yang-baxter", "spectral-parameter", "baxterisation", "hecke-algebra", "transfer-matrix", "r-matrix"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"These consequences are standard and are not formalised here.\"" },
    {
      kind: "status",
      date: "2026-11-28",
      body: "Owner card choice 2026-11-28 21:43Z, *\"Everything, plus Baxterised R(u)\"* (thread \"Relate transfer matrices to Lie algebra and photon\"; review doc https://claude.ai/artifact/Uq287qia8aKztLdtfhaWsj). Lean: `QOU.TransferMatrixLie.baxter`, `baxter_eq`, `sigma_mul_sub`, `baxter_ybe` (sorry-free), in any algebra over a field. Also checked symbolically on the three irreducible blocks of H3(q) (`/mnt/project-files/transfer-lie-photon-2026-11-28/baxter.py`). Source: V. F. R. Jones, *Baxterization*, Int. J. Mod. Phys. B 4 (1990) 701-713; not yet in the bibliography, because Crossref was unreachable for the bib-verification attestation. This block is a new definitional extension, adopted on the owner's card choice; it adds a spectral parameter but no physical claim.",
    },
  ],
});
