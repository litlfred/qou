import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-hook-product-divides-q-factorial",
  title: "The $q$-dimension of a partition is a polynomial with integer coefficients",
  lean: { ref: "qou:QOU.Mass.StaircaseMinimisers.hookProd_dvd_qfact" },
  proofs: ["prf:q-hook-product-divides-q-factorial"],
  uses: ["prop:q-plancherel-measure-conjugation-identities"],
  cites: ["stanley1999"],
  tags: ["partition", "hook-length", "q-dimension", "cyclotomic", "classical"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 3). Lean: hookProd_dvd_qfact is (a) for every finite lower set in N x N, that is, for every Young diagram; mul_card_hook_dvd_le is (b), for d > 0; bead_bound is the inequality for beads. Classical (Stanley, Enumerative Combinatorics 2, section 7.21). The value at q = 1 is the hook length formula and is not part of this theorem." },
  ],
});
