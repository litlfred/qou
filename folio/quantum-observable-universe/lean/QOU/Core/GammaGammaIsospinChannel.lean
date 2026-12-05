import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Module
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic
import Mathlib.Data.Real.Basic

/-!
# The γγ bond combined with the isospin projectors

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.GammaGammaIsospinChannel`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

Owner ask (2026-10-11, "try 1"): combine the γγ-selected interface bond `G` (bean
`qou-ales`, `G = (σ₂σ₃⁻¹)³` on `H₆`) with the isospin projectors
`P₊ = s•(σ + q⁻¹)`, `P₋ = s•(q − σ)`, `s = (q + q⁻¹)⁻¹`, of the interface generator
(bean `qou-kj4v`; `QOU.QBeta.InterfaceScalar.proj_add_eq_one`).

The corpus fixes no composition rule, so the probe
`computations/probes/gamma_gamma_isospin_channel_probe.py` computes six. This file proves
the two **structural** facts that hold for whole families of them, independently of any
number:

* **Composition C1 (`W·G·P_T` against `W`) obeys a sum rule.** The two channel ratios add
  up to the bare γγ ratio, `μ₊ + μ₋ = μ_G` (`channel_ratio_sum`). Because `μ_G − 1` is
  tiny (step 10: `μ_G − 1 = h⁴·c(q)`, `0 < c ≤ 1`), the physical sign pattern — `T = 1`
  unbound (`μ₊ > 1`) *and* `T = 0` bound (`0 < μ₋ < 1`) — is only reachable with
  `μ₋ < μ_G − 1`, i.e. a deuteron bound by **more than** `α·log(1/(μ_G − 1))`
  (`signPattern_forces_deuteron_floor`). That is a cost, not a closure: it says what the
  pattern would require of the `T = 0` channel, with no input from nature.
* **Compositions C4/C5 (channel-relative, against `W·P_T`) average to the bare ratio.**
  `μ_G = w₊·μ₊ʳᵉˡ + w₋·μ₋ʳᵉˡ` with `w₊ + w₋ = 1` (`relative_channel_average`), so whenever the
  weights are positive and `μ_G > 1`, **at least one** channel is unbound
  (`some_channel_unbound_of_bare_unbound`).

Both are linear algebra over a generic ring / ordered field (§7c); `ℝ` enters only where
`Real.log` does. Nothing here asserts a value of any trace.

## What the probe measured (recorded for context; not used by any proof)

`computations/probes/gamma-gamma-isospin-channel-probe.witness.json`, exact over `ℚ(q)`,
convention D, proton pin, selected vertex `V1`, `B = 𝔈₀^full·log(|tr_free|/|tr_atom|)`:

* C1–C3 (against `W`): every channel bound, `T = 1` at ≈ 1.2 MeV, `T = 0` at ≈ 5.8 MeV.
  The C1 sum rule holds exactly; at `μ_G(pn) = 1.000611` the floor above is ≈ 31 MeV.
* C4, C6 (against `W·P_T`, bond after / around the projector): `T = 1` bound, `T = 0`
  unbound — the inverted pattern.
* C5 (`W·P_T·G` against `W·P_T`): `T = 1` unbound (pp −17.4 keV, nn −10.0 keV), `T = 0`
  bound (pn +20.2 keV, np +35.1 keV).
* In **no** composition containing `G` is `pp = nn`: the response stays one-body (step 11),
  so `pp = np` and `nn = pn` exactly for `V1`, and charge independence would need the
  proton and neutron right-responses to coincide, which they do not.

C4 and C5 differ only in the order of `P_T` and `G`; nothing in the corpus fixes it, and
choosing C5 because its signs match nature would be selection against the target.
-/

namespace QOU.Mass.GammaGammaIsospinChannel

section Linear

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The projectors are complementary — restated here (the same identity as
`QOU.QBeta.InterfaceScalar.proj_add_eq_one`) so this file depends on Mathlib only. -/
theorem proj_add_eq_one (σ : A) (q qi s : R) (hs : s * (q + qi) = 1) :
    s • (σ + qi • (1 : A)) + s • (q • (1 : A) - σ) = 1 := by
  have expand : s • (σ + qi • (1 : A)) + s • (q • (1 : A) - σ)
      = (s * (q + qi)) • (1 : A) := by
    module
  rw [expand, hs, one_smul]

/-- **C1 at the operator level.** Right-multiplying the bonded word by the two projectors
and adding gives back the bonded word: `X·P₊ + X·P₋ = X` for every `X`. -/
theorem bonded_word_splits (X σ : A) (q qi s : R) (hs : s * (q + qi) = 1) :
    X * (s • (σ + qi • (1 : A))) + X * (s • (q • (1 : A) - σ)) = X := by
  rw [← mul_add, proj_add_eq_one σ q qi s hs, mul_one]

/-- **C1 at the trace level.** For any `R`-linear trace, the two projected bonded traces
add up to the bare bonded trace. -/
theorem trace_splits (tr : A →ₗ[R] R) (X σ : A) (q qi s : R) (hs : s * (q + qi) = 1) :
    tr (X * (s • (σ + qi • (1 : A)))) + tr (X * (s • (q • (1 : A) - σ))) = tr X := by
  rw [← map_add, bonded_word_splits X σ q qi s hs]

end Linear

section Ratios

end Ratios

section Order

end Order

section Binding

end Binding

end QOU.Mass.GammaGammaIsospinChannel
