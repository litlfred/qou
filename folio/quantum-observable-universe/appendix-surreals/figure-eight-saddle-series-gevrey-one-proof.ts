import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-saddle-series-gevrey-one",
  of: "prop:figure-eight-saddle-series-gevrey-one",
  title: "Proof: the formal saddle series of the figure-eight Kashaev sum is Gevrey-1",
  uses: [
    "prop:figure-eight-saddle-series-gevrey-one",
    "thm:garoufalidis-zagier-torsion-denominators",
  ],
});
