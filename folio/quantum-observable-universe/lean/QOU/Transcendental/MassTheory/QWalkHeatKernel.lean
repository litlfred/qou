import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Topology.Algebra.InfiniteSum.Constructions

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
* `qWalkKernel_doob` — the **Doob factorisation**
  `P_t(n) = qⁿ · (e^{−([2]_q − 2) t} · P_t^{flat}(n))`, with `P^{flat} = P` at `q = 1`.
* `qWalkKernel_diag`, `qWalkKernel_diag_doob` — the **diagonal** `P_t(0) = e^{−[2]_q t} I_0(2t)`
  and `P_t(0) = e^{−([2]_q − 2) t} · P_t^{flat}(0)`: the return probability sees `q` only
  through the mass factor.

-- Ref: W. Feller, *An Introduction to Probability Theory and Its Applications*, Vol. II,
--   2nd ed. (Wiley, 1971), §II.7 (the randomized random walk: the continuous-time walk on `ℤ`
--   with rates `p, q` has `P_t(n) = e^{−t}(p/q)^{n/2} I_n(2t√(pq))`).
-- Ref: G. N. Watson, *A Treatise on the Theory of Bessel Functions*, 2nd ed. (CUP, 1944),
--   §2.1 (the generating function `exp(½x(z − z⁻¹)) = Σ zⁿ Jₙ(x)`) and §3.7 (`Iₙ`).
-- Ref: J. L. Doob, *Classical Potential Theory and Its Probabilistic Counterpart*
--   (Springer, 1984), Part 2 §II.IX (h-transforms).
-/

set_option autoImplicit false

open scoped Nat

namespace QOU.Transcendental.MassTheory.QWalkHeatKernel

/-! ## The Bessel series -/

/-- The `k`-th term of `I_n(2t)`: `t^{2k+n} / (k! (k+n)!)`. -/
noncomputable def besselTerm (n : ℕ) (t : ℝ) (k : ℕ) : ℝ :=
  t ^ (2 * k + n) / ((k ! : ℝ) * ((k + n) ! : ℝ))

/-- The modified Bessel function in the `2t` normalisation:
`I_n(2t) = Σ_k t^{2k+n} / (k! (k+n)!)`. -/
noncomputable def besselI (n : ℕ) (t : ℝ) : ℝ := ∑' k, besselTerm n t k

/-- `[2]_q = q + q⁻¹`. -/
noncomputable def qTwo (q : ℝ) : ℝ := q + q⁻¹

/-- The exact q-walk kernel `P_t(n) = e^{−[2]_q t} qⁿ I_{|n|}(2t)`. -/
noncomputable def qWalkKernel (q t : ℝ) (n : ℤ) : ℝ :=
  Real.exp (-(qTwo q * t)) * q ^ n * besselI n.natAbs t

/-- The flat kernel (`q = 1`): `P_t^{flat}(n) = e^{−2t} I_{|n|}(2t)`. -/
noncomputable def flatKernel (t : ℝ) (n : ℤ) : ℝ := qWalkKernel 1 t n

/-! ## Regrouping `ℕ × ℕ` along diagonals -/

/-- `(j, k) ↦ (j − k, min j k)`, with inverse `(n, m) ↦ (m + n⁺, m + n⁻)`. -/
def diagEquiv : ℕ × ℕ ≃ ℤ × ℕ where
  toFun p := ((p.1 : ℤ) - p.2, min p.1 p.2)
  invFun p := (p.2 + p.1.toNat, p.2 + (-p.1).toNat)
  left_inv p := by
    obtain ⟨j, k⟩ := p
    simp only [Prod.mk.injEq]
    constructor <;> omega
  right_inv p := by
    obtain ⟨n, m⟩ := p
    simp only [Prod.mk.injEq]
    constructor <;> omega

/-- The product of two exponential series. -/
theorem hasSum_exp_mul_exp (a b : ℝ) :
    HasSum (fun p : ℕ × ℕ => a ^ p.1 / (p.1 ! : ℝ) * (b ^ p.2 / (p.2 ! : ℝ)))
      (Real.exp a * Real.exp b) := by
  have hn : ∀ x : ℝ, Summable (fun n : ℕ => ‖x ^ n / (n ! : ℝ)‖) := fun x => by
    have := Real.summable_pow_div_factorial |x|
    refine this.congr fun n => ?_
    rw [Real.norm_eq_abs, abs_div, abs_pow, Nat.abs_cast]
  have hs := summable_mul_of_summable_norm (hn a) (hn b)
  have he : ∀ x : ℝ, Real.exp x = ∑' n : ℕ, x ^ n / (n ! : ℝ) := fun x => by
    rw [Real.exp_eq_exp_ℝ]
    exact (NormedSpace.expSeries_div_hasSum_exp ℝ x).tsum_eq.symm
  rw [he a, he b, tsum_mul_tsum_of_summable_norm (hn a) (hn b)]
  exact hs.hasSum

