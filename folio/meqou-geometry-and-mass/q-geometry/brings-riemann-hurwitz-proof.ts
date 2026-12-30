import { proof } from "../../schema/builders";

export default proof({
  label: "prf:brings-riemann-hurwitz",
  title: "Proof of the Riemann--Hurwitz count for $\\Sigma_4 \\to \\mathbb{P}(V)$",
  lean: { ref: "qou:QOU.BringsSurface.BringRiemannHurwitz.brings_riemann_hurwitz_every_item" },
  uses: ["lem:brings-riemann-hurwitz", "meqou-foundations:lem:riemann-hurwitz"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration carries the genera, the degree and the branch count as fields and derives $R_{\\mathrm{tot}}=14$ by arithmetic." },
  ],
});
