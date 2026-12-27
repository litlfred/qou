import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:diophantine-birthday",
  title:
    "Algebraic vs transcendental numbers are separated by birthday trajectory",
  lean: { ref: "qou:QOU.AppendixSurreals.DiophantineBirthday", validation: "stub" },
  tags: [
    "archimedean-bridge",
    "tier:P",
    "surreal-numbers",
    "birthday",
    "diophantine",
    "liouville",
    "roth",
    "algebraic",
    "transcendental",
    "open-problem",
  ],
  uses: ["rem:conway-normal-form"],
  cites: [
    "conway1976",
    "gonshor1986",
    "ehrlich2012",
  ],
  authorNotes: [
    {
      kind: "deprecated",
      date: "2026-11-28",
      body:
        "**Audit 2026-11-28 (chunk S): false as stated.** (a) Every non-dyadic rational is born on day $\\omega$, so $b_\\alpha(n)$ is not a function $\\mathbb{N}\\to\\mathbb{N}$, and item 4 (convergent birthday $=\\sum b(a_j)$) fails since convergents are non-dyadic. (b) With dyadic approximants, every real has trajectory $\\le \\log_2 n + O_\\alpha(1)$, so part 2 fails (e.g. any Liouville number). (c) With Stern–Brocot depth, part 2 fails for the Thue–Morse continued fraction (transcendental, Queffélec 1998, partial quotients in $\\{1,2\\}$), and part 1 would settle the open bounded-partial-quotient question for cubic irrationals. Kept as a record; see docs/audits/2026-11-28-conjecture-audit-S.md.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module `lean/QOU/AppendixSurreals/DiophantineBirthday.lean` " +
        "carries a `residual : ℝ` for a Diophantine/birthday estimate — real by construction. " +
        "The `ℝ` is therefore forced by the statement itself rather than " +
        "chosen, so the block sits on the archimedean side of the §7c wall " +
        "by construction.",
    },
  ],

});
