import MathlibExt.Electrical.KronSchur
import MathlibExt.Electrical.LadderContinuedFraction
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

**K4 (a critical planar graph that realises the chain).** The `(n+4) × 3` box of the square grid
with Kenyon's critical weights `cot θ` (horizontal) and `tan θ` (vertical), every vertex off the
middle row grounded: its Dirichlet Laplacian on the middle row, times `tan θ`, is `T` exactly when
`2 tan² θ = [2] − 2` (`strip_dirichlet_eq_ladder`). Every kept vertex is a critical interior
vertex (`strip_angle_sum`) and no vertex is eliminated. The mass `m²` is the transverse Dirichlet
coupling `2 tan² θ` (K2). The angle has `cos² θ = 2/[2] = sech(ln q)` (`cos_sq_stripAngle` in
`KenyonChainKronReal.lean`).

The identities of K3 are over a commutative ring; K1, K2 and K4 are about networks with nonnegative
conductances, over a strict ordered commutative ring.
-/

set_option linter.unusedSectionVars false

namespace QOU.MassTheory.MTower.KenyonChainKron

open Finset MathlibExt.Electrical MathlibExt.Electrical.Ladder

/-! ### K1, K2 — row sums of network Laplacians -/

section Network

variable {V : Type*} [Fintype V] [DecidableEq V]
variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The Dirichlet Laplacian matrix entry of a network over any ordered commutative ring:
degree on the diagonal minus conductance (identical to `Network.lapM` over a field). -/
def lapEntry (N : Network V K) (x y : V) : K :=
  (if x = y then ∑ z, N.c x z else 0) - N.c x y

/-- Every network Laplacian has zero row sums. -/
theorem lapM_row_sum (N : Network V K) (x : V) : ∑ y, lapEntry N x y = 0 := by
  simp [lapEntry, sum_sub_distrib]

/-- The row sum over a vertex set `S` is the conductance to its complement. -/
theorem lapM_partial_row_sum (N : Network V K) (S : Finset V) {a : V} (ha : a ∈ S) :
    ∑ y ∈ S, lapEntry N a y = ∑ z ∈ Sᶜ, N.c a z := by
  have hsplit : ∑ z, N.c a z = ∑ z ∈ S, N.c a z + ∑ z ∈ Sᶜ, N.c a z :=
    (sum_add_sum_compl S _).symm
  simp only [lapEntry, sum_sub_distrib, sum_ite_eq, ha, if_true]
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
    ladder d n ≠ lapEntry N := by
  intro h
  have := ladder_row_zero_sum d n
  rw [h, lapM_row_sum] at this
  exact hd (by linear_combination -this)

/-- For a positive unit `q > 0`, `[2] = q + q⁻¹ ≠ 1` (indeed `q + q⁻¹ ≥ 2`). -/
theorem two_ne_one_of_pos (q : K) (hq : 0 < q) (huq : IsUnit q) : q + Ring.inverse q ≠ 1 := by
  intro h
  have hmul : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q huq
  have hqi : 0 < Ring.inverse q := (pos_iff_pos_of_mul_pos (by rw [hmul]; exact one_pos)).mp hq
  nlinarith [sq_nonneg (q - Ring.inverse q)]

/-- **K1 for the colour ladder.** For a positive unit `q > 0` the unknot ladder
(diagonal `[2] = q + q⁻¹`) is not the Laplacian of any network on its sites. -/
theorem colour_ladder_ne_lapM (q : K) (hq : 0 < q) (huq : IsUnit q) (n : ℕ)
    (N : Network (Fin (n + 2)) K) :
    ladder (q + Ring.inverse q) n ≠ lapEntry N :=
  ladder_ne_lapM _ (two_ne_one_of_pos q hq huq) n N

end Network

/-! ### K3 — the strip identities -/

section Ring

variable {K : Type*} [CommRing K]

