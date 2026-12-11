# A framing-free mass unit for the R2 n–p cell: the consistency test (2026-12-07)

Owner card 19:31:45Z, *"Test framing-free [4] for consistency"*; owner 19:32Z, *"Please work to fix and derive everything and prove lean"*.
Follows `2026-12-07-np-splitting-r2-structure.md` (PR #13023, merged). Scope (a): nothing wired, no scored row moves.
Preregistration (pushed before the probe): `computations/probes/np_framing_free_unit/PREREGISTRATION.md`, commit `2d05c897f`.
Probe and output: `computations/probes/np_framing_free_unit/{probe.py,result.json}` (Jimbo matrices, sympy exact; mpmath at `set_compute_dps()`).
Lean: `QOU/Nuclear/NPFramingFreeUnit.lean` (lean-direct exit 0, no sorry; `achiral_readout_kills_split` uses no axioms at all).
CODATA `m_n − m_p = 1.29333205 MeV` is the comparison target only.

## Literature and corpus first

* The Jones and HOMFLY polynomials of a mirror link are the bar images (`q ↦ q⁻¹`); the positive and negative Hopf links are distinguished by them (Jones, Ann. Math. 126 (1987); Lickorish, GTM 175, Prop. 3.7; Murasugi (1996) Ch. 11). Framing changes an invariant by a monomial that the framing correction removes (Kauffman, Topology 26 (1987); Turaev (1994) I.2).
* The units of `ℤ[q, q⁻¹]` are `±qᵐ` (`QOU/MathlibExt/LaurentUnits.lean`).
* Corpus: `def:mass-identity` reads a braid class through `(1+q²)ⁿ q^{−n−2w} tr`, which is constant on classes; `2026-12-07-antiparticle-cp-image.md` (CP image = bar; electron ratio `q⁶`); `2026-12-04-e0-pole-in-decay.md` T11–T12 (the two units); ruling N32 (17:45Z): antiparticles are read at `q⁻¹`.

## Results (all four predictions held)

| id | result |
|---|---|
| F1 | The class mass is `[4]/q³ = (q²+1)(q⁴+1)/q⁶` on `σ₁² ∈ B₂`, `σ₁σ₂σ₁ ∈ B₃`, and both stabilisations in `B₄`. The mirror gives `(q²+1)(q⁴+1) = q³[4]`. So `q⁻³` is **not framing**. It survives every change of writhe and strand number, and it is the chiral part of the positive Hopf link. Part 2 of the earlier audit called it "the framing part", and that wording is corrected there. |
| F2 | The neutron sector mass is the bar image of the proton sector mass. Any achiral readout (`R(m̄) = R(m)`), geometric or arithmetic, gives the two sectors equal values. **Reading every mass achirally removes the n–p splitting identically** (Lean `achiral_readout_kills_split`, `arith_sector_split_zero`; probe: both splits `0`). |
| F3 | Achiral electron in the unit only (`[4]` for `[4]/q³`): cell `1.296910 MeV`, +0.28 %. |
| F4 | The achiral part is not unique. The geometric one `[4]` and the arithmetic one `[4](q³+q⁻³)/2` differ by ×1.04939 at q₀. The arithmetic unit gives `1.235867 MeV`, −4.4 %. Exactly, `[4]/q³ + q³[4] − 2[4] = [4](q−1)²(1+q+q²)² q⁻³` (Lean `achiral_parts_differ`). |

## What this says

1. **The test fails as a uniform rule.** `def:mass-identity` gives the electron and the two nucleon sectors the same kind of chirality: a monomial times a bar-invariant part (`q⁻³·[4]`, `q^{±1}·t/3`). The n–p splitting **is** that monomial on the nucleon side. A rule that strips the electron's monomial strips the nucleon's as well and sets `m_n − m_p = 0`. The same holds for the "associate class" reading (masses up to a unit `±qᵐ` of the ring): `q·t/3` and `q⁻¹·t/3` are associates.
2. **Used for the unit only, it is a named choice.** It would be a selection rule that treats the electron differently from the hadron sectors, and nothing in the definitions supplies that rule. It is also not one rule: the two achiral parts differ by 4.9 %. The +0.28 % figure belongs to the geometric one, which was found after the fact.
3. **So the R2 handedness cannot be repaired through the unit's chirality.** The cell's handedness `−1` is the electron's chirality (`−3`) minus that of the rewrite channel (`−2`) in `f = m_rw/m_e`. Each of these is a class invariant. What is still open is whether the unit should be the rewrite fraction `f` at all (U-1 is a Reading, T12d), and the R1/R2 reading itself. Neither is a matter of framing.

## Not claimed

No unit is proposed and nothing is wired. The near-hit is recorded as a diagnostic only.
