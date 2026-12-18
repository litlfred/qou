import { proof } from "../../schema/builders";

export default proof({
  label: "prf:euler-char-stability-C",
  title: "Archimedean proof of Euler characteristic stability",
  uses: ["prop:euler-char-stability", "def:recursive-brane-tower"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward pointer to a later chapter (reading order): \", and the three are compared in the [remark on three Euler characteristics](#rem:three-euler-characteristics)\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): Neither computation in this part is formalised in Lean." },
  ],
});
