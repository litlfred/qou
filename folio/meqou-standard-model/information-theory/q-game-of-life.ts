import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-game-of-life",
  title:
    "The quantum Game of Life (q-GoL) as a Toffoli-defined aether automaton",
  tags: [
    "q-GoL",
    "toffoli",
    "cellular-automaton",
    "reversible-computation",
    "quantum-circuit",
    "conway",
    "hadamard",
    "planck-time",
  ],
  lean: { ref: "qou:QOU.Information.qGameOfLife_reversible_and_well_defined",
    validation: "not_checked",
  },
  uses: [
    "prop:toffoli-circuits-reversible-functions",
    "rem:toffoli-q-and",
    "prop:toffoli-lp-stability",
    "prop:flip-amplitude-and-part",
    "meqou-foundations:def:information-speed-of-light",
  ],
  cites: [
    "aharonov2003",
    "bennett1973",
    "fredkin1982",
    "pena2022",
    "shi2002",
    "toffoli1980",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body: "Lean ref moved from the definition qGameOfLife to the theorem QOU.Information.qGameOfLife_reversible_and_well_defined, which proves item 4 and the well-definedness condition: every finite schedule of Hecke crossings is a unit with the reversed schedule of $\\sigma - (q - q^{-1})$ as inverse, a crossing is its own inverse only at $q = q^{-1}$, the cleared $P_{7,7}$ is positive for every $q > 0$, and the cleared $P_{7,6}$ vanishes exactly at $q = 1$. That these closed forms are the chain amplitudes at $z = q^3/(q^2+1)$ is proved, cleared over any commutative ring with witnesses for $1/q$ and $1/(q^2+1)$, in QOU.InformationTheory.offDiag_76_cleared and diag_77_cleared. Item 2 (universality at $q = 1$) is prop:toffoli-circuits-reversible-functions, proved (issue #20739). Not formalised: item 3 (the rule circuit, a construction) and item 5 (the bandwidth budget).",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration qGameOfLife defines the update as a fold of local gates, and qGameOfLife_reversible_of_gate_inverses proves it bijective when every gate has a two-sided inverse; the $q$-Toffoli building block, superposition, unitarity and the other listed properties are not formalised.",
    },
    {
      kind: "refined-framing",
      body: "This block once named the regime q > 1 via the golden-ratio threshold q_⋆ = 1/φ²; both were artifacts of the excised convention C.",
    },
  ],
});
