# Preregistration: is a framing-free mass unit consistent? (2026-12-07)

Owner card 19:31:45Z, *"Test framing-free [4] for consistency"*; owner 19:32Z: *"Please work to fix and derive
everything and prove lean"*. Follows `docs/audits/2026-12-07-np-splitting-r2-structure.md` part 2 (PR #13023, merged):
the current unit `1/f = 1/(a h) · (q² + q⁻²) · q⁻³`, where `(q² + q⁻²)q⁻³ = m_e^{class}/[2]` and
`m_e^{class} = [4]/q³`. Part 2 called `q⁻³` "the framing part". The tests below check that wording and the
proposed rule "use `[4]` in place of `[4]/q³`". Nothing is wired; CODATA values are comparison targets only.

## Tests and predictions (fixed before the probe is written)

| id | test | prediction |
|---|---|---|
| F1 | Is `q⁻³` framing? The class mass of `def:mass-identity`, `(1+q²)ⁿ q^{−n−2w} tr`, on the Hopf-link braids `σ₁² ∈ B₂`, `σ₁σ₂σ₁ ∈ B₃` and a stabilised 4-braid | all give `[4]/q³`, so `q⁻³` survives every change of writhe and strand number: it is not framing. It is the chiral part of the positive Hopf link (its mirror gives `q³[4]`) |
| F2 | Apply a framing-free (achiral) readout to every mass at once: any readout `R` with `R(m̄) = R(m)` | the n–p split is identically zero, because the neutron sector mass is the bar image of the proton sector mass (`FlavourWeightSplit.epsP_bar_eq_epsN`) |
| F3 | Apply it to the unit only: electron `[4]` in place of `[4]/q³` | the R2 cell is `(t/3)(q⁴+1)·tower`, 1.29691 MeV (+0.28 %, part 1 diagnostic). That is a named choice, not a consequence of `def:mass-identity` |
| F4 | The achiral part is not unique: geometric `√(m·m̄) = [4]` against arithmetic `(m + m̄)/2 = [4](q³ + q⁻³)/2` | they differ by more than 4 % at q₀ |

## Disclosure

F3's number is known from part 1. F2 and F4 were reasoned by hand before writing this file.
