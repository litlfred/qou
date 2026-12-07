import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bar-involution-invariance-sketch",
  renamedFrom: ["prf:bar-involution-invariance"],
  interprets: "conj:bar-involution-invariance",
  title: "Argument sketch for bar-involution invariance",
  uses: ["conj:bar-involution-invariance"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Was a proof block; the block it argued for is now `conj:bar-involution-invariance` (owner: propagation runs both ways), so the argument is recorded as an interpretive sketch, not a proof." },
  ],
});
