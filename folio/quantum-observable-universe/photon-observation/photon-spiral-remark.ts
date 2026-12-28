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
    "def:observation",
    "rem:facet-stellar-area-split-reading",
    "rem:wavefront-propagation",
  ],
  cites: ["bonderson-shtengel-slingerland2008", "huygens1690"],
});
