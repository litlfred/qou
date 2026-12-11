---
# qou-dfrg
$schema: bean/1.0.0
title: 'Denominator-free [CommRing R] reformulations: Hurwitz divided-power ring, Euler/Picard-Fuchs operators, Habiro Z[[u]], Cayley-Kummer & A_QOU'
status: completed
type: task
priority: high
created_at: 2026-11-28T17:02:20Z
updated_at: 2026-12-01T22:32:57Z
parent: qou-ifwe
---

## Scope & Deliverables (`Sibling 8`, `ws12-pr9180`)
Formalize the 5 systematic denominator-free `[CommRing R]` reformulations (`MathlibExt/DividedPowerHurwitzRing.lean` + `QOU/Core/DenominatorFreeCommRingFormulations.lean`):
1. **Grothendieck–Berthelot divided-power (Hurwitz) ring** $\Gamma_\bullet(R) = R\langle\langle u\rangle\rangle$ ($\gamma_i \cdot \gamma_j = \binom{i+j}{i}\gamma_{i+j}$, eliminating $1/k!$ so even $4_1$ cumulants become pure integers `[1, 147, 155919, 627382323]` in $\mathbb{Z}\langle\langle u\rangle\rangle$).
2. **Odd/even Euler differential operators** $(2\vartheta_X + 1)^w P_w = B(X)$ & **Picard–Fuchs annihilator** $[(1 - 4X)\vartheta_X - 2X](2\vartheta_X + 1)^2 P_2 = 0$ over `[CommRing R]` (eliminating $1/n^w$, $1/(2n+1)^w$, and $1/16^n$).
3. **Bar-symmetric Habiro expansion** $J(4_1) \in \mathbb{Z}[[u]]$ in $u = q + q^{-1} - 2$ (`[1, -1, 4, -35, 543, -13162, 459507, ...]` — zero denominators to $\infty$!).
4. **Cayley–Kummer twist** $(c^{2r} - 1)$ clearing von Staudt–Clausen Bernoulli denominators.
5. **Universal finitely-presented QOU Laurent/localization $\mathbb{Z}$-algebra** $\mathcal{A}_{\mathrm{QOU}} = \mathbb{Z}[q, q^{-1}, (q-1)^{-1}, (q^2+1)^{-1}]$ hosting $F_{\mathrm{Bor}}, z_D, \hbar_q, E_0/m_e, E_{\mathrm{osc}}/m_e$ with zero `ℚ`/`ℝ`!

- **2026-11-28 (in-progress)**: Assigned to `Sibling 8` in `/Users/litlfred/space_cats/qou-wt/ws12-pr9180` (immediately following `#10069` merge at `75d8d91c2eb23e8eb954847693373ffd4fcd5362`).

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PR #10083 (`2bb8d9bc3f0c08220a3313e11239b2fda2a7dc73`).


- **2026-12-01 (`17:07 EST` Owner Milestone Consolidation):** Re-parented from retired milestone `qou-b86f` onto unified milestone **`qou-ifwe`**.
