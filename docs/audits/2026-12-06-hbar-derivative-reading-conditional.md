# ħ-derivative reading of Vol/ħ²: Conditional scope (2026-12-06)

Owner choice: "Scope as Conditional". Lean: `QOU/Transcendental/MassTheory/HbarDerivativeCarrier.lean`
(sorry-free). Probe: `computations/probes/kashaev_hbar_derivative/`. No change to `def:mass-identity`; nothing wired.
Follows [`2026-12-06-kashaev-4_1-explained-and-proved.md`](2026-12-06-kashaev-4_1-explained-and-proved.md).

## What `def:mass-identity` would become
Nothing in the definition. `𝔪(ϱ) = ∫_A Ψ ϱ ∈ R` is ring-valued and the block itself places `|·|` and `log`
in the comparison step. The derivative reading is a new **comparison map**: a family of ring homomorphisms
`φ_ħ : R → ℂ` (evaluation along the Kashaev/Murakami–Yokota deformation), the log-mass
`L(ħ) = log|φ_ħ(𝔪(ϱ))|` with the prefactor `(3/2)log N` stripped, and the compared number `−L'(ħ_q)` in place of `|φ(𝔪)|`.
The CAL-2 relation `m_μ/m_e = Vol/ħ_q²` is then the class `HbarDerivativeCarrier L Vol ħ_q`, with `ħ_q = 1 − q₀⁻¹`.

## Lean (all proved, no instance for a physical family)
| declaration | meaning |
|---|---|
| `HbarDerivativeCarrier` | the conditional conjecture: `L` differentiable at ħ and `−L'(ħ) = V/ħ²` |
| `hbarReading_normLog`, `normLog_carrier` | satisfiable: the stripped shape `V/ħ + c` has the property, so the class constrains the remainder, not the leading term |
| `hbarReading_withPrefactor`, `_ne` | with the Kashaev prefactor the reading is `V/ħ² + 3/(2ħ)`, strictly above `V/ħ²`: the class must be stated on the stripped log |
| `hbarReading_normLog_lt` | differentiating in `log q` instead of `ħ_q = 1 − q⁻¹` gives a strictly smaller reading for `q > 1`: the variable is part of the conjecture |

## Probe against the pins (preregistered; details in the probe folder)
At the integer nearest `2π/ħ_q = 63.414`: stripped reading is +1.54 % above Vol (prediction of < 0.1 % **rejected**);
the raw reading is +8.97 %; differentiating in `log q₀` misses `m_μ/m_e` by −9.83 %; the `12·m_e` term is 5.80 % of the
muon ratio, bigger than the reading's own offset, and is not an output of any reading of ⟨4₁⟩. The apparent +0.22 %
agreement at N = 63 with `m_μ/m_e` is a cancellation (N = 64: +3.4 %), 2.2·10⁶ ppb from the pin.

## Likely to land?
- **As a Conditional row, linked to the conjecture:** yes. The class is satisfiable, compiled, and names what is missing.
- **As a derived numerical identity at the pin:** no, on this evidence. It needs a continuous ħ-deformation of the
  invariant (Murakami–Yokota, proved for 4₁ only for small `u`) whose remainder derivative cancels the `3/(2ħ)` and the O(ħ)
  offset, and it leaves `2`, `F_Bor` and `12` (the proton pin) as inputs.
*Judgement:* record as Conditional; the next honest step is the continuous-ħ family, not more integer-N differences.
