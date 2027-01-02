import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:borromean-bloch-group-element",
  label: "rem:borromean-bloch-group-element-significance",
  title: "The Borromean complement as a Bloch-group class (cited facts)",
  uses: [
    "prop:borromean-bloch-group-element",
    "meqou-geometry-and-mass:thm:finite-volume-rogers-complex-volume",
  ],
  cites: ["thurston1978", "neumann2004", "goncharov1999", "kegel2024"],
});
