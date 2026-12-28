import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tuned-reception",
  title: "A tuned receptor passes one channel",
  uses: ["prop:photon-sending-receiving"],
});
