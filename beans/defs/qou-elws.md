---
# qou-elws
$schema: bean/1.0.0
title: "Prove the skein algebra of Bring's systole torus: AW(3) match and representations at every odd root of unity"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T19:20:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21381

Pages: brings-surface/bring-systole-torus-skein.

## Done when
- [ ] The page has one Lean theorem that states all of its items.
- [ ] Second reading (signed 2026-12-28 at 2ed368a0cffc); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at c74603dd187a: `brings-surface/bring-systole-torus-skein` against `QOU.SystoleTorus.systole_torus_every_item`. The theorem
compiles here and uses only `propext`, `Classical.choice`, `Quot.sound`.

Checked and right:
- AW(3): the relations, all structure constants, the Casimir element and its value `Q_0`. I tested them by applying the
  Askey-Wilson difference operator to a Laurent polynomial in exact arithmetic, for two parameter sets with rational `h`.
- The conditions on the ring in each part, the signs of the central values and of the corner monomials, and the telescoping.
- The three shear formulas: they solve the equations, and by a Groebner basis over the rationals every solution with
  `uvw = p` is given by them.

Three clauses:

1. Shears. The page gives `u`, `v`, `w` by formulas. The Lean theorem says only that `u, v, w` exist with `uvw = p`; the formulas
   are inside the proof of `shears`. Put `285 u = p (481 + 1439 phi + (79 phi - 129) p^2)` and the other two in the statement.
2. Spherical family. The page derives `s = s^(-1)`, `t = t^(-1)` from `B = 0` and `D_0 = 0` and does not mention `D_1`. Lean
   assumes `B = D_0 = D_1 = 0`. Say on the page that `B` and `D_1` are both multiples of `(s - s^(-1))(t - t^(-1))`. Then
   the page also shows that all three vanish at `sigma = tau = 0`, and it agrees with Lean.
3. `omega` is used on the page and never defined. Add `omega(m, n) = (m_1 - m_3)(n_2 - n_3) - (n_1 - n_3)(m_2 - m_3)`; this is the
   Lean `ω`, and it makes the central statement and the formula for the representation checkable.

Small, no signature waits on it: "Two shortest closed geodesics" and "congruent to 1 modulo sqrt 5" can link to
`prop:bring-length-spectrum-traces`, which defines the order and proves that `2 + 5 phi` is the smallest trace, given the
cited identification of Bring's group.

Settled at 2ed368a0cffc, no open clause. I read the difference from c74603dd187a in the text and the Lean file. The theorem states
the three shear formulas, and they are the ones on the page. The page names `B`, `D_0` and `D_1` and defines `omega`. The theorem
compiles here on the standard axioms only. The new link for "congruent to 1 modulo sqrt 5" is right: I checked in exact
arithmetic that `A` and `B` have norm 1 and lie in `1 + sqrt 5 O` for the order `O` of `prop:bring-length-spectrum-traces`.
