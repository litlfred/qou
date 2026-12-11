import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:frobenius-antipode-unifies-chirality-and-tower",
  renamedFrom: ["conj:frobenius-antipode-unifies-chirality-and-tower"],
  title:
    "The inverse-generator antipode on $H_n(R, q)$ is bar-semilinear, never $R$-linear",
  lean: {
    ref: "qou:QOU.BraidKnot.hecke_inv_antipode_lemma",
    validation: "not_checked",
  },
  proofs: ["prf:frobenius-antipode-unifies-chirality-and-tower"],
  cites: ["kazhdan-lusztig1979", "kassel1995"],
  tags: [
    "frobenius",
    "antipode",
    "hecke-algebra",
    "bar-involution",
    "kazhdan-lusztig",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Split (owner card 2026-12-11, \"Apply all\"): the proved obstruction is this lemma; the unification reading (chirality factor and neutron-tower closure through one operator S) is rem:frobenius-antipode-unifies-chirality-and-tower-reading." },
  ],
});
