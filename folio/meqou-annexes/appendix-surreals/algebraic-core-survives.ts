import { remark } from "../../schema/builders";

export default remark({
  label: "rem:algebraic-core-survives",
  title: "The algebraic core of QOU lifts to any real-closed field",
  tags: [
    "archimedean-bridge",
    "surreal-numbers",
    "algebraic",
    "field-polymorphism",
    "hecke-algebra",
    "hoefsmit",
    "jones-polynomial",
  ],
  interprets: "meqou-foundations:def:quantum-observable-universe",
  uses: ["meqou-standard-model:rem:hoefsmit-scattering-pipeline", "meqou-foundations:prop:hoefsmit-seminormal-form"],
  cites: ["conway1976", "gonshor1986", "costin-ehrlich-friedman2015"],
});
