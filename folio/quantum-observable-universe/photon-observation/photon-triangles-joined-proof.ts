import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-triangles-joined",
  title: "Joining two triangles gives sending or receiving",
  uses: ["prop:categorical-pairing-forms", "thm:mass-is-closed-trace"],
});
