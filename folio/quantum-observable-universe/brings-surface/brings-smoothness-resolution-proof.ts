import { proof } from "../../schema/builders";

export default proof({
  label: "prf:brings-smoothness-resolution",
  title: "Proof of the smoothness of Bring's surface and the intrinsic resolution",
  uses: [
    "prop:brings-smoothness-resolution",
    "prop:color-elliptic",
  ],
});
