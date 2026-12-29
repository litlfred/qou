import { remark } from "../../schema/builders";

export default remark({
  label: "rem:photon-ir-zero-mode-bring-mechanism",
  title: "Hodge mechanism, dimensional reduction, and Habiro placement of the photon IR zero-mode",
  interprets: "conj:photon-ir-zero-mode-bring",
  uses: [
    "conj:photon-ir-zero-mode-bring",
    "meqou-standard-model:prop:force-carrier-bring-uniqueness",
    "meqou-geometry-and-mass:prop:jet-sw-tau-decomposition",
    "meqou-foundations:prop:alpha-em-habiro-bar-involution",
  ],
  tags: ["alpha-em", "bring-surface", "hodge", "habiro", "photon-zero-mode"],
});
