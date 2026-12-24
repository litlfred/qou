import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:klein-icosahedral-quotient",
  title: "Klein's icosahedral quotient of the projective line",
  lean: { ref: "qou:KleinIcosahedral.klein_icosahedral", validation: "leanok" },
  cites: ["klein1888"],
  proofs: ["prf:klein-icosahedral-quotient"],
  tags: ["bring-curve", "icosahedral", "klein-quintic", "triangle-2-3-5"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "Klein (1884), proved here in full (bean qou-kle5). Lean: lean/MathlibExt/KleinIcosahedral/ (Words, Group, Forms, Axes, Separation, Line, Action, Quotient, Stabilisers, Theorem). Takes the known part out of conj:klein-bring-icosahedral-bridge, as the conjecture audit of 2026-11-28 asked.",
      see: "docs/audits/2026-11-28-conjecture-audit-P0.md",
    },
  ],
});
