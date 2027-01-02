import { remark } from "../../schema/builders";

export default remark({
  label: "rem:weak-kms-neutron-lifetime-comparison",
  interprets: "meqou-standard-model:prop:weak-kms-passivity-and-neutron-lifetime",
  title: "Evaluation of the axial coupling, Cabibbo weight and neutron lifetime at the proton-anchored parameter",
  uses: [
    "meqou-standard-model:prop:weak-kms-passivity-and-neutron-lifetime",
    "meqou-standard-model:rem:calibration-inputs",
    "meqou-standard-model:def:Q-value-transition",
    "meqou-standard-model:def:beta-decay-skein",
  ],
  cites: ["behrens-buhring1982", "czarnecki-marciano-sirlin2018"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Moved out of prop:weak-kms-passivity-and-neutron-lifetime (result-completeness drain): a numerical evaluation at q_0 and comparison with measured values, not part of the proved statement.",
    },
  ],
});
