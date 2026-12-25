/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.MassInRing
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.RingTheory.PowerSeries.Exp

set_option autoImplicit false

/-!
# Proton–Muon Carrier Algebra, Formal $\widehat{A}$-Genus Series, and Site-vs-Bond Factor `2`

Constructive algebraic companions over `[CommRing R]` and `PowerSeries ℚ`
(**zero `sorry`**, **zero custom axioms**, **zero `ℝ`/`ℂ` imports**, **zero decimal literals**)
for the three structural pieces underlying the proton–muon comparison boundary and light-nuclear
bond counting:

1. **§1 Discrete Step Carriers, Symmetric Hecke Step, and Proton–Muon Tension Equivalence:**
   - Over `[CommRing R]` for any unit `q : Rˣ`, relates the backward Jackson step
     $\hbar_q = 1 - q^{-1}$ to the symmetric Hecke step $h = q - q^{-1} = (q + 1)\hbar_q$,
     the bar-symmetric chord $q\hbar_q^2 = q + q^{-1} - 2$, and the half-step square
     $(u - u^{-1})^2 = u^2 \hbar_{u^2}^2$.
   - Over `[CommRing R]`, the generic-offset subtraction residual: from
     $2 m F - k_{\mathrm{sub}} = r_p$ and $2 r_\mu F - k_{\mathrm{req}} = r_p$ it follows that
     $2 (m - r_\mu) F = k_{\mathrm{sub}} - k_{\mathrm{req}}$, for an arbitrary offset $k_{\mathrm{sub}}$.
   - Over the same rings, with `x⁻¹` read as `Ring.inverse x`, links `QOU.Core.MassInRing` (`massMuon`, `fBor`) to the
     generic-offset functional `massProtonWithSub q v kSub` $= 2\,(m_\mu/m_e)\,F_{\mathrm{Bor}}(q) - k_{\mathrm{sub}}$,
     proving that at fixed $(q, v)$ the discrepancy between `massMuon q v` and a comparison ratio
     `mmuExp` satisfies $2\,(\mathrm{massMuon}(q, v) - \mathrm{mmuExp})\,F_{\mathrm{Bor}}(q) = k_{\mathrm{sub}} - k_{\mathrm{req}}$.
     The core `massProton` is the instance $k_{\mathrm{sub}} = 12$ (`massProtonWithSub_twelve`);
     that offset is a selected (fitted) value, tracked in bean `qou-694w`.

2. **§2 All-Orders Formal Power Series & Cleared-Denominator `[CommRing R]` $\widehat{A}$-Genus Split:**
   - In `PowerSeries ℚ` with formal generator $X = \ln q$, $q(X) = \exp(X)$,
     $q(X)^{-1} = \exp(-X)$, and $\hbar_q(X) = 1 - \exp(-X)$, defines the reciprocal squared
     $\widehat{A}$-genus series
     $$\widehat{A}(X)^{-2} = \sum_{k \ge 0} \frac{2}{(2k + 2)!}\,X^{2k}
       = 1 + \frac{1}{12}X^2 + \frac{1}{360}X^4 + \frac{1}{20160}X^6 + \cdots$$
     and its formal multiplicative inverse
     $$\widehat{A}(X)^2 = (\widehat{A}(X)^{-2})^{-1}
       = 1 - \frac{1}{12}X^2 + \frac{1}{240}X^4 - \frac{1}{6048}X^6 + \cdots,$$
     proving $(q(X)\,\hbar_q(X)^2)\,\widehat{A}(X)^2 = X^2$ to **all orders** in `PowerSeries ℚ`.
   - Over an **arbitrary `[CommRing R]`** with zero denominators, proves the divided-power
     clearing-denominators identity through degree $8$ for any sequence $\gamma : \mathbb{N} \to R$
     satisfying $\gamma_0 = 1$ and $\gamma_m \gamma_n = \binom{m+n}{m}\gamma_{m+n}$:
     multiplying $2(\gamma_2 + \gamma_4 + \gamma_6 + \gamma_8)$ by
     $210\gamma_0 - 35\gamma_2 + 21\gamma_4 - 25\gamma_6$ yields $420\gamma_2 = 210\gamma_1^2$
     in degree $2$ and identically $0$ in degrees $4, 6, 8$.

3. **§3 Finite-Graph Site-vs-Bond Factor `2`, Polyhedral Pairing, and $H_3$ Plancherel Partition:**
   - Over `[CommRing R]`, proves the finite-graph handshaking identity: for any symmetric loopless
     bond weight $w : V \to V \to R$ on a finite linearly ordered vertex set $V$, summing incident
     bond weights over sites equals **exact factor `2 ×`** the sum over unordered bonds
     ($\sum_{u, v} w(u, v) = 2 \sum_{u < v} w(u, v)$), specializing to open chains ($2(A - 1)$
     incident half-bonds vs. $A - 1$ bonds) and regular graphs.
   - Records the exact polyhedral and crossing-number pairings separating Borromean ($2$ regular
     ideal octahedra $= 2 \times 4 = 8$ quarter-octahedral tetrahedra; $2 \times 6 = 12$ double-link
     crossings) from figure-eight ($2$ regular ideal tetrahedra).
   - Over any commutative ring in which $q$, $1 + q$ and $1 + q + q^2$ are units, proves the $H_3(q)$ Iwahori–Hecke generic-degree Plancherel partition of
     unity $P_{(3)}^{\mathrm{Iw}}(q) + 2 P_{(2,1)}^{\mathrm{Iw}}(q) + P_{(1^3)}^{\mathrm{Iw}}(q) = 1$,
     its bar-inversion duality $P_{(1^3)}^{\mathrm{Iw}}(q^{-1}) = P_{(3)}^{\mathrm{Iw}}(q)$,
     and agreement of all four sign-sector Plancherel candidates with $1/6$ at $q = 1$.
-/

namespace QOU.MassTheory.ProtonMuonCarrierAndFactorTwoBridge

open QOU.Core.MassInRing

/-! ### §1. Discrete Step Carriers, Symmetric Hecke Step, & Proton–Muon Tension Algebra -/

section UnitStepAlgebra

variable {R : Type*} [CommRing R]

/-- Discrete backward step $\hbar_q = 1 - q^{-1}$ for a unit $q \in R^\times$ in a commutative ring. -/
def hbarQUnit (q : Rˣ) : R :=
  1 - (↑q⁻¹ : R)

/-- Symmetric two-sided Hecke step $h_q = q - q^{-1}$ for a unit $q \in R^\times$. -/
def heckeStepUnit (q : Rˣ) : R :=
  (q : R) - (↑q⁻¹ : R)

/-- Symmetric chord variable $u_q = q + q^{-1} - 2$ for a unit $q \in R^\times$. -/
def symmChordUnit (q : Rˣ) : R :=
  (q : R) + (↑q⁻¹ : R) - 2

