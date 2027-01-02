import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:wigner-axiom",
  title: "The Wigner–Euler conjecture: a one-dimensional classical-limit obstruction",
  lean: {
    ref: "qou:QOU.AlgebraicSubstrate.WignerAxiom",
    validation: "stub",
  },
  uses: [
    "meqou-foundations:def:classical-limit-obstruction",
    "lem:brings-euler-characteristic",
    "thm:whitehead-lemmas",
  ],
  cites: ["wigner1960", "cartan1956", "brown-zhang-2008", "hadfield-krahmer-2005"],
  tags: ["conjecture", "primary-conjecture", "classical-limit", "obstruction", "millennium-problem", "wigner"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Half of (E1) is now proved for sl_2: prop:wigner-hh2-nonzero (HH^2 != 0 at q not a root of unity). dim <= 1 stays open, so the statement is unchanged. Added one sentence to the refutation paragraph; owner card tap 2027-01-02 22:05:10Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMHZ83tibsKM3FtoTq5bQKMu, option 'Yes, all ten, four PRs'). Old text: fsh-guts retired-text/ten-conjectures-new-results-2027-01-02." },
    { kind: "status", date: "2026-12-29", body: "Renamed from the Wigner axiom (owner card tap 2026-12-29 09:16:50Z, option 'Wigner–Euler conjecture'), because the observability axioms now carry the subtitle (Wigner) and the labels W0, W1, ... Clauses (W1), (W2) are now (E1), (E2). Label and Lean names keep the old identifier." },
    {
      kind: "status",
      date: "2026-12-04",
      body:
        "Owner card choice 2026-12-04: 'Bimodule U_q itself; pin it'. Ad is the bimodule U_q(g), so Obs = HH^2(U_q, U_q); the finite-dimensional reading (Ad = V(2)) would make (W1) false at generic q, see docs/audits/2026-11-28-conjecture-audit-S.md. The q = 1 vanishing still holds for the bimodule (PBW + Whitehead). The statement of (W1) and (W2) is unchanged.",
    },
    {
      kind: "status",
      date: "2026-09-15",
      body:
        "Owner instruction 2026-09-15: 'if need an axiom for millennium problems, call it the Wigner Axiom and cite 1959 paper'. Primary conjecture per AGENTS.md §3b-tax (its Lean class binds no other conjecture class); content-bearing fields; NO instance is supplied. What it replaces: the former part (a) of `conj:qou-obstruction-reduction`, which claimed `dim HH^2(U_q, Ad) = 1` as a theorem by an argument that stated Van den Bergh duality untwisted and cohomology-to-dual-cohomology (Brown–Zhang's form is cohomology-to-homology with the Nakayama twist), conflated `HH^1` with `HH^2`, and is contradicted at `q = 1` by Whitehead's lemma. The equivariance argument fixing the target of clause (W2) is `QOU.Brings.S5Char.hochschild_invariants_of_base` (sorry-free).",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ; the reduction itself ([obstruction reduction](#conj:qou-obstruction-reduction)) is then a theorem" },
  ],
});
