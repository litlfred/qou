import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:quantum-peter-weyl",
    "prop:quantum-peter-weyl-casimir",
  label: "rem:quantum-peter-weyl-interpretation",
  title: "The eigenbasis on $\\mathrm{SU}_q(2)$ and the Kelvin dispersion",
  cites: ["woronowicz1987", "klimyk-schmudgen1997"],
  uses: [
    "prop:quantum-peter-weyl",
    "prop:quantum-peter-weyl-casimir",
    "conj:q-spectral-sobolev",
    "prop:kelvin-dispersion-derivation",
  ],
});
