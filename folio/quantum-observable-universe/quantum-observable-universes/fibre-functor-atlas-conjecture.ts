import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:fibre-functor-atlas-conjecture",
  title: "Fibre-functor transitions form a $G$-cocycle and the fibre functors a $G$-gerbe",
  uses: ["prop:fibre-functor-atlas", "def:contact-affine-chart", "rem:tannaka-krein-overview", "conj:reeb-u1-chart-swap"],
  cites: ["deligne1990", "etingof-gelaki-nikshych-ostrik2015-tensor-categories"],
  tags: ["fibre-functor", "G-torsor", "cocycle", "gerbe", "conditional"],
  tracking: ["qou-6w0j"],
});
