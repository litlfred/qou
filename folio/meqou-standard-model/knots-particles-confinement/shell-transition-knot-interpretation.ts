import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:shell-transition-knot",
  label: "rem:shell-transition-knot-interpretation",
  title: "Shell-transition threshold at $N = 3$",
  tags: [
    "nuclear-shell",
    "borromean",
    "shell-transition",
    "strand-count",
    "spin-orbit",
  ],
  uses: ["conj:shell-transition-knot", "def:borromean-baryon"],
});
