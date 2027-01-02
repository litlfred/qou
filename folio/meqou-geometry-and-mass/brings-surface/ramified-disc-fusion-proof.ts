import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ramified-disc-fusion",
  title: "Proof of ramified-disc fusion",
  uses: [
    "prop:ramified-disc-fusion",
    "meqou-foundations:prop:lagrange-resolvent-transform",
    "def:color-sector-coords",
  ],
});
