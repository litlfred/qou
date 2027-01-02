import { proof } from "../../schema/builders";

export default proof({
  label: "prf:euler-char-stability-C",
  title: "Archimedean proof of Euler characteristic stability",
  uses: ["prop:euler-char-stability", "def:recursive-brane-tower"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "The doubling is now proved in Lean (PR 18679, issue #18677): `euler_two_sphere_tower` in `QOU/Transcendental/MathlibExt/FibreEulerTower.lean`, for a tower of $S^2$-bundles over a linearly triangulated $\\mathcal{S}_0$. The text gives that proof in place of the Leray–Serre spectral sequence cited to hatcher2002. Not formalised: that $\\mathcal{S}_0$ has a triangulation. The note of 2026-12-14 that no computation in this part is formalised is superseded. Text changed on the owner's card of 2026-12-24." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward pointer to a later chapter (reading order): \", and the three are compared in the [remark on three Euler characteristics](#rem:three-euler-characteristics)\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): Neither computation in this part is formalised in Lean." },
  ],
});