/-- `[k + j]` with `qᵏ` pulled out: `[k + j] = (qᵏ qʲ − q⁻ᵏ q⁻ʲ)(q − q⁻¹)⁻¹`. -/
theorem qIntBal_add (q : K) (k j : ℕ) :
    qIntBal q (k + j) = (q ^ k * q ^ j - Ring.inverse q ^ k * Ring.inverse q ^ j)
      * Ring.inverse (q - Ring.inverse q) := by
  rw [qIntBal, pow_add, pow_add]

/-- `[k+2][k+3] − [k][k+1] = [2][2k+3]`: the flat-strip test fails by a definite amount. -/
theorem flat_strip_gap (q : K) (hq : IsUnit q) (k : ℕ) :
    qIntBal q (k + 2) * qIntBal q (k + 3) - qIntBal q k * qIntBal q (k + 1) =
      qIntBal q 2 * qIntBal q (2 * k + 3) := by
  have h := Ring.mul_inverse_cancel q hq
  have hp : q ^ k * Ring.inverse q ^ k = 1 := by rw [← mul_pow, h, one_pow]
  have e3 : 2 * k + 3 = k + (k + 3) := by ring
  rw [e3, qIntBal_add q k (k + 3), qIntBal_add q k 1, qIntBal_add q k 2, qIntBal_add q k 3,
    pow_add q k 3, pow_add (Ring.inverse q) k 3]
  unfold qIntBal
  generalize Ring.inverse (q - Ring.inverse q) = j
  generalize Ring.inverse q ^ k = Y at hp ⊢
  generalize q ^ k = X at hp ⊢
  generalize Ring.inverse q = s at h ⊢
  grind

/-- `[k+1][k+2] − [k][k+3] = [2]`: the step angle strictly decreases. -/
theorem step_decrease_gap (q : K) (hq : IsUnit q) (hq1 : IsUnit (q - Ring.inverse q)) (k : ℕ) :
    qIntBal q (k + 1) * qIntBal q (k + 2) - qIntBal q k * qIntBal q (k + 3) = qIntBal q 2 := by
  have h := Ring.mul_inverse_cancel q hq
  have hj := Ring.mul_inverse_cancel _ hq1
  have hp : q ^ k * Ring.inverse q ^ k = 1 := by rw [← mul_pow, h, one_pow]
  rw [qIntBal_two q hq1, qIntBal_add q k 1, qIntBal_add q k 2, qIntBal_add q k 3]
  unfold qIntBal
  generalize Ring.inverse (q - Ring.inverse q) = j at hj ⊢
  generalize Ring.inverse q ^ k = Y at hp ⊢
  generalize q ^ k = X at hp ⊢
  generalize Ring.inverse q = s at h hj ⊢
  grind

/-- `[k+2] − q²[k] = [2] q⁻ᵏ`: the step tangent tends to `q`. No
hypothesis on `q` is needed. -/
theorem step_limit_gap (q : K) (k : ℕ) :
    qIntBal q (k + 2) - q ^ 2 * qIntBal q k = qIntBal q 2 * Ring.inverse q ^ k := by
  rw [qIntBal_add q k 2]
  unfold qIntBal
  ring

/-- `1 + [k+2]/[k] = [2][k+1]/[k]`: with `cos² α_k = [k]/([2][k+1])` the step tangent is
`tan² α_k = 1/cos² α_k − 1 = [k+2]/[k]`. -/
theorem one_add_tan_sq_step (q : K) (hq : IsUnit q) (k : ℕ) (hk : IsUnit (qIntBal q k)) :
    1 + qIntBal q (k + 2) * Ring.inverse (qIntBal q k)
      = (q + Ring.inverse q) * qIntBal q (k + 1) * Ring.inverse (qIntBal q k) := by
  linear_combination Ring.inverse (qIntBal q k) * qIntBal_three_term q hq k
    - Ring.mul_inverse_cancel _ hk

end Ring

/-! ### K4 — the critical rectangular strip realises the chain

