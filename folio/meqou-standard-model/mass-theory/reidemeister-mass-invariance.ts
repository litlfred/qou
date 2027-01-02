import { remark } from "../../schema/builders";

export default remark({
  label: "rem:reidemeister-mass-invariance",
  renamedFrom: ["conj:reidemeister-mass-invariance"],
  title: "Reidemeister moves, mass and binding energy (a reading)",
  tags: [
    "reading",
    "reidemeister",
    "mass",
    "binding-energy",
    "knot-invariant",
    "embedding",
    "shell-transition",
    "writhe",
  ],
  uses: ["prop:writhe-normalised-markov-invariance", "def:borromean-quark", "def:vacuum-volume-scale", "def:crossing-energy", "meqou-geometry-and-mass:def:mass-identity"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 10:12Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMDY8Cz6KtHks2s75LNNrS7y, option \"Apply all, two PRs\"; old text in fsh-guts retired-text/habiro-mass-readings-2027-01-02): conjecture to remark, marked as a reading. Invariance of the writhe-normalised trace is prop:writhe-normalised-markov-invariance, now cited. Shell transitions as R-I moves are the reading. The Lean ref, a class on a record of two numbers, is dropped." },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict NOT-A-CONJECTURE. A physical reading of Reidemeister invariance; exact R-II invariance of the unframed weight is false (Delta = (q - q^{-1}) eps != 0); the md uses the stale Vol(4_1)/hbar_q^2 relation and rho_q.",
    },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Dependency cycle cut (`dcy4`): removed forward post-wall remark `rem:hydrogen-orbitals` from `uses[]` (`predicted-spectra` applies this conjecture rather than supplying a premise).",
    },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-are-inhabited-by-zero.lean` records the zero-witness against the retired library `ReidemeisterMassInvarianceContext` wrapper.",
      see: "docs/audits/2026-08-30-context-classes-are-inhabited-by-zero.lean",
    },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`): `2026-09-04-borromean-quark-carriers-trivial.lean` (`T4`) inhabits the local `BorromeanQuark` `Prop` carrier with `V = 1`.",
      see: "docs/audits/2026-09-04-borromean-quark-carriers-trivial.lean",
    },
    {
      kind: "status",
      date: "2026-06-07",
      body:
        "**Conditional conjecture; proved core + conjectural reading.** The " +
        "three Reidemeister-move invariances (topological mass invariant " +
        "under R-I/R-II/R-III; binding energy an embedding invariant under " +
        "R-II/R-III) follow from the hyperbolic-volume invariant and the " +
        "embedding structure. The block is kept `conjecture` (not promoted to " +
        "a §3b-cond proposition) because (i) it is downstream of " +
        "`def:borromean-quark` — now made explicit in `uses[]`, previously a " +
        "manifest gap — and (ii) the shell-transition R-I reading is " +
        "genuinely conjectural. Promotion to a §3b-cond conditional " +
        "proposition is pending a Lean class-hypothesis wiring of " +
        "`def:borromean-quark`. (Conjecture-triage 2026-06-07.)",
      see: "docs/audits/2026-06-07-conjecture-triage.md",
    },
  ],
});
