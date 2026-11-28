# One additive energy scale cannot carry both the electron and the n–p split (2026-11-28)

Thread "Diagnose beta and alpha decay errors". Owner asked: *"derive"*, then chose *"Lean + audit PR,
then scale"*. Beans `qou-myts`, `qou-npdq`, `qou-91w7`, `qou-az9l`. Nothing is wired.

- Probe: [`computations/probes/charge_sector_log_energy/charge_sector_log_energy_probe.py`](../../computations/probes/charge_sector_log_energy/charge_sector_log_energy_probe.py)
  (sympy, exact in ℚ(q); mpmath 80 dps at the proton q₀ only at the end; 6/6 assertions). Not
  pre-registered: the three normalisations were listed before the first run, but that run already
  printed the comparison. None is selected by it.
- Lean: [`QOU/Nuclear/ChargeSectorWeights.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/ChargeSectorWeights.lean)
  (generic field) and [`QOU/Nuclear/ChargeSectorLogEnergy.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/ChargeSectorLogEnergy.lean)
  (archimedean half).
Measured values appear only in the last column of §4, as comparisons.

## 1. What the derivation is allowed to use

- `def:mass-identity`: m(β) = (1+q²)ⁿ q^(−n−2w) tr(K·ρ(β))/tr(K), K = diag(q, q⁻¹)^⊗n.
- Rulings: β-decay is an interaction (2026-11-20); Q_β is not a linear map of the trace (2026-11-21);
  lepton factor not one-sided (2026-11-21); log law is the canonical binding functional (2026-11-25);
  electron = σ₀σ₁σ₀ (2026-11-21); proton pin (2026-11-28).
- Proved on main: exponent 2 in the n–p cell (`NucleonSplitFullTower.markov_forces_K`);
  log-energy additivity (`QOU.Nuclear.LogTraceAdditiveEnergy`, route L).

## 2. Step 1: the Q-value must be a difference of additive energies, so the functional is a log

A Q-value compares free initial and final states: Q_β = E(n) − E(p) − E(e⁻) − E(ν̄). For this to make
sense the energy of a split union must be the sum of the energies of its parts.

- m is multiplicative on split unions: n and w add, and the Markov trace factorises
  (route L, `DisjointBlockTrace`).
- So an energy φ(m) that is a monotone function of the weight at fixed q and additive on split unions
  must be φ = Λ·log m (Cauchy functional equation). **Scope correction (same day):** this uniqueness is
  only among pointwise functions of the weight. Any linear operator applied to log m is additive too,
  in particular the Euler (mass) chart w = q∂_q log m of the energy-scale bridge
  (`QOU.Observations.EnergyScaleBridge`). §8 tests that chart.
- Consequence: the scored linear cell E₀·|ε_n − ε_p| is not additive. That is one more reason, alongside
  the owner's working conjecture, that it cannot be the Q-value of a decay into free particles.
- Consequence: the interaction word (Gröbner–Shirshov reduction, pair-creation word, 𝒲(q)) does not
  enter the Q-value at all. It enters the rate, i.e. the half-life. This matches the 2026-11-23 audit:
  the reduction leaves no energy.
- So a nucleon-only difference E(n) − E(p) is m_n − m_p, and Q_β = (m_n − m_p) − m_e − E(ν̄).

## 3. Step 2: read every particle on its own charge sector

Route L stopped on a sign: with unrestricted traces, no Λ makes the neutron heavier and the electron
positive (`no_kappa_for_index_character`). Restricting to weight spaces removes this obstruction.

- Proton on K = q¹, neutron on K = q⁻¹ (as in the scored cell). The affine charge map fixed by these
  two, Q = (k+1)/2, puts the electron (Q = −1) on K = q⁻³. No other choice is made, and §4 shows
  the result does not depend on this one.
- Exact traces (probe): on β_Bor = (σ₁σ₂⁻¹)³ the K = q^{±1} sectors both have tr_W = −P(q)/q⁶;
  on σ₀σ₁σ₀ every sector has tr_W = q³.
