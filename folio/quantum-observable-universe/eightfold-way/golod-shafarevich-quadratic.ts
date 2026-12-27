import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:golod-shafarevich-quadratic",
  title: "The Golod–Shafarevich inequality for quadratic relations",
  lean: { ref: "qou:GolodShafarevich.golodShafarevich_quotient",
    validation: "not_checked",
  },
  cites: ["golod-shafarevich1964", "vinberg1965"],
  proofs: ["prf:golod-shafarevich-quadratic"],
  tags: ["golod-shafarevich", "hilbert-series", "quadratic-algebra", "free-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/GolodShafarevich.lean, no sorry and no axiom. The inequality for the quotient is golodShafarevich_quotient; the version for a subspace V of the degree-one part is golodShafarevich; the identification of the degree pieces of the ideal is ideal_inf_D. Base ring: a field (dimension counting), as the 2026-12-25 status note of def:flavoured-quantum-observable-universe records for this file." },
  ],
});
