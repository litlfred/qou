import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:reverse-crystal-bar-image",
  renamedFrom: ["conj:reverse-limit-q-to-infinity"],
  title:
    "The reverse crystal at $q \\to \\infty$ is the bar image of the Kashiwara crystal",
  lean: {
    ref: "qou:QOU.StochasticMechanics.ReverseCrystal.kashiwara_commute",
  },
  uses: [
    "def:bar-involution",
    "conj:crystal-isospin-degeneracy",
  ],
  cites: [
    "kashiwara1991",
    "lusztig1990",
  ],
  authorNotes: [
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
