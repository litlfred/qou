import MathlibExt.Electrical.KronSchur
import MathlibExt.Electrical.LadderContinuedFraction
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Is the colour ladder a Kron reduction? — the generic layer

Bean `qou-mx0b`; block `prop:colour-ladder-massive-kenyon-chain` (PR #10536), whose open
sentence is "whether the chain is the Kron reduction of a critical (massless) isoradial planar
graph". Pre-registration `computations/probes/mtower/mx0b/preregistration.md`.

**K1 (no ungrounded reduction).** The Laplacian matrix of every network has zero row sums
(`lapM_row_sum`). Kron reduction (`Network.kron`) returns a network, so its Laplacian has zero row
sums too. The ladder `T` (diagonal `[2]`, off-diagonal `−1`) has first-row sum `[2] − 1`
(`ladder_row_zero_sum`), which is nonzero whenever `[2] ≠ 1`. So `T` is not the Laplacian of any
network, Kron-reduced or not (`ladder_ne_lapM`): a massless network with no Dirichlet vertex never
reduces to the chain.

**K2 (the mass is the ground coupling).** For any vertex set `S` and `a ∈ S`, the row sum of the
Laplacian over `S` is the conductance from `a` to the complement: `Σ_{y∈S} L(a,y) = Σ_{z∉S} c(a,z)`
(`lapM_partial_row_sum`). Applied to the Kron reduction onto `S ∪ B` with `B` grounded, the mass at
`a` is the reduced conductance from `a` to the ground `B`. The mass is supplied by the Dirichlet
boundary; a critical interior does not generate it.

**K3 (the strip identities).** With `[n]` the corpus `qIntBal`, the step angle has
`tan² α_k = [k+2]/[k]` (from `cos² α_k = [k]/([2][k+1])`, `one_add_tan_sq_step`), and
  `[k+2][k+3] − [k][k+1] = [2][2k+3]`   (`flat_strip_gap`),
  `[k+1][k+2] − [k][k+3] = [2]`         (`step_decrease_gap`),
  `[k+2] − q²[k] = [2] q⁻ᵏ`             (`step_limit_gap`).
So `tan² α_k tan² α_{k+1} − 1 = [2][2k+3]/([k][k+1])`: F3c's flat-strip test
`tan α_{k−1} tan α_k = 1` fails by an exact, sign-definite amount. The real (`q > 1`) consequences
are in `KenyonChainKronReal.lean` (§7c split).

No `sorry`, no axiom.
-/

set_option linter.unusedSectionVars false

namespace QOU.MassTheory.MTower.KenyonChainKron

open Finset MathlibExt.Electrical MathlibExt.Electrical.Ladder

/-! ### K1, K2 — row sums of network Laplacians -/

section Network

variable {V : Type*} [Fintype V] [DecidableEq V]
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Every network Laplacian has zero row sums. -/
theorem lapM_row_sum (N : Network V K) (x : V) : ∑ y, N.lapM x y = 0 := by
  simp [Network.lapM, sum_sub_distrib]

/-- The row sum over a vertex set `S` is the conductance to its complement. -/
theorem lapM_partial_row_sum (N : Network V K) (S : Finset V) {a : V} (ha : a ∈ S) :
    ∑ y ∈ S, N.lapM a y = ∑ z ∈ Sᶜ, N.c a z := by
  have hsplit : ∑ z, N.c a z = ∑ z ∈ S, N.c a z + ∑ z ∈ Sᶜ, N.c a z :=
    (sum_add_sum_compl S _).symm
  simp only [Network.lapM, sum_sub_distrib, sum_ite_eq, ha, if_true]
  rw [hsplit]; ring

/-- The `n + 2`-site ladder: diagonal `d`, off-diagonal `−1` between neighbours. -/
def ladder (d : K) (n : ℕ) (i j : Fin (n + 2)) : K :=
  if i = j then d else if (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i then -1 else 0

/-- The first row of the ladder sums to `d − 1`. -/
theorem ladder_row_zero_sum (d : K) (n : ℕ) : ∑ j, ladder d n 0 j = d - 1 := by
  rw [Fin.sum_univ_succ, Fin.sum_univ_succ]
  have h0 : ∀ i : Fin n, ladder d n 0 i.succ.succ = 0 := by
    intro i
    have hv : ((i.succ.succ : Fin (n + 2)) : ℕ) = (i : ℕ) + 2 := by simp
    have h0v : ((0 : Fin (n + 2)) : ℕ) = 0 := rfl
    unfold ladder
    rw [if_neg (by intro h; have := congrArg Fin.val h; omega),
      if_neg (by rw [hv, h0v]; omega)]
  simp only [h0, sum_const_zero, add_zero]
  simp [ladder]
  ring

/-- **K1.** If the ladder's diagonal is not `1`, it is not the Laplacian of any network; in
particular it is not the Kron reduction of any network without a Dirichlet vertex. -/
theorem ladder_ne_lapM (d : K) (hd : d ≠ 1) (n : ℕ) (N : Network (Fin (n + 2)) K) :
    ladder d n ≠ N.lapM := by
  intro h
  have := ladder_row_zero_sum d n
  rw [h, lapM_row_sum] at this
  exact hd (by linear_combination -this)

/-- For `q > 0`, `[2] = q + q⁻¹ ≠ 1` (indeed `q + q⁻¹ ≥ 2`). -/
theorem two_ne_one_of_pos (q : K) (hq : 0 < q) : q + q⁻¹ ≠ 1 := by
  intro h
  have hqi : 0 < q⁻¹ := inv_pos.mpr hq
  have hmul : q * q⁻¹ = 1 := mul_inv_cancel₀ hq.ne'
  nlinarith [sq_nonneg (q - q⁻¹)]

/-- **K1 for the colour ladder.** For `q > 0` the unknot ladder (diagonal `[2] = q + q⁻¹`) is not
the Laplacian of any network on its sites. -/
theorem colour_ladder_ne_lapM (q : K) (hq : 0 < q) (n : ℕ) (N : Network (Fin (n + 2)) K) :
    ladder (q + q⁻¹) n ≠ N.lapM :=
  ladder_ne_lapM _ (two_ne_one_of_pos q hq) n N

end Network

/-! ### K3 — the strip identities -/

section Field

variable {K : Type*} [Field K]

/-- `[k + j]` with `X = qᵏ` pulled out: `[k + j] = (X qʲ − X⁻¹ q⁻ʲ)/(q − q⁻¹)`. -/
theorem qIntBal_add (q : K) (k j : ℕ) :
    qIntBal q (k + j) = (q ^ k * q ^ j - (q ^ k)⁻¹ * (q ^ j)⁻¹) / (q - q⁻¹) := by
  unfold qIntBal
  rw [pow_add, pow_add, inv_pow, inv_pow]

/-- `[k+2][k+3] − [k][k+1] = [2][2k+3]`: the flat-strip test fails by a definite amount. -/
theorem flat_strip_gap (q : K) (hq : q ≠ 0) (k : ℕ) :
    qIntBal q (k + 2) * qIntBal q (k + 3) - qIntBal q k * qIntBal q (k + 1) =
      qIntBal q 2 * qIntBal q (2 * k + 3) := by
  have e0 : qIntBal q k = qIntBal q (k + 0) := rfl
  have e2 : qIntBal q 2 = qIntBal q (0 + 2) := rfl
  have e3 : 2 * k + 3 = k + (k + 3) := by ring
  rw [e0, e2, e3, qIntBal_add q k (k + 3), qIntBal_add q k 0, qIntBal_add q k 1,
    qIntBal_add q k 2, qIntBal_add q k 3, qIntBal_add q 0 2, pow_add]
  have hX : q ^ k ≠ 0 := pow_ne_zero _ hq
  generalize q ^ k = X at hX ⊢
  field_simp
  ring

/-- `[k+1][k+2] − [k][k+3] = [2]`: the step angle strictly decreases. -/
theorem step_decrease_gap (q : K) (hq : q ≠ 0) (hq1 : q - q⁻¹ ≠ 0) (k : ℕ) :
    qIntBal q (k + 1) * qIntBal q (k + 2) - qIntBal q k * qIntBal q (k + 3) = qIntBal q 2 := by
  have e0 : qIntBal q k = qIntBal q (k + 0) := rfl
  rw [e0, qIntBal_add q k 0, qIntBal_add q k 1, qIntBal_add q k 2, qIntBal_add q k 3]
  have e2 : qIntBal q 2 = qIntBal q (0 + 2) := rfl
  rw [e2, qIntBal_add q 0 2]
  have h2 : q ^ 2 - 1 ≠ 0 := by
    intro h; apply hq1
    rw [show q - q⁻¹ = (q ^ 2 - 1) / q by field_simp, h, zero_div]
  have hX : q ^ k ≠ 0 := pow_ne_zero _ hq
  generalize q ^ k = X at hX ⊢
  field_simp
  ring

/-- `[k+2] − q²[k] = [2] q⁻ᵏ`: the step tangent tends to `q`. -/
theorem step_limit_gap (q : K) (hq : q ≠ 0) (k : ℕ) :
    qIntBal q (k + 2) - q ^ 2 * qIntBal q k = qIntBal q 2 * (q ^ k)⁻¹ := by
  have e0 : qIntBal q k = qIntBal q (k + 0) := rfl
  have e2 : qIntBal q 2 = qIntBal q (0 + 2) := rfl
  rw [e0, e2, qIntBal_add q k 0, qIntBal_add q k 2, qIntBal_add q 0 2]
  have hX : q ^ k ≠ 0 := pow_ne_zero _ hq
  generalize q ^ k = X at hX ⊢
  field_simp
  ring

/-- `1 + [k+2]/[k] = [2][k+1]/[k]`: with `cos² α_k = [k]/([2][k+1])` the step tangent is
`tan² α_k = 1/cos² α_k − 1 = [k+2]/[k]`. -/
theorem one_add_tan_sq_step (q : K) (hq : q ≠ 0) (hq1 : q - q⁻¹ ≠ 0) (k : ℕ)
    (hk : qIntBal q k ≠ 0) :
    1 + qIntBal q (k + 2) / qIntBal q k = (q + q⁻¹) * qIntBal q (k + 1) / qIntBal q k := by
  have t := qIntBal_three_term q hq hq1 k
  rw [t]; field_simp; ring

end Field

end QOU.MassTheory.MTower.KenyonChainKron
