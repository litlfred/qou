import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:spin-not-from-so3-frame",
  renamedFrom: ["conj:spin-from-so3-fiber"],
  proofs: ["prf:spin-not-from-so3-frame"],
  title:
    "Spin one half is not produced by the $\\mathrm{SO}(3)$ action on the colour sheets",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.equivariant_zero_of_central_sign",
  },
  uses: [
    "conj:inter-nucleon-channel-color-tube",
    "meqou-foundations:thm:jones-markov-trace",
  ],
  cites: [
    "klein1888",
    "kashiwara1991",
    "khovanovlauda2009",
    "wigner1937",
  ],
  tags: [
    "spin",
    "duality-d10",
    "so3-fiber",
    "color-tube",
    "spherical-harmonic-h4",
    "bring-surface",
    "negative-result",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Stated over a commutative $\\mathbb{C}$-algebra instead of a field containing $\\mathbb{C}$, and the remark after the argument gives the general form, a commutative ring and a target without $2$-torsion, which is what `equivariant_zero_of_central_sign` proves (bean qou-aq30)." },
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (issue #17303). Former wording: (Lean `familyA_linking_weight_closed_form`)" },
    { kind: "status", date: "2026-12-15", body: "Restated as a negative result at the owner's choice of option A, \"Frame definition, record negative\", on the card \"How should the spin-from-SO(3) conjecture define the sheet action?\" (tap 17:28:44Z 2026-12-15, thread \"Define and report the T3 braid conjectures\", issue #14939). Lean: `equivariant_zero_of_central_sign`, `neg_one_conj` (sorry-free; axioms propext, Quot.sound). The old wording is in fsh-guts at retired-blocks/t3-braid-pullback-2026-12-15. The h^4 level-map question is split off and is not a conjecture until a candidate map is defined." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: ILL-POSED. \"SO(3) acting on the 3 colour sheets\": a connected group acting continuously on a 3-point set acts trivially, so the \"continuous lift\" is empty unless the sheets span a vector space, which the text never sets up. A₅ ⊂ SO(3) is finite, so \"extending to the full SO(3)\" is not determined by the A₅ data. The Family A identity (3q²+4+3q⁻²)/4 = 5/2 + (3/4)h² checks out.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "caveat",
      date: "2026-06-01",
      body:
        "**Superseded 2026-12-15:** the core claim is now refuted (prop:spin-not-from-so3-frame); the note below concerns the old argument only. **Stated $h^4$-source mechanism falsified.** A character-table derivation (audit `2026-06-01-s5-so3-su2-u1-fiber-action.md`) refutes two sub-claims of this conjecture's *argument*, though not its core (spin $=\\mathrm{SO}(3)$ lift): (1) the premise that the discrete $S_3$ subgroup \"sees only $\\ell \\le 1$\" is **false** — under $S_3 \\subset \\mathrm{SO}(3)$ the standard/$(2,1)$ irrep already appears at **both** $\\ell=1$ (mult 1) and $\\ell=2$ (mult 2), so $S_3$ is not $\\ell$-truncated and the \"only full $\\mathrm{SO}(3)$ reaches $\\ell=2$\" reasoning does not hold; (2) the icosahedral story lives on $A_5 \\subset S_5$ (**5 strands**) whereas $h^4=-3/4$ lives on the $H_3$ Borromean trace (**3 strands**, the $(2,1)$ irrep) — different representation rings with no canonical map, so the $\\ell=2 \\Rightarrow h^4$ link is not derivable as written. A genuine positive survives: spin-$\\mathbb{Z}_2 \\ne$ sign-$\\mathbb{Z}_2$ (binary icosahedral $2I$ is perfect, $|2I|=120=|S_5|$, $2I \\not\\cong S_5$), so spin is a ribbon/framing phenomenon. The missing object is a functor from the $S_5$/$\\mathrm{SO}(3)$ level $\\ell$ to a Wedderburn coefficient of the 3-strand $H_3$ trace.",
      see: "docs/audits/2026-06-01-s5-so3-su2-u1-fiber-action.md",
    },
  ],
});