/-- Over any `[CommRing R]`, the symmetric Hecke step factors through the discrete step as
$q - q^{-1} = (q + 1)(1 - q^{-1})$. -/
theorem heckeStepUnit_eq_q_add_one_mul_hbarQUnit (q : Rˣ) :
    heckeStepUnit q = ((q : R) + 1) * hbarQUnit q := by
  unfold heckeStepUnit hbarQUnit
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  linear_combination hq

/-- Squaring `heckeStepUnit_eq_q_add_one_mul_hbarQUnit` gives $h_q^2 = (q + 1)^2 \hbar_q^2$. -/
theorem heckeStepUnit_sq_eq (q : Rˣ) :
    (heckeStepUnit q) ^ 2 = ((q : R) + 1) ^ 2 * (hbarQUnit q) ^ 2 := by
  rw [heckeStepUnit_eq_q_add_one_mul_hbarQUnit]
  ring

/-- Exact bar-symmetric carrier identity over `[CommRing R]`:
$q\,(1 - q^{-1})^2 = q + q^{-1} - 2$. -/
theorem q_mul_hbarQUnit_sq_eq_symmChordUnit (q : Rˣ) :
    (q : R) * (hbarQUnit q) ^ 2 = symmChordUnit q := by
  unfold hbarQUnit symmChordUnit
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  linear_combination ((↑q⁻¹ : R) - 2) * hq

/-- Half-step hyperbolic identity over `[CommRing R]`: writing $q = u^2$ for a unit $u \in R^\times$,
$(u - u^{-1})^2 = u^2\,(1 - (u^2)^{-1})^2$. -/
theorem half_step_sq_eq_q_mul_hbarQUnit_sq (u : Rˣ) :
    ((u : R) - (↑u⁻¹ : R)) ^ 2 = ((u ^ 2 : Rˣ) : R) * (hbarQUnit (u ^ 2)) ^ 2 := by
  rw [q_mul_hbarQUnit_sq_eq_symmChordUnit]
  unfold symmChordUnit
  push_cast
  have hu : (u : R) * (↑u⁻¹ : R) = 1 := Units.mul_inv u
  linear_combination -2 * hu

end UnitStepAlgebra

section GenericOffsetResidual

variable {R : Type*} [CommRing R]

/-- Ring-first generic-offset subtraction residual: if a predicted value `m` and a comparison
value `mmuExp` both reach the same `mpRatio` through $2\,x\,f - k$, with offsets `kSub` and
`kReq` respectively, then $2\,(m - \mathrm{mmuExp})\,f = k_{\mathrm{sub}} - k_{\mathrm{req}}$.
No division and no field are needed. -/
theorem two_mul_residual_mul_eq_kSub_sub_kReq {m mmuExp f kSub kReq mpRatio : R}
    (hp : 2 * m * f - kSub = mpRatio)
    (hreq : 2 * mmuExp * f - kReq = mpRatio) :
    2 * (m - mmuExp) * f = kSub - kReq := by
  linear_combination hp - hreq

end GenericOffsetResidual

section TensionAlgebra

variable {F : Type*} [CommRing F]

/-- $h_q = (q + 1)\hbar_q$ for `QOU.Core.MassInRing.hQ` and `hbarQ`, at a unit $q$. -/
theorem hQ_eq_q_add_one_mul_hbarQ {q : F} (hq : IsUnit q) :
    hQ q = (q + 1) * hbarQ q := by
  unfold hQ hbarQ QStep.stepTwo QStep.stepBwd
  linear_combination Ring.mul_inverse_cancel q hq

/-- $q\,\hbar_q^2 = q + q^{-1} - 2$ for `QOU.Core.MassInRing.hbarQ`, at a unit $q$. -/
theorem q_mul_hbarQ_sq_eq_chord {q : F} (hq : IsUnit q) :
    q * (hbarQ q) ^ 2 = q + Ring.inverse q - 2 := by
  unfold hbarQ QStep.stepBwd
  linear_combination (Ring.inverse q - 2) * Ring.mul_inverse_cancel q hq

/-- $(u - u^{-1})^2 = u^2 \hbar_{u^2}^2$ at a unit $u$. -/
theorem half_step_sq_eq_q_mul_hbarQ_sq {u : F} (hu : IsUnit u) :
    (u - Ring.inverse u) ^ 2 = u ^ 2 * (hbarQ (u ^ 2)) ^ 2 := by
  rw [q_mul_hbarQ_sq_eq_chord (hu.pow 2), ← Ring.inverse_pow]
  linear_combination -2 * Ring.mul_inverse_cancel u hu

/-- Proton-to-electron mass functional with an arbitrary subtraction parameter $k_{\mathrm{sub}}$:
$\mathrm{massProtonWithSub}(q, v, k_{\mathrm{sub}}) = 2\,\mathrm{massMuon}(q, v)\,F_{\mathrm{Bor}}(q) - k_{\mathrm{sub}}$. -/
noncomputable def massProtonWithSub (q v kSub : F) : F :=
  2 * massMuon q v * fBor q - kSub

/-- At $k_{\mathrm{sub}} = 12$, `massProtonWithSub` coincides with `QOU.Core.MassInRing.massProton`. -/
theorem massProtonWithSub_twelve (q v : F) :
    massProtonWithSub q v 12 = massProton q v := by
  unfold massProtonWithSub massProton
  ring

/-- Exact denominator-free tension relation: if $q$ solves `massProton q v = mpRatio` and
`kReq` reconciles `(mpRatio, mmuExp)` via $2\,\mathrm{mmuExp}\,F_{\mathrm{Bor}}(q) - k_{\mathrm{req}} = \mathrm{mpRatio}$,
then $2\,(\mathrm{massMuon}(q, v) - \mathrm{mmuExp})\,F_{\mathrm{Bor}}(q) = 12 - k_{\mathrm{req}}$. -/
theorem two_mul_muon_residual_mul_fBor_eq_twelve_sub_kReq
    {q v mpRatio mmuExp kReq : F}
    (hp : massProton q v = mpRatio)
    (hreq : 2 * mmuExp * fBor q - kReq = mpRatio) :
    2 * (massMuon q v - mmuExp) * fBor q = 12 - kReq := by
  unfold massProton at hp
  linear_combination hp - hreq

/-- Relative proton-pinned muon residual in terms of the subtraction shift $12 - k_{\mathrm{req}}$:
$$
  \frac{\mathrm{massMuon}(q, v) - \mathrm{mmuExp}}{\mathrm{mmuExp}}
  = \frac{12 - k_{\mathrm{req}}}{2\,\mathrm{mmuExp}\,F_{\mathrm{Bor}}(q)}.
