import { prose } from "../../schema/builders";

export default prose({
  label: "tm-interactions",
  title: "Interaction and decay matrices",
  uses: ["meqou-standard-model:def:transfer-matrix-operator", "meqou-standard-model:def:photon", "meqou-standard-model:def:breit-wheeler-pair-production", "meqou-standard-model:prop:flip-amplitude-and-part", "meqou-standard-model:prop:pair-inactive"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Photon re-scope (PR #10183, owner card 2026-11-28 \"Everything, plus Baxterised R(u)\"): the photon is an element of H_3(q) acting by left multiplication, not a knot with crossing coefficients, so the photon crossing matrices (retired empty-knot reading) are withdrawn and pair creation is the Hecke product of two photons (def:breit-wheeler-pair-production).",
    },
  ],
  tags: [
    "transfer-matrix",
    "beta-decay",
    "interaction",
    "delta-operator",
    "toffoli",
    "appendix",
  ],
});
