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

## T5 (post-hoc): the electron closure supplies a pole of the right order

Owner prompt (13:25Z): *"Electron needs to close braid, three steps?"*. **Post-hoc**: this test was
formed after the T4 numbers were known, so it is a Reading and is not scored.

Closing σ₁σ₂σ₁ under the Markov trace at z = q³/(q²+1) takes three steps: one Hecke rewrite
σ₂² → hσ₂ + 1 (after conjugating to σ₁σ₂²) and two Markov peels, each a factor z. So
τ_e = h z² + z. The open word does not rewrite, but its closure rewrites exactly once.

The rewrite channel h z² = q⁵(q−1)(q+1)/(q²+1)² vanishes to order 1 at q = 1. The candidate unit
m_e/(h z²) is therefore of the form m_e/((q−1)g) with g = q⁵(q+1)/(q²+1)², g(1) = 1/2. This is a
reason, from the electron's own closure, for the factor q − 1. It does not give U-1's g = q.

| unit | Q_β/m_e at q → 1 | Q_β at q₀ (MeV) | miss |
|---|---|---|---|
| E₀ (U-1, g = q) | −3/4 | 0.322239 | −58.81 % |
| m_e/(h z²), closure rewrite channel | −3/2 | 0.501246 | −35.93 % |

Probe: `computations/qbeta/e0_electron_closure_probe.py`. Choosing between these units by their
misses would be a fit; the comparison is reported, not used.

## T6: the (2,1) block of the electron is empty

In the seminormal (2,1) representation of H₃(q), χ_(2,1)(σ₁σ₂σ₁) = 0 exactly (sympy; it is the
longest element, and its 2×2 matrix is traceless for every q). Under convention D, y_(1³) = 0, so
τ_e = y_(3) χ_(3) = q³ · (q⁴+1)/(q²+1)². The electron closure sits entirely in the trivial block, and
its weight y_(3) = (q⁴+1)/(q²+1)² is regular at q = 1 (value 1/2). So the (2,1) block contributes
nothing to τ_e at any q. It cannot supply the pole factor q − 1, U-1's g = q, or the Q_β deficit. The
rewrite channel h z² of T5 is a channel of the Markov peel, not a Wedderburn block. Derived.
