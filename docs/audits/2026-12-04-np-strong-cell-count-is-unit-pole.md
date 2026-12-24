# The "q = 1 count" of the strong n–p cell is the pole of the energy unit

**Date:** 2026-12-04 · **Thread:** "Close the n–p splitting and beta-decay gaps" (takeover of the stalled
swarm, bean `qou-cohd`) · **Follows:** PR #11270 (error isolation), PR #11052 (n–p EM arms), PRs #11275/#11276 (E₀, U-1)
**Preregistration:** [`computations/probes/np_strong_unit/preregistration.md`](../../computations/probes/np_strong_unit/preregistration.md), committed alone first.
**Probe:** [`np_strong_unit_probe.py`](../../computations/probes/np_strong_unit/np_strong_unit_probe.py) → `.out.txt`, `result.json`. sympy exact limits; mpmath 60 dps, proton pin.
**Lean:** [`QOU/Transcendental/Nuclear/FlavourCellUnitPole.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/Nuclear/FlavourCellUnitPole.lean).
Measured and literature values are targets only. Nothing is fitted, wired or scored. No ACCURACY.md number moves.

## 0. Literature first

The strong part of m_n − m_p is one-body in QCD: (m_d − m_u)·g_S^{u−d}, with g_S^{u−d} ≈ 1
(Feynman–Hellmann; lattice). There is no two-body counting factor. The strong/EM split depends on the
scheme: 1.87(16) MeV (Cottingham, Gasser–Leutwyler–Rusetsky 2020) or 2.52(29) MeV (BMW 2015). See
`2026-12-04-coulomb-same-lattice-radius-and-np-unit-literature.md` §2. Buckingham: one dimensionful
input fixes one unit (E₀ thread, #11269).

## 1. Result: three ranked unknowns are one

The corpus's own mass reading is already one-body with flip count exactly 1: M = −E₀·ℓ(τ), cell
δ = 2E₀·ℓ(q), exponent 2 forced (`markov_forces_K`), one β step costs one δ at every A
(`flavourMass_beta_step`). That matches the literature mechanism, so there is no count left to derive.

Write any unit with a simple pole as U(q) = m_e/((q − 1)·g(q)), g(1) ≠ 0. Then (Lean
`cell_tendsto_two_div`, sympy P1)

  **lim_{q→1} 2U(q)·ln q = 2m_e/g(1).**

So the "q = 1 count" of #11270's unknown (1) is 2/g(1), a property of the unit. Unknown (1) and
unknown (3), the E₀ convention U-1, are the same unknown. By #11270's R4 identity, under C9-H the
nine-strand Λ of C9-Λ (unknown 2) is that same unit, read against a different target.

| unit (in m_e) | g(q) | g(1) | q = 1 cell / m_e | U(q₀) / m_e | cell at q₀ (MeV) | status |
|---|---|---:|---:|---:|---:|---|
| E₀ = 1/(q(q−1)) | q | 1 | 2 | 8.1918 | 0.8735 | U-1, Reading |
| E₀ tower | (2q−1)/q | 1 | 2 | 8.2730 | 0.8822 | Reading |
| closure 1/(h z²) | q⁵(q+1)/(q²+1)² | 1/2 | 4 | 12.742 | 1.3588 | post-hoc Reading (E₀ thread T5) |
| free electron 1/τ_e | no pole | — | 0 | 1.4468 | 0.1543 | derived (cal1) |
| ruled 1/(−ln τ_e) | no pole | — | 0 | 2.7073 | 0.2887 | C9-Λ R3 |

## 2. The unit each target needs (at q₀)

U* = D/(2 ln q₀·m_e). "Keep both arms" of the EM booking (standing rule) is shown as two rows.

| target D | MeV | U* / m_e | U* / E₀ | nearest candidate | miss |
|---|---:|---:|---:|---|---:|
| C9-H: cell = Q_β = D − m_e | 0.7823 | 7.336 | 0.896 | E₀ | +11.7 % |
| total, no EM | 1.2933 | 12.128 | 1.481 | closure (post-hoc) | +5.1 % |
| strong, model EM pair only (−0.367) | 1.6603 | 15.570 | 1.901 | closure (post-hoc) | −18.2 % |
| strong, model EM total density (−0.551) | 1.8443 | 17.296 | 2.111 | closure (post-hoc) | −26.3 % |
| strong, Cottingham GLR | 1.87 | 17.536 | 2.141 | closure (post-hoc) | −27.3 % |
| strong, lattice BMW | 2.52 | 23.632 | 2.885 | closure (post-hoc) | −46.1 % |

- Under the one-body mechanism every strong target needs ×1.90 to ×2.89 of E₀. No derived unit
  reaches it. The ×2.11 / ×1.90 of the handoff are recovered exactly: they are the unit, not a count.
- C9-H and the strong one-body reading cannot share one unit: they need 0.90 E₀ and 1.9–2.9 E₀.
- The closure unit's +5.1 % on the total-without-EM row is **not a result**: that row is not a
  physical target under the one-body mechanism (EM must come off), the unit was built after its own
  numbers were seen, and six targets were compared.

## 3. The O(h) of the unit is as large as the gap

For the closure unit g(q₀)/g(1) = 1.427, so its q = 1 count of 4 shrinks by 30 % at q₀. A q = 1
count therefore does not pin the q₀ value. The target "derive the q = 1 count" in #11270 is
ill-posed on its own; the open statement is the whole unit U(q) at q₀.

## 4. Preregistration check

P1, P2, P3 held (13 of 15 checks). P4 missed: the closure unit is 12.74 m_e, not about 6.5 m_e, so it is
+74 % off the C9-H need, not −11 %. P5 missed in sign for the same reason: the closure unit is
larger than E₀ at q₀ (×1.556), not smaller. Both misses come from an arithmetic slip in the
preregistration (I used q − 1 for h = q − q⁻¹). The substance of P5, an O(h) drift of the unit of
about 40 %, held. The result files are left as recorded.

## 5. Status after this note

- Unknowns (1) and (3) of the #11270 ledger merge into one: "the energy unit U(q) of the flavour cell".
  Unknown (2), C9-Λ's Λ, is the same unit under C9-H.
- The n–p strong gap is ×1.9 to ×2.9 on the unit (one-body), or ×0.90 (C9-H). Open.
- Owned by the electron-mass thread (E₀/U-1); this note does not re-derive E₀ and changes no label.

## 6. Re-score under the adopted U-1 class unit (owner tap, 2026-12-04 10:44 AM ET)

Carl adopted U-1 = m_e/f, f = q²(q² − 1)/(q⁴ + 1), on the electron-mass thread's card; E₀ = m_e/(q(q − 1))
is kept as the backup. Added to the probe after the ruling (marked POST, not preregistered).

- f = (q − 1)·g with g = q²(q + 1)/(q⁴ + 1), g(1) = 1, so the q = 1 count stays **2** (Lean
  `cell_tendsto_classUnit`, `classUnit_f_eq`). §1's collapse is unchanged.
- At q₀: U = 8.8071 m_e = 1.0751 E₀; cell 2U ln q₀ = **0.9392 MeV** (E₀ backup 0.8735).

| target | U* / m_e | U*/U | miss of the class unit |
|---|---:|---:|---:|
| C9-H: cell = Q_β | 7.336 | 0.833 | +20.0 % |
| total, no EM | 12.128 | 1.377 | −27.4 % |
| strong, model EM pair only | 15.570 | 1.768 | −43.4 % |
| strong, model EM total density | 17.296 | 1.964 | −49.1 % |
| strong, Cottingham GLR | 17.536 | 1.991 | −49.8 % |
| strong, lattice BMW | 23.632 | 2.683 | −62.7 % |

The adopted unit moves the strong n–p cell 7.5 % toward the targets; the one-body gap is now ×1.77
to ×2.68 on the unit. Under C9-H it moves away (+11.7 % → +20.0 %). These are comparisons, not scored rows.

**Canonical scale (PR #11327).** The production scale is m_e/f/(1 − ħ²) = E₀^tower/u, u = q(q+1)/(q⁴+1),
4.545 MeV at q₀. As a pole unit g = (q+1)(2q−1)/(q⁴+1), g(1) = 1, count 2. At q₀: U = 8.8944 m_e
(1.0858 E₀), cell **0.9485 MeV**.

| target | U*/U | miss of the canonical unit |
|---|---:|---:|
| C9-H: cell = Q_β | 0.825 | +21.2 % |
| total, no EM | 1.364 | −26.7 % |
| strong, model EM pair only | 1.751 | −42.9 % |
| strong, model EM total density | 1.945 | −48.6 % |
| strong, Cottingham GLR | 1.972 | −49.3 % |
| strong, lattice BMW | 2.657 | −62.4 % |

## Reproduce

    PYTHONPATH=computations:tools/qou-substrate/python \
      python3 -u computations/probes/np_strong_unit/np_strong_unit_probe.py
