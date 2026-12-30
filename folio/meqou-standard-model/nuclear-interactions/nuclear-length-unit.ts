import { definition } from "../../schema/builders";

export default definition({
  label: "def:nuclear-length-unit",
  title: "The unit of nuclear length",
  defines: ["nuclear-length-unit"],
  tags: ["nuclear", "length", "calibration"],
  uses: ["def:three-calibration-discipline"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card taps by Carl 2026-12-29: 20:12:40Z \"Yes, all six\" on \"Split rows N5, N18, N28, N47, N64 and N69 as drafted?\"." },
  ],
});
