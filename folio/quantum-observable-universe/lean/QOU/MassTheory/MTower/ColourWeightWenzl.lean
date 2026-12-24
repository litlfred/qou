import QOU.MassTheory.MTower.ColourWeightFromTrace
import HeckeTemperleyLieb.OcneanuWeightBranching

/-!
# The cable projector's trace is the Wenzl weight of the one-row shape

Pure algebra over a commutative ring; no measured value. Owner, 2026-12-07: card "Bridge plus
mixed shapes"; "next". Closes the "not done" item of
`docs/audits/2026-12-07-colour-weight-from-trace.md`: the rewrite of the hook-content product of
`ColourWeightFromTrace.tr_sym_hook_content` to the corpus principal specialisation
`WenzlWeightVanishing.schurPrincipal` (Wenzl's weights, `Q = q²`, level `N`).

* `schurPrincipal_row`: for the one-row diagram `(n)`,
  `s_{(n)}(1, Q, …, Q^{N−1}) · Π_{j<n}(1 − Q^{j+1}) = Π_{j<n}(1 − Q^{N+j})`.
* `one_sub_qsq_pow`: `1 − q^{2m} = −q^m (q − q̄) [m]`.
* **`tr_sym_eq_schurPrincipal`**: at the `sl_N` parameter `[N] z = q^N`,
  `q^{(k+1)(N−1)} [N]^{k+1} tr(Sym_k) = s_{(k+1)}(1, q², …, q^{2(N−1)}) · c_k`.
  Since `levelBracket N (q²) = q^{N−1}[N]`, this says `tr(Sym_k / c_k) = wenzlWeight N (q²) (k+1)`:
  the Markov trace of the normalised colour cable is Wenzl's weight of the one-row shape. By
  `JimboGL.jimboTrace_eq_wenzl` that weight is the one the Jimbo trace on `(ℂ^N)^{⊗(k+1)}` gives
  the multiplicity space of `Sym^{k+1}`, so the colour weight is a character ratio.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.ColourWeightWenzl

open Finset QOU.QBeta.WenzlWeight QOU.SchurWeyl QOU.MassTheory.MTower.CableSymmetriser
  QOU.MassTheory.MTower.ColourWeightFromTrace QOU.MathlibExt.OcneanuTrace
  QOU.MathlibExt.HeckeSandwichReduces

variable {R : Type*} [CommRing R]

/-- The one-row diagram `(n)`. -/
abbrev rowDiagram (n : ℕ) : YoungDiagram := twoRow n 0 (Nat.zero_le n)

/-- **The one-row principal specialisation**, division-free. -/
theorem schurPrincipal_row (Q : R) (hgen : ∀ i : ℕ, 0 < i → IsUnit (1 - Q ^ i)) (N n : ℕ) :
    QOU.QBeta.WenzlWeight.schurPrincipal N Q (rowDiagram n) * ∏ j ∈ range n, (1 - Q ^ (j + 1))
      = ∏ j ∈ range n, (1 - Q ^ (N + j)) := by
  have hdisj : Disjoint ((range n).image (fun j => ((0:ℕ), j)))
      ((range 0).image (fun j => ((1:ℕ), j))) := by simp
  rw [QOU.QBeta.WenzlWeight.schurPrincipal, nPart, nPart_twoRow, cells_twoRow, Finset.prod_union hdisj,
    Finset.prod_image (by intro a _ b _ hab; simpa using hab), range_zero, image_empty,
    prod_empty, mul_one, pow_zero, one_mul]
  have e0 : ∀ j ∈ range n,
      (1 - QOU.QInteger.ringZpow Q ((N : ℤ) + content (0, j)))
          * Ring.inverse (1 - Q ^ hook (rowDiagram n) (0, j))
        = (1 - Q ^ (N + j)) * Ring.inverse (1 - Q ^ (n - j)) := by
    intro j hj
    rw [hook_twoRow_row0 _ (mem_range.mp hj), if_neg (by omega)]
    have : (N : ℤ) + content (0, j) = ((N + j : ℕ) : ℤ) := by unfold content; push_cast; ring
    rw [this, QOU.QInteger.ringZpow_natCast]
  rw [prod_congr rfl e0, prod_mul_distrib, ← QOU.QInteger.inverse_prod]
  have hrefl : ∏ j ∈ range n, (1 - Q ^ (n - j)) = ∏ j ∈ range n, (1 - Q ^ (j + 1)) := by
    rw [← prod_range_reflect (fun x => 1 - Q ^ (x + 1)) n]
    exact prod_congr rfl fun x hx => by
      have := mem_range.mp hx; rw [show n - 1 - x + 1 = n - x by omega]
  have hAu : IsUnit (∏ j ∈ range n, (1 - Q ^ (j + 1))) :=
    IsUnit.prod_iff.mpr fun i _ => hgen _ (by omega)
  rw [hrefl, mul_assoc, Ring.inverse_mul_cancel _ hAu, mul_one]

/-- `(q − q̄)[m] = q^m − q̄^m`. -/
theorem sub_mul_qint (q qi : R) : ∀ m, (q - qi) * qint q qi m = q ^ m - qi ^ m
  | 0 => by simp [qint]
  | m + 1 => by
    rw [qint_succ, mul_add, ← mul_assoc, mul_comm (q - qi) qi, mul_assoc, sub_mul_qint q qi m]
    ring

/-- `1 − q^{2m} = −q^m (q − q̄) [m]`. -/
theorem one_sub_qsq_pow (q qi : R) (hqq : q * qi = 1) (m : ℕ) :
    1 - (q ^ 2) ^ m = -q ^ m * (q - qi) * qint q qi m := by
  have h1 : q ^ m * qi ^ m = 1 := by rw [← mul_pow, hqq, one_pow]
  rw [mul_assoc, sub_mul_qint]
  linear_combination -h1

variable {A : Type*} [Ring A] [Algebra R A] {T : MarkovTrace R A}

/-- **The colour cable's trace is the Wenzl weight of the one-row shape.** -/
theorem tr_sym_eq_schurPrincipal [BraidedTower T] (q qi h : R) (hqq : q * qi = 1)
    (hgen : ∀ i : ℕ, 0 < i → IsUnit (1 - (q ^ 2) ^ i))
    (hq : ∀ m, T.g m * T.g m = h • T.g m + 1) (hqh : q * h + 1 = q * q) (N : ℕ) (hN : 1 ≤ N)
    (hz : qint q qi N * T.z = q ^ N) (b k : ℕ) :
    q ^ ((k + 1) * (N - 1)) * qint q qi N ^ (k + 1) * T.tr (Sym T q b k)
      = QOU.QBeta.WenzlWeight.schurPrincipal N (q ^ 2) (rowDiagram (k + 1)) * symScalar q k := by
  have hAu : IsUnit (∏ j ∈ range (k + 1), (1 - (q ^ 2) ^ (j + 1))) :=
    IsUnit.prod_iff.mpr fun i _ => hgen _ (by omega)
  refine (hAu.mul_left_inj).mp ?_
  have hHC := tr_sym_hook_content q qi h hqq hq hqh N hz b k
  have hrow := schurPrincipal_row (q ^ 2) hgen N (k + 1)
  have hA : ∏ j ∈ range (k + 1), (1 - (q ^ 2) ^ (j + 1))
      = (∏ j ∈ range (k + 1), (-q ^ (j + 1) * (q - qi))) *
          ∏ j ∈ range (k + 1), qint q qi (j + 1) := by
    rw [← prod_mul_distrib]
    exact prod_congr rfl fun j _ => one_sub_qsq_pow q qi hqq (j + 1)
  have hB : ∏ j ∈ range (k + 1), (1 - (q ^ 2) ^ (N + j))
      = (∏ j ∈ range (k + 1), (-q ^ (N + j) * (q - qi))) *
          ∏ j ∈ range (k + 1), qint q qi (N + j) := by
    rw [← prod_mul_distrib]
    exact prod_congr rfl fun j _ => one_sub_qsq_pow q qi hqq (N + j)
  have hP : q ^ ((k + 1) * (N - 1)) * ∏ j ∈ range (k + 1), (-q ^ (j + 1) * (q - qi))
      = ∏ j ∈ range (k + 1), (-q ^ (N + j) * (q - qi)) := by
    rw [mul_comm (k + 1), pow_mul, ← card_range (k + 1), ← prod_const, card_range,
      ← prod_mul_distrib]
    exact prod_congr rfl fun j _ => by
      rw [show N + j = (N - 1) + (j + 1) by omega, pow_add]; ring
  rw [mul_assoc (QOU.QBeta.WenzlWeight.schurPrincipal N (q ^ 2) (rowDiagram (k + 1))), mul_comm (symScalar q k),
    ← mul_assoc, hrow, hB, hA]
  linear_combination
    (q ^ ((k + 1) * (N - 1)) * ∏ j ∈ range (k + 1), (-q ^ (j + 1) * (q - qi))) * hHC
      + symScalar q k * (∏ j ∈ range (k + 1), qint q qi (N + j)) * hP

end QOU.MassTheory.MTower.ColourWeightWenzl
