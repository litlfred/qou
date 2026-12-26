import { proof } from "../../schema/builders";

export default proof({
  sketch: true,
  label: "prf:skein-finiteness-bound",
  title: "Proof of the Skein finiteness bound",
  uses: ["prop:skein-finiteness-bound", "prop:skein-polynomial-transfer-matrix", "prop:shell-closure-normal-form"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Sketch (bean qou-skf0 review, 2026-12-18): the boxed inequality is proved exactly (A >= 5), but the reading of it as a finiteness bound is a heuristic count of terms, not a proved step." },
  ],
});
