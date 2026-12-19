import { definition } from "../../schema/builders";

export default definition({
  label: "def:gluon",
  title: "Gluon",
  tags: ["gluon", "jucys-murphy", "hecke-algebra", "seminormal"],
  defines: ["gluon"],
  lean: { ref: "qou:QOU.StandardModel.Particles.IsGluon", validation: "not_checked" },
  uses: ["def:quark"],
});
