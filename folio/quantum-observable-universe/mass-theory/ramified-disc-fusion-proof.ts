import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ramified-disc-fusion",
  title: "Proof of the Lagrange-resolvent comparison in ramified-disc fusion",
  uses: [
    "prop:ramified-disc-fusion",
    "prop:lagrange-resolvent-transform",
    "def:color-sector-coords",
  ],
});
