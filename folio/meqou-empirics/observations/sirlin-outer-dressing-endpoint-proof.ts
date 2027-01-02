import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sirlin-outer-dressing-endpoint",
  of: "prop:sirlin-outer-dressing-endpoint",
  title: "Proof that the first-order outer factor turns negative at the endpoint",
  uses: ["prop:sirlin-outer-dressing-endpoint"],
});
