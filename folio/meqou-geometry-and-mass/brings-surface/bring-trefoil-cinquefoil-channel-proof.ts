import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-trefoil-cinquefoil-channel",
  title: "Proof of the trefoil and cinquefoil channel in Bring's surface",
  uses: [
    "prop:bring-trefoil-cinquefoil-channel",
    "prop:torus-embeddable-complete",
    "prop:x5-z5-automorphism",
    "meqou-foundations:prop:lagrange-resolvent-transform",
  ],
});
