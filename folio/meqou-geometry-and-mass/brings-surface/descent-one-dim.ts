import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:prop:jet-prolongation",
  label: "rem:descent-one-dim",
  title: "Descent to one complex dimension",
  tags: ["archimedean-universe", "descent"],
  uses: [
    "meqou-foundations:prop:euler-char-stability",
    "meqou-foundations:rem:descent-reduction-zero",
  ],
});