/-- The diagonal regrouping of the double exponential series: for each `n : ℤ`,
the fibre sum along `j − k = n` is summable, and the fibre sums add up to `eᵃ eᵇ`. -/
theorem hasSum_diag (a b : ℝ) :
    HasSum (fun n : ℤ => ∑' m : ℕ,
        a ^ (m + n.toNat) / ((m + n.toNat) ! : ℝ) * (b ^ (m + (-n).toNat) / ((m + (-n).toNat) ! : ℝ)))
      (Real.exp a * Real.exp b) ∧
    ∀ n : ℤ, Summable (fun m : ℕ =>
        a ^ (m + n.toNat) / ((m + n.toNat) ! : ℝ) * (b ^ (m + (-n).toNat) / ((m + (-n).toNat) ! : ℝ))) := by
  have h := (diagEquiv.symm.hasSum_iff).2 (hasSum_exp_mul_exp a b)
  refine ⟨h.prod_fiberwise fun n => (h.summable.prod_factor n).hasSum, fun n => ?_⟩
  exact h.summable.prod_factor n

/-! ## Summability of the Bessel series -/

/-- **The Bessel series converges** for every real `t`. -/
theorem summable_besselTerm (n : ℕ) (t : ℝ) : Summable (besselTerm n t) := by
  have h := (hasSum_diag t t).2 (n : ℤ)
  refine h.congr fun k => ?_
  simp only [Int.toNat_natCast, Int.toNat_neg_natCast, add_zero, besselTerm]
  rw [div_mul_div_comm, ← pow_add, mul_comm ((k + n)! : ℝ)]
  ring_nf

/-! ## The generating function -/

/-- The fibre term equals `qⁿ zⁿ` times the Bessel term. -/
theorem fibre_term (q t z : ℝ) (hq : q ≠ 0) (hz : z ≠ 0) (n : ℤ) (m : ℕ) :
    (t * q * z) ^ (m + n.toNat) / ((m + n.toNat) ! : ℝ) *
        ((t * q⁻¹ * z⁻¹) ^ (m + (-n).toNat) / ((m + (-n).toNat) ! : ℝ)) =
      q ^ n * z ^ n * besselTerm n.natAbs t m := by
  unfold besselTerm
  have hm : ((m ! : ℝ)) ≠ 0 := by positivity
  cases n with
  | ofNat n =>
    have e1 : (Int.ofNat n).toNat = n := rfl
    have e2 : (-(Int.ofNat n)).toNat = 0 := by
      show (-(n : ℤ)).toNat = 0; simp
    have e3 : (Int.ofNat n).natAbs = n := rfl
    rw [e1, e2, e3, add_zero]
    simp only [Int.ofNat_eq_coe, zpow_natCast]
    have hk : (((m + n) ! : ℕ) : ℝ) ≠ 0 := by positivity
    simp only [mul_pow, inv_pow]
    field_simp
    ring
  | negSucc n =>
    have e1 : (Int.negSucc n).toNat = 0 := rfl
    have e2 : (-(Int.negSucc n)).toNat = n + 1 := by omega
    have e3 : (Int.negSucc n).natAbs = n + 1 := rfl
    rw [e1, e2, e3, add_zero, zpow_negSucc, zpow_negSucc]
    have hk : (((m + (n + 1)) ! : ℕ) : ℝ) ≠ 0 := by positivity
    simp only [mul_pow, inv_pow]
    field_simp
    ring

/-- **Generating function, Bessel form.** For `q, z ≠ 0`:
`Σ_{n ∈ ℤ} qⁿ zⁿ I_{|n|}(2t) = exp(t (q z + q⁻¹ z⁻¹))`. -/
theorem hasSum_bessel_genFun (q t z : ℝ) (hq : q ≠ 0) (hz : z ≠ 0) :
    HasSum (fun n : ℤ => q ^ n * z ^ n * besselI n.natAbs t)
      (Real.exp (t * (q * z + q⁻¹ * z⁻¹))) := by
  have h := (hasSum_diag (t * q * z) (t * q⁻¹ * z⁻¹)).1
  rw [← Real.exp_add, show t * q * z + t * q⁻¹ * z⁻¹ = t * (q * z + q⁻¹ * z⁻¹) by ring] at h
  refine h.congr_fun fun n => ?_
  simp only [fibre_term q t z hq hz, besselI, tsum_mul_left]

