# E₀ follow-up: the pole belongs to the decay amplitude (results, 2026-12-04)

Issue #11264. Preregistration: [2026-12-04-e0-pole-in-decay-preregistration.md](2026-12-04-e0-pole-in-decay-preregistration.md)
(committed before the run). Probe: `computations/qbeta/e0_pole_in_decay_probe.py` (sympy exact; mpmath 70 dps).

Owner question (13:17Z): *"Need reason for this. Electron does not interact"*. The electron word σ₀σ₁σ₀
is reduced and τ_e = q³(q⁴+1)/(q²+1)² is regular and non-zero at q = 1, so nothing about the free
electron supplies a factor 1/(q(q−1)).

## Results (all four predictions held)

| Test | Prediction | Result | Label |
|---|---|---|---|
| T4a | ε vanishes to order 1 at q = 1 | order 1; P(1) = −3 | Derived |
| T4b | Q_β/m_e finite at q → 1 | Q_β/m_e = (q+1)P/(q⁵(q²+1)³) → **−3/4** | Derived |
| T4c | only w = (q−1)g, g(1) ≠ 0, gives a finite non-zero limit | yes; ε/(q−1) → −3/4; g = q is not forced | Derived |
| T4d | free-electron unit m_e/τ_e gives Q_β → 0 and a large miss | Q_β/m_e = (q−1)(q+1)P/(q⁷(q²+1)(q⁴+1)) → 0 | Derived |

Comparison at the proton q₀ (comparison only, not an input): CODATA Q_β = 0.78233 MeV.

| unit | Q_β (MeV) | miss |
|---|---|---|
| E₀, order zero | 0.322239 | −58.81 % |
| E₀, tower | 0.325434 | −58.40 % |
| free electron, m_e/τ_e | 0.0569139 | −92.73 % |

g(q₀) that would give an exact match: 0.457196. This number is reported only; choosing it would be a fit.

## Reading

The pole 1/(q−1) in E₀ is not a property of the electron. It cancels the order-1 zero of the weak
flavour amplitude ε at q = 1 (the factor q² − 1), so Q_β has a finite classical limit, |Q_β| → (3/4) m_e.
That is a property of the decay process, consistent with the owner's remark that the electron does not
interact. What remains a choice:

1. **Which classical limit is right**: finite (3/4) m_e, or 0 (free-electron unit). This is a modelling choice.
2. **g(q)** once the pole order is fixed: E₀ uses g = q; nothing in the corpus forces it.

So ruling U-1 (e_E = q(q−1)) splits into a part with a reason (the factor q − 1: keep Q_β finite as
q → 1) and a part without one (the factor g = q).
