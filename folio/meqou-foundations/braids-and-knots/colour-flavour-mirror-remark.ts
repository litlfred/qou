import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:colour-singlet-exterior-flavour-symmetric",
  label: "rem:colour-flavour-mirror",
  title: "The colour column pairs with the flavour row",
  tags: ["colour", "howe-duality", "hecke-algebra"],
  uses: ["prop:colour-singlet-exterior-flavour-symmetric", "prop:quantum-skew-howe-duality", "rem:colour-singlet-rescaled-bond-law"],
});
