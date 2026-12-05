# Mass tower formula milestone: open derivation gaps and owners (2026-12-05)

Thread "Drive the mass tower formula milestone" (project QOU, 2026-12-05 09:37Z).
Sources read: handoff beans `qou-cohd` §7 and `qou-hd05`; outside-swarm notes on
PR #11748 (`docs/coordination/handover-2026-12-05/` — `mass-tower-staffing-hub`,
`m3`…`m6`); `docs/audits/2026-12-04-mass-tower-unknowns-ledger.md`;
`docs/coordination/owner-rulings.md`; PR states checked by REST at 09:50Z.

This file routes work. It derives nothing and changes no number.

## Gaps with a live owner (do not duplicate)

| Gap | Owner thread | State 2026-12-05 | Next step |
|---|---|---|---|
| U-mb many-body coupler (M1) | outside "Derive the many-body binding coupler" | readings bracket AME, none chosen; Brunnian share ≈ 2 keV (#11701 merged) | positive state at q₀ for the Brunnian channel |
| U-Pf premise P (M2) | outside "Premise P" | P_f derived, Verma origin conditional | `qou-m2tr` |
| U-qJ / colour tail (M3) | outside "Prove colour k≥2 bond lemma" | bond lemma all k merged (#11620) | growth law J_k ≈ C q^(7k²+5k); recurrence `qou-mtrc` |
| E₀ tower sum, L_q (M4) | outside "Derive the E0 tower sum and filament length" | 1/(1−ħ²) derived; `qou-mc6a` answered (dictionary only) | regenerate m_n and isotope witnesses once #11700 lands (#11699 merged) |
| N17, N18, N20 (M5) | outside "Derive the remaining mass-tower named choices" | N17 log forced (#11733 open, card "Reword N17" open) | N18 from extensivity |
| n–p sign and size (M6) | outside "Derive the n–p splitting sign" | sign derived (#11677, #11686); size: #11717 open | none left in the sector; lever is the unit U(q₀) |
| q-ring energy and E₀ | this project, E₀ thread | waits on the user's "go" | — |

## Gaps with no live owner (taken by this thread)

| Gap | Bean | Why it is uncovered | Plan |
|---|---|---|---|
| **G1. Electron weight tension**: the energy reading gives the electron w_e = 3 + 4q²(q²−1)/((q⁴+1)(q²+1)), w_e(1) = 3, while the carrier coefficient of m_μ/m_e = Vol(4₁)/ħ_q² treats the electron as weight 1 | `qou-ku91` (todo, high) | no thread claims it; M6 hands "the unit U(q₀)" to the E₀/electron thread, and that thread (PR #11298) closed without touching ku91 | literature first (volume-conjecture asymptotics, Kashaev/Garoufalidis energy readings); pre-register; derive or prove the no-go in Lean |
| **G2. Kinetic / stiffness functional for L** (L·W_e = 1/(2q²), `ElectronInertiaBalance.lean`) | `qou-2k68` | claim from 2026-11-30 interactive session is quiet; electron thread named it as route 3 and stopped | after G1, since both are the same electron unit |
| **G3. Stale ledger row** | — | row U-1 in the unknowns ledger still reads "open: whether u is kept or truncated"; the owner ruled it at 15:44Z on 2026-12-04 (u kept, m_e/f; E₀ backup) | fixed in this PR (corpus-derived: `owner-rulings.md` row of 2026-12-04 15:44Z) |

G1 and G2 together are the "unit U(q₀)" that M6 names as the last lever for the
size of m_n − m_p, so closing either informs M6 and M4.

## Guard repeated to every sibling

Derive weights before any comparison with AME/CODATA; never choose a reading by its
miss; named choices, U-1, q₀ and core definitions change only on the owner's own tap;
no measured value in a proof; a Conditional row needs a compiled Lean class.
