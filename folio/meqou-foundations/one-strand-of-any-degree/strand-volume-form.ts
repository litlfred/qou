import { prose } from "../../schema/builders";

export default prose({
  label: "prose:strand-volume-form",
  title: "The volume form",
  uses: ["def:fundamental-object", "prop:strand-dimension-duality", "thm:volume-form-root-of-q", "prop:fundamental-strand-degree"],
});
