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

## G1 first pass (analysis, not a derivation)

Corpus read: `docs/audits/2026-11-27-electron-categorical-weight.md` §7–§10, §18;
`QOU/Observations/MassReadingForced.lean`; bean `qou-ku91`.

1. Three electron "weights" coexist and answer different questions:
   - 1: the hand-placed unit in `m_μ/m_e = Vol(4₁)/ħ_q²` and in the proton facade
     `m_p/m_e = 2(Vol/ħ_q²·F_Bor − 6)`;
   - `w_e` (raw trace) and `U_e = 3 − D[4]/[4]` (ring mass), both 3 = 3·lk at q = 1:
     energy readings `∓q∂_q log`;
   - `f = q²(q²−1)/(q⁴+1)`: the rewrite share fixing the ruled unit U-1 = m_e/f.
2. §18 (Lean, sorry-free) shows `def:mass-identity` compares masses by a value
   `|φ(m)|`, not by an energy reading. Under a value reading, a muon mass of the form
   `m_e·C` gives `m_μ/m_e = C` with the electron's weight cancelling; under the energy
   reading the same mass gives `(U_e + U(C))/U_e` (8.32 at q₀ from §10's 20.670 and
   2.48463), not `C`. So the tension in `qou-ku91` is a mismatch of readings, not a
   missing factor: the shadow run of §8 divided a value-chart formula by an
   energy-chart weight.
3. What this does NOT settle: §18 also shows the muon's own ring mass equals the
   electron's, so `Vol/ħ_q²` is not a `def:mass-identity` value at all. It is the CAL-2
   proxy relation (ideal layer). Whether the proton facade's electron term `6·m_e`
   should be read as a value (weight 1) is therefore the real question, and it is a
   question about the facade, not about the electron.

Next step: write the claim in point 2 as a statement about the facade (value reading
of the facade versus `def:mass-identity`), check it against `canonical_mass.py`, and
only then decide whether a Lean statement says anything non-trivial. Bean `qou-ku91`
stays open.

### G1 lead tested: SU(2) frame (negative, scope a)

