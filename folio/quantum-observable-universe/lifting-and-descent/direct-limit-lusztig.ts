import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:direct-limit-algebra",
  label: "rem:direct-limit-lusztig",
  title: "Direct limit algebra and the Lusztig integral form",
  tags: ["lusztig", "integral-form", "divided-power"],
  uses: ["def:quaternionic-spectral-resolvents"],
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-27", body: "The specialised algebra is $\\mathcal{U}_{q_n}(\\mathfrak{su}(2))$ when $q_n$ is not a root of unity, and $\\mathcal{O}_{q_n}(\\mathrm{SU}(2))$ is spanned by its matrix coefficients; the text called it $\\mathrm{SU}_{q_n}(2)$ (owner card 2026-12-27)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): This ensures that the quaternionic jet embedding ([quaternionic spectral resolvents](#def:quaternionic-spectral-resolvents)) remains robust under the arithmetic :refterm[descent]{#descent} to $M_0$." },
  ],
  cites: [
    "lusztig1993",
  ],
});
