import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weak-triplet-vertex",
  title: "The weak triplet has one vertex with a strand",
  lean: { ref: "qou:QOU.StandardModel.WeakTripletVertex.weak_triplet_vertex", validation: "not_checked" },
  uses: ["meqou-foundations:prop:hecke-relations-from-braiding"],
  tags: ["w-boson", "charged-current", "vertex", "triplet", "exchange"],
});
