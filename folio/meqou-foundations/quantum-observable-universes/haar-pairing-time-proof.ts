import { proof } from "../../schema/builders";

export default proof({
  label: "prf:haar-pairing-time",
  title: "Proof of the time rules for the Haar pairing",
  uses: ["prop:haar-pairing-time", "prf:comodule-universe"],
  cites: ["majid1995", "klimyk-schmudgen1997"],
});
