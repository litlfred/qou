import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:quantum-peter-weyl",
  label: "rem:quantum-peter-weyl-interpretation",
  title: "Closing the completeness gap and recovering the Kelvin dispersion",
  cites: ["woronowicz1987", "klimyk-schmudgen1997"],
  uses: [
    "conj:quantum-peter-weyl",
    "conj:q-spectral-sobolev",
    "prop:kelvin-dispersion-derivation",
  ],
});