Lead (user "search", 2026-12-05): the electron's 3 = 3·lk might be the U(1) part of the
gl₂ (U(2)) braiding, removable in the SU(2) frame σ′ = q^(−1/2)σ (PR #7830, bean `qou-sl3f`).

Result: the framing-corrected ring mass does not depend on the frame. With σ′, a
stabilisation multiplies the trace by q^(−1/2)·z_D, so the correction factor that makes
the mass a braid-class invariant becomes c with [2]·c·q^(−1/2)·z_D = 1, i.e.
c = q^(−3/2) per crossing (from [2]q^(−2)z_D = 1). The mass is then
[2]ⁿ·q^(−3w/2)·q^(−w/2)·tr(ρ(β)) = [2]ⁿq^(−2w)tr(ρ(β)), the same element. The
Lickorish–Millett identity V′_L(1) = −3·lk·V_L(1) (Comment. Math. Helv. 61, 1986) is
already a statement about the SU(2) Jones polynomial, so the 3 is not a U(1) artefact.
Scope (a): this excludes the frame change only; it does not exclude an electron weight
from another source.

### G1 second pass: where the electron enters the live q₀ pin

Read: `computations/canonical_mass.py` (docstring lines 15–19) and
`appendix-knot-periodic-table/master-atlas-calibration-jacobian.md` item 2.

1. The live q₀ is the proton pin (Arm P): `2(Vol(4₁)/ħ_q²)·F_Bor(q) − 12 = m_p/m_e`.
   Its electron term is `dim V_(2,1)·|S₃|·m_e = 12·m_e`: an integer count of electron
   **values**, so the electron enters with weight 1 as a value, which is what
   `def:mass-identity` (value reading, `MassReadingForced.lean`) prescribes. The integer
   12 is itself recorded as a FIT (owner ruling 2026-11-18, `canonical_mass.py`).
2. The energy weight w_e (3 at q = 1) does not enter the live pin anywhere. The
   2026-11-27 shadow (q₀'' = 1.0634) came from dividing this value-reading formula by
   an energy-reading weight, a step no corpus rule asks for.
3. The muon arm (Arm M, `Vol(4₁)/ħ_q² = m_μ/m_e`) is already held, "pending
   rederivation from the three-strand muon carrier σ₀⁴σ₁⁻¹ → T(2,4)". The carrier
   Vol(4₁)/ħ_q² is an energy-type object (the q-volume G of PR #9692), so the one real
   mismatch of readings in the mass tower sits inside the proton pin's slope factor
   `Vol/ħ_q²`, not in the electron's weight.

Status of `qou-ku91`: narrowed, not closed. The question "why weight 1 and not
w_e(1) = 3" is answered by the value reading for the electron term. What stays open is
a value-reading origin of the slope `Vol(4₁)/ħ_q²` (no finite Hecke chart can give it,
PR #9692), which is the same open item as the held muon arm.

### G1 third pass: Kashaev route (owner tap 09:49Z) — negative for the value reading
`docs/audits/2026-12-05-kashaev-value-carrier.md`: a value reading of ⟨4₁⟩_N grows
exponentially, so it cannot carry Vol/ħ² (Lean `not_kashaevValueCarrier_of_expGrowth`,
conditional on the cited Andersen–Hansen bound); only the energy reading reaches it.

## G2 first pass (qou-2k68): f-sum-rule stiffness, scope (a) negative

Question: can a kinetic functional fix the localisation coefficient `L` on its own, so that
`L·W_e = 1/(2q²)` (`ElectronInertiaBalance.lean`) picks out `W_e` instead of the reverse?

Literature: in the continuum `L = ħ²/(2m)` is the Thomas–Reiche–Kuhn f-sum rule
`½⟨[X,[H,X]]⟩`, the kinetic term of the Kohn (1964) / Scalapino–White–Zhang (1993)
Drude weight. The XXZ Drude weight (Shastry–Sutherland 1990) vanishes at T = 0 in the
regime `Δ > 1` (real `q > 1`), and the one-magnon curvature is `L = 1` (measured earlier).
So the probe takes the f-sum double commutator on `H_3(q)` itself: position = content of
strand 3 (Jucys–Murphy `J_3`), `H = −(e₁+e₂)`, `e_i = q − σ_i`, convention-D Markov trace.
Preregistered in `computations/probes/electron_fsum_stiffness/PREREGISTRATION.md`.

Result (exact, `fsum_stiffness_probe.py`, output `probe.out.txt`):

| state | `L_f` | `L_f(1)` | equals `L_U2`? |
|---|---|---|---|
| Markov trace τ | `0` | 0 | no |
| electron-weighted `τ(e·)/τ(e)` | `4q(q⁴+q²+1)/((q²+1)²(q⁴+1))` | 3/2 | no |

Targets: `L_U2 = (q²+1)²/(2q⁵(q⁴+1))` (`L_U2(1) = 1`); `L_U1 = 1/(2q³(q−1))`.
P1–P3 hold. The unweighted zero is structural: `X² = 1` on the (2,1) block, so
`[X,[H,X]] = 2(XHX − H)` and any tracial state gives 0 (scope (b) for tracial states,
invariant = cyclicity). The electron-weighted state is not tracial and gives a regular
value 3/2 at `q = 1`, so it cannot meet U-1 and misses U-2 by the factor
`8q⁴(q⁴+q²+1)/(q²+1)⁴`. Scope (a): this single object, alone, does not fix `L`.
Nothing wired. `qou-2k68` stays open.

### G2 second pass: the electron-weighted functional is not a state; the GNS state is tracial

- `kohn_spread_probe.py`: in `τ(e·)/τ(e)` the spread of the strand-3 content is **negative**,
  `−4(2q⁶+2q⁴+2q²+3)/((q²+1)²(q⁴+1)²)`, and likewise for `J_3`. So that functional is not
  positive. The first-pass value 3/2 has no state reading and is withdrawn as a candidate.
- `gns_state_probe.py`: the positive GNS state `ω(F) = τ(e*Fe)/τ(e*e)` gives `L_f = 0`.
  The reason is structural: `e = σ₁σ₂σ₁` is the half twist Δ, `e* = e` in the orthogonal form,
  and `Δ²` is central, so `ω` is tracial. Every tracial state kills the f-sum term (first pass).
  Scope (b) for f-sum functionals in states built from the electron word itself; the
  invariant is the centrality of `Δ²`.
- Spread in `ω`: `Var(c₃) = 2(5q⁸+5q⁴+2)/(q⁸+q⁴+2)²`, 3/2 at `q = 1`; `1/(2Var)` is not `L_U2`.

These two checks were added after the first pass and were not preregistered.
Upshot for `qou-2k68`: a kinetic functional that fixes `L` must use a state or position that is
not built from the electron word on `H_3` alone (e.g. the bond letter / environment, as in the
hydrogen balance itself). The bean stays open.
