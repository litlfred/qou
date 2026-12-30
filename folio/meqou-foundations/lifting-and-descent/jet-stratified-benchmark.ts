import { remark } from "../../schema/builders";

// Split out of def:jet-stratified-reduction on 2026-11-28 when that block moved
// here from unital-groebner-bases: a measured benchmark is not part of a
// definition (owner: no empirical or numerical claims in formal statements or
// proofs). The text is unchanged.
export default remark({
  label: "rem:jet-stratified-benchmark",
  title: "Benchmark of the jet-stratified pair counts on the Hecke tower",
  interprets: "def:jet-stratified-reduction",
  tags: ["groebner-basis", "jet-tower", "benchmark", "complexity"],
  uses: ["def:jet-stratified-reduction"],
});
