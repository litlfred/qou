import QOU.Transcendental.MassTheory.QWalkHeatKernel.FlatKernelHasSumGenFun

/-!
# The exact q-walk heat kernel and its Doob factorisation

Semigroup-level companion of `QOU.Core.QWalkDoobTransform` (bean `qou-l4t2`). That file
proves, at the level of the generator, that the q-walk
`(L_q f)(n) = q f(n+1) + q⁻¹ f(n−1) − [2]_q f(n)` is the flat walk conjugated by the
ground state `q^{−n}` plus the constant mass `[2]_q − 2`. Here we write down the exact
continuous-time transition kernel and prove the same statement for it.

**The kernel.** Set `I_n(2t) = Σ_k t^{2k+|n|} / (k! (k+|n|)!)` (the modified Bessel
function in the `2t` normalisation, defined here by its power series, `besselI`) and

  `P_t(n) = e^{−[2]_q t} · qⁿ · I_n(2t)`   (`qWalkKernel`).

**Results (all over `ℝ`, `q ≠ 0`, no measured value anywhere).**

* `summable_besselTerm` — the Bessel series converges for every real `t`.
* `qWalkKernel_hasSum_genFun` — the **generating function**: for `z ≠ 0`,
  `Σ_{n ∈ ℤ} P_t(n) zⁿ = exp(t (q z + q⁻¹ z⁻¹ − [2]_q))`.
  Proof: `exp(tqz) · exp(tq⁻¹z⁻¹)` is the absolutely convergent double series
  `Σ_{j,k} (tqz)^j (tq⁻¹z⁻¹)^k / (j! k!)`; regroup it along the diagonals `j − k = n`
  through the bijection `ℕ × ℕ ≃ ℤ × ℕ`, `(j, k) ↦ (j − k, min j k)` (`diagEquiv`).
* `qWalkKernel_hasSum_one` — at `z = 1`: `Σ_n P_t(n) = 1` (the kernel is a probability
  kernel, mass conservation of the semigroup).
* `QOU.Core.QWalkKernelFactor.kernG_doob` — the **Doob factorisation**
  `P_t(n) = qⁿ · (e^{−([2]_q − 2) t} · P_t^{flat}(n))`, with `P^{flat} = P` at `q = 1`.
* `kernG_diag`, `kernG_diag_doob` (same file; the real kernel is `qWalkKernel_eq_kernG`) — the **diagonal** `P_t(0) = e^{−[2]_q t} I_0(2t)`
  and `P_t(0) = e^{−([2]_q − 2) t} · P_t^{flat}(0)`: the return probability sees `q` only
  through the mass factor.

-- Ref: W. Feller, *An Introduction to Probability Theory and Its Applications*, Vol. II,
--   2nd ed. (Wiley, 1971), §II.7 (the randomized random walk: the continuous-time walk on `ℤ`
--   with rates `p, q` has `P_t(n) = e^{−t}(p/q)^{n/2} I_n(2t√(pq))`).
-- Ref: G. N. Watson, *A Treatise on the Theory of Bessel Functions*, 2nd ed. (CUP, 1944),
--   §2.1 (the generating function `exp(½x(z − z⁻¹)) = Σ zⁿ Jₙ(x)`) and §3.7 (`Iₙ`).
-- Ref: J. L. Doob, *Classical Potential Theory and Its Probabilistic Counterpart*
--   (Springer, 1984), Part 2 §II.IX (h-transforms).

The earlier steps of this file are a chain of modules under `QWalkHeatKernel/`, one
archimedean step each (issue #12834).

Archimedean step: T1 qWalkKernel_eq_kernG
-/

set_option autoImplicit false
open scoped Nat
namespace QOU.Transcendental.MassTheory.QWalkHeatKernel

/-! ## Doob factorisation and the diagonal

The Doob factorisation `P_t(n) = qⁿ · (e^{−([2]_q−2)t} · P_t^{flat}(n))`, the diagonal
`P_t(0) = e^{−[2]_q t} I_0(2t)` and its mass dependence
`P_t(0) = e^{−([2]_q−2)t} · P_t^{flat}(0)` are formal and live in
`QOU.Core.QWalkKernelFactor` (`kernG_doob`, `kernG_diag`, `kernG_diag_doob`), over any
commutative ring with `q` a unit and any exponential-like `E`. The real kernel is the instance
`E = exp` (`Real.exp_add`), `I = besselI`: -/

/-- **The real kernel is the abstract kernel at `E = exp`.** -/
theorem qWalkKernel_eq_kernG (q t : ℝ) (hq : q ≠ 0) (n : ℤ) :
    qWalkKernel q t n
      = QOU.Core.QWalkKernelFactor.kernG Real.exp (Units.mk0 q hq) t (fun m => besselI m t) n := by
  unfold qWalkKernel QOU.Core.QWalkKernelFactor.kernG QOU.Core.QWalkDoobTransform.qTwo qTwo
  simp [Units.val_zpow_eq_zpow_val, Ring.inverse_eq_inv']

end QOU.Transcendental.MassTheory.QWalkHeatKernel
