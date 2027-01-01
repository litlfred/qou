import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:ns-kummer-specialisation",
  renamedFrom: ["prop:ns-kummer-specialisation"],
  lean: { ref: "qou:QOU.FluidDynamics.ns_kummer_specialisation", validation: "not_checked" },
  title:
    "Kummer specialisation: the NS obstruction survives $q = 1$ for $\\gcd(\\chi(A), n) \\neq n$",
  uses: [
    "meqou-foundations:thm:qu-to-qou",
    "lem:bring-cone-reeb-quaternionic-twist",
    "meqou-foundations:def:reeb-bundle",
    "rem:aether-gm-torsion",
    "conj:ns-obstruction-computation",
    "thm:ns-singularity-descartes",
  ],
  tags: [
    "kummer",
    "specialisation",
    "etale",
    "obstruction",
    "divisibility",
    "euler-characteristic",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-08", body: "Open; tracked by bean qou-zsi2 (prove or refute)." },
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `rem:three-euler-characteristics` from uses: the remark is cited to contrast the topological Euler characteristic with the categorical trace; it is not an input to the Kummer-tower argument, and it carries `conj:wigner-axiom` into the cone (owner: propagation runs both ways)." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration ns_kummer_specialisation takes the criterion that $\\kappa_0 \\bmod n$ vanishes iff $n \\mid \\chi$ as a field of its context and derives that non-divisors give a non-vanishing class and that infinitely many such levels exist; the Kummer sequence, the identification of $\\chi$ with $\\chi_{\\mathrm{eu}}(\\mathcal{S})$ and the criterion itself are not formalised." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The parameter-genericity statement is [`ObstructionGenericity`](../../quantum-observable-universe/lean/QOU/Information/ObstructionGenericity.lean). The claim that the shared class transfers nothing between the Millennium legs is ([`ObstructionVerdictCap`](../../quantum-observable-universe/lean/QOU/Information/ObstructionVerdictCap.lean))." },
    {
      kind: "status",
      date: "2026-11-17",
      body:
        "**RESOLVED 2026-11-17 — the integer is chi_eu, under a stated hypothesis.** The block read `tr(kappa_0) = chi(A)`. The integer that controls the Kummer tower is the evaluation `e(xi)[S]`, which equals `chi_eu(S)` by Poincare-Hopf exactly when `xi` is the unit tangent bundle of `S` (`thm:qu-to-qou` item 2). That hypothesis is now stated. It is NOT supplied by `def:reeb-bundle` (the Hopf fibration over the fibre `S_p = S^2`, Euler number -1); for Bring it holds for the canonical-cone link `UT(Sigma_4)`, Euler number -6 (`lem:bring-cone-reeb-quaternionic-twist`). No trace of `A` enters. Whether every QOU's base circle bundle is `UT(M_0)` is open (bean `qou-qhcr`). PR #8365.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): It is the Navier--Stokes instance of the barrier the $\\mathrm{P}$ versus $\\mathrm{NP}$ leg already records ([$\\mathrm{P} \\neq \\mathrm{NP}$ at non-torsion $q$](#conj:qou-p-neq-np)) \\cite{aaronsonwigderson2009,grochow2017}. The blow-up conclusion that consumes this proposition ([the Descartes universe is NS-singular](#thm:ns-singularity-descartes)) inherits the caveat — as that block already says for the separate categorical-to-classical bridge, the QOU-internal verdict is not a resolution of the classical regularity problem." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([one length filtration, three problems](#rem:skein-filtration-trichotomy))" },
  ],
});
