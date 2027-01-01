import { remark } from "../../schema/builders";

/**
 * The Dolbeault reading on Bring's surface is a twisted Dirac operator whose twist cancels the
 * -1/2. Owner card 2026-12-15 "All of these, one at a time" (twisted Dirac operator, group 3;
 * Dirac-twist audit item 4).
 */
export default remark({
  interprets: "meqou-geometry-and-mass:rem:categorical-lichnerowicz-dolbeault",
  label: "rem:dolbeault-twist-cancellation",
  title: "The Dolbeault reading is the twist that cancels the curvature term",
  uses: [
    "meqou-geometry-and-mass:rem:categorical-lichnerowicz-dolbeault",
    "meqou-geometry-and-mass:conj:categorical-lichnerowicz",
    "meqou-geometry-and-mass:prop:twisted-dolbeault-square",
  ],
  cites: ["lawson-michelsohn1989", "huybrechts2005-complex-geometry"],
  tags: ["lichnerowicz", "dolbeault", "spin-c", "brings-surface", "u1-twist"],
});
