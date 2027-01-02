import { proof } from "../../schema/builders";

export default proof({
  label: "prf:skein-finiteness-bound",
  title: "Proof of the $q$-factorial inequality",
  uses: ["prop:skein-finiteness-bound"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Sketch (bean qou-skf0 review, 2026-12-18): the boxed inequality is proved exactly (A >= 5), but the reading of it as a finiteness bound is a heuristic count of terms, not a proved step." },
  ],
});