- Weight Z_W = q^k·tr_W, three normalisations:
  - **B**: Z_W with framing q^(−2w) (`def:mass-identity` restricted).
  - **A**: Z_W/[2]³ without framing (the corpus's ε).
  - **A′**: Z_W/[2]³ with framing.
- In every one, Z_n/Z_p = q⁻² exactly, so with E = −Λ log Z (KMS sign) the neutron is heavier:
  E(n) − E(p) = 2Λ log q.
- Under A and A′, Z_e < 1 and Z_p < 1, so the electron and proton energies are positive too.
  All signs are now consistent. Under B the proton energy is negative (E_p/E_e = −1.92), so B is
  excluded by positivity.

## 4. Step 3: one scale, fixed by the electron through CAL-1

Set Λ = m_e/(−log Z_e). This is CAL-1 applied to the same functional, not a fit. Then:

| normalisation | (m_n − m_p)/m_e exactly | at q₀ | q → 1 | q → ∞ | measured (comparison) |
|---|---|---|---|---|---|
| B (excluded: E_p < 0) | 1/3 | 0.3333 | 1/3 | 1/3 | 2.531 |
| A | 2 log q / (3 log[2]_q) | 0.09957 | 0 | 2/3 | 2.531 |
| A′ | (2/3) log q / log(q³ + q) | 0.07667 | 0 | 2/9 | 2.531 |

- Putting the electron on any other sector under A gives 0.110 to 0.142 at q₀. The miss does not
  come from the charge map.
- Under A, m_n − m_p = 0.0509 MeV, so Q_β = −0.46 MeV: the neutron is stable.
- A and A′ vanish at q = 1, as bean `qou-az9l` (PR #10059) requires.
- Under A, hitting the measured split would need Z_e = 0.9209, and nothing in the corpus produces
  that number. Choosing it would be a fit.

**Result (scope (a): these objects, this functional).** No additive energy built from these traces,
with one scale, reproduces both the electron and the n–p split. It misses by a factor of 18 to 33, and
the factor is at least 3.8 for every q, since the ratio is bounded by 2/3.

## 5. Where this puts the error

- The functional is forced (log). The n–p exponent is forced (2 log q). Q_β = (m_n − m_p) − m_e is
  forced by additivity.
- What is not derived is the **scale the nucleon split carries, relative to the electron's**:
  Λ_N/m_e. To match, Λ_N would have to be 12.13 m_e (6.20 MeV). The corpus has E₀ = 4.19 MeV
  (×1.48 short) and α_bind = 8G·m_e = 3.74 MeV (×1.66 short), and neither is derived as a
  nucleon-sector scale. So the β problem becomes one number, the two-scale question already open in
  `qou-91w7`, `qou-npdq` and the energy-scale thread.
- The production identity m_p/m_e = 2(Vol/ℏ_q²)F_Bor − 12 is linear in a trace, so it is not additive
  either. A one-scale log functional gives m_p/m_e ≈ 0.43 under A. The nucleon's absolute mass needs
  the same second scale.

## 6. What needs the owner

1. **Ruling on the identification.** Additivity says a nucleon-only energy difference is m_n − m_p,
   not Q_β. That conflicts with the 2026-11-20 ruling, which reads the 0.3254 MeV cell as Q_β.
2. **ν̄ energy.** It is taken as 0 here. The 6-strand pair word (ruling 2026-11-21) fixes no rest
   energy for it.

No measured value enters any statement in §2 to §4.

## 7. The nucleon-side scale: what is on record (step "then scale")

In the additive reading, n − p = 2Λ_N log q, so matching needs Λ_N = 12.128 m_e (comparison only).
Each scale on record, read the same way:

| scale | Λ / m_e | n − p (MeV) | derived as a nucleon-sector scale? |
|---|---|---|---|
| electron, CAL-1 on this functional (A) | 0.477 | 0.0509 | yes, but it is the electron's |
| proton, CAL-2 on this functional (A): Λ = m_p/(−log Z_p) | 2052.2 | 218.8 | yes, but it is the proton's |
| E₀ = m_e/(q(q − 1)) (route T, k_BT) | 8.192 | 0.874 | no: a dimensional reading (`rem:energy-scale-planck`) |
| α_bind = 8G·m_e | 7.328 | 0.781 | no: the binding proxy's scale |
| U = m_e/ℏ_q² | 101.9 | 10.86 | no: the muon-pin mass unit |

- One additive scale fixed by a particle reproduces that particle and nothing else. The electron gives
  Λ ≈ 0.48 m_e and the proton gives Λ ≈ 2052 m_e, because the same functional gives
  m_p/m_e = E_p/E_e = 0.427, not 1836.
- So the n–p problem and the absolute-mass problem are the same problem: the corpus's large mass ratios
  come from the linear production identity (Vol/ℏ_q²), which is not additive. They do not come from
  any log functional.
- None of the three intermediate scales is derived for the nucleon split. Choosing the closest one
  would be selection against the target. This note chooses none.

What would settle it is a derived energy map in which split unions add **and** mass ratios of order
10³ appear. That is the open owner call `qou-91w7` (𝔈 is categorical; its scale "coming from CAL-1/2/3,
hopefully", ruling 2026-11-22). This note narrows that call: within log-additive maps, the scale
cannot be universal.

## 8. The other additive chart: the Euler (mass) chart (`2026-11-27-energy-scale-bridge.md`)

The energy-scale bridge proves that the mass chart E₁(X) = m_e · w_X/w_e, with w = q∂_q log Z, is the
β-derivative of the log chart, and that a mass difference should be read in the chart of its masses.
It is additive on split unions as well. Read on the charge sectors (probe, field `mass_chart_euler`):

| normalisation | w_e | (m_n − m_p)/m_e exactly | at q₀ | q → 1 | E_p/m_e at q₀ |
|---|---|---|---|---|---|
| B | −6 | 1/3 | 0.3333 | 1/3 | −0.154 |
| A | −3h/[2]_q | 2[2]_q/(3h) = 2(q²+1)/(3(q²−1)) | 6.412 | ∞ | −1.965 |
| A′ | −3(3q²+1)/(q²+1) | 2(q²+1)/(3(3q²+1)) | 0.3169 | 1/3 | −0.097 |

- In every normalisation the neutron is heavier and the electron positive, but **the proton energy is
  negative**. So the mass chart fails positivity on these sectors, as the log chart did under B.
- The 0.3169 of A′ is the bridge's own n − p magnitude (0.319 MeV, there with the opposite sign).
- Under A the ratio diverges at q = 1, against `qou-az9l`.

This extends the bridge's §8 no-go (no single CAL-1 chart gets both n − p and Δ − N right) to the
charge-sector reading: neither additive chart gives all of e, p and n − p positive with one scale
fixed by CAL-1. The bridge names the missing input as a second structural sign or scale, not a choice
of electron. This note agrees. Recent results checked and not closing the gap: `qou-npdq` (KMS log
ratio, an m_n − m_p reading, −40 %), the energy-scale bridge and its orientation note, and the G5
strand-end merge ceiling (binding only).

## 9. Which additive functionals are left, and the bound on all of them (owner: "close derivation gaps")

On split unions these quantities add: log Z, every q∂_q-derivative of it, the strand count n, the
writhe w and the number of components. So the general additive energy is

  E = −a·log Z − b·q∂_q log Z + μ·n + ν·w + κ·(components) (+ higher δ^k log Z terms).

Each coefficient, and the principle that fixes it:

| coefficient | fixed by | value |
|---|---|---|
| ν (writhe) | energy is a link invariant, so framing is corrected: normalisation A′, not A | built into A′ |
| μ (per strand) | Markov stabilisation: the unknot on 1 and on 2 strands are the same link | μ = 0 relative to A′'s 1/[2]ⁿ |
| κ (per component) | the unknot is the vacuum: E(unknot) = 0 | κ = 0 |
| a | CAL-1 on the same functional | Λ = m_e/E(e) |
| c = b/a (log chart vs mean energy) | **not fixed by any principle on record** | free |
| higher δ^k terms (k ≥ 2) | not fixed; the n–p pure power gives 0 for them, so they only move the electron | free |

Lean, new:
- `QOU.Nuclear.ElectronChargeSectorTrace`: σ₀σ₁σ₀ acts by q³ on the all-down sector. This discharges
  the stated trace input of `ChargeSectorWeights`.
- `ChargeSectorLogEnergy.legendre_ratio_lt_third`: for **every** c with the neutron heavier and the
  electron positive, (m_n − m_p)/m_e < 2/w_e ≤ 1/3, for every q > 1.

At q₀ (probe, `legendre_family_Aprime`), requiring the proton to be positive as well limits c to
(−0.431, 1.460). The supremum of the ratio there is 0.2621, against the Lean bound 2/w_e = 0.3169.
Comparison only: the measured ratio is 2.531, which is 9.7 times the supremum.

**What this closes.** Under the principles in the table, the whole log ↔ mean-energy (Legendre) family
of additive, link-invariant, vacuum-normalised energies is excluded for n − p, with one scale fixed by
CAL-1. That holds for every q, not just q₀.

**What is left (scope (a)).** Only two escapes remain:
1. **Higher Euler terms δ^k log Z, k ≥ 2.** They leave n − p unchanged and only lower the electron's
   energy. A coefficient chosen to lower it far enough would be a fit, unless a principle fixes the
   tower (none does; the bridge's §8 says the same).
2. **A non-additive energy.** The production mass identity is one. It would need a derivation of why
   split unions do not add.

Either is an owner-level change to the energy dictionary (`qou-91w7`), not a derivation step.

**Caveat on "link invariant".** The full framing-corrected trace is a link invariant. Its
restriction to one K-sector is not, in general, invariant under Markov stabilisation, because
stabilising adds a strand and moves the sector label. The table above uses invariance only to fix
ν, μ and κ on the unknot. It does not claim that the sector weights are invariants. Proving which
sector maps go with which under stabilisation is open.
