import { example } from "../../schema/builders";

export default example({
  label: "ex:threading-link-alexander",
  title: "Alexander and reduced Alexander polynomial of the threading link $T(2,N)$",
  interprets: "def:threading-link",
  tags: ["threading", "torus-link", "alexander-polynomial", "molecular"],
  uses: ["def:threading-link", "meqou-foundations:prop:one-variable-alexander-torus"],
});
