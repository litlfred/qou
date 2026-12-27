import { proof } from "../../schema/builders";

export default proof({
  label: "prf:neutral-braids-from-borromean",
  title: "Proof that the Borromean braid builds every zero-linking pure three-braid",
  of: "prop:neutral-braids-from-borromean",
  uses: ["prop:neutral-braids-from-borromean"],
});
