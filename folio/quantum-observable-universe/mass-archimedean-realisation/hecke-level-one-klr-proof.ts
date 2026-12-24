import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-level-one-klr",
  of: "thm:hecke-level-one-klr",
  title: "Proof that the Hecke algebra at generic $q$ is the level-one KLR algebra",
  uses: ["thm:hecke-level-one-klr"],
  cites: ["brundankleshchev2009"],
});
