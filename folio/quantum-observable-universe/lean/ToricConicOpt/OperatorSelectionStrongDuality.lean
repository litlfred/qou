import MathlibExt.FinitelyGeneratedConeClosed
import ToricConicOpt.LpDualityHypothesisClass

/-!
# Every feasible, bounded operator-selection LP has an optimal pair with zero gap

`HasFiniteLPDuality lp` asks for a primal-feasible point and a dual-feasible point of an
`OperatorSelectionLP` whose objectives agree. This file constructs the pair for every feasible
`lp` whose objective is bounded below, so the hypothesis of the consumers of the class is met
exactly when the linear program has an optimum.

## The argument

1. `farkas_inequality_fintype` restates `FinitelyGeneratedConeClosed.farkas_inequality` for
   arbitrary finite index types: a system `B u ≤ d` without a solution has a non-negative
   certificate `z` with `zᵀB = 0` and `zᵀd < 0`.
2. `exists_optimal_pair` applies it to one system in the unknowns `(x, l)`: `Ax = a`, `x ≥ 0`,
   `lᵀA ≤ c` and `cᵀx ≤ aᵀl`. A solution is an optimal pair. A certificate would contradict
   feasibility or the lower bound, so there is a solution. No minimum has to be shown to be
   attained first.
3. `OperatorSelectionLP.exists_optimal_pair` brings the operator-selection LP to standard form
   by the shift `z = x + M` and the slack `s = Gx`, and reads the dual point back.

The converse is `OperatorSelectionLP.feasible_and_bounded`: a certified pair forces
feasibility and boundedness, by weak duality. So the class is inhabited exactly when the
primal is feasible and bounded below (`nonempty_hasFiniteLPDuality_iff`).

For this LP the lower bound is automatic: `x ≥ -M` and `Σ x = n_target` put the feasible set
in a box (`abs_le_of_primalFeasible`), so the objective is bounded below
(`primalObj_bounded_below`) and the class is inhabited exactly when the primal is feasible
(`nonempty_hasFiniteLPDuality_iff_feasible`).

Reference: A. Schrijver, *Theory of Linear and Integer Programming*, Wiley 1986, §7.4.
-/

set_option autoImplicit false

namespace QOU.Optimization

/-- Farkas' lemma for `B u ≤ d` over arbitrary finite index types. -/
theorem farkas_inequality_fintype {κ ι : Type*} [Fintype κ] [Fintype ι]
    (B : κ → ι → ℝ) (d : κ → ℝ) (h : ¬ ∃ u : ι → ℝ, ∀ q, ∑ j, B q j * u j ≤ d q) :
    ∃ z : κ → ℝ, (∀ q, 0 ≤ z q) ∧ (∀ j, ∑ q, z q * B q j = 0) ∧ ∑ q, z q * d q < 0 := by
  let e := Fintype.equivFin κ
  let f := Fintype.equivFin ι
  obtain ⟨z, hz, hB, hd⟩ := FinitelyGeneratedConeClosed.farkas_inequality
    (fun q j => B (e.symm q) (f.symm j)) (WithLp.toLp 2 fun q => d (e.symm q)) (by
      rintro ⟨u, hu⟩
      refine h ⟨fun j => u (f j), fun q => ?_⟩
      have := hu (e q)
      rw [← Equiv.sum_comp f] at this
      simpa using this)
  refine ⟨fun q => z (e q), fun q => hz _, fun j => ?_, ?_⟩
  · have := hB (f j)
    rw [← Equiv.sum_comp e] at this
    simpa using this
  · rw [← Equiv.sum_comp e] at hd
    simpa using hd

