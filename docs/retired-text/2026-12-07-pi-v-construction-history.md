# Construction history removed with the pi_V contact-projection change (2026-12-07)

Owner ruling, 2026-12-07 (verbatim): "We don't need things in the paper that were historical only relative to the construction of the paper itself. Those are more like audit logs. It's only historical if it's referencing external as prior art or something like that".

The record of the pi_V ruling itself stays in docs/coordination/owner-rulings.md. Each entry gives the file, the block label, and the removed text verbatim, as TypeScript source.

## `folio/quantum-observable-universe/models-of-qous/categorical-archimedean-bridge.ts` (prop:categorical-archimedean-bridge)

Author note removed:

```ts
{ kind: "refined-framing", date: "2026-12-07", body: "Owner ruling 2026-12-07: $\\pi_V$ means the contact projection $\\varTheta_A \\wedge \\iota_\\xi$ everywhere, and the torus-weight projections are written $\\mathrm{wt}_0$, $\\mathrm{wt}_{\\neq 0}$. The hypothesis earlier read: \"with :refterm[weight decomposition]{#weight-decomposition} $\\pi_H, \\pi_V$ [...] Assume that the realisation carries the weight decomposition to the contact splitting $\\Omega^k(M) = \\Omega^k_H(M) \\oplus \\varTheta \\wedge \\Omega^{k-1}_H(M)$, where $\\Omega^k_H(M) = \\{\\alpha : \\iota_\\xi\\alpha = 0\\}$; that is, $\\tau \\circ \\pi_V = (\\varTheta \\wedge \\iota_\\xi) \\circ \\tau$.\" With $\\pi_V$ the contact projection, $\\tau \\circ \\pi_V = (\\varTheta \\wedge \\iota_\\xi) \\circ \\tau$ follows from $\\tau$ carrying the Reeb data to the Reeb data compatibly with wedge, contraction and $d$, which is now the hypothesis." }
```

## `folio/quantum-observable-universe/quantum-observable-universes/categorical-dq-squared.ts` (prop:categorical-dq-squared)

Author note removed:

```ts
{ kind: "refined-framing", date: "2026-12-07", body: "Owner ruling 2026-12-07: $\\pi_V$ means the contact projection $\\varTheta_A \\wedge \\iota_\\xi$ everywhere, and the torus-weight projections are written $\\mathrm{wt}_0$, $\\mathrm{wt}_{\\neq 0}$. The second paragraph earlier began \"Where $\\pi_V$ is the vertical projection $\\varTheta_A \\wedge \\iota_\\xi$ of the Reeb decomposition\"; it now reads \"Since $\\pi_V$ is the contact projection\", the conditional having been settled by the ruling." }
```

## `folio/quantum-observable-universe/quantum-observable-universes/categorical-q-ext-deriv-unique.ts` (prop:categorical-q-ext-deriv-unique)

Author note removed:

```ts
{
      kind: "refined-framing",
      date: "2026-12-07",
      body:
        "Restated for the owner ruling of 2026-12-07 that $\\pi_V$ is the contact projection " +
        "$\\varTheta_A \\wedge \\iota_\\xi$ everywhere. The earlier statement read: \"Given fixed $d$, " +
        "$\\pi_V$, and $q$, the categorical $q$-exterior derivative $d_q = q^{-1} d + (1 - q^{-1}) \\pi_V \\circ d$ " +
        "is the unique morphism satisfying: 1. $d_q = q^{-1} d$ on horizontal forms $\\pi_H(\\Omega^k(A))$; " +
        "2. $d_q = d$ on vertical forms $\\pi_V(\\Omega^k(A))$; 3. $d_q$ is $R$-linear in the components.\" " +
        "That version is true when $\\pi_V$ is the torus-weight projection (now $\\mathrm{wt}_{\\neq 0}$), " +
        "which commutes with $d$. For the contact projection it is false: on $\\mathbb{R}^3$ with " +
        "$\\varTheta = dz - y\\,dx$ and $\\xi = \\partial_z$ the function $z$ is horizontal but " +
        "$d_q z = q^{-1}dz + (1 - q^{-1})\\varTheta \\neq q^{-1}dz$. The restated conditions prescribe the " +
        "horizontal and vertical parts of the output of $d_q$, which characterise it for any idempotent " +
        "$\\pi_V$. The caveat above still describes the Lean declaration; its parenthetical paraphrase " +
        "of properties 1-3 refers to the earlier statement.",
    }
```

## `folio/quantum-observable-universe/quantum-observable-universes/categorical-q-ext-deriv.ts` (def:categorical-q-ext-deriv)

Author note removed:

```ts
{ kind: "refined-framing", date: "2026-12-07", body: "Owner ruling 2026-12-07: $\\pi_V$ means the contact projection $\\varTheta_A \\wedge \\iota_\\xi$ everywhere, and the torus-weight projections are written $\\mathrm{wt}_0$, $\\mathrm{wt}_{\\neq 0}$. The definition earlier did not say which projection $\\pi_V$ is; it now names the contact projection of the categorical Reeb derivation." }
```

## `folio/quantum-observable-universe/quantum-observable-universes/categorical-reeb.ts` (def:categorical-reeb)

Author note removed:

```ts
{ kind: "refined-framing", date: "2026-12-07", body: "Owner ruling 2026-12-07: $\\pi_V$ means the contact projection $\\varTheta_A \\wedge \\iota_\\xi$ everywhere, and the torus-weight projections are written $\\mathrm{wt}_0$, $\\mathrm{wt}_{\\neq 0}$. This block now defines the contact projections $\\pi_V = \\varTheta_A \\wedge \\iota_\\xi$, $\\pi_H = \\mathrm{id} - \\pi_V$. The first condition earlier read \"it generates vertical forms: $\\pi_V \\circ d = \\iota_\\xi d\\varTheta_A$\", with $\\pi_V$ taken from the weight decomposition; it now names that projection $\\mathrm{wt}_{\\neq 0}$, since reading it with the contact projection would define $\\xi$ through a projection built from $\\xi$." }
```

## `folio/quantum-observable-universe/quantum-observable-universes/weight-decomposition.ts` (def:weight-decomposition)

Author note removed:

```ts
{ kind: "refined-framing", date: "2026-12-07", body: "Owner ruling 2026-12-07: $\\pi_V$ means the contact projection $\\varTheta_A \\wedge \\iota_\\xi$ everywhere, and the torus-weight projections are written $\\mathrm{wt}_0$, $\\mathrm{wt}_{\\neq 0}$. This definition earlier named its projections $\\pi_H$ (weight zero) and $\\pi_V$ (non-zero weight), its summands $\\Omega^k_H(A)$, $\\Omega^k_V(A)$ and its components $\\alpha_H$, $\\alpha_V$, and called a form with $\\alpha_V = 0$ purely horizontal. The mathematics is unchanged; the symbols are now $\\mathrm{wt}_0$, $\\mathrm{wt}_{\\neq 0}$, $\\Omega^k(A)_0$, $\\Omega^k(A)_{\\neq 0}$, $\\alpha_0$, $\\alpha_{\\neq 0}$, and such a form is called $T$-invariant." }
```

## `folio/quantum-observable-universe/quantum-observable-universes/categorical-q-ext-deriv-unique.ts` (prop:categorical-q-ext-deriv-unique), caveat note reworded

Its parenthetical paraphrased the earlier properties 1-3; the clause removed (verbatim):

```text
that $d_q$ is the unique morphism with properties 1–3 (acting as $q^{-1}d$ on horizontal and $d$ on vertical forms) is not formalised.
```
