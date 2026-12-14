import { remark } from "../../schema/builders";

export default remark({
  label: "rem:transparency-does-not-give-restriction",
  title: "Transparency does not supply restriction",
  interprets: "prop:vacuum-restriction-braided",
  uses: ["prop:vacuum-restriction-braided", "rem:glossary-symmetric-monoidal-category"],
  cites: ["mueger2012-modular-categories", "cartier-foata1969", "diekert1990"],
  tags: ["muger-centre", "transparency", "restriction", "no-go", "trace-monoid"],
});