/-- **Strong duality with attainment, any finite index types.** If `Ax = a, x ≥ 0` has a
solution and `cᵀx` is bounded below on its solutions, there are a solution `x` and a vector `l`
with `lᵀA ≤ c` and `aᵀl = cᵀx`. -/
theorem exists_optimal_pair {κ ι : Type*} [Fintype κ] [Fintype ι] [DecidableEq ι]
    (A : κ → ι → ℝ) (a : κ → ℝ) (c : ι → ℝ)
    (hpf : ∃ x : ι → ℝ, (∀ i, ∑ j, A i j * x j = a i) ∧ ∀ j, 0 ≤ x j) (v : ℝ)
    (hlb : ∀ x : ι → ℝ, (∀ i, ∑ j, A i j * x j = a i) → (∀ j, 0 ≤ x j) → v ≤ ∑ j, c j * x j) :
    ∃ (x : ι → ℝ) (l : κ → ℝ), (∀ i, ∑ j, A i j * x j = a i) ∧ (∀ j, 0 ≤ x j) ∧
      (∀ j, ∑ i, l i * A i j ≤ c j) ∧ ∑ i, a i * l i = ∑ j, c j * x j := by
  obtain ⟨x₀, h₀, h₀'⟩ := hpf
  -- the pairing `lᵀ(Ax) = (lᵀA)x`
  have swap : ∀ (l : κ → ℝ) (x : ι → ℝ),
      ∑ i, l i * ∑ j, A i j * x j = ∑ j, (∑ i, l i * A i j) * x j := by
    intro l x
    simp only [Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => by ring
  -- it suffices to find `x`, `l` with `cᵀx ≤ aᵀl`; weak duality is the other inequality
  suffices h : ∃ (x : ι → ℝ) (l : κ → ℝ), (∀ i, ∑ j, A i j * x j = a i) ∧ (∀ j, 0 ≤ x j) ∧
      (∀ j, ∑ i, l i * A i j ≤ c j) ∧ ∑ j, c j * x j ≤ ∑ i, a i * l i by
    obtain ⟨x, l, hx, hx', hl, hle⟩ := h
    refine ⟨x, l, hx, hx', hl, le_antisymm ?_ hle⟩
    calc ∑ i, a i * l i = ∑ i, l i * ∑ j, A i j * x j :=
          Finset.sum_congr rfl fun i _ => by rw [hx i, mul_comm]
      _ = ∑ j, (∑ i, l i * A i j) * x j := swap l x
      _ ≤ ∑ j, c j * x j :=
          Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_right (hl j) (hx' j)
  by_contra hno
  -- rows: `Ax ≤ a`, `-Ax ≤ -a`, `-x ≤ 0`, `lᵀA ≤ c`, `cᵀx - aᵀl ≤ 0`
  let B : (κ ⊕ κ) ⊕ (ι ⊕ ι) ⊕ Unit → ι ⊕ κ → ℝ :=
    Sum.elim
      (Sum.elim (fun i => Sum.elim (fun j => A i j) (fun _ => 0))
        (fun i => Sum.elim (fun j => -A i j) (fun _ => 0)))
      (Sum.elim
        (Sum.elim (fun j => Sum.elim (fun k => if k = j then -1 else 0) (fun _ => 0))
          (fun j => Sum.elim (fun _ => 0) (fun i => A i j)))
        (fun _ => Sum.elim c (fun i => -a i)))
  let d : (κ ⊕ κ) ⊕ (ι ⊕ ι) ⊕ Unit → ℝ :=
    Sum.elim (Sum.elim a (fun i => -a i)) (Sum.elim (Sum.elim (fun _ => 0) c) (fun _ => 0))
  obtain ⟨z, hz, hcol, hval⟩ := farkas_inequality_fintype B d (by
    rintro ⟨u, hu⟩
    refine hno ⟨fun j => u (Sum.inl j), fun i => u (Sum.inr i), fun i => ?_, fun j => ?_,
      fun j => ?_, ?_⟩
    · have h1 := hu (Sum.inl (Sum.inl i))
      have h2 := hu (Sum.inl (Sum.inr i))
      simp [B, d, Fintype.sum_sum_type] at h1 h2
      exact le_antisymm h1 h2
    · have h := hu (Sum.inr (Sum.inl (Sum.inl j)))
      simpa [B, d, Fintype.sum_sum_type] using h
    · have h := hu (Sum.inr (Sum.inl (Sum.inr j)))
      simpa [B, d, Fintype.sum_sum_type, mul_comm] using h
    · have h := hu (Sum.inr (Sum.inr ()))
      simp [B, d, Fintype.sum_sum_type] at h
      linarith)
  -- the certificate: `p` on the equations, `r` on `x ≥ 0`, `s` on `lᵀA ≤ c`, `θ` on the last row
  let p : κ → ℝ := fun i => z (Sum.inl (Sum.inl i)) - z (Sum.inl (Sum.inr i))
  let r : ι → ℝ := fun j => z (Sum.inr (Sum.inl (Sum.inl j)))
  let s : ι → ℝ := fun j => z (Sum.inr (Sum.inl (Sum.inr j)))
  let θ : ℝ := z (Sum.inr (Sum.inr ()))
  have hr : ∀ j, 0 ≤ r j := fun j => hz _
  have hs : ∀ j, 0 ≤ s j := fun j => hz _
  have hθ : 0 ≤ θ := hz _
  have hx : ∀ j, ∑ i, p i * A i j = r j - θ * c j := by
    intro j
    have h := hcol (Sum.inl j)
    simp [B, Fintype.sum_sum_type] at h
    simp only [p, r, θ, sub_mul, Finset.sum_sub_distrib]
    linarith
  have hl : ∀ i, ∑ j, A i j * s j = θ * a i := by
    intro i
    have h := hcol (Sum.inr i)
    simp [B, Fintype.sum_sum_type] at h
    simp only [s, θ]
    rw [Finset.sum_congr rfl fun j _ => mul_comm (A i j) _]
    linarith
  have hneg : ∑ i, p i * a i + ∑ j, c j * s j < 0 := by
    have h := hval
    simp [d, Fintype.sum_sum_type] at h
    simp only [p, s, sub_mul, Finset.sum_sub_distrib]
    rw [Finset.sum_congr rfl fun j _ => mul_comm (c j) _]
    linarith
  -- pair the two column identities: `θ (pᵀa + cᵀs) = rᵀs ≥ 0`
  have hpair : θ * (∑ i, p i * a i + ∑ j, c j * s j) = ∑ j, r j * s j := by
    have h := swap p s
    simp only [hl, hx, sub_mul, Finset.sum_sub_distrib] at h
    have e1 : ∑ i, p i * (θ * a i) = θ * ∑ i, p i * a i := by
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
    have e2 : ∑ j, θ * c j * s j = θ * ∑ j, c j * s j := by
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
    rw [e1, e2] at h
    linarith
  have hrs : 0 ≤ ∑ j, r j * s j := Finset.sum_nonneg fun j _ => mul_nonneg (hr j) (hs j)
  rcases hθ.eq_or_lt with h0 | hpos
  · -- `θ = 0`: `s` is a feasible direction and `pᵀa = rᵀx₀ ≥ 0`, so `cᵀs < 0`
    rw [← h0] at hx hl
    have hpa : 0 ≤ ∑ i, p i * a i := by
      have h := swap p x₀
      simp only [h₀, hx, zero_mul, sub_zero] at h
      rw [h]
      exact Finset.sum_nonneg fun j _ => mul_nonneg (hr j) (h₀' j)
    have hcs : ∑ j, c j * s j < 0 := by linarith
    -- the ray `x₀ + t s` passes below `v`
    let t : ℝ := (∑ j, c j * x₀ j - v + 1) / -∑ j, c j * s j
    have hv₀ := hlb x₀ h₀ h₀'
    have ht : 0 ≤ t := div_nonneg (by linarith) (by linarith)
    have hray := hlb (fun j => x₀ j + t * s j)
      (fun i => by
        have e : ∑ j, A i j * (x₀ j + t * s j) = ∑ j, A i j * x₀ j + t * ∑ j, A i j * s j := by
          rw [Finset.mul_sum, ← Finset.sum_add_distrib]
          exact Finset.sum_congr rfl fun j _ => by ring
        rw [e, h₀ i, hl i]; ring)
      (fun j => add_nonneg (h₀' j) (mul_nonneg ht (hs j)))
    have e : ∑ j, c j * (x₀ j + t * s j) = ∑ j, c j * x₀ j + t * ∑ j, c j * s j := by
      rw [Finset.mul_sum, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun j _ => by ring
    have ht' : t * ∑ j, c j * s j = -(∑ j, c j * x₀ j - v + 1) := by
      have : (-∑ j, c j * s j) ≠ 0 := by linarith
      have h := div_mul_cancel₀ (∑ j, c j * x₀ j - v + 1) this
      change t * _ = _ at h
      linarith
    rw [e, ht'] at hray
    linarith
  · -- `θ > 0`: the pairing is non-negative and negative at once
    have := mul_neg_of_pos_of_neg hpos hneg
    linarith

end QOU.Optimization

namespace QOU.BraidKnot.OperatorSelectionLP

variable (lp : OperatorSelectionLP) [DecidableEq lp.Λ]

/-- **Strong duality for the operator-selection LP.** If the primal is feasible and its
objective is bounded below, there is a primal-feasible `x` and a dual-feasible `(y₀, y, w)`
with equal objectives. -/
theorem exists_optimal_pair (hpf : ∃ x, lp.PrimalFeasible x) (v : ℝ)
    (hlb : ∀ x, lp.PrimalFeasible x → v ≤ lp.primalObj x) :
    ∃ x y₀ y w, lp.PrimalFeasible x ∧ lp.DualFeasible y₀ y w ∧
      lp.primalObj x = lp.dualObj y₀ w := by
  -- variables `z = x + M` and `s = Gx`; rows: the net constraint, and `Gz - s = M · G1`
  let A : Option lp.Λ → lp.Λ ⊕ lp.Λ → ℝ := fun i j =>
    i.elim (Sum.elim (fun _ => 1) (fun _ => 0) j)
      (fun i => Sum.elim (fun j => lp.G i j) (fun k => if k = i then -1 else 0) j)
  let a : Option lp.Λ → ℝ := fun i =>
    i.elim (lp.nTarget + ∑ _j : lp.Λ, lp.M) (fun i => ∑ j, lp.G i j * lp.M)
  let c : lp.Λ ⊕ lp.Λ → ℝ := Sum.elim lp.t (fun _ => 0)
  have hrow0 : ∀ u : lp.Λ ⊕ lp.Λ → ℝ, ∑ j, A none j * u j = ∑ j, u (Sum.inl j) := by
    intro u; simp [A, Fintype.sum_sum_type]
  have hrow : ∀ (u : lp.Λ ⊕ lp.Λ → ℝ) (i : lp.Λ),
      ∑ j, A (some i) j * u j = ∑ j, lp.G i j * u (Sum.inl j) - u (Sum.inr i) := by
    intro u i
    simp [A, Fintype.sum_sum_type, ite_mul, sub_eq_add_neg]
  have hobj : ∀ u : lp.Λ ⊕ lp.Λ → ℝ, ∑ j, c j * u j = ∑ j, lp.t j * u (Sum.inl j) := by
    intro u; simp [c, Fintype.sum_sum_type]
  -- a standard-form solution gives a primal-feasible point
  have hto : ∀ u : lp.Λ ⊕ lp.Λ → ℝ, (∀ i, ∑ j, A i j * u j = a i) → (∀ j, 0 ≤ u j) →
      lp.PrimalFeasible (fun j => u (Sum.inl j) - lp.M) := by
    intro u hu hu0
    refine ⟨?_, fun i => ?_, fun i => ?_⟩
    · have h := (hrow0 u).symm.trans (hu none)
      simp only [a, Option.elim] at h
      rw [Finset.sum_sub_distrib, h]; ring
    · have h := (hrow u i).symm.trans (hu (some i))
      simp only [a, Option.elim] at h
      have h0 := hu0 (Sum.inr i)
      unfold Gx
      simp only [mul_sub, Finset.sum_sub_distrib]
      linarith
    · have := hu0 (Sum.inl i)
      linarith
  have hobj' : ∀ u : lp.Λ ⊕ lp.Λ → ℝ,
      lp.primalObj (fun j => u (Sum.inl j) - lp.M)
        = ∑ j, c j * u j - ∑ j, lp.t j * lp.M := by
    intro u
    rw [hobj]
    unfold primalObj
    simp only [mul_sub, Finset.sum_sub_distrib]
  obtain ⟨x₀, h1, h2, h3⟩ := hpf
  obtain ⟨u, l, hu, hu0, hl, he⟩ := QOU.Optimization.exists_optimal_pair A a c
    ⟨Sum.elim (fun j => x₀ j + lp.M) (fun i => lp.Gx x₀ i), by
      intro i
      cases i with
      | none =>
        rw [hrow0]
        simp only [Sum.elim_inl, a, Option.elim]
        rw [Finset.sum_add_distrib, h1]
      | some i =>
        rw [hrow]
        simp only [Sum.elim_inl, Sum.elim_inr, a, Option.elim, Gx, mul_add,
          Finset.sum_add_distrib]
        ring, by
      rintro (j | i)
      · have := h3 j; simp only [Sum.elim_inl]; linarith
      · exact h2 i⟩
    (v + ∑ j, lp.t j * lp.M)
    (fun u hu hu0 => by
      have := hlb _ (hto u hu hu0)
      rw [hobj'] at this
      linarith)
  let y : lp.Λ → ℝ := fun i => l (some i)
  let w : lp.Λ → ℝ := fun j => lp.t j - (l none + ∑ i, lp.G i j * y i)
  refine ⟨fun j => u (Sum.inl j) - lp.M, l none, y, w, hto u hu hu0,
    ⟨fun j => by simp only [w]; ring, fun i => ?_, fun j => ?_⟩, ?_⟩
  · have h := hl (Sum.inr i)
    simp [Fintype.sum_option, A, c, mul_ite] at h
    exact h
  · have h := hl (Sum.inl j)
    simp only [Fintype.sum_option, A, c, Option.elim, Sum.elim_inl, mul_one] at h
    have : ∑ i, l (some i) * lp.G i j = ∑ i, lp.G i j * y i :=
      Finset.sum_congr rfl fun i _ => mul_comm _ _
    simp only [w]
    linarith
  · rw [hobj', ← he]
    simp only [Fintype.sum_option, a, Option.elim]
    unfold dualObj
    have hw : ∑ j, w j
        = ∑ j, lp.t j - ((∑ _j : lp.Λ, l none) + ∑ j, ∑ i, lp.G i j * y i) := by
      simp only [w, Finset.sum_sub_distrib, Finset.sum_add_distrib]
    have hG : ∑ i, (∑ j, lp.G i j * lp.M) * l (some i)
        = lp.M * ∑ j, ∑ i, lp.G i j * y i := by
      rw [Finset.sum_comm, Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.sum_mul, Finset.mul_sum]
      exact Finset.sum_congr rfl fun j _ => by simp only [y]; ring
    have ht : ∑ j, lp.t j * lp.M = lp.M * ∑ j, lp.t j := by
      rw [← Finset.sum_mul]; ring
    rw [hw, hG, ht]
    simp only [Finset.sum_const, nsmul_eq_mul]
    ring

omit [DecidableEq lp.Λ] in
/-- A certified optimal pair forces the primal to be feasible and bounded below. -/
theorem feasible_and_bounded (h : HasFiniteLPDuality lp) :
    (∃ x, lp.PrimalFeasible x) ∧ ∃ v, ∀ x, lp.PrimalFeasible x → v ≤ lp.primalObj x :=
  ⟨⟨h.x, h.primal_feasible⟩, lp.dualObj h.y₀ h.w,
    fun _ hx => lp.weak_duality hx h.dual_feasible⟩

/-- **The duality class is inhabited exactly when the LP is feasible and bounded below.** -/
theorem nonempty_hasFiniteLPDuality_iff :
    Nonempty (HasFiniteLPDuality lp) ↔
      (∃ x, lp.PrimalFeasible x) ∧ ∃ v, ∀ x, lp.PrimalFeasible x → v ≤ lp.primalObj x := by
  constructor
  · rintro ⟨h⟩
    exact lp.feasible_and_bounded h
  · rintro ⟨hpf, v, hlb⟩
    obtain ⟨x, y₀, y, w, hx, hy, he⟩ := lp.exists_optimal_pair hpf v hlb
    exact ⟨{ x := x, y₀ := y₀, y := y, w := w, primal_feasible := hx, dual_feasible := hy
             dualityGapZero := by unfold duality_gap; rw [he, sub_self, abs_zero] }⟩

omit [DecidableEq lp.Λ] in
/-- A feasible point is bounded above coordinatewise: `xᵢ + M` is one non-negative term of
`Σⱼ (xⱼ + M) = n_target + |Λ| M`. -/
theorem le_of_primalFeasible {x : lp.Λ → ℝ} (hx : lp.PrimalFeasible x) (i : lp.Λ) :
    x i ≤ lp.nTarget + (Fintype.card lp.Λ : ℝ) * lp.M - lp.M := by
  have h : x i + lp.M ≤ ∑ j, (x j + lp.M) :=
    Finset.single_le_sum (f := fun j => x j + lp.M) (fun j _ => by linarith [hx.2.2 j])
      (Finset.mem_univ i)
  rw [Finset.sum_add_distrib, hx.1, Finset.sum_const, nsmul_eq_mul, Finset.card_univ] at h
  linarith

omit [DecidableEq lp.Λ] in
/-- The feasible set lies in a box: `|xᵢ| ≤ |n_target| + (|Λ| + 1) |M|`. -/
theorem abs_le_of_primalFeasible {x : lp.Λ → ℝ} (hx : lp.PrimalFeasible x) (i : lp.Λ) :
    |x i| ≤ |lp.nTarget| + ((Fintype.card lp.Λ : ℝ) + 1) * |lp.M| := by
  have h1 := lp.le_of_primalFeasible hx i
  have h2 := hx.2.2 i
  have hN : (Fintype.card lp.Λ : ℝ) * lp.M ≤ (Fintype.card lp.Λ : ℝ) * |lp.M| :=
    mul_le_mul_of_nonneg_left (le_abs_self _) (Nat.cast_nonneg _)
  have hN0 : 0 ≤ (Fintype.card lp.Λ : ℝ) * |lp.M| :=
    mul_nonneg (Nat.cast_nonneg _) (abs_nonneg _)
  have hn := le_abs_self lp.nTarget
  have hn0 := abs_nonneg lp.nTarget
  have hM := le_abs_self lp.M
  have hM' := neg_le_abs lp.M
  rw [abs_le, add_mul, one_mul]
  constructor <;> linarith

omit [DecidableEq lp.Λ] in
/-- **The objective is bounded below on the feasible set**, with no hypothesis: the box
`x ≥ -M` together with `Σ x = n_target` bounds every coordinate. -/
theorem primalObj_bounded_below :
    ∃ v, ∀ x, lp.PrimalFeasible x → v ≤ lp.primalObj x := by
  set B := |lp.nTarget| + ((Fintype.card lp.Λ : ℝ) + 1) * |lp.M|
  refine ⟨∑ i, -(|lp.t i| * B), fun x hx => Finset.sum_le_sum fun i _ => ?_⟩
  have hb : |lp.t i * x i| ≤ |lp.t i| * B := by
    rw [abs_mul]; exact mul_le_mul_of_nonneg_left (lp.abs_le_of_primalFeasible hx i) (abs_nonneg _)
  linarith [neg_abs_le (lp.t i * x i)]

/-- **Every feasible operator-selection LP has an optimal pair with zero gap.** The
boundedness hypothesis of `nonempty_hasFiniteLPDuality_iff` is automatic here
(`primalObj_bounded_below`), so feasibility alone decides whether the class is inhabited. -/
theorem nonempty_hasFiniteLPDuality_iff_feasible :
    Nonempty (HasFiniteLPDuality lp) ↔ ∃ x, lp.PrimalFeasible x :=
  ⟨fun h => (lp.nonempty_hasFiniteLPDuality_iff.mp h).1,
   fun hpf => lp.nonempty_hasFiniteLPDuality_iff.mpr ⟨hpf, lp.primalObj_bounded_below⟩⟩

end QOU.BraidKnot.OperatorSelectionLP
