import { proof } from "../../schema/builders";

export default proof({
  label: "prf:closed-quartet-share",
  of: "prop:closed-quartet-share",
  title: "Proof: A bond in a closed quartet has the full share, and whether a quartet is closed is free",
  uses: [
    "prop:closed-quartet-share",
    "meqou-geometry-and-mass:prop:sl4-fundamental-quartet-zero-weight-closure",
    "meqou-standard-model:prop:bond-share-closed-strands",
  ],
  lean: { ref: "qou:QOU.Nuclear.QuartetClosedReadout.closed_quartet_readout" },
});
