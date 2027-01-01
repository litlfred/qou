import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cleared-skew-cayley-unitarity",
  renamedFrom: ["prf:skew-cayley-ckm-cleared-unitarity"],
  title: "Proof: cleared two-sector skew-Cayley unitary and $(0, 2)$ entry",
  uses: ["prop:cleared-skew-cayley-unitarity"],
});
