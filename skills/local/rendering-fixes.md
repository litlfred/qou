---
name: rendering-fixes
roles: [reader, collaborator, owner]
description: >
  qou overlay of the folio-assistant-sci `rendering-fixes` skill
  (quick-fix reference for rendering errors). Holds only qou's notation
  register fixes (F11) and qou's examples for F15 and F17; read the sci
  skill first.
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# Rendering Fixes (qou overlay)

**Read the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/rendering-fixes.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/rendering-fixes.md)
(`skill_fetch("rendering-fixes")`). It has the fix index F1–F19, every
generic fix and the pre-commit checklist. This file holds only qou's
instances. Where the two differ, the sci skill wins (bean qou-feso Q3,
2026-12-07). The register is [`qou-notation`](qou-notation.md); the checks
that flag these are in [`rendering-auditor`](rendering-auditor.md).

## F11 in qou: the common notation register violations

Each has a mechanical fix.

### Elliptic curves: `$E_z$` or `$E_q$` for curves

```md
<!-- WRONG -->
the elliptic curve $E_z$
the Descartes curve $E_q$

<!-- RIGHT -->
the elliptic curve $\mathcal{E}_z$
the Descartes curve $\mathcal{E}_q$
```

### Categories: `$\mathcal{C}$` for categories

```md
<!-- WRONG (calligraphic is for sheaves/bundles) -->
$(\mathcal{C}, A, \tau)$

<!-- RIGHT (bold for categories) -->
$(\mathbf{C}, A, \tau)$
```

### Mass: plain `$m$` for categorical mass

```md
<!-- WRONG -->
the mass $m(\varrho) = \mathrm{Vol}(K)$

<!-- RIGHT -->
the mass $\mathfrak{m}(\varrho) = \mathrm{Vol}(K)$
```

### Energy: standalone `$E$` for categorical energy

```md
<!-- WRONG -->
the energy function $E$

<!-- RIGHT -->
the energy function $\mathbf{E}$
```

### Vortex: `$\gamma$` for vortex/closed cycle

```md
<!-- WRONG (gamma is for Euler-Mascheroni / Dirac) -->
let $\gamma \colon S^1 \to \tau(A)$ be a knot embedding

<!-- RIGHT -->
let $\varrho \colon S^1 \to \tau(A)$ be a knot embedding
```

### Hecke relation: `$T_i$` legacy notation

```md
<!-- WRONG (legacy notation; the paper uses $\sigma_i$ throughout) -->
the Hecke relation $T_i^2 = (q - q^{-1})T_i + 1$

<!-- RIGHT -->
the Hecke relation $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$
```

**Note**: `$\sigma_i$` is the standard knot-theory notation for the
Hecke generator. The same symbol denotes the braid-group generator in
`$B_n$` and its image in `$H_n(q)$`; context disambiguates (the Hecke
relation only holds for the latter). See [`qou-notation`](qou-notation.md) §7a.

### Fibre functor: `$\omega$` for the canonical fibre functor

```md
<!-- WRONG (omega for the canonical functor) -->
the fibre functor $\omega$

<!-- RIGHT -->
the fibre functor $\tau$
```

**Exception**: When discussing the atlas of ALL fibre functors,
`$\omega, \omega'$` for generic (non-canonical) functors is acceptable.

### Numerical q outside allowed chapters

```md
<!-- WRONG (in ch2/ch3/ch4/ch5/ch6) -->
At $q = 1.1097$, the ...

<!-- RIGHT (use symbolic q) -->
For the substrate parameter $q$, the ...
```

Numerical `$q$` values allowed only in: ch0 (introduction), ch7
(physical observations), ch9 (information theory).

## F15 in qou: `$=$` for predictions and CODATA comparisons

```md
<!-- WRONG — implies exact -->
$\mathfrak{m}_{\mathfrak{p}}(q_0) = 938.272$ MeV

<!-- RIGHT — approximation -->
$\mathfrak{m}_{\mathfrak{p}}(q_0) \approx 938.272$ MeV

<!-- OK — error term present -->
$\mathfrak{m}_{\mathfrak{p}}(q_0) = 938.272 + O(10^{-3})$ MeV
```

**Not affected**: Exact algebraic identities like `$c_q = 1/(q-1)$`
or `$\hbar_q = (q-1)/q$` — these hold for all `$q$` and use `$=$`.

**Detection**: Grep `.md` files for `= \d+\.\d+.*MeV` or `= \d+\.\d+.*GeV`
patterns without `\approx` or `O(`.

## F17 in qou: simulator template

In `defaultView`, qou's simulators take `params: { q: 1.1097 }`. Use an
existing simulator block (e.g. `q-double-slit.ts`) as a template.
