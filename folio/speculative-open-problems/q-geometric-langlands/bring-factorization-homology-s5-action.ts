import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:bring-factorization-homology-s5-action",
  title: "Bring periods from the $S_5$ action on the quantum character variety of Bring's surface",
  uses: [
    "quantum-observable-universe:def:brings-surface",
    "quantum-observable-universe:lem:brings-riemann-hurwitz",
  ],
  cites: [
    "ben-zvi-brochier-jordan2018-integrating",
    "ben-zvi-brochier-jordan2018-character-varieties",
  ],
  tracking: ["qou-k8dj"],
  tags: ["brings-surface", "factorization-homology", "quantum-character-variety", "mapping-class-group", "zeta5"],
});