The box `V = Fin (n+4) × Fin 3` (columns × rows) of the square grid, with conductance `a` on
horizontal edges and `b` on vertical ones. Every vertex off the middle row, and the two end
columns, is grounded; the kept vertices are the middle-row sites `(k+1, 1)`, `k : Fin (n+2)`.
With Kenyon's critical weights `a = cot θ`, `b = tan θ` (the rectangular isoradial embedding of
`ℤ²`, rhombus angles `π − 2θ` and `2θ`, summing to `2π` at every vertex: `strip_angle_sum`), the
Dirichlet Laplacian on the kept row is `tan θ⁻¹ · T` exactly when `2 tan² θ = [2] − 2`
(`strip_dirichlet_eq_ladder`). No vertex is eliminated, and every kept vertex is a critical
interior vertex. -/

section Strip

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Square-grid conductances on the `(n+4) × 3` box. -/
def stripC (n : ℕ) (a b : K) (x y : Fin (n + 4) × Fin 3) : K :=
  if x.2 = y.2 ∧ ((x.1 : ℕ) + 1 = y.1 ∨ (y.1 : ℕ) + 1 = x.1) then a
  else if x.1 = y.1 ∧ ((x.2 : ℕ) + 1 = y.2 ∨ (y.2 : ℕ) + 1 = x.2) then b else 0

/-- The square-grid box as a network (`a, b ≥ 0`). -/
def strip (n : ℕ) (a b : K) (ha : 0 ≤ a) (hb : 0 ≤ b) : Network (Fin (n + 4) × Fin 3) K where
  c := stripC n a b
  symm x y := by
    have e1 : (x.2 = y.2 ∧ ((x.1 : ℕ) + 1 = y.1 ∨ (y.1 : ℕ) + 1 = x.1)) ↔
        (y.2 = x.2 ∧ ((y.1 : ℕ) + 1 = x.1 ∨ (x.1 : ℕ) + 1 = y.1)) :=
      ⟨fun h => ⟨h.1.symm, h.2.symm⟩, fun h => ⟨h.1.symm, h.2.symm⟩⟩
    have e2 : (x.1 = y.1 ∧ ((x.2 : ℕ) + 1 = y.2 ∨ (y.2 : ℕ) + 1 = x.2)) ↔
        (y.1 = x.1 ∧ ((y.2 : ℕ) + 1 = x.2 ∨ (x.2 : ℕ) + 1 = y.2)) :=
      ⟨fun h => ⟨h.1.symm, h.2.symm⟩, fun h => ⟨h.1.symm, h.2.symm⟩⟩
    unfold stripC
    rw [if_congr e1 rfl rfl, if_congr e2 rfl rfl]
  nonneg x y := by unfold stripC; split_ifs <;> first | assumption | exact le_rfl

/-- The kept site `k` of the chain is the middle-row vertex `(k+1, 1)`. -/
def keep (n : ℕ) (k : Fin (n + 2)) : Fin (n + 4) × Fin 3 := (⟨k + 1, by omega⟩, 1)

/-- Conductances from a kept vertex, as four point masses. -/
theorem stripC_keep (n : ℕ) (a b : K) (k : Fin (n + 2)) (z : Fin (n + 4) × Fin 3) :
    stripC n a b (keep n k) z =
      (if z = (⟨k, by omega⟩, 1) then a else 0) + (if z = (⟨k + 2, by omega⟩, 1) then a else 0) +
      (if z = (⟨k + 1, by omega⟩, 0) then b else 0) +
      (if z = (⟨k + 1, by omega⟩, 2) then b else 0) := by
  obtain ⟨⟨i, hi⟩, ⟨r, hr⟩⟩ := z
  obtain ⟨k, hk⟩ := k
  simp only [stripC, keep, Prod.mk.injEq, Fin.ext_iff, Fin.val_one]
  have h1 : ((1 : Fin 3) : ℕ) = 1 := rfl
  have h0 : ((0 : Fin 3) : ℕ) = 0 := rfl
  have h2 : ((2 : Fin 3) : ℕ) = 2 := rfl
  simp only [h0, h2]
  by_cases e1 : 1 = r ∧ (k + 1 + 1 = i ∨ i + 1 = k + 1)
  · rw [if_pos e1]
    rcases e1 with ⟨rfl, e | e⟩
    · have : i ≠ k := by omega
      simp [e.symm]
      intro h; exact absurd h (by omega)
    · have : i ≠ k + 2 := by omega
      simp [show i = k by omega]
  · rw [if_neg e1]
    by_cases e2 : k + 1 = i ∧ (1 + 1 = r ∨ r + 1 = 1)
    · rw [if_pos e2]
      rcases e2 with ⟨rfl, e | e⟩
      · simp [← e]
      · simp [show r = 0 by omega]
    · rw [if_neg e2]
      rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]
      ring

