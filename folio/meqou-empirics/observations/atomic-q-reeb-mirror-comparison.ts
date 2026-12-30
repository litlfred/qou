import { remark } from "../../schema/builders";

/** Comparison split out of conj:atomic-q-reeb-universal-rho (measured values stay out of the
 * conjecture). Not wired into the chapter manifest, like the conjecture it compares. */
export default remark({
  label: "rem:atomic-q-reeb-mirror-comparison",
  title: "The $A = 3$ mirror comparison for the universal-$\\rho$ conjecture",
  uses: ["meqou-standard-model:conj:atomic-q-reeb-universal-rho", "meqou-standard-model:prop:no-free-scale"],
  cites: ["ame2020", "ame2020tables"],
  tags: ["mass-theory", "q-reeb", "binding", "comparison"],
});
