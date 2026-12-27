# Proton 12: a volume-free per-unit premise (preregistered)

**Date:** 2026-12-27 · Bean `qou-b3sp` (GitHub #8809) · Scope (a): probe and one Lean statement, nothing wired, nothing Derived, no Conditional row. Owner choice 2026-12-27 16:58Z, card "How should the proton −12 be handled now both tests are null?", option "Probe a volume-free premise". Probe: `computations/probes/proton_twelve_per_unit/`. Lean: `QOU/MassTheory/ProtonConstantPerUnit.lean`.

## Why this test

`QOU/MassTheory/ProtonConstantNoGo.lean` proves that the constant in
`m_p/m_e = 2(Vol(4₁)/ℏ_q²)·F_Bor − 12` is the value of the mass rule at zero volume
readout (`rule_at_zero`), so a rule that is zero at zero volume forces it to be 0
(`twelve_eq_zero_of_rule`). A derivation needs a term that does not scale with the
volume. The simplest such term is a fixed rest energy per unit of the braid word:
per crossing, per strand, or per closed component. This test asks whether any rule of
that shape, normalised by the framework's own electron, gives 12.

## Literature first

Crossing number, writhe and the number of closure components of a braid word are
textbook (Kassel–Turaev, *Braid groups*, ch. 1–2; Birman, *Braids, links and mapping
class groups*). A "constant energy per crossing" is the leading term of any
crossing-additive (state-sum) energy, as in the ropelength / crossing-energy
literature (Moffatt–Ricca 1992, held as `library/procrsoclondona92/`). Nothing new is
claimed about these objects.

## Prior corpus

`docs/audits/2026-11-21-proton-two-twelve-count-survey.md` (Lean
`ProtonTwoTwelveCounts.lean`) counts the Borromean word on its own: crossings per component
pair 2, components 3, Seifert χ −3, index 24. None is 12. `ProtonThreeColours.lean` reads 6 as
the number of colour orders. `docs/audits/2026-12-13-proton-twelve-higgs-results.md` shows a
Yukawa-type self-energy cancels between proton and electron. None of these fixes a per-unit
rate by the electron word, which is what this test adds.

## Objects (ruled, not chosen here)

- Electron: `σ₀σ₁σ₀ ∈ B₃` with closure (owner ruling, AGENTS.md headline rulings).
- Nucleon core: `β_Bor = (σ₀σ₁⁻¹)³ ∈ B₃`, the word whose Markov trace is `F_Bor`
  (`computations/canonical_mass.py`, `computations/m_p_substrate_identity_50dps.py`).
- The identity carries an overall factor 2 = `dim V_(2,1)` (`canonical_mass.py`), so
  the constant to explain is `12 = 2 · 6`.

## Target (fixed now)

The integer 12 in the identity, a q-independent number. At the proton pin `X(q_p) = 12`
by construction, and the deficit `X(q_μ) − 12 = −4.48e-4` at the muon pin is the μ–p
tension restated (9.49 σ on the ratio, audit `2026-12-06-rgb-colour-sector-twelve.md`),
so it is **not** a target of this test: a per-unit count is q-independent and cannot
carry it, and that is not a miss.

## The rule (fixed now)

A per-unit rule assigns a fixed mass `ε` to each unit `u` of a closed braid word, for a
unit type `u ∈ {crossing, |writhe|, strand, component}`. Its normalisation is the only
input, and it comes from the framework's electron: the electron word has mass `m_e`,
so `n_u(e) · ε = m_e`. The rule's proton constant is then

    c_u = 2 · n_u(β_Bor) / n_u(e)        (in units of m_e).

A second, un-normalised reading (`ε = m_e` per unit, the electron ignored) is listed for
completeness, with `c_u' = 2 · n_u(β_Bor)`. It is not a derivation: it contradicts the
electron word, which would then weigh `n_u(e) · m_e`.

## Predictions (written before the run)

| unit | n(β_Bor) | n(e) | c_u (normalised) | c_u' (ε = m_e) |
|---|---|---|---|---|
| crossing | 6 | 3 | 4 | 12 |
| \|writhe\| | 0 | 3 | 0 | 0 |
| strand | 3 | 3 | 2 | 6 |
| component | 3 | 2 | 3 | 6 |

P1: the counts in the first two columns hold (crossings and writhe by counting letters,
components by the cycle type of the permutation of each word).
P2: no normalised rule gives 12. The un-normalised crossing rule gives 12, but only by
giving the electron mass `3 m_e`.
P3: the Lean file proves the normalised constant `2 n_u(β)/n_u(e)` for any per-unit
rule over a commutative ring, and that the crossing rule gives `4 m_e`, so it equals
`12 m_e` only if `8 m_e = 0`.

## Hit criterion (fixed)

A hit is a normalised rule from the table above with `c_u = 12` exactly. The
un-normalised column cannot score a hit. Otherwise report a null.

## Findings

Run after the preregistration commit `f86dc726ae`. Probe
`proton_twelve_per_unit_probe.py` (exact integers and `Fraction`, no q, no measured value),
output `proton_twelve_per_unit_probe.out.json`; Lean
`QOU/MassTheory/ProtonConstantPerUnit.lean`, `lean`-direct exit 0, sorry-free, axioms
`propext`, `Classical.choice`, `Quot.sound` only.

**P1 held.** The electron word has 3 crossings, writhe 3, permutation `(0 2)` and 2 closure
components; the Borromean word has 6 crossings, writhe 0, trivial permutation and 3
components. Every count matches the table.

**P2 held: zero hits.** The normalised constants are 4 (crossing), 0 (writhe), 2 (strand)
and 3 (component). None is 12. The only 12 in the table is the un-normalised crossing rule,
`ε = m_e` per crossing, which gives the electron word the mass `3 m_e`.

**P3 held.** `perUnit_constant` gives `n_e · (2 n_β ε) = 2 n_β m_e` for any count over any
commutative ring; `crossing_rule_constant` gives `4 m_e`;
`crossing_rule_eq_twelve_iff` shows it equals `12 m_e` only when `8 m_e = 0`;
`writhe_rule_constant` gives 0 at any rate.

## Verdict

Null, scope (a). A fixed rest mass per crossing, strand, closure component or unit of writhe,
with its rate set by the framework's electron word, gives a proton constant of 4, 2, 3 or 0, not
12. This narrows the no-go of `ProtonConstantNoGo.lean`: the volume-free term the derivation needs
is not a constant per unit of the braid word normalised by the electron. It does not exclude a
volume-free term of another kind, for example one whose rate per unit differs between the lepton
and the nucleon sector, but such a rate would itself have to be derived. The 12 stays a labelled
fit. Nothing is wired; no paper content changes.
