import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exchange-statistics-at-one",
  cites: ["bose1924"],
  renamedFrom: ["conj:kazhdan-lusztig-classical-limit"],
  title: "Bose and Fermi exchange as the one-dimensional representations of the Hecke algebra at $q = 1$",
  proofs: ["prf:exchange-statistics-at-one"],
  lean: {
    ref: "qou:QOU.SchurWeyl.ExchangeStatisticsAtOne.exchange_statistics",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:prop:hecke-one-dimensional-exchange-channels", "prop:lusztig-canonical-basis-q-eq-1",
    "meqou-foundations:prop:hecke-standard-basis",
    "meqou-annexes:prop:hecke-sign-channel-is-fermi",
  ],
  tags: [
    "tier:S",
    "classical-limit",
    "hecke-algebra",
    "symmetric-group",
    "pauli-exclusion",
    "bose-einstein",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Replaces `conj:kazhdan-lusztig-classical-limit` (owner card tap 2026-12-28T17:10:08Z, \"Replace it, merge when checks pass\"). The conjecture called the $q \\to 1$ limit a monoidal functor on the modules of one Hecke algebra, which have no tensor product, and said that only the signs $\\pm 1$ survive, which fails for representations of $S_n$ of dimension above one. Its statement about the Kazhdan–Lusztig basis is `prop:lusztig-canonical-basis-q-eq-1`. Dropped: compatibility with the observation functor on particle states, which was never defined. Lean indexes by the number of generators, so its $H_{n+1}$ has $n$ generators; the isomorphism $H_n(1) \\cong R[S_n]$ is cited from that proposition. Old text and Lean file in fsh-guts under retired-blocks/kazhdan-lusztig-classical-limit.",
    },
  ],
});
