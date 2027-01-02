import { proof } from "../../schema/builders";

export default proof({
  label: "prf:klein-bring-icosahedral-bridge",
  title: "Proof of the icosahedral action, its quotient and the parity of Bring's coordinate symmetries",
  uses: ["prop:klein-bring-icosahedral-bridge", "thm:klein-icosahedral-quotient"],
  cites: ["klein1888"],
});
