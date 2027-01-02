import { prose } from "../../schema/builders";

/** Skip-note for the beyond-SM theorem, moved after Further reading within this chapter (Vol II exposition pass, owner card 2026-12-25). */
export default prose({
  label: "prose:sm-fc-beyond-sm-intro",
  title: "A beyond-the-Standard-Model threshold theorem",
  uses: ["def:standard-model", "rem:beyond-by-relation", "rem:beyond-standard-model", "thm:nonabelian-koszul-and-generic-strand-pullback"],
});