/-- **Generating function of the q-walk kernel.** For `q, z ≠ 0`:
`Σ_{n ∈ ℤ} P_t(n) zⁿ = exp(t (q z + q⁻¹ z⁻¹ − [2]_q))`. -/
theorem qWalkKernel_hasSum_genFun (q t z : ℝ) (hq : q ≠ 0) (hz : z ≠ 0) :
    HasSum (fun n : ℤ => qWalkKernel q t n * z ^ n)
      (Real.exp (t * (q * z + q⁻¹ * z⁻¹ - qTwo q))) := by
  have h := (hasSum_bessel_genFun q t z hq hz).mul_left (Real.exp (-(qTwo q * t)))
  rw [← Real.exp_add, show -(qTwo q * t) + t * (q * z + q⁻¹ * z⁻¹)
      = t * (q * z + q⁻¹ * z⁻¹ - qTwo q) by ring] at h
  refine h.congr_fun fun n => ?_
  unfold qWalkKernel; ring

/-- **The kernel is a probability kernel** (`z = 1`): `Σ_n P_t(n) = 1`. -/
theorem qWalkKernel_hasSum_one (q t : ℝ) (hq : q ≠ 0) :
    HasSum (fun n : ℤ => qWalkKernel q t n) 1 := by
  have h := qWalkKernel_hasSum_genFun q t 1 hq one_ne_zero
  simp only [one_zpow, mul_one, inv_one, qTwo, sub_self, mul_zero, Real.exp_zero] at h
  exact h

/-- The flat generating function: `Σ_n P_t^{flat}(n) zⁿ = exp(t (z + z⁻¹ − 2))`. -/
theorem flatKernel_hasSum_genFun (t z : ℝ) (hz : z ≠ 0) :
    HasSum (fun n : ℤ => flatKernel t n * z ^ n) (Real.exp (t * (z + z⁻¹ - 2))) := by
  have h := qWalkKernel_hasSum_genFun 1 t z one_ne_zero hz
  simp only [one_mul, inv_one, qTwo] at h
  rw [show (1 : ℝ) + 1 = 2 by norm_num] at h
  exact h

/-! ## Doob factorisation and the diagonal -/

/-- **Doob factorisation of the kernel.**
`P_t(n) = qⁿ · (e^{−([2]_q − 2) t} · P_t^{flat}(n))`. -/
theorem qWalkKernel_doob (q t : ℝ) (n : ℤ) :
    qWalkKernel q t n = q ^ n * (Real.exp (-((qTwo q - 2) * t)) * flatKernel t n) := by
  unfold flatKernel qWalkKernel
  rw [one_zpow, show qTwo (1 : ℝ) = 2 by unfold qTwo; norm_num]
  have : Real.exp (-(qTwo q * t)) = Real.exp (-((qTwo q - 2) * t)) * Real.exp (-(2 * t)) := by
    rw [← Real.exp_add]; ring_nf
  rw [this]; ring

/-- **The diagonal.** `P_t(0) = e^{−[2]_q t} I_0(2t)`. -/
theorem qWalkKernel_diag (q t : ℝ) :
    qWalkKernel q t 0 = Real.exp (-(qTwo q * t)) * besselI 0 t := by
  unfold qWalkKernel; simp

/-- **The diagonal sees `q` only through the mass.**
`P_t(0) = e^{−([2]_q − 2) t} · P_t^{flat}(0)`. -/
theorem qWalkKernel_diag_doob (q t : ℝ) :
    qWalkKernel q t 0 = Real.exp (-((qTwo q - 2) * t)) * flatKernel t 0 := by
  rw [qWalkKernel_doob]; simp

/-- The mass is `[2]_q − 2 = (q − 1)²/q`, and vanishes at `q = 1`. -/
theorem qTwo_sub_two (q : ℝ) (hq : q ≠ 0) : qTwo q - 2 = (q - 1) ^ 2 / q := by
  unfold qTwo; field_simp; ring

end QOU.Transcendental.MassTheory.QWalkHeatKernel
