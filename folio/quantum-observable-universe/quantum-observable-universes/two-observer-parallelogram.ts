import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:probe-increment",
  label: "rem:two-observer-parallelogram",
  title: "Two-observer parallelogram",
  tags: ["observation", "uncertainty"],
  uses: [
    "def:probe-increment",
    "rem:observation-photon-probe",
    "def:fermion-boson-decomposition",
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/two-observer-parallelogram-0.svg", blockIndex: 0, hash: "7e4660d88815" },
  ],

});
