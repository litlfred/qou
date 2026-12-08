import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-irreducible",
  title: "Irreducibility from observability",
  tags: ["irreducibility", "instanton"],
  uses: ["def:categorical-instanton", "thm:su2-emergence"],
  tracking: ["qou-fps7"],
  cites: ["kassel1995"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/categorical-irreducible-0.svg", blockIndex: 0, hash: "2b1f63269ecd" },
  ],

});
