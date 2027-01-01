import { proof } from "../../schema/builders";

export default proof({
  label: "prf:decay-scale-channel-wise",
  of: "prop:decay-scale-channel-wise",
  title: "Proof that the decay scale and literal premise H disagree",
  uses: ["prop:decay-scale-channel-wise"],
});
