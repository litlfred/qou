import { remark } from "../../schema/builders";

export default remark({
  label: "rem:golden-ratio-degeneration-brings",
  title: "Golden-ratio point: the $j = 1728$ fiber",
  interprets: "prop:descartes-elliptic-curve",
  tags: [
    "elliptic-curve",
    "descartes",
    "golden-ratio",
    "j-invariant",
    "substrate-parameter",
  ],
  uses: ["prop:descartes-elliptic-curve"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Restated (owner card 2026-12-15, option A \"Correct all three\"; bean qou-pvsb). The remark said the curve acquires a cusp at q = 1/phi^2. There r = 0 and p = 1, so the curve is y^2 = x^3 + x: smooth, discriminant -64, j = 1728. The old text is in the Recycle Bin at fsh-guts/retired-blocks/brings-surface/2026-12-15-golden-cusp-reading/." },
  ],
});
