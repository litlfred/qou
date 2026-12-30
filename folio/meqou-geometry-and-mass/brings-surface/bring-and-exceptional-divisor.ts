import { remark } from "../../schema/builders";

/**
 * Which blow-up has Bring's surface as its exceptional divisor, and which has a
 * sphere. Classical algebraic geometry with exact coordinate checks, not in Lean.
 */
export default remark({
  label: "rem:bring-and-exceptional-divisor",
  title: "Bring's surface and the exceptional divisors",
  interprets: "prop:brings-smoothness-resolution",
  uses: [
    "meqou-foundations:def:exceptional-divisor",
    "prop:brings-smoothness-resolution",
    "prop:color-elliptic",
    "rem:brings-intrinsic-resolution",
    "def:bring-cone-tetraplectic-structure",
    "rem:bring-cone-link-unit-tangent-bundle",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Not in Lean. Coordinate facts checked exactly in `computations/probes/bring_cover_sphere/divisor_checks.py`; audit `docs/audits/2026-12-27-bring-base-divisor-directions.md` (bean qou-geol).",
    },
  ],
  tags: ["brings-surface", "exceptional-divisor", "blow-up", "bring-cone"],
});
