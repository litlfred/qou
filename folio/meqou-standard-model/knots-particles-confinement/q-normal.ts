import { definition } from "../../schema/builders";

export default definition({
  label: "def:q-normal",
  defines: ["q-normal"],
  title: "The q-normal of the photon vertex",
  lean: { ref: "qou:QOU.Confinement.PhotonPairPolygon.qNormal",
    validation: "not_checked",
  },
  uses: ["def:photon", "prop:photon-pair-cubic"],
  cites: [],
  tags: ["q-normal", "photon-pair", "reeb-rotation", "bilinear-form"],
});
