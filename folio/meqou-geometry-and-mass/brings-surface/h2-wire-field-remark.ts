import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-25",
      body:
        "Owner card tap 2026-12-25 18:02Z (\"Open PR with a paper remark\", decision cmsg_01CLiYvjTLE97k3bqmy2GDQMTgG8YuBCUNySmPJY2F9npW). Bean qou-vyq9. Ampère uniqueness, the flat ratio, the flat-iff-S=r criterion, the sinh-jet form and the single period factor are Lean over a commutative ring (`QOU.Brings.H2WireFieldPeriod` (file `QOU/BringsSurface/H2WireFieldPeriod.lean`)). The limit sinh r / r → 1 is analytic and not asserted there.",
    },
  ],
  label: "rem:h2-wire-field",
  title: "The wire field on the hyperbolic plane: $I/(2\\pi\\sinh r)$ and its flat limit",
  lean: { ref: "qou:QOU.Brings.H2WireFieldPeriod.h2_eq_flat_mul_ratio", validation: "not_checked" },
  tags: ["brings-surface", "hyperbolic-plane", "ampere", "electromagnetism", "period-weight"],
  uses: ["meqou-foundations:def:brings-surface"],
  cites: ["deturck-gluck-electrodynamics2008"],
});
