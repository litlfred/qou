# Proton side of the 11.614 ppb pin split: is there a derived 6 m_e, or a 4.5e-4 m_e correction to it? (2026-12-06)

Scope (a), a measurement. No pin, witness, Lean constant or scored row changes. Probe: `computations/probes/proton_twelve_term/proton_twelve_term_probe.py`, output `probe.out.txt` (mpmath 50 dps, no float64). Model register: "proton" names a construction; physics enters only at the CODATA 2022 comparison.

## 1. Literature and corpus first

Searched: `docs/audits/` (2026-11-21-proton-minus-twelve-origin, 2026-11-21-proton-two-twelve-count-survey, 2026-05-25-proton-mass-identity-12-me-ocneanu, 2026-12-04-gg-gap-q0-pin, 2026-12-06-proton-muon-neutron-error-decomposition), `library/*/ocr` and `library/*/sections` for "borromean" (hits are knot-theory sources with no mass identity), `computations/canonical_mass.py`. The bean mount was unavailable this session (`mount-fsh-guts.sh` failed), so beans/defs was NOT searched; an empty result there is not evidence. No ingested paper treats the identity; it is framework-specific.

Already on record and not redone: the 12 is a fit (owner 2026-11-18); `12 = 2·F_Bor(1) = 4·F_e(1) = 2·|S₃|` are readings; the Reeb-square slot gives −3 and needs an undetermined weight; seven pre-registered counts on β_Bor give no 12; the tower has a double pole at q = 1 so no classical-limit subtraction yields 12 (scope b, pole-order invariant).

## 2. Measurement

Round trip at the proton pin reproduces CODATA m_p/m_e to −4e-40 ppb. At the muon pin, c = 12 gives −243.86 ppb. The constant that makes m_p exact there is c = 11.99955223542, so δ = 4.4776e-4 m_e (3.73e-5 relative to the 6, 0.229 keV).

Orientation ratios of δ (scale only; nothing selected, none used as a criterion): δ/α = 0.0614, δ/α² = 8.41, δ/ℏ_q⁴ = 4.65, δ/h² = 0.0102, δ/(q−1)² = 0.037. The table in `probe.out.txt` lists all of them; none is an integer or a corpus constant.

The slot 6 = |S₃| replaced by its q-deformed readings at the muon pin (all derived objects of H₃(q), reported whether or not they match):

| slot | value | m_p error (ppb) |
|---|---|---|
| 6 (production) | 6 | −243.9 |
| [3]_q! | 6.1206 | −131 583 |
| [3]_{q²}! | 6.4923 | −536 488 |
| P₃(q²) | 8.3702 | −2 581 957 |
| q⁻³[3]_q! | 4.4756 | +1 660 213 |
| [3]_q | 3.0437 | +3 219 852 |

Every natural q-deformation of the 6 moves the slot by 2 % to 50 %, i.e. O(h²) (h² = 0.0437), while the required change is 3.7e-5, about 1200 times smaller than h². This reproduces the earlier finding (pre-registered in 2026-11-21 audit) that the constant must be q-independent at the 1 % level of h²: a count, not a trace at q₀.

## 3. Verdict

Scope-(a) negative. No derived candidate for the 6 m_e, or for a 4.478e-4 m_e correction to it, exists in the corpus or in the ingested library. No Lean class is warranted: there is no content-bearing hypothesis to axiomatise that is not simply the target. No Conditional row is added, nothing is marked Derived. The proton side of the split stays a selected integer; the muon side (a correction of 2.1e-7 to Vol(4₁)/ℏ_q²) remains the other lever, and nothing here argues for either.
