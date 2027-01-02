import { remark } from "../../schema/builders";

export default remark({
  label: "rem:casimir-first-q-correction-reading",
  title: "Reading: the figure-eight knot as the first aether-dependent Casimir weight",
  tags: ["casimir", "figure-eight-knot", "reading", "open-problem"],
  uses: ["prop:casimir-first-q-correction", "prop:casimir-epsilon-vacuum", "meqou-foundations:def:aether-parameter"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split out of the former `conj:casimir-first-q-correction` under the owner's card of 2027-01-01 (\"A Yes, one rule (Recommended)\"). No interacting mode sum is defined in the model, so the weight and the power of the separation are a reading, not a derivation." },
    { kind: "status", date: "2026-12-04", body: "Stale muon anchor removed: q0 is pinned by the proton, per the owner ruling of 2026-11-28. Found by conjecture audit S (docs/audits/2026-11-28-conjecture-audit-S.md)." },
  ],
});
