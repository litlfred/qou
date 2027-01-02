import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:reverse-crystal-bar-image",
  renamedFrom: ["meqou-standard-model:conj:reverse-limit-q-to-infinity"],
  title:
    "The reverse crystal at $q \\to \\infty$ is the bar image of the Kashiwara crystal",
  lean: {
    ref: "qou:QuantumStrings.reverse_crystal",
  },
  uses: [
    "meqou-foundations:def:bar-involution",
    "meqou-foundations:prop:hecke-simple-modules-restricted",
  ],
  cites: [
    "kashiwara1991",
    "lusztig1990",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The whole proposition is proved in Lean over a commutative ring, for every integrable weight module with a bar involution and every crystal base: `MathlibExt/CrystalBase.lean`, `QuantumStrings.reverse_crystal`. The string decomposition, until now a cited input, is `QuantumStrings.Integrable.existsUnique_strings` in `MathlibExt/KashiwaraOperators.lean`, with the rank-one existence and uniqueness in `MathlibExt/QuantumStrings.lean`. That V(λ) has a bar involution and a crystal base is cited as the main example and is not used. The notes below are superseded where they differ." },
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (issue #17303). Former wording: **What the Lean covers.** `QOU.StochasticMechanics.ReverseCrystal` proves the three facts for an abstract module with a semilinear $\\psi$: `smul_mem_image` ($\\psi L$ is stable under $A_\\infty$), `weight_preserved` (weights) and `kashiwara_commute` ($\\tilde f_i$; the same argument for $\\tilde e_i$, which needs the string decomposition restricted to non-zero terms, is in the prose only). The existence of the crystal base, the bar involution of $V(\\lambda)$ and the uniqueness of the string decomposition are the cited inputs. Freeness of $\\psi L$, the identity $\\psi(qL) = q^{-1}\\psi L$ and the induced isomorphism $L/qL \\to \\psi L/q^{-1}\\psi L$ are argued in the prose only. The Hecke-algebra fragment of the same duality, the isomorphism intertwining the $q \\to 0$ and $q \\to \\infty$ $0$-Hecke specialisations, is `HeckeTemperleyLieb.HeckeReverseLimitCanonical.evalAtInfty_comp_polyToInvPolyHomA`." },
    {
      kind: "status",
      date: "2026-12-15",
      body:
        "Restated as a definition plus a proposition by owner card tap 17:27:41Z 2026-12-15, option \"Bar-image definition, fix arrows\" (thread \"Define and report the T3 braid conjectures\", issue #14939). The earlier statement that colour-i arrows become colour -i arrows was false, since the bar involution preserves weights; the old text is in fsh-guts under retired-blocks/t3-braid-pullback-2026-12-15. The Lean ref moved from the Hecke fragment (evalAtInfty_comp_polyToInvPolyHomA, still cited in the prose) to the bar-image steps.",
    },
    {
      kind: "status",
      date: "2026-11-29",
      body:
        "**All-$n$ `[CommRing R]` algebraic and $0$-Hecke boundary fragment proved (`0 sorry`, bean `qou-cj01`).** " +
        "`HeckeTemperleyLieb/HeckeReverseLimitZeroHeckeDuality.lean` proves " +
        "for every $n : \\mathbb{N}$ and `[CommRing R]` that `PolyHecke R n` " +
        "($H_{n+1}(R[q])$) and `InvPolyHecke R n` ($\\hat\\tau_i^2 = (1 - u)\\hat\\tau_i + u$ " +
        "in $u = q^{-1}$) are isomorphic via `polyToInvPolyEquiv` ($\\sigma_i \\mapsto -\\hat\\tau_i$), " +
        "intertwining the surjective $q \\to 0$ Kashiwara $0$-Hecke specialization `evalAtZeroHom` " +
        "and the surjective $u = q^{-1} \\to 0$ ($q \\to \\infty$) reverse $0$-Hecke specialization " +
        "`evalAtInftyHom` with `zeroHeckeNegEquiv : ZeroHecke R n \\simeq_R RevZeroHecke R n`, " +
        "together with the involutive Kazhdan–Lusztig bar ring-equivalence " +
        "`klBarRingEquiv : LaurentHecke R n \\simeq_{+*} LaurentHecke R n` ($T_1 \\mapsto T_{-1}$, " +
        "$\\sigma_i \\mapsto \\sigma_i^{-1}$). Kept as `conjecture` because the categorical " +
        "Kashiwara crystal-graph functoriality asserted in the prose remains open.",
    },
  ],
  tags: [
    "reverse-limit",
    "q-to-infinity",
    "duality-d13",
    "kashiwara-paired",
    "bar-paired",
    "closure-tier-b",
    "phase-2-sprint-3-discharge",
    "partial-closure-algebraic",
    "crystal-base",
  ],
});
