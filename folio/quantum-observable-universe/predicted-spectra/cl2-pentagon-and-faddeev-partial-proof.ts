import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cl2-pentagon-and-faddeev-partial",
  title:
    "Proof of the partial closures: the $\\mathrm{Cl}_2$ pentagon and the Faddeev–Kashaev limit at the boundary",
  uses: [
    "prop:cl2-pentagon-and-faddeev-partial",
    "def:q-pochhammer-partial-product",
  ],
  cites: ["zagier1986"],
  lean: {
    ref: "qou:QOU.Archimedean.PartialClosures.partial_closures_at_boundary",
    validation: "not_checked",
  },
});
