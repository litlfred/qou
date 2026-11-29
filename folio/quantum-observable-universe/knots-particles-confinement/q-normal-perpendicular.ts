import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-normal-perpendicular",
  title: "The q-normal is a quarter turn in the metric the vertex preserves",
  lean: { ref: "qou:QOU.Confinement.PhotonPairPolygon.qNormal_orthogonal",
    validation: "not_checked",
  },
  uses: ["def:q-normal", "prop:photon-pair-cubic"],
  tags: ["q-normal", "photon-pair", "bilinear-form"],
});
