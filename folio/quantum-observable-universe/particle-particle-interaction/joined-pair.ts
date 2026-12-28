import { definition } from "../../schema/builders";

export default definition({
  label: "def:joined-pair",
  title: "Joined pair of particles",
  defines: ["joined-pair"],
  lean: { ref: "qou:QOU.JoiningCost.Joined" },
  uses: ["def:fixed-strand-q-ilp"],
  tags: ["crossing-number", "joining", "nucleon-bond"],
});
