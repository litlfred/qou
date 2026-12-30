import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-trefoil-cinquefoil-channel",
  title: "Seifert genera of the trefoil and the cinquefoil",
  uses: [
    "prop:bring-trefoil-cinquefoil-channel",
    "prop:torus-embeddable-complete",
  ],
});
