import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-vertex-least-action",
  title: "Proof that the photon vertex has least action",
  uses: ["thm:photon-vertex-least-action", "prop:photon-electron-minimal-pair"],
});
