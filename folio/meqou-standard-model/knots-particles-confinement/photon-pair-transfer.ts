import { definition } from "../../schema/builders";

export default definition({
  label: "def:photon-pair-transfer",
  defines: ["photon-pair-coefficient-triple", "photon-pair-transfer-matrix"],
  title: "Photon-pair coefficient triple and transfer matrix",
  lean: { ref: "qou:QOU.Confinement.PhotonPairPolygon.photonTransfer",
    validation: "not_checked",
  },
  uses: ["def:photon"],
  cites: [],
  tags: ["photon-pair", "transfer-matrix", "hecke", "confinement"],
});
