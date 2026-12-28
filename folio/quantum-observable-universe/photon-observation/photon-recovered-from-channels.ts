import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-recovered-from-channels",
  title: "Three tuned receptors recover what can be received",
  tags: ["photon", "observation", "receptor", "hecke"],
  lean: { ref: "qou:MathlibExt.HeckeReception.recovered_statement", validation: "not_checked" },
  uses: ["prop:photon-channels-by-turns", "prop:photon-seen-by-some-reading"],
  proofs: ["prf:photon-recovered-from-channels"],
});
