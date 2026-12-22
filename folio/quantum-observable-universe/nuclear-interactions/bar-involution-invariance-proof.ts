import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bar-involution-invariance-sketch",
  sketch: true,
  of: "conj:bar-involution-invariance",
  renamedFrom: ["prf:bar-involution-invariance", "rem:bar-involution-invariance-sketch"],
  title: "Bar-involution invariance",
  uses: ["conj:bar-involution-invariance"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Was a proof block; the block it argued for is now `conj:bar-involution-invariance` (owner: propagation runs both ways), so the argument is recorded as an interpretive sketch, not a proof." },
  ],
});