$$ -/
theorem muon_rel_error_eq_twelve_sub_kReq_div
    {q v mpRatio mmuExp kReq : F}
    (hp : massProton q v = mpRatio)
    (hreq : 2 * mmuExp * fBor q - kReq = mpRatio)
    (hu : IsUnit (2 * mmuExp * fBor q)) :
    (massMuon q v - mmuExp) * Ring.inverse mmuExp =
      (12 - kReq) * Ring.inverse (2 * mmuExp * fBor q) := by
  have hdiff := two_mul_muon_residual_mul_fBor_eq_twelve_sub_kReq hp hreq
  have hmu : IsUnit mmuExp := isUnit_of_mul_isUnit_right (isUnit_of_mul_isUnit_left hu)
  linear_combination Ring.inverse mmuExp * Ring.inverse (2 * mmuExp * fBor q) * mmuExp * hdiff
    - (massMuon q v - mmuExp) * Ring.inverse mmuExp * Ring.mul_inverse_cancel _ hu
    + (12 - kReq) * Ring.inverse (2 * mmuExp * fBor q) * Ring.mul_inverse_cancel _ hmu

/-- Generic-offset proton–muon residual over a commutative ring: if `massProtonWithSub q v kSub = mpRatio`
and `kReq` reconciles `(mpRatio, mmuExp)` via $2\,\mathrm{mmuExp}\,F_{\mathrm{Bor}}(q) - k_{\mathrm{req}} = \mathrm{mpRatio}$,
then $2\,(\mathrm{massMuon}(q, v) - \mathrm{mmuExp})\,F_{\mathrm{Bor}}(q) = k_{\mathrm{sub}} - k_{\mathrm{req}}$. -/
theorem two_mul_muon_residual_mul_fBor_eq_kSub_sub_kReq
    {q v kSub mpRatio mmuExp kReq : F}
    (hp : massProtonWithSub q v kSub = mpRatio)
    (hreq : 2 * mmuExp * fBor q - kReq = mpRatio) :
    2 * (massMuon q v - mmuExp) * fBor q = kSub - kReq :=
  two_mul_residual_mul_eq_kSub_sub_kReq hp hreq

/-- Relative generic-offset proton–muon residual:
$$
  \frac{\mathrm{massMuon}(q, v) - \mathrm{mmuExp}}{\mathrm{mmuExp}}
  = \frac{k_{\mathrm{sub}} - k_{\mathrm{req}}}{2\,\mathrm{mmuExp}\,F_{\mathrm{Bor}}(q)}.
$$ -/
theorem muon_rel_error_eq_kSub_sub_kReq_div
    {q v kSub mpRatio mmuExp kReq : F}
    (hp : massProtonWithSub q v kSub = mpRatio)
    (hreq : 2 * mmuExp * fBor q - kReq = mpRatio)
    (hu : IsUnit (2 * mmuExp * fBor q)) :
    (massMuon q v - mmuExp) * Ring.inverse mmuExp =
      (kSub - kReq) * Ring.inverse (2 * mmuExp * fBor q) := by
  have hdiff := two_mul_muon_residual_mul_fBor_eq_kSub_sub_kReq hp hreq
  have hmu : IsUnit mmuExp := isUnit_of_mul_isUnit_right (isUnit_of_mul_isUnit_left hu)
  linear_combination Ring.inverse mmuExp * Ring.inverse (2 * mmuExp * fBor q) * mmuExp * hdiff
    - (massMuon q v - mmuExp) * Ring.inverse mmuExp * Ring.mul_inverse_cancel _ hu
    + (kSub - kReq) * Ring.inverse (2 * mmuExp * fBor q) * Ring.mul_inverse_cancel _ hmu

/-- The selected instance $k_{\mathrm{sub}} = 12$ of `muon_rel_error_eq_kSub_sub_kReq_div`, read
through the core `massProton` (`massProtonWithSub_twelve`). The offset $12$ is a selected (fitted)
value, tracked in bean `qou-694w`. -/
theorem muon_rel_error_eq_twelve_sub_kReq_div_of_withSub
    {q v mpRatio mmuExp kReq : F}
    (hp : massProton q v = mpRatio)
    (hreq : 2 * mmuExp * fBor q - kReq = mpRatio)
    (hu : IsUnit (2 * mmuExp * fBor q)) :
    (massMuon q v - mmuExp) * Ring.inverse mmuExp =
      (12 - kReq) * Ring.inverse (2 * mmuExp * fBor q) :=
  muon_rel_error_eq_kSub_sub_kReq_div ((massProtonWithSub_twelve q v).trans hp) hreq hu

end TensionAlgebra

/-! ### §2. All-Orders Formal Power Series & Cleared-Denominator `[CommRing R]` $\widehat{A}(\ln q)^2$ Split -/

section FormalAhatSeries

/-- Formal exponential series $q(X) = \exp(X) \in \mathbb{Q}[[X]]$ representing $q = e^t$ ($t = \ln q$). -/
noncomputable def qSeries : PowerSeries ℚ :=
  PowerSeries.exp ℚ

/-- Reciprocal exponential series $q(X)^{-1} = \exp(-X) \in \mathbb{Q}[[X]]$. -/
noncomputable def qInvSeries : PowerSeries ℚ :=
  PowerSeries.evalNegHom (PowerSeries.exp ℚ)

/-- Formal discrete Jackson step series $\hbar_q(X) = 1 - \exp(-X) \in \mathbb{Q}[[X]]$. -/
noncomputable def hbarQSeries : PowerSeries ℚ :=
  1 - qInvSeries

/-- Reciprocal squared $\widehat{A}$-genus series
$$
  \widehat{A}(X)^{-2} = \left(\frac{\sinh(X/2)}{X/2}\right)^2
  = \sum_{k \ge 0} \frac{2}{(2k + 2)!}\,X^{2k}
  = 1 + \frac{1}{12}X^2 + \frac{1}{360}X^4 + \frac{1}{20160}X^6 + \cdots \in \mathbb{Q}[[X]].
$$ -/
noncomputable def ahatInvSqSeries : PowerSeries ℚ :=
  PowerSeries.mk fun n => if n % 2 = 0 then (2 : ℚ) / ((n + 2).factorial : ℚ) else 0

/-- Squared Hirzebruch $\widehat{A}$-genus series $\widehat{A}(X)^2 = (\widehat{A}(X)^{-2})^{-1} \in \mathbb{Q}[[X]]$:
$$
  \widehat{A}(X)^2 = \left(\frac{X/2}{\sinh(X/2)}\right)^2
  = 1 - \frac{1}{12}X^2 + \frac{1}{240}X^4 - \frac{1}{6048}X^6 + \cdots .
$$ -/
noncomputable def ahatSqSeries : PowerSeries ℚ :=
  Ring.inverse ahatInvSqSeries

/-- Formal exponential identity $q(X)\,q(X)^{-1} = 1$ in `PowerSeries ℚ`. -/
theorem qSeries_mul_qInvSeries : qSeries * qInvSeries = 1 :=
  PowerSeries.exp_mul_exp_neg_eq_one

/-- Formal bar-symmetric step identity $q(X)\,\hbar_q(X)^2 = q(X) + q(X)^{-1} - 2$ in `PowerSeries ℚ`. -/
theorem qSeries_mul_hbarQSeries_sq_eq_chord :
    qSeries * hbarQSeries ^ 2 = qSeries + qInvSeries - 2 := by
  calc
    qSeries * hbarQSeries ^ 2
        = qSeries * (1 - 2 * qInvSeries + qInvSeries ^ 2) := by
          unfold hbarQSeries
          ring
    _ = qSeries - 2 * (qSeries * qInvSeries) + (qSeries * qInvSeries) * qInvSeries := by ring
    _ = qSeries - 2 * 1 + 1 * qInvSeries := by rw [qSeries_mul_qInvSeries]
    _ = qSeries + qInvSeries - 2 := by ring

