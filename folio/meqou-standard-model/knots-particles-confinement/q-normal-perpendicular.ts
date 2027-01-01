import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration q_normal_perpendicular proves both numbered parts; the normalisation $J = N(V)/\\sqrt{(1-h^2)(3+h^2)}$ with $J^2 = -1$ for $h^2 < 1$ is not formalised." },
  ],
  label: "prop:q-normal-perpendicular",
  title: "The q-normal is a quarter turn in the metric the vertex preserves",
  lean: { ref: "qou:QOU.Confinement.PhotonPairPolygon.q_normal_perpendicular",
    validation: "not_checked",
  },
  uses: ["def:q-normal", "prop:photon-pair-cubic"],
  tags: ["q-normal", "photon-pair", "bilinear-form"],
});
