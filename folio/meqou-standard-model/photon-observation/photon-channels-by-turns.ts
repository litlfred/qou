import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-channels-by-turns",
  title: "Turns sort the channels of a photon",
  tags: ["photon", "observation", "receptor", "full-twist", "hecke"],
  lean: { ref: "qou:MathlibExt.HeckeReception.channels_statement", validation: "not_checked" },
  uses: ["def:photon", "meqou-foundations:prop:full-twist-twists", "prop:twist-block-constraints"],
  proofs: ["prf:photon-channels-by-turns"],
});
