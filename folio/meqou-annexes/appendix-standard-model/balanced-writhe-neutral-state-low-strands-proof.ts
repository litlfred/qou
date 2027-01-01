import { proof } from "../../schema/builders";

export default proof({
  label: "prf:balanced-writhe-neutral-state-low-strands",
  of: "prop:balanced-writhe-neutral-state-low-strands",
  title: "Proof that no balanced-writhe neutral state exists on two or three strands",
  uses: [
    "meqou-foundations:prop:hecke-braid-three-faithful",
    "prop:balanced-writhe-neutral-state-low-strands",
    "meqou-foundations:conj:groupoid-hecke-realization",
  ],
  cites: ["magnus-peluso1969"],
  lean: {
    ref: "qou:QOU.StandardModel.BalancedWritheNeutralState.balanced_writhe_neutral_state_package",
    validation: "leanok",
  },
});
