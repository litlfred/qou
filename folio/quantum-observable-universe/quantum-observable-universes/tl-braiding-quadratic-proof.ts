import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tl-braiding-quadratic",
  title: "Proof: Braidings on Temperley–Lieb as roots of the loop quadratic",
  uses: ["prop:tl-braiding-quadratic"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: quadratic_of_root, branch_points. Former wording: In Lean this is a `simp` normalisation followed by `module`. | In Lean the $2 \\times 2$ matrices are written ring-first as the algebra | The Lean theorem `tl_braiding_quadratic` states the five items together. There the inverse $u^{-1}$ of item 3 is any $v$ with $uv = 1$; it equals" },
  ],
});
