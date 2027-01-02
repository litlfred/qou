import { remark } from "../../schema/builders";

export default remark({
  label: "rem:photon-spiral",
  title: "The spiral, tuning, and who acts",
  tags: ["photon", "observation", "receptor", "q-spiral"],
  interprets: "prop:photon-channels-by-turns",
  uses: [
    "prop:photon-channels-by-turns",
    "prop:photon-sending-receiving",
    "prop:electron-photon-reading",
    "meqou-foundations:def:observation",
    "meqou-geometry-and-mass:rem:facet-stellar-area-split-reading",
    "meqou-foundations:rem:wavefront-propagation",
  ],
  cites: ["bonderson-shtengel-slingerland2008", "huygens1690"],
});
