import { proof } from "../../schema/builders";

export default proof({
  label: "prf:electron-reads-photon-pair",
  title: "Proof of the electron's reading",
  uses: ["prop:electron-reads-photon-pair"],
});
