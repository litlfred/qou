import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Tracking: bean qou-cj04 holds the open work on this conjecture (result-completeness case (b), issue #13032)." },
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict FALSE. Its own deuteron data refute it: rho = 1 but [5]_q >= 5 for every real q != 0 (theorem rho_prefactor_refuted_deuteron); the instances pass only through the placeholder q_int := fun _ => rho. Kept for the record; not to be reworked on its old basis.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note.** The Lean class `RhoPrefactorStructural`'s " +
        "content field is " +
        "`rho_eq_qdim : |(rho : ℝ) - q_int d_lambda_star| ≤ (1 : ℝ) / 2` — " +
        "i.e. `ρ(𝔥) = round[dim_q λ*]`. **Rounding is an ordering notion**: " +
        "\"within one half\" is an absolute-value inequality, and there is no " +
        "`round` on a generic commutative ring. The three concrete instances " +
        "(deuterium, tritium, helium-3) discharge that inequality " +
        "numerically. `ℝ` is required by the shape of the claim itself.",
    },
  ],
  label: "conj:rho-prefactor-structural",
  lean: { ref: "qou:QOU.BraidKnot.RhoPrefactorStructural" },
  title:
    "Structural prefactor rule: $\\rho(\\mathfrak{H}) = \\dim_q(\\lambda^*(T_w))$",
  uses: ["conj:atom-knot-mass-derivation"],
  tags: [
    "tier:E",
    "sdp-multiplicity",
    "wedderburn",
    "prefactor",
    "structural-rule",
    "gap-a",
    "audit",
  ],
});
