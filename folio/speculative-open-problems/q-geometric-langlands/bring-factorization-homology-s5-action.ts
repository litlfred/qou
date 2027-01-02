import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:bring-factorization-homology-s5-action",
  title: "Bring periods from the $S_5$ action on the quantum character variety of Bring's surface",
  uses: [
    "meqou-foundations:def:brings-surface",
    "meqou-geometry-and-mass:lem:brings-riemann-hurwitz",
  ],
  cites: [
    "ben-zvi-brochier-jordan2018-integrating",
    "ben-zvi-brochier-jordan2018-character-varieties",
  ],
  tracking: ["qou-k8dj"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Restated by owner card tap 2027-01-02 10:33:21Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMPQW6wgv4JLksHbYaUssoEK), option \"PR: restate with twisted family\". The old statement asked for one S5-invariant functional; invariance makes every twisted average with k not 0 mod 5 vanish (Lean QOU.QGeometricLanglands.BringTwistedAverages.twisted_average_eq_zero), so it was refuted. The conjecture now asks for a family omega_k with omega_k(c x) = zeta_5^k omega_k(x); twisted averages of any functional have this form (twisted_average_cycle). Audit docs/audits/2027-01-02-bring-s5-twisted-averages.md. Old text in fsh-guts superseded-wording/2027-01-02-bring-factorization-homology-s5-action/ (7947689ff6). Bean qou-k8dj." },
  ],
  tags: ["brings-surface", "factorization-homology", "quantum-character-variety", "mapping-class-group", "zeta5"],
});
