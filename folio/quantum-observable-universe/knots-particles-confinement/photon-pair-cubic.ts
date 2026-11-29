import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-pair-cubic",
  title: "The photon-pair cubic and the 27-word expansion",
  lean: { ref: "qou:QOU.Confinement.PhotonPairPolygon.pow_mul_pow_mul_pow_expand",
    validation: "not_checked",
  },
  uses: ["def:photon", "def:photon-pair-transfer"],
  tags: ["photon-pair", "cubic-relation", "transfer-matrix", "three-particle", "hecke"],
});