theorem stripC_sum_keep (n : ℕ) (a b : K) (k : Fin (n + 2)) :
    ∑ z, stripC n a b (keep n k) z = 2 * a + 2 * b := by
  simp only [stripC_keep, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  ring

theorem stripC_keep_keep (n : ℕ) (a b : K) (k l : Fin (n + 2)) :
    stripC n a b (keep n k) (keep n l) =
      if (k : ℕ) + 1 = l ∨ (l : ℕ) + 1 = k then a else 0 := by
  obtain ⟨k, hk⟩ := k
  obtain ⟨l, hl⟩ := l
  simp only [stripC, keep, Fin.ext_iff, true_and]
  have : ¬ ((k + 1 = l + 1) ∧ (((1 : Fin 3) : ℕ) + 1 = (1 : Fin 3) ∨
      ((1 : Fin 3) : ℕ) + 1 = (1 : Fin 3))) := by
    rintro ⟨-, h | h⟩ <;> exact absurd h (by decide)
  by_cases e : k + 1 + 1 = l + 1 ∨ l + 1 + 1 = k + 1
  · rw [if_pos e, if_pos (by omega)]
  · rw [if_neg e, if_neg this, if_neg (by omega)]

/-- **K4.** The Dirichlet Laplacian of the square-grid box on its middle row, scaled by `t`,
is the ladder with diagonal `t (2a + 2b)` and coupling `t a`. With `a = t⁻¹`, `b = t` and
`2t² = [2] − 2` it is the colour ladder `T` (diagonal `[2] = q + q⁻¹`, off-diagonal `−1`). -/
theorem strip_dirichlet_eq_ladder (n : ℕ) (q t : K) (ht : 0 < t) (hut : IsUnit t)
    (hmass : 2 * t ^ 2 = q + Ring.inverse q - 2) (k l : Fin (n + 2)) :
    t * lapEntry (strip n (Ring.inverse t) t
        ((pos_iff_pos_of_mul_pos (by rw [Ring.mul_inverse_cancel t hut]; exact one_pos)).mp ht).le
        ht.le) (keep n k) (keep n l) =
      ladder (q + Ring.inverse q) n k l := by
  have ht0 : t * Ring.inverse t = 1 := Ring.mul_inverse_cancel t hut
  simp only [lapEntry, strip, stripC_sum_keep, stripC_keep_keep, ladder]
  by_cases hkl : k = l
  · subst hkl
    simp only [if_true]
    rw [if_neg (by omega)]
    linear_combination hmass + 2 * ht0
  · have hne : keep n k ≠ keep n l := by
      intro h; apply hkl; ext
      have := congrArg (fun x => (x.1 : ℕ)) h
      simp [keep] at this; exact this
    rw [if_neg hne, if_neg hkl]
    split_ifs <;> first | ring1 | (linear_combination (norm := ring1) (-1) * ht0)

/-- Kenyon's criticality at a middle-row vertex: two horizontal rhombi of angle `π − 2θ` and two
vertical rhombi of angle `2θ` fill `2π`. -/
theorem strip_angle_sum (θ p : K) : 2 * (p - 2 * θ) + 2 * (2 * θ) = 2 * p := by ring

end Strip

end QOU.MassTheory.MTower.KenyonChainKron
