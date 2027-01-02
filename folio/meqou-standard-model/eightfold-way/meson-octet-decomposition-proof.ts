import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-octet-decomposition",
  lean: { ref: "qou:QOU.Eightfold.TraceSplitting.proj_idem" },
  title: "Proof of the meson octet via $\\mathbf{3} \\otimes \\bar{\\mathbf{3}}$",
  uses: ["prop:meson-octet-decomposition", "meqou-foundations:prop:a2-from-three-strands"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Hypercharge convention (owner card 2026-12-25, \"Q = T₃ + Y everywhere\"; docs/audits/2026-12-25-hypercharge-pdg-convention.md). Flavour hypercharge Y renamed Y_s." },
  ],
});
