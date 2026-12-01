import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:reverse-limit-q-to-infinity",
  title:
    "Reverse limit $q \\to \\infty$ — symmetric counterpart of Kashiwara crystal $q \\to 0$ via bar involution (algebraic fragment)",
  lean: {
    ref: "qou:HeckeTemperleyLieb.HeckeReverseLimitZeroHeckeDuality.evalAtInfty_comp_polyToInvPolyEquiv",
    validation: "leanok",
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
  ],
});
