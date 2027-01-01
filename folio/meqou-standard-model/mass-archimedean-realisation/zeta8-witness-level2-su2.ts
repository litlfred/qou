import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:zeta8-witness-level2-su2",
  title:
    "Level-2 SU(2) Verlinde witness at $q = \\zeta_8$: " +
    "$(\\zeta_8;\\zeta_8)_7 = 8$, $\\mathrm{ord}(\\sigma_i) = 8$, " +
    "and $[4]_q = 0$",
  lean: {
    ref: "qou:QOU.BraidKnot.Zeta8Witness.zeta8_witness",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:prop:primitive-eighth-root-hecke-order", "prop:cyclotomic-strand-doubling",
    "prop:habiro-pochhammer-bridge",
  ],
  cites: [
    "wenzl1988",
    "jones1987",
    "witten1989",
  ],
  tags: [
    "habiro-ring",
    "hecke",
    "wenzl-projector",
    "level-2-su2",
    "verlinde-truncation",
    "1ppQ",
    "categorical-witness",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Lean `zeta8_witness` proves items 1 to 3, item 2 in the form $\\zeta^k \\neq 1$ for $1 \\leq k \\leq 7$. The order of $\\sigma_i$ itself is `hecke_generator_orderOf` in the same file: in an $R$-algebra where $\\sigma$ satisfies the Hecke relation at $q = \\zeta$ and some one-dimensional representation sends $\\sigma \\mapsto \\zeta$ (the trivial representation of $H_n(q)$), $\\sigma^4 = -1$ (`hecke_generator_pow_four`) and $\\sigma$ has order 8. `wenzlAnnihilatorHolds` there is a named predicate, not a theorem: on a family indexed by the partitions of $n$, every value off Wenzl's $(2,4)$-diagrams (wenzl1988, Definition 2.4: at most two rows and $\\lambda_1 - \\lambda_2 \\leq 2$, the condition `IsTwoEllRows 4`) vanishes. `twoFour_rows_three` checks that for $n = 3$ the shape $(2,1)$ survives and $(3)$, $(1,1,1)$ do not; `twoFour_rows_four` checks $n = 4$. The Verlinde reading is `rem:zeta8-level2-verlinde-reading`." },
    { kind: "note", date: "2026-12-07", body: "Companion audit: `docs/audits/2026-06-01-qbeta-habiro-phi8-interpretation.md`." },
  ],
});
