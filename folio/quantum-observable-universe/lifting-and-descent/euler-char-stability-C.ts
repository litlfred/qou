import { proof } from "../../schema/builders";

export default proof({
  label: "prf:euler-char-stability-C",
  title: "Archimedean proof of Euler characteristic stability",
  uses: ["prop:euler-char-stability", "def:recursive-brane-tower"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): Neither computation in this part is formalised in Lean." },
  ],
});
