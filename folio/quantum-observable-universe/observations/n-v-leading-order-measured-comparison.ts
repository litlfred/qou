import { remark } from "../../schema/builders";

export default remark({
  label: "rem:n-v-leading-order-measured-comparison",
  interprets: "conj:n-v-leading-order-derivation",
  title: "Measured comparison: the leading-order $N_v = 120 \\cdot q_0^{90}$ against the electroweak scale",
  uses: ["conj:n-v-leading-order-derivation"],
  cites: ["codata2022"],
  tags: ["n-v", "electroweak", "measured-comparison"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Takes the electroweak-scale prediction, the −0.58 % residual, the 0.006 residual bound and the sub-leading exponent 90.0558 from conj:n-v-leading-order-derivation and its Lean file, which are now symbolic (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"). Measured values are labelled inputs; no Lean. The figures were computed at q0 = 1.10998, which may predate the proton-pin migration (audit 2026-11-28 chunk C); recompute before quoting them at higher precision." },
  ],
});