/-- Coefficient formula for `qInvSeries` at degree $n$. -/
theorem coeff_qInvSeries (n : ℕ) :
    PowerSeries.coeff n qInvSeries = (-1 : ℚ) ^ n * (1 / (n.factorial : ℚ)) := by
  change PowerSeries.coeff n (PowerSeries.rescale (-1 : ℚ) (PowerSeries.exp ℚ)) = _
  rw [PowerSeries.coeff_rescale, PowerSeries.coeff_exp]
  simp

/-- Denominator-free form of `qInvSeries = exp(-X)`: `n! · [Xⁿ] = (-1)ⁿ`
(the Hurwitz series `expDPScaled (-1)`; bean qou-dk7p). -/
theorem coeff_qInvSeries_mul_factorial (n : ℕ) :
    PowerSeries.coeff n qInvSeries * (n.factorial : ℚ) = (-1 : ℚ) ^ n := by
  have hne : (n.factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr n.factorial_ne_zero
  rw [coeff_qInvSeries, one_div, mul_assoc, inv_mul_cancel₀ hne, mul_one]

/-- Denominator-free form of `ahatInvSqSeries`: `(n+2)! · [Xⁿ] = 2` in even
degree and `0` in odd degree (bean qou-dk7p). -/
theorem coeff_ahatInvSqSeries_mul_factorial (n : ℕ) :
    PowerSeries.coeff n ahatInvSqSeries * ((n + 2).factorial : ℚ) =
      if n % 2 = 0 then 2 else 0 := by
  have hne : ((n + 2).factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (n + 2).factorial_ne_zero
  simp only [ahatInvSqSeries, PowerSeries.coeff_mk]
  split_ifs
  · exact div_mul_cancel₀ _ hne
  · exact zero_mul _

/-- All-orders formal series identity $X^2\,\widehat{A}(X)^{-2} = q(X) + q(X)^{-1} - 2$ in `PowerSeries ℚ`. -/
theorem X_sq_mul_ahatInvSqSeries_eq_chord :
    PowerSeries.X ^ 2 * ahatInvSqSeries = qSeries + qInvSeries - 2 := by
  have h2 : (2 : PowerSeries ℚ) = PowerSeries.C (2 : ℚ) := (map_ofNat PowerSeries.C 2).symm
  ext m
  rcases m with _ | _ | d
  · have hlhs : PowerSeries.coeff 0 (PowerSeries.X ^ 2 * ahatInvSqSeries) = 0 := by
      rw [sq, mul_assoc, PowerSeries.coeff_zero_X_mul]
    rw [hlhs, map_sub, map_add, h2, PowerSeries.coeff_zero_C]
    unfold qSeries
    rw [PowerSeries.coeff_exp, coeff_qInvSeries]
    norm_num
  · have hlhs : PowerSeries.coeff 1 (PowerSeries.X ^ 2 * ahatInvSqSeries) = 0 := by
      rw [sq, mul_assoc, PowerSeries.coeff_succ_X_mul, PowerSeries.coeff_zero_X_mul]
    have hc2 : PowerSeries.coeff 1 (PowerSeries.C (2 : ℚ)) = 0 := by
      rw [PowerSeries.coeff_C, if_neg one_ne_zero]
    rw [hlhs, map_sub, map_add, h2, hc2]
    unfold qSeries
    rw [PowerSeries.coeff_exp, coeff_qInvSeries]
    norm_num
  · have hc2 : PowerSeries.coeff (d + 2) (PowerSeries.C (2 : ℚ)) = 0 := by
      rw [PowerSeries.coeff_C, if_neg (by omega)]
    rw [PowerSeries.coeff_X_pow_mul ahatInvSqSeries 2 d, ahatInvSqSeries, PowerSeries.coeff_mk,
      map_sub, map_add, h2, hc2, sub_zero]
    unfold qSeries
    rw [PowerSeries.coeff_exp, coeff_qInvSeries]
    simp only [Algebra.algebraMap_self, RingHom.id_apply]
    rcases Nat.even_or_odd d with ⟨k, rfl⟩ | ⟨k, rfl⟩
    · have hmod : (k + k) % 2 = 0 := by omega
      have hpow : (-1 : ℚ) ^ (k + k + 2) = 1 := by
        have hev : k + k + 2 = 2 * (k + 1) := by omega
        rw [hev, pow_mul]
        norm_num
      rw [if_pos hmod, hpow]
      ring
    · have hmod : (2 * k + 1) % 2 ≠ 0 := by omega
      have hpow : (-1 : ℚ) ^ (2 * k + 1 + 2) = -1 := by
        have hodd : 2 * k + 1 + 2 = 2 * (k + 1) + 1 := by omega
        rw [hodd, pow_add, pow_mul]
        norm_num
      rw [if_neg hmod, hpow]
      ring

/-- All-orders formal series identity $X^2\,\widehat{A}(X)^{-2} = q(X)\,\hbar_q(X)^2$. -/
theorem X_sq_mul_ahatInvSqSeries_eq_q_mul_hbarQ_sq :
    PowerSeries.X ^ 2 * ahatInvSqSeries = qSeries * hbarQSeries ^ 2 := by
  rw [X_sq_mul_ahatInvSqSeries_eq_chord, qSeries_mul_hbarQSeries_sq_eq_chord]

/-- The constant term of `ahatInvSqSeries` is $1$. -/
theorem constantCoeff_ahatInvSqSeries :
    PowerSeries.constantCoeff ahatInvSqSeries = 1 := by
  unfold ahatInvSqSeries
  rw [PowerSeries.constantCoeff_mk]
  norm_num

/-- `ahatInvSqSeries` is an invertible unit in `PowerSeries ℚ`. -/
theorem isUnit_ahatInvSqSeries : IsUnit ahatInvSqSeries := by
  rw [PowerSeries.isUnit_iff_constantCoeff, constantCoeff_ahatInvSqSeries]
  exact isUnit_one

/-- Formal inverse cancellation $\widehat{A}(X)^{-2}\,\widehat{A}(X)^2 = 1$. -/
theorem ahatInvSqSeries_mul_ahatSqSeries :
    ahatInvSqSeries * ahatSqSeries = 1 :=
  Ring.mul_inverse_cancel ahatInvSqSeries isUnit_ahatInvSqSeries

/-- Commuted inverse cancellation $\widehat{A}(X)^2\,\widehat{A}(X)^{-2} = 1$. -/
theorem ahatSqSeries_mul_ahatInvSqSeries :
    ahatSqSeries * ahatInvSqSeries = 1 :=
  Ring.inverse_mul_cancel ahatInvSqSeries isUnit_ahatInvSqSeries

/-- **Exact all-orders carrier-to-Stokes relation in `PowerSeries ℚ`:**
$$
  \bigl(q(X)\,\hbar_q(X)^2\bigr)\,\widehat{A}(X)^2 = X^2,
$$
which clears denominators in $\frac{1}{\hbar_q^2} = \frac{q}{(\ln q)^2}\,\widehat{A}(\ln q)^2$. -/
theorem q_mul_hbarQ_sq_mul_ahatSqSeries_eq_X_sq :
    (qSeries * hbarQSeries ^ 2) * ahatSqSeries = PowerSeries.X ^ 2 := by
  rw [← X_sq_mul_ahatInvSqSeries_eq_q_mul_hbarQ_sq, mul_assoc,
    ahatInvSqSeries_mul_ahatSqSeries, mul_one]

/-- Volume-scaled all-orders carrier-to-Stokes identity in `PowerSeries ℚ`: for any scalar $v \in \mathbb{Q}$,
$$
  \bigl(v\,q(X)\,\widehat{A}(X)^2\bigr)\,\hbar_q(X)^2 = v\,X^2.
$$ -/
theorem stokes_to_discrete_carrier_series_identity (v : ℚ) :
    (PowerSeries.C v * qSeries * ahatSqSeries) * hbarQSeries ^ 2 =
      PowerSeries.C v * PowerSeries.X ^ 2 := by
  calc
    (PowerSeries.C v * qSeries * ahatSqSeries) * hbarQSeries ^ 2
        = PowerSeries.C v * ((qSeries * hbarQSeries ^ 2) * ahatSqSeries) := by ring
    _ = PowerSeries.C v * PowerSeries.X ^ 2 := by rw [q_mul_hbarQ_sq_mul_ahatSqSeries_eq_X_sq]

/-- Low-order coefficients of the reciprocal series $\widehat{A}(X)^{-2}$ through $X^6$:
$1, 0, \frac{1}{12}, 0, \frac{1}{360}, 0, \frac{1}{20160}$. -/
theorem coeff_ahatInvSqSeries_low :
    PowerSeries.coeff 0 ahatInvSqSeries = 1 ∧
    PowerSeries.coeff 1 ahatInvSqSeries = 0 ∧
    PowerSeries.coeff 2 ahatInvSqSeries = 1 / 12 ∧
    PowerSeries.coeff 3 ahatInvSqSeries = 0 ∧
    PowerSeries.coeff 4 ahatInvSqSeries = 1 / 360 ∧
    PowerSeries.coeff 5 ahatInvSqSeries = 0 ∧
    PowerSeries.coeff 6 ahatInvSqSeries = 1 / 20160 := by
  unfold ahatInvSqSeries
  simp only [PowerSeries.coeff_mk]
  norm_num [Nat.factorial]

/-- Low-order Bernoulli/Euler–Maclaurin coefficients of $\widehat{A}(X)^2$ through $X^6$:
$$
  \widehat{A}(X)^2 = 1 - \frac{1}{12}X^2 + \frac{1}{240}X^4 - \frac{1}{6048}X^6 + \cdots .
$$
Note that $+1/360$ is the $X^4$ coefficient of $\widehat{A}(X)^{-2}$, whereas the $X^4$ coefficient
of $\widehat{A}(X)^2$ is $(-1/12)^2 - 1/360 = 1/144 - 1/360 = +1/240$, and its $X^6$ coefficient is
$-1/6048$. -/
theorem coeff_ahatSqSeries_low :
    PowerSeries.coeff 0 ahatSqSeries = 1 ∧
    PowerSeries.coeff 1 ahatSqSeries = 0 ∧
    PowerSeries.coeff 2 ahatSqSeries = -(1 / 12) ∧
    PowerSeries.coeff 3 ahatSqSeries = 0 ∧
    PowerSeries.coeff 4 ahatSqSeries = 1 / 240 ∧
    PowerSeries.coeff 5 ahatSqSeries = 0 ∧
    PowerSeries.coeff 6 ahatSqSeries = -(1 / 6048) := by
  rcases coeff_ahatInvSqSeries_low with ⟨ha0, ha1, ha2, ha3, ha4, ha5, ha6⟩
  have hmul := ahatInvSqSeries_mul_ahatSqSeries
  have hc0 : PowerSeries.coeff 0 ahatSqSeries = 1 := by
    have h0 := congrArg (PowerSeries.coeff 0) hmul
    simp only [PowerSeries.coeff_mul, Finset.Nat.antidiagonal_zero, Finset.sum_singleton,
      PowerSeries.coeff_one, ↓reduceIte, ha0, one_mul] at h0
    exact h0
  have hc1 : PowerSeries.coeff 1 ahatSqSeries = 0 := by
    have h1 := congrArg (PowerSeries.coeff 1) hmul
    have hant1 : Finset.antidiagonal 1 = {(0, 1), (1, 0)} := by decide
    rw [PowerSeries.coeff_mul, hant1, PowerSeries.coeff_one, if_neg one_ne_zero] at h1
    simp [ha0, ha1, hc0] at h1
    linarith
  have hc2 : PowerSeries.coeff 2 ahatSqSeries = -(1 / 12) := by
    have h2 := congrArg (PowerSeries.coeff 2) hmul
    have hant2 : Finset.antidiagonal 2 = {(0, 2), (1, 1), (2, 0)} := by decide
    rw [PowerSeries.coeff_mul, hant2, PowerSeries.coeff_one, if_neg (by omega)] at h2
    simp [ha0, ha1, ha2, hc0, hc1] at h2
    linarith
  have hc3 : PowerSeries.coeff 3 ahatSqSeries = 0 := by
    have h3 := congrArg (PowerSeries.coeff 3) hmul
    have hant3 : Finset.antidiagonal 3 = {(0, 3), (1, 2), (2, 1), (3, 0)} := by decide
    rw [PowerSeries.coeff_mul, hant3, PowerSeries.coeff_one, if_neg (by omega)] at h3
    simp [ha0, ha1, ha2, ha3, hc0, hc1, hc2] at h3
    linarith
  have hc4 : PowerSeries.coeff 4 ahatSqSeries = 1 / 240 := by
    have h4 := congrArg (PowerSeries.coeff 4) hmul
    have hant4 : Finset.antidiagonal 4 = {(0, 4), (1, 3), (2, 2), (3, 1), (4, 0)} := by decide
    rw [PowerSeries.coeff_mul, hant4, PowerSeries.coeff_one, if_neg (by omega)] at h4
    simp [ha0, ha1, ha2, ha3, ha4, hc0, hc1, hc2, hc3] at h4
    linarith
  have hc5 : PowerSeries.coeff 5 ahatSqSeries = 0 := by
    have h5 := congrArg (PowerSeries.coeff 5) hmul
    have hant5 :
        Finset.antidiagonal 5 = {(0, 5), (1, 4), (2, 3), (3, 2), (4, 1), (5, 0)} := by decide
    rw [PowerSeries.coeff_mul, hant5, PowerSeries.coeff_one, if_neg (by omega)] at h5
    simp [ha0, ha1, ha2, ha3, ha4, ha5, hc0, hc1, hc2, hc3, hc4] at h5
    linarith
  have hc6 : PowerSeries.coeff 6 ahatSqSeries = -(1 / 6048) := by
    have h6 := congrArg (PowerSeries.coeff 6) hmul
    have hant6 :
        Finset.antidiagonal 6 = {(0, 6), (1, 5), (2, 4), (3, 3), (4, 2), (5, 1), (6, 0)} := by
      decide
    rw [PowerSeries.coeff_mul, hant6, PowerSeries.coeff_one, if_neg (by omega)] at h6
    simp [ha0, ha1, ha2, ha3, ha4, ha5, ha6, hc0, hc1, hc2, hc3, hc4, hc5] at h6
    linarith
  exact ⟨hc0, hc1, hc2, hc3, hc4, hc5, hc6⟩

end FormalAhatSeries

section DividedPowerCommRing

variable {R : Type*} [CommRing R]

/-- A divided-power sequence $\gamma : \mathbb{N} \to R$ in an arbitrary commutative ring $R$
($\gamma_n$ models $t^n / n!$ without requiring $n!$ to be invertible in $R$). -/
structure IsDividedPowerSeq (γ : ℕ → R) : Prop where
  /-- Normalization $\gamma_0 = 1$. -/
  zero_eq_one : γ 0 = 1
  /-- Hurwitz binomial product law $\gamma_m \gamma_n = \binom{m+n}{m} \gamma_{m+n}$. -/
  mul_eq_choose : ∀ m n : ℕ, γ m * γ n = (Nat.choose (m + n) m : R) * γ (m + n)

/-- **Denominator-free `[CommRing R]` $\widehat{A}$-genus divided-power identity through degree $8$:**
In any commutative ring $R$ (with no division and no torsion assumptions), let $\gamma : \mathbb{N} \to R$
be a divided-power sequence. Writing the degree-$8$ chord jet
$C(\gamma) = 2(\gamma_2 + \gamma_4 + \gamma_6 + \gamma_8)$ (for $e^t + e^{-t} - 2$) and the
cleared-denominator $\widehat{A}(t)^2$ jet
$$
  210\cdot\bigl(1 - 2\cdot\tfrac{1}{12}\gamma_2 + 24\cdot\tfrac{1}{240}\gamma_4
    - 720\cdot\tfrac{1}{6048}\gamma_6\bigr)
  = 210\gamma_0 - 35\gamma_2 + 21\gamma_4 - 25\gamma_6,
$$
all homogeneous cross-terms in degrees $4, 6, 8$ vanish identically in $R$, while degree $2$
equals $420\gamma_2 = 210\gamma_1^2$. -/
theorem ahat_divided_power_cleared_denom_order8
    {γ : ℕ → R} (hγ : IsDividedPowerSeq γ) :
    (2 * γ 2) * (210 * γ 0) = 210 * (γ 1 * γ 1) ∧
    (2 * γ 2) * (-35 * γ 2) + (2 * γ 4) * (210 * γ 0) = 0 ∧
    (2 * γ 2) * (21 * γ 4) + (2 * γ 4) * (-35 * γ 2) + (2 * γ 6) * (210 * γ 0) = 0 ∧
    (2 * γ 2) * (-25 * γ 6) + (2 * γ 4) * (21 * γ 4) + (2 * γ 6) * (-35 * γ 2) +
      (2 * γ 8) * (210 * γ 0) = 0 := by
  have h0 := hγ.zero_eq_one
  have h11 : γ 1 * γ 1 = 2 * γ 2 := by
    have h := hγ.mul_eq_choose 1 1
    norm_num [Nat.choose] at h
    exact h
  have h22 : γ 2 * γ 2 = 6 * γ 4 := by
    have h := hγ.mul_eq_choose 2 2
    norm_num [Nat.choose] at h
    exact h
  have h24 : γ 2 * γ 4 = 15 * γ 6 := by
    have h := hγ.mul_eq_choose 2 4
    norm_num [Nat.choose] at h
    exact h
  have h42 : γ 4 * γ 2 = 15 * γ 6 := by
    rw [mul_comm, h24]
  have h26 : γ 2 * γ 6 = 28 * γ 8 := by
    have h := hγ.mul_eq_choose 2 6
    norm_num [Nat.choose] at h
    exact h
  have h62 : γ 6 * γ 2 = 28 * γ 8 := by
    rw [mul_comm, h26]
  have h44 : γ 4 * γ 4 = 70 * γ 8 := by
    have h := hγ.mul_eq_choose 4 4
    norm_num [Nat.choose] at h
    exact h
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [h0, h11]; ring
  · linear_combination -70 * h22 + 420 * γ 4 * h0
  · linear_combination 42 * h24 - 70 * h42 + 420 * γ 6 * h0
  · linear_combination -50 * h26 + 42 * h44 - 70 * h62 + 420 * γ 8 * h0

end DividedPowerCommRing

/-! ### §3. Finite-Graph Site-vs-Bond Factor `2`, Polyhedral Pairing, & $H_3$ Plancherel Weights -/

section SiteVsBondFactorTwo

variable {V R : Type*} [Fintype V] [LinearOrder V] [CommRing R]

/-- Sum of incident bond weights over all ordered site pairs $(u, v) \in V \times V$:
$\sum_{u \in V} \sum_{v \in V} w(u, v)$. -/
def siteIncidentSum (w : V → V → R) : R :=
  ∑ u : V, ∑ v : V, w u v

/-- Sum of bond weights over unordered pairs $\{u, v\}$ represented canonically by $u < v$:
$\sum_{u < v} w(u, v)$. -/
def unorderedBondSum (w : V → V → R) : R :=
  ∑ p ∈ Finset.univ.filter (fun p : V × V => p.1 < p.2), w p.1 p.2

/-- **Exact site-vs-bond factor-`2` handshaking theorem over `[CommRing R]`:**
For any symmetric loopless bond weight $w : V \to V \to R$ on a finite linearly ordered vertex set,
summing incident bond loads over sites counts every unordered bond with multiplicity **exact `2`**:
$$
  \sum_{u \in V} \sum_{v \in V} w(u, v) = 2 \sum_{u < v} w(u, v).
$$ -/
theorem siteIncidentSum_eq_two_mul_unorderedBondSum
    (w : V → V → R)
    (hloop : ∀ v : V, w v v = 0)
    (hsym : ∀ u v : V, w u v = w v u) :
    siteIncidentSum w = 2 * unorderedBondSum w := by
  unfold siteIncidentSum unorderedBondSum
  rw [← Fintype.sum_prod_type']
  have hpart := (Finset.sum_filter_add_sum_filter_not
    (s := (Finset.univ : Finset (V × V)))
    (p := fun p : V × V => p.1 < p.2)
    (f := fun p : V × V => w p.1 p.2)).symm
  rw [hpart]
  have hnot :
      ∑ p ∈ Finset.univ.filter (fun p : V × V => ¬ p.1 < p.2), w p.1 p.2 =
      ∑ p ∈ Finset.univ.filter (fun p : V × V => p.2 < p.1), w p.1 p.2 := by
    have hsplit := (Finset.sum_filter_add_sum_filter_not
      (s := Finset.univ.filter (fun p : V × V => ¬ p.1 < p.2))
      (p := fun p : V × V => p.1 = p.2)
      (f := fun p : V × V => w p.1 p.2)).symm
    rw [hsplit]
    have hdiag :
        ∑ p ∈ (Finset.univ.filter (fun p : V × V => ¬ p.1 < p.2)).filter
          (fun p : V × V => p.1 = p.2), w p.1 p.2 = 0 := by
      apply Finset.sum_eq_zero
      intro p hp
      have heq : p.1 = p.2 := (Finset.mem_filter.mp hp).2
      rw [heq, hloop]
    rw [hdiag, zero_add]
    congr 1
    ext ⟨u, v⟩
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨hnlt, hne⟩
      rcases lt_trichotomy u v with hlt | heq | hgt
      · exact absurd hlt hnlt
      · exact absurd heq hne
      · exact hgt
    · intro hgt
      exact ⟨not_lt.mpr (le_of_lt hgt), ne_of_gt hgt⟩
  rw [hnot]
  have hswap :
      ∑ p ∈ Finset.univ.filter (fun p : V × V => p.2 < p.1), w p.1 p.2 =
      ∑ p ∈ Finset.univ.filter (fun p : V × V => p.1 < p.2), w p.1 p.2 := by
    refine Finset.sum_equiv (Equiv.prodComm V V) ?_ ?_
    · intro ⟨u, v⟩
      simp
    · intro ⟨u, v⟩ _
      exact hsym u v
  rw [hswap]
  ring

/-- Regular-degree specialization over `[CommRing R]`: if every site in $V$ carries constant
incident bond load $d \in R$, then $|V|\cdot d = 2 \sum_{u < v} w(u, v)$. -/
theorem regular_site_load_eq_two_mul_unorderedBondSum
    (w : V → V → R) (d : R)
    (hloop : ∀ v : V, w v v = 0)
    (hsym : ∀ u v : V, w u v = w v u)
    (hreg : ∀ u : V, (∑ v : V, w u v) = d) :
    (Fintype.card V : R) * d = 2 * unorderedBondSum w := by
  have hsite : siteIncidentSum w = (Fintype.card V : R) * d := by
    unfold siteIncidentSum
    simp [hreg]
  rw [← hsite]
  exact siteIncidentSum_eq_two_mul_unorderedBondSum w hloop hsym

/-- Open-chain count identity on $A \ge 1$ sites: $A - 1$ unordered nearest-neighbor bonds carry
$2(A - 1)$ incident site endpoints, whereas a $K_A$ clique carries $A(A - 1)$ ordered incident
endpoints and $A(A - 1)/2$ unordered bonds ($1, 3, 6$ for $A = 2, 3, 4$). -/
theorem light_nuclear_chain_and_clique_bond_counts :
    (2 * (2 - 1) = 2 ∧ 2 * (3 - 1) = 4 ∧ 2 * (4 - 1) = 6) ∧
    (Nat.choose 2 2 = 1 ∧ Nat.choose 3 2 = 3 ∧ Nat.choose 4 2 = 6) := by
  norm_num [Nat.choose]

/-- Polyhedral cell-pairing and Borromean/figure-eight crossing counts over `[CommRing R]`:
1. Two regular ideal octahedra of the Borromean complement decompose into $2 \times 4 = 8$
   quarter-octahedral ideal tetrahedra ($V_{\mathrm{Bor}} = 2 V_{\mathrm{oct}} = 8 V_{\mathrm{tet},\pi/4}$),
   while $4_1$ decomposes into $2$ regular ideal tetrahedra ($8 = 4 \times 2$).
2. The double-Borromean braid $((\sigma_0 \sigma_1^{-1})^3)^2$ has $2 \times 6 = 12$ crossings,
   matching the chiral doubling $2(m_\mu/m_e \cdot F_{\mathrm{Bor}}(q) - 6) = 2(m_\mu/m_e)F_{\mathrm{Bor}}(q) - 12$. -/
theorem borromean_octahedral_and_crossing_pairing (vTetQuarter : R) :
    let vOct : R := 4 * vTetQuarter
    let vBor : R := 2 * vOct
    vBor = 8 * vTetQuarter ∧ 2 * 4 = (8 : ℕ) ∧ 4 * 2 = (8 : ℕ) ∧ 2 * 6 = (12 : ℕ) := by
  refine ⟨by ring, by norm_num, by norm_num, by norm_num⟩

end SiteVsBondFactorTwo

section H3PlancherelCandidates

variable {F : Type*} [CommRing F]

/-- Trivial-representation $(3)$ generic-degree Plancherel weight in asymmetric Iwahori–Hecke $H_3(q)$
($(T_i - q)(T_i + 1) = 0$): $P_{(3)}^{\mathrm{Iw}}(q) = \frac{1}{(1 + q)(1 + q + q^2)}$. -/
noncomputable def plancherelTrivIwahori (q : F) : F :=
  Ring.inverse ((1 + q) * (1 + q + q ^ 2))

/-- Standard-representation $(2, 1)$ generic-degree Plancherel weight per dimension in $H_3(q)$:
$P_{(2,1)}^{\mathrm{Iw}}(q) = \frac{q}{1 + q + q^2}$ (with multiplicity $f^{(2,1)} = 2$). -/
noncomputable def plancherelStdIwahori (q : F) : F :=
  q * Ring.inverse (1 + q + q ^ 2)

/-- Sign-representation $(1^3)$ generic-degree Plancherel weight in asymmetric Iwahori–Hecke $H_3(q)$:
$P_{(1^3)}^{\mathrm{Iw}}(q) = \frac{q^3}{(1 + q)(1 + q + q^2)}$. -/
noncomputable def plancherelSignIwahori (q : F) : F :=
  q ^ 3 * Ring.inverse ((1 + q) * (1 + q + q ^ 2))

/-- Sign-representation Plancherel weight in the quadratic Hecke convention $(T_i - q)(T_i + q^{-1}) = 0$
(obtained by $q \mapsto q^2$): $P_{(1^3)}^{\mathrm{quad}}(q) = \frac{q^6}{(1 + q^2)(1 + q^2 + q^4)}$. -/
noncomputable def plancherelSignQuadratic (q : F) : F :=
  q ^ 6 * Ring.inverse ((1 + q ^ 2) * (1 + q ^ 2 + q ^ 4))

/-- Balanced reciprocal $q$-factorial weight $1 / [3]_q!$ using `QOU.Core.MassInRing.qFact3`. -/
noncomputable def plancherelSignBalanced (q : F) : F :=
  Ring.inverse (qFact3 q)

/-- **Exact $H_3(q)$ Iwahori–Hecke Plancherel partition of unity:**
Whenever $1 + q$ and $1 + q + q^2$ are units,
$$
  P_{(3)}^{\mathrm{Iw}}(q) + 2\,P_{(2,1)}^{\mathrm{Iw}}(q) + P_{(1^3)}^{\mathrm{Iw}}(q) = 1.
$$ -/
theorem h3_iwahori_plancherel_sum_eq_one {q : F}
    (h1 : IsUnit (1 + q)) (h2 : IsUnit (1 + q + q ^ 2)) :
    plancherelTrivIwahori q + 2 * plancherelStdIwahori q + plancherelSignIwahori q = 1 := by
  unfold plancherelTrivIwahori plancherelStdIwahori plancherelSignIwahori
  rw [Ring.mul_inverse_rev]
  linear_combination
    ((1 + q + q ^ 2) * Ring.inverse (1 + q + q ^ 2) - 2 * q * Ring.inverse (1 + q + q ^ 2))
        * Ring.mul_inverse_cancel _ h1
      + Ring.mul_inverse_cancel _ h2

/-- **Bar-inversion duality of the $1$-dimensional $H_3(q)$ Plancherel weights:**
Under $q \mapsto q^{-1}$, the sign weight $P_{(1^3)}^{\mathrm{Iw}}$ transforms into the trivial
weight $P_{(3)}^{\mathrm{Iw}}$: $P_{(1^3)}^{\mathrm{Iw}}(q^{-1}) = P_{(3)}^{\mathrm{Iw}}(q)$. -/
theorem plancherelSignIwahori_inv_eq_triv {q : F} (hq : IsUnit q) :
    plancherelSignIwahori (Ring.inverse q) = plancherelTrivIwahori q := by
  obtain ⟨u, rfl⟩ := hq
  have h : ((1 : F) + ↑u⁻¹) * (1 + ↑u⁻¹ + (↑u⁻¹ : F) ^ 2)
      = (↑u⁻¹ : F) ^ 3 * ((1 + ↑u) * (1 + ↑u + (↑u : F) ^ 2)) := by
    linear_combination (-((↑u⁻¹ : F) ^ 2 * ↑u ^ 2 + ↑u⁻¹ * ↑u + 1)
      - 2 * ↑u⁻¹ * (↑u⁻¹ * ↑u + 1) - 2 * (↑u⁻¹ : F) ^ 2) * u.inv_mul
  rw [plancherelSignIwahori, plancherelTrivIwahori, Ring.inverse_unit, h, Ring.mul_inverse_rev,
    mul_left_comm, Ring.mul_inverse_cancel _ (u⁻¹.isUnit.pow 3), mul_one]

/-- At the classical symmetric-group specialization $q = 1$ (over any commutative ring), all four
sign-sector Plancherel weights coincide with $|S_3|^{-1} = 6^{-1}$. -/
theorem plancherelSign_candidates_at_one :
    plancherelSignIwahori (1 : F) = Ring.inverse 6 ∧
    plancherelSignQuadratic (1 : F) = Ring.inverse 6 ∧
    plancherelSignBalanced (1 : F) = Ring.inverse 6 ∧
    plancherelTrivIwahori (1 : F) = Ring.inverse 6 := by
  unfold plancherelSignIwahori plancherelSignQuadratic plancherelSignBalanced
    plancherelTrivIwahori qFact3
  norm_num [Ring.inverse_one]

end H3PlancherelCandidates

section BundledPropositionBridge

/-- Bundled constructive statement for `prop:proton-muon-stokes-ahat-and-factor-two`:
1. Step-carrier factorization $q\,(1 - q^{-1})^2 = q + q^{-1} - 2$ over any `[CommRing R]` and
   generic-offset proton–muon subtraction residual identity over any `[CommRing F]`.
2. All-orders formal series identity $(q(X)\,\hbar_q(X)^2)\,\widehat{A}(X)^2 = X^2$ in `PowerSeries ℚ`
   together with low-order Bernoulli coefficients $-(1/12), 1/240, -(1/6048)$.
3. Exact finite-graph site-versus-bond factor-$2$ handshaking $\sum_{u,v} w(u,v) = 2\sum_{u<v} w(u,v)$
   over any `[CommRing R]`.
4. Exact $H_3(q)$ Iwahori–Hecke Plancherel partition of unity and bar-inversion duality. -/
theorem proton_muon_stokes_ahat_and_factor_two_bridge
    {R : Type*} [CommRing R] (qU : Rˣ)
    {V : Type*} [Fintype V] [LinearOrder V] (w : V → V → R)
    (hloop : ∀ v : V, w v v = 0) (hsym : ∀ u v : V, w u v = w v u)
    {F : Type*} [CommRing F] {q v kSub mpRatio mmuExp kReq : F}
    (hq : IsUnit q) (h1 : IsUnit (1 + q)) (h2 : IsUnit (1 + q + q ^ 2))
    (hp : massProtonWithSub q v kSub = mpRatio)
    (hreq : 2 * mmuExp * fBor q - kReq = mpRatio)
    (hu : IsUnit (2 * mmuExp * fBor q)) :
    ((qU : R) * (hbarQUnit qU) ^ 2 = symmChordUnit qU ∧
      2 * (massMuon q v - mmuExp) * fBor q = kSub - kReq ∧
      (massMuon q v - mmuExp) * Ring.inverse mmuExp =
      (kSub - kReq) * Ring.inverse (2 * mmuExp * fBor q)) ∧
    ((qSeries * hbarQSeries ^ 2) * ahatSqSeries = PowerSeries.X ^ 2 ∧
      PowerSeries.coeff 2 ahatSqSeries = -(1 / 12) ∧
      PowerSeries.coeff 4 ahatSqSeries = 1 / 240 ∧
      PowerSeries.coeff 6 ahatSqSeries = -(1 / 6048)) ∧
    siteIncidentSum w = 2 * unorderedBondSum w ∧
    (plancherelTrivIwahori q + 2 * plancherelStdIwahori q + plancherelSignIwahori q = 1 ∧
      plancherelSignIwahori (Ring.inverse q) = plancherelTrivIwahori q) := by
  rcases coeff_ahatSqSeries_low with ⟨_, _, hc2, _, hc4, _, hc6⟩
  exact ⟨⟨q_mul_hbarQUnit_sq_eq_symmChordUnit qU,
      two_mul_muon_residual_mul_fBor_eq_kSub_sub_kReq hp hreq,
      muon_rel_error_eq_kSub_sub_kReq_div hp hreq hu⟩,
    ⟨q_mul_hbarQ_sq_mul_ahatSqSeries_eq_X_sq, hc2, hc4, hc6⟩,
    siteIncidentSum_eq_two_mul_unorderedBondSum w hloop hsym,
    ⟨h3_iwahori_plancherel_sum_eq_one h1 h2,
      plancherelSignIwahori_inv_eq_triv hq⟩⟩

end BundledPropositionBridge

end QOU.MassTheory.ProtonMuonCarrierAndFactorTwoBridge
