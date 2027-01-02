import MathlibExt.FinitelyGeneratedConeClosed
import Mathlib.Combinatorics.Enumerative.Partition.Basic

/-!
# Strong duality with attainment and Goldman–Tucker strict complementarity

Bean `qou-wsyv`. A finite linear program in inequality form over `ℝ`, with rows indexed
by a finite type `ρ` and columns by a finite type `κ`:

* primal: maximise `∑ⱼ cⱼ xⱼ` subject to `∑ⱼ B q j * x j ≤ d q` for every row `q`;
* dual: minimise `∑_q d q * y q` subject to `y ≥ 0` and `∑_q y q * B q j = c j`.

Main results.

* `weak_duality` — any primal-feasible `x` and dual-feasible `y` have `cᵀx ≤ dᵀy`.
* `exists_optimal_pair` — if both programs are feasible, there is a primal-feasible `x`
  and a dual-feasible `y` with `cᵀx = dᵀy`. Both are then optimal (attainment and zero
  gap at once). No compactness or supremum is used: the Farkas lemma is applied to the
  joint system `{Bx ≤ d, y ≥ 0, yᵀB = c, dᵀy ≤ cᵀx}`.
* `goldman_tucker` — if both programs are feasible there is an optimal pair `(x, y)` that
  is strictly complementary: every row has slack at `x` or a positive price in `y`
  (Goldman–Tucker 1956).

The second half specialises these to the partition-indexed program of
`prop:confinement-nf-partial-proof` (`PartitionLP`): variables `t_λ ≥ 0` with
`∑ t_λ ≤ 1` and one constraint `a_λ ⋅ t ≤ b_λ` (with `b_λ ≥ 0`) per index `λ`.

The base field is `ℝ` because the Farkas lemma used here
(`FinitelyGeneratedConeClosed.farkas_inequality`) is proved by separation in
Euclidean space. The arguments in this file themselves are ordered-field linear algebra.

-- Ref: [goldman-tucker1956] A. J. Goldman, A. W. Tucker, "Theory of linear programming",
--   in Linear Inequalities and Related Systems, Ann. Math. Stud. 38 (1956) 53–97.
-- Ref: [schrijver1986theory] Schrijver, "Theory of Linear and Integer Programming,"
--   Wiley 1986, Cor. 7.1g and §7.9.
-/

namespace QOU.Confinement.GoldmanTucker

open Finset

/-! ## Farkas' lemma over arbitrary finite index types -/

section Farkas

variable {ρ κ : Type*} [Fintype ρ] [Fintype κ]

/-- **Farkas' lemma for inequality systems, finite index types.** If `∑ⱼ B q j * l j ≤ d q`
has no solution `l`, there are multipliers `z ≥ 0` with `zᵀB = 0` and `zᵀd < 0`.
Transported from the `Fin`-indexed `FinitelyGeneratedConeClosed.farkas_inequality`. -/
theorem farkas_fintype (B : ρ → κ → ℝ) (d : ρ → ℝ)
    (hinf : ¬ ∃ l : κ → ℝ, ∀ q, ∑ j, B q j * l j ≤ d q) :
    ∃ z : ρ → ℝ, (∀ q, 0 ≤ z q) ∧ (∀ j, ∑ q, z q * B q j = 0) ∧ ∑ q, z q * d q < 0 := by
  obtain ⟨z, hz0, hzB, hzd⟩ := FinitelyGeneratedConeClosed.farkas_inequality
    (fun i j => B ((Fintype.equivFin ρ).symm i) ((Fintype.equivFin κ).symm j))
    (WithLp.toLp 2 (fun i => d ((Fintype.equivFin ρ).symm i))) (by
      rintro ⟨l, hl⟩
      refine hinf ⟨fun j => l (Fintype.equivFin κ j), fun q => ?_⟩
      have h : ∑ j, B ((Fintype.equivFin ρ).symm (Fintype.equivFin ρ q))
          ((Fintype.equivFin κ).symm j) * l j
            ≤ d ((Fintype.equivFin ρ).symm (Fintype.equivFin ρ q)) := hl (Fintype.equivFin ρ q)
      rw [Equiv.symm_apply_apply] at h
      have hsum : ∑ j, B q j * l (Fintype.equivFin κ j)
          = ∑ j, B q ((Fintype.equivFin κ).symm j) * l j :=
        Fintype.sum_equiv (Fintype.equivFin κ) _ _ (fun j => by simp)
      rw [hsum]
      exact h)
  refine ⟨fun q => z (Fintype.equivFin ρ q), fun q => hz0 _, fun j => ?_, ?_⟩
  · rw [← hzB (Fintype.equivFin κ j)]
    exact Fintype.sum_equiv (Fintype.equivFin ρ) _ _ (fun q => by simp)
  · calc ∑ q, z (Fintype.equivFin ρ q) * d q
        = ∑ i, z i * d ((Fintype.equivFin ρ).symm i) :=
          Fintype.sum_equiv (Fintype.equivFin ρ) _ _ (fun q => by simp)
      _ < 0 := hzd

end Farkas

/-! ## The inequality-form program -/

section LP

variable {ρ κ : Type*} [Fintype ρ] [Fintype κ]
variable (B : ρ → κ → ℝ) (d : ρ → ℝ) (c : κ → ℝ)

/-- Primal feasibility: `∑ⱼ B q j * x j ≤ d q` for every row `q`. -/
def Feasible (x : κ → ℝ) : Prop := ∀ q, ∑ j, B q j * x j ≤ d q

/-- Dual feasibility: `y ≥ 0` and `∑_q y q * B q j = c j` for every column `j`. -/
def DualFeasible (y : ρ → ℝ) : Prop := (∀ q, 0 ≤ y q) ∧ ∀ j, ∑ q, y q * B q j = c j

/-- A primal optimum: feasible, with objective at least that of every feasible point. -/
def PrimalOptimal (x : κ → ℝ) : Prop :=
  Feasible B d x ∧ ∀ x', Feasible B d x' → ∑ j, c j * x' j ≤ ∑ j, c j * x j

/-- A dual optimum: dual feasible, with objective at most that of every dual-feasible point. -/
def DualOptimal (y : ρ → ℝ) : Prop :=
  DualFeasible B c y ∧ ∀ y', DualFeasible B c y' → ∑ q, d q * y q ≤ ∑ q, d q * y' q

variable {B d c}

/-- Homogeneous weak duality: if `y ≥ 0`, `yᵀB = μ c` and `Bx ≤ s d`, then
`μ cᵀx ≤ s dᵀy`. Only ring operations and the order are used. -/
theorem hom_weak_duality {y : ρ → ℝ} (hy : ∀ q, 0 ≤ y q) {μ s : ℝ}
    (hyB : ∀ j, ∑ q, y q * B q j = μ * c j) {x : κ → ℝ}
    (hx : ∀ q, ∑ j, B q j * x j ≤ s * d q) :
    μ * ∑ j, c j * x j ≤ s * ∑ q, d q * y q := by
  calc μ * ∑ j, c j * x j = ∑ j, (∑ q, y q * B q j) * x j := by
        rw [mul_sum]; exact sum_congr rfl (fun j _ => by rw [hyB j]; ring)
    _ = ∑ q, y q * ∑ j, B q j * x j := by
        simp_rw [sum_mul, mul_sum]; rw [sum_comm]
        exact sum_congr rfl (fun q _ => sum_congr rfl (fun j _ => by ring))
    _ ≤ ∑ q, y q * (s * d q) := sum_le_sum (fun q _ => mul_le_mul_of_nonneg_left (hx q) (hy q))
    _ = s * ∑ q, d q * y q := by rw [mul_sum]; exact sum_congr rfl (fun q _ => by ring)

/-- **Weak duality.** -/
theorem weak_duality {x : κ → ℝ} {y : ρ → ℝ} (hx : Feasible B d x) (hy : DualFeasible B c y) :
    ∑ j, c j * x j ≤ ∑ q, d q * y q := by
  have h := hom_weak_duality (B := B) (d := d) (c := c) (μ := 1) (s := 1) hy.1
    (fun j => by rw [one_mul]; exact hy.2 j) (x := x) (fun q => by rw [one_mul]; exact hx q)
  simpa only [one_mul] using h

/-- A feasible pair with equal objectives is an optimal pair. -/
theorem optimal_of_eq {x : κ → ℝ} {y : ρ → ℝ} (hx : Feasible B d x) (hy : DualFeasible B c y)
    (heq : ∑ j, c j * x j = ∑ q, d q * y q) : PrimalOptimal B d c x ∧ DualOptimal B d c y :=
  ⟨⟨hx, fun _ hx' => heq ▸ weak_duality hx' hy⟩,
    ⟨hy, fun _ hy' => heq ▸ weak_duality hx hy'⟩⟩

/-- The averaging identity behind every convex combination below. -/
theorem sum_mul_comb {ι : Type*} [Fintype ι] (a x z : ι → ℝ) (k : ℝ) :
    ∑ i, a i * ((x i + z i) / k) = (∑ i, a i * x i + ∑ i, a i * z i) / k := by
  rw [← sum_add_distrib, sum_div]; exact sum_congr rfl (fun i _ => by ring)

theorem sum_comb_mul {ι : Type*} [Fintype ι] (a x z : ι → ℝ) (k : ℝ) :
    ∑ i, (x i + z i) / k * a i = (∑ i, x i * a i + ∑ i, z i * a i) / k := by
  rw [← sum_add_distrib, sum_div]; exact sum_congr rfl (fun i _ => by ring)

/-- **Strong duality with attainment.** If the primal and the dual are both feasible, there
is a primal-feasible `x` and a dual-feasible `y` with equal objectives; by `optimal_of_eq`
both are optimal and the duality gap is zero.

Proof: otherwise the joint system `Bx ≤ d, y ≥ 0, yᵀB = c, dᵀy ≤ cᵀx` is infeasible, and
Farkas gives multipliers `u ≥ 0` (rows of `Bx ≤ d`), `w` (the equations `yᵀB = c`) and
`κ₀ ≥ 0` (the last row) with `uᵀB = κ₀ c`, `B(−w) ≤ κ₀ d` and `dᵀu < cᵀ(−w)`. Homogeneous
weak duality bounds `cᵀ(−w)` by `dᵀu` when `κ₀ > 0`, and by `0 ≤ dᵀu` (using the given
feasible points) when `κ₀ = 0`; either way the strict inequality fails. -/
theorem exists_optimal_pair [DecidableEq ρ] (hP : ∃ x, Feasible B d x) (hD : ∃ y, DualFeasible B c y) :
    ∃ x y, Feasible B d x ∧ DualFeasible B c y ∧ ∑ j, c j * x j = ∑ q, d q * y q := by
  obtain ⟨x₀, hx₀⟩ := hP
  obtain ⟨y₀, hy₀⟩ := hD
  -- rows of the joint system, columns `κ ⊕ ρ` (the `x` and the `y` block)
  let M : ρ ⊕ (ρ ⊕ (κ ⊕ (κ ⊕ Unit))) → κ ⊕ ρ → ℝ :=
    Sum.elim (fun q => Sum.elim (fun j => B q j) (fun _ => 0))
      (Sum.elim (fun q => Sum.elim (fun _ => 0) (fun q' => if q' = q then -1 else 0))
        (Sum.elim (fun j => Sum.elim (fun _ => 0) (fun q => B q j))
          (Sum.elim (fun j => Sum.elim (fun _ => 0) (fun q => -B q j))
            (fun _ => Sum.elim (fun j => -c j) (fun q => d q)))))
  let e : ρ ⊕ (ρ ⊕ (κ ⊕ (κ ⊕ Unit))) → ℝ :=
    Sum.elim d (Sum.elim (fun _ => 0) (Sum.elim c (Sum.elim (fun j => -c j) (fun _ => 0))))
  by_contra hno
  have hinf : ¬ ∃ l : κ ⊕ ρ → ℝ, ∀ r, ∑ k, M r k * l k ≤ e r := by
    rintro ⟨l, hl⟩
    have h1 := fun q => hl (Sum.inl q)
    have h2 := fun q => hl (Sum.inr (Sum.inl q))
    have h3 := fun j => hl (Sum.inr (Sum.inr (Sum.inl j)))
    have h4 := fun j => hl (Sum.inr (Sum.inr (Sum.inr (Sum.inl j))))
    have h5 := hl (Sum.inr (Sum.inr (Sum.inr (Sum.inr ()))))
    simp [M, e, Fintype.sum_sum_type] at h1 h2 h3 h4 h5
    have hDF : DualFeasible B c (fun q => l (Sum.inr q)) := by
      refine ⟨fun q => by linarith [h2 q], fun j => ?_⟩
      have e' : ∑ q, l (Sum.inr q) * B q j = ∑ x, B x j * l (Sum.inr x) :=
        sum_congr rfl (fun _ _ => mul_comm _ _)
      rw [e']
      exact le_antisymm (h3 j) (h4 j)
    refine hno ⟨fun j => l (Sum.inl j), fun q => l (Sum.inr q), h1, hDF, ?_⟩
    exact le_antisymm (weak_duality h1 hDF) h5
  obtain ⟨z, hz0, hzM, hze⟩ := farkas_fintype M e hinf
  have hx := fun j => hzM (Sum.inl j)
  have hy := fun q => hzM (Sum.inr q)
  simp [M, e, Fintype.sum_sum_type] at hx hy hze
  set κ₀ := z (Sum.inr (Sum.inr (Sum.inr (Sum.inr PUnit.unit)))) with hκ₀
  let α : κ → ℝ := fun j => z (Sum.inr (Sum.inr (Sum.inl j)))
  let β : κ → ℝ := fun j => z (Sum.inr (Sum.inr (Sum.inr (Sum.inl j))))
  let u : ρ → ℝ := fun q => z (Sum.inl q)
  let xt : κ → ℝ := fun j => β j - α j
  have hu0 : ∀ q, 0 ≤ u q := fun q => hz0 _
  have huB : ∀ j, ∑ q, u q * B q j = κ₀ * c j := fun j => by linarith [hx j]
  have hBx : ∀ q, ∑ j, B q j * xt j ≤ κ₀ * d q := by
    intro q
    have hsplit : ∑ j, B q j * xt j = -(∑ x, α x * B q x) + ∑ x, β x * B q x := by
      rw [← sum_neg_distrib, ← sum_add_distrib]
      exact sum_congr rfl (fun _ _ => by simp only [xt]; ring)
    rw [hsplit]
    linarith [hy q, hz0 (Sum.inr (Sum.inl q))]
  have hcx : ∑ j, c j * xt j = -(∑ x, α x * c x) + ∑ x, β x * c x := by
    rw [← sum_neg_distrib, ← sum_add_distrib]
    exact sum_congr rfl (fun _ _ => by simp only [xt]; ring)
  have hdu : ∑ q, d q * u q = ∑ x, z (Sum.inl x) * d x :=
    sum_congr rfl (fun _ _ => mul_comm _ _)
  have hstrict : ∑ q, d q * u q < ∑ j, c j * xt j := by
    rw [hdu, hcx]; linarith [hze]
  have hA := hom_weak_duality (B := B) (d := d) (c := c) hu0 huB (x := xt) hBx
  have hB := hom_weak_duality (B := B) (d := d) (c := c) hu0 huB (x := x₀) (s := 1)
    (fun q => by rw [one_mul]; exact hx₀ q)
  have hC := hom_weak_duality (B := B) (d := d) (c := c) (μ := 1) hy₀.1
    (fun j => by rw [one_mul]; exact hy₀.2 j) (x := xt) hBx
  rcases (hz0 (Sum.inr (Sum.inr (Sum.inr (Sum.inr PUnit.unit))))).lt_or_eq with hpos | hzero
  · have := le_of_mul_le_mul_left hA hpos
    linarith
  · have h0 : κ₀ = 0 := hzero.symm
    rw [h0] at hB hC
    linarith

/-- **The homogenised certificate.** Let `xs` be feasible with value `v = cᵀxs`, and let
`gᵀx ≤ h` be an inequality that `xs` satisfies. If no feasible `x` with `cᵀx ≥ v` has
`gᵀx < h`, then there are `y ≥ 0`, `μ ≥ 0` and `τ > 0` with `yᵀB + τ g = μ c` and
`dᵀy + τ h ≤ μ v`.

Proof: the homogeneous system `Bx ≤ s d, cᵀx ≥ s v, gᵀx ≤ s h − 1, s ≥ 0` in `(x, s)` is
infeasible, because a solution would give the point `(x + xs)/(s + 1)`, feasible with value
at least `v` and with `gᵀ⋅ < h`. Farkas' lemma for that system is the statement. -/
theorem homog_cert {xs : κ → ℝ} (hxs : Feasible B d xs) (g : κ → ℝ) (h : ℝ)
    (hg : ∑ j, g j * xs j ≤ h)
    (hno : ¬ ∃ x, Feasible B d x ∧ ∑ j, c j * xs j ≤ ∑ j, c j * x j ∧ ∑ j, g j * x j < h) :
    ∃ y : ρ → ℝ, ∃ μ τ : ℝ, (∀ q, 0 ≤ y q) ∧ 0 ≤ μ ∧ 0 < τ ∧
      (∀ j, ∑ q, y q * B q j + τ * g j = μ * c j) ∧
      ∑ q, d q * y q + τ * h ≤ μ * ∑ j, c j * xs j := by
  set v := ∑ j, c j * xs j with hv
  let M : ρ ⊕ (Unit ⊕ (Unit ⊕ Unit)) → κ ⊕ Unit → ℝ :=
    Sum.elim (fun q => Sum.elim (fun j => B q j) (fun _ => -d q))
      (Sum.elim (fun _ => Sum.elim (fun j => -c j) (fun _ => v))
        (Sum.elim (fun _ => Sum.elim g (fun _ => -h))
          (fun _ => Sum.elim (fun _ => 0) (fun _ => -1))))
  let e : ρ ⊕ (Unit ⊕ (Unit ⊕ Unit)) → ℝ :=
    Sum.elim (fun _ => 0) (Sum.elim (fun _ => 0) (Sum.elim (fun _ => -1) (fun _ => 0)))
  have hinf : ¬ ∃ l : κ ⊕ Unit → ℝ, ∀ r, ∑ k, M r k * l k ≤ e r := by
    rintro ⟨l, hl⟩
    have h1 := fun q => hl (Sum.inl q)
    have h2 := hl (Sum.inr (Sum.inl ()))
    have h3 := hl (Sum.inr (Sum.inr (Sum.inl ())))
    have h4 := hl (Sum.inr (Sum.inr (Sum.inr ())))
    simp [M, e, Fintype.sum_sum_type] at h1 h2 h3 h4
    set s := l (Sum.inr ()) with hs
    have hk : 0 < s + 1 := by linarith
    refine hno ⟨fun j => (l (Sum.inl j) + xs j) / (s + 1), fun q => ?_, ?_, ?_⟩
    · rw [sum_mul_comb, div_le_iff₀ hk]
      linarith [h1 q, hxs q]
    · rw [sum_mul_comb, le_div_iff₀ hk]
      linarith
    · rw [sum_mul_comb, div_lt_iff₀ hk]
      linarith
  obtain ⟨z, hz0, hzM, hze⟩ := farkas_fintype M e hinf
  have hx := fun j => hzM (Sum.inl j)
  have hs := hzM (Sum.inr ())
  simp [M, e, Fintype.sum_sum_type] at hx hs hze
  refine ⟨fun q => z (Sum.inl q), z (Sum.inr (Sum.inl ())), z (Sum.inr (Sum.inr (Sum.inl ()))),
    fun q => hz0 _, hz0 _, hze, fun j => by linarith [hx j], ?_⟩
  have hdz : ∑ q, d q * z (Sum.inl q) = ∑ x, z (Sum.inl x) * d x :=
    sum_congr rfl (fun _ _ => mul_comm _ _)
  rw [hdz]
  linarith [hz0 (Sum.inr (Sum.inr (Sum.inr ())))]

/-- **One row of Goldman–Tucker.** Given an optimal pair `(xs, ys)` and a row `q₀`, either
some primal optimum leaves `q₀` slack, or some dual optimum prices `q₀` positively.

In the second case `homog_cert` (with `g = B q₀`, `h = d q₀`) gives `y, μ, τ`; then
`y + τ e_{q₀}` satisfies `(y + τ e_{q₀})ᵀB = μ c` with objective at most `μ v`, and adding
`ys` and dividing by `μ + 1` gives a dual-feasible point of objective at most `v`, hence
optimal, whose `q₀` entry is at least `τ/(μ + 1) > 0`. -/
theorem row_dichotomy [DecidableEq ρ] {xs : κ → ℝ} {ys : ρ → ℝ} (hxs : Feasible B d xs)
    (hys : DualFeasible B c ys) (heq : ∑ j, c j * xs j = ∑ q, d q * ys q) (q₀ : ρ) :
    (∃ x, Feasible B d x ∧ ∑ j, c j * x j = ∑ j, c j * xs j ∧ ∑ j, B q₀ j * x j < d q₀) ∨
    (∃ y, DualFeasible B c y ∧ ∑ q, d q * y q = ∑ j, c j * xs j ∧ 0 < y q₀) := by
  by_cases hs : ∃ x, Feasible B d x ∧ ∑ j, c j * xs j ≤ ∑ j, c j * x j ∧
      ∑ j, B q₀ j * x j < d q₀
  · obtain ⟨x, hx, hle, hlt⟩ := hs
    exact Or.inl ⟨x, hx, le_antisymm (heq ▸ weak_duality hx hys) hle, hlt⟩
  · obtain ⟨y, μ, τ, hy0, hμ, hτ, hyB, hyd⟩ := homog_cert hxs (B q₀) (d q₀) (hxs q₀) hs
    have hk : 0 < μ + 1 := by linarith
    let y' : ρ → ℝ := fun q => (y q + (if q = q₀ then τ else 0) + ys q) / (μ + 1)
    have hite : ∀ q, 0 ≤ (if q = q₀ then τ else 0) := fun q => by split_ifs <;> linarith
    have hscale : ∀ a : ρ → ℝ, (∑ q, y' q * a q) * (μ + 1)
        = ∑ q, y q * a q + τ * a q₀ + ∑ q, ys q * a q := by
      intro a
      rw [sum_mul]
      have hterm : ∀ q, y' q * a q * (μ + 1)
          = y q * a q + (if q = q₀ then τ else 0) * a q + ys q * a q := by
        intro q
        simp only [y']
        rw [mul_right_comm, div_mul_cancel₀ _ hk.ne']
        ring
      simp only [hterm, sum_add_distrib, ite_mul, zero_mul, sum_ite_eq', mem_univ, if_true]
    have hy'D : DualFeasible B c y' := by
      refine ⟨fun q => div_nonneg (by linarith [hy0 q, hite q, hys.1 q]) hk.le, fun j => ?_⟩
      have h := hscale (fun q => B q j)
      have hyBj := hyB j
      rw [hys.2 j] at h
      rw [show ∑ q, y q * B q j + τ * B q₀ j = μ * c j from hyBj] at h
      exact mul_right_cancel₀ hk.ne' (by rw [h]; ring)
    refine Or.inr ⟨y', hy'D, le_antisymm ?_ (weak_duality hxs hy'D), ?_⟩
    · have h := hscale d
      have hdy : ∑ q, d q * y' q = ∑ q, y' q * d q := sum_congr rfl (fun _ _ => mul_comm _ _)
      have hdy0 : ∑ q, y q * d q = ∑ q, d q * y q := sum_congr rfl (fun _ _ => mul_comm _ _)
      have hdys : ∑ q, ys q * d q = ∑ q, d q * ys q := sum_congr rfl (fun _ _ => mul_comm _ _)
      rw [hdy0, hdys, ← heq] at h
      rw [hdy]
      have : (∑ q, y' q * d q) * (μ + 1) ≤ (∑ j, c j * xs j) * (μ + 1) := by
        rw [h]; nlinarith [hyd]
      exact le_of_mul_le_mul_right this hk
    · simp only [y', if_true]
      exact div_pos (by linarith [hy0 q₀, hys.1 q₀]) hk

/-- **Goldman–Tucker strict complementarity.** If the primal and the dual are both
feasible, there is an optimal pair `(x, y)` with equal objectives in which every row has
slack at `x` or a positive price in `y`.

Proof: start from an optimal pair (`exists_optimal_pair`) and add the rows one at a time.
For a new row, `row_dichotomy` gives an optimal point that is strict there on one side;
averaging it with the current pair keeps optimality (the objectives are linear and both
values equal the optimum), keeps every row already strict (half a strict inequality plus
half a weak one is strict), and makes the new row strict. -/
theorem goldman_tucker [DecidableEq ρ] (hP : ∃ x, Feasible B d x)
    (hD : ∃ y, DualFeasible B c y) :
    ∃ x y, PrimalOptimal B d c x ∧ DualOptimal B d c y ∧
      ∑ j, c j * x j = ∑ q, d q * y q ∧ ∀ q, 0 < y q ∨ ∑ j, B q j * x j < d q := by
  obtain ⟨xs, ys, hxs, hys, heq⟩ := exists_optimal_pair hP hD
  have key : ∀ S : Finset ρ, ∃ x y, Feasible B d x ∧ DualFeasible B c y ∧
      ∑ j, c j * x j = ∑ j, c j * xs j ∧ ∑ q, d q * y q = ∑ j, c j * xs j ∧
      ∀ q ∈ S, 0 < y q ∨ ∑ j, B q j * x j < d q := by
    intro S
    induction S using Finset.induction_on with
    | empty => exact ⟨xs, ys, hxs, hys, rfl, heq.symm, by simp⟩
    | insert q₀ S _ ih =>
      obtain ⟨x₁, y₁, hx₁, hy₁, hcx₁, hdy₁, hS⟩ := ih
      rcases row_dichotomy hxs hys heq q₀ with ⟨x₂, hx₂, hcx₂, hslack⟩ | ⟨y₂, hy₂, hdy₂, hpos⟩
      · refine ⟨fun j => (x₁ j + x₂ j) / 2, y₁, fun q => ?_, hy₁, ?_, hdy₁, ?_⟩
        · rw [sum_mul_comb]; linarith [hx₁ q, hx₂ q]
        · rw [sum_mul_comb, hcx₁, hcx₂]; ring
        · intro q hq
          rcases mem_insert.mp hq with rfl | hq
          · right; rw [sum_mul_comb]; linarith [hx₁ q]
          · rcases hS q hq with h | h
            · exact Or.inl h
            · right; rw [sum_mul_comb]; linarith [hx₂ q]
      · refine ⟨x₁, fun q => (y₁ q + y₂ q) / 2, hx₁,
          ⟨fun q => by linarith [hy₁.1 q, hy₂.1 q], fun j => ?_⟩, hcx₁, ?_, ?_⟩
        · rw [sum_comb_mul, hy₁.2 j, hy₂.2 j]; ring
        · rw [sum_mul_comb, hdy₁, hdy₂]; ring
        · intro q hq
          rcases mem_insert.mp hq with rfl | hq
          · left; linarith [hy₁.1 q]
          · rcases hS q hq with h | h
            · left; linarith [hy₂.1 q]
            · exact Or.inr h
  obtain ⟨x, y, hx, hy, hcx, hdy, hall⟩ := key univ
  have hxy : ∑ j, c j * x j = ∑ q, d q * y q := hcx.trans hdy.symm
  exact ⟨x, y, (optimal_of_eq hx hy hxy).1, (optimal_of_eq hx hy hxy).2, hxy,
    fun q => hall q (mem_univ q)⟩

end LP

/-! ## The partition-indexed program of `prop:confinement-nf-partial-proof`

Variables `t_λ`, one per index `λ ∈ Λ` (the partitions of `n` in the block). Maximise
`∑ c_λ t_λ` subject to `t ≥ 0`, `∑ t_λ ≤ 1` and `∑_μ a λ μ * t μ ≤ b λ` for every `λ`. The
dual has a variable `u ≥ 0` for the normalisation and `y_λ ≥ 0` for the constraint of
`λ`: minimise `u + ∑ b_λ y_λ` subject to `c μ ≤ u + ∑_λ y_λ a λ μ` for every `μ`. -/

namespace PartitionLP

variable {Λ : Type*} [Fintype Λ] [DecidableEq Λ]
variable (c : Λ → ℝ) (a : Λ → Λ → ℝ) (b : Λ → ℝ)

/-- Primal feasibility of the partition-indexed program. -/
def Feasible (t : Λ → ℝ) : Prop :=
  (∀ μ, 0 ≤ t μ) ∧ ∑ μ, t μ ≤ 1 ∧ ∀ l, ∑ μ, a l μ * t μ ≤ b l

/-- Dual feasibility: `u ≥ 0`, `y ≥ 0` and `c μ ≤ u + ∑_λ y_λ a λ μ` for every `μ`. -/
def DualFeasible (u : ℝ) (y : Λ → ℝ) : Prop :=
  0 ≤ u ∧ (∀ l, 0 ≤ y l) ∧ ∀ μ, c μ ≤ u + ∑ l, y l * a l μ

/-- The primal objective `∑ c_λ t_λ`. -/
def value (t : Λ → ℝ) : ℝ := ∑ μ, c μ * t μ

/-- The dual objective `u + ∑ b_λ y_λ`. -/
def dualValue (u : ℝ) (y : Λ → ℝ) : ℝ := u + ∑ l, b l * y l

/-- A primal optimum. -/
def PrimalOptimal (t : Λ → ℝ) : Prop :=
  Feasible a b t ∧ ∀ t', Feasible a b t' → value c t' ≤ value c t

/-- A dual optimum. -/
def DualOptimal (u : ℝ) (y : Λ → ℝ) : Prop :=
  DualFeasible c a u y ∧ ∀ u' y', DualFeasible c a u' y' → dualValue b u y ≤ dualValue b u' y'

/-- The duality gap of a primal point and a dual point: dual objective minus primal
objective. -/
def dualityGap (t : Λ → ℝ) (u : ℝ) (y : Λ → ℝ) : ℝ := dualValue b u y - value c t

/-- The active set of a dual point: the indices with a positive price. -/
def activeSet (y : Λ → ℝ) : Set Λ := {l | 0 < y l}

/-- The constraint of `λ` is tight at `t`. -/
def Tight (t : Λ → ℝ) (l : Λ) : Prop := ∑ μ, a l μ * t μ = b l

/-- The constraint rows in the inequality form of the general theory: the normalisation
(`none`), the sign rows `-t_μ ≤ 0` (`inl μ`) and the rows of `a` (`inr λ`). -/
def rows : Option (Λ ⊕ Λ) → Λ → ℝ
  | none => fun _ => 1
  | some (Sum.inl μ) => fun ν => if ν = μ then -1 else 0
  | some (Sum.inr l) => a l

/-- The right-hand sides matching `rows`. -/
def rhs : Option (Λ ⊕ Λ) → ℝ
  | none => 1
  | some (Sum.inl _) => 0
  | some (Sum.inr l) => b l

/-- A dual point of the partition program as a dual point of the inequality form: the
sign rows carry the reduced costs `u + ∑ y a − c ≥ 0`. -/
def lift (u : ℝ) (y : Λ → ℝ) : Option (Λ ⊕ Λ) → ℝ
  | none => u
  | some (Sum.inl μ) => u + ∑ l, y l * a l μ - c μ
  | some (Sum.inr l) => y l

variable {c a b}

theorem feasible_iff (t : Λ → ℝ) :
    Feasible a b t ↔ GoldmanTucker.Feasible (rows a) (rhs b) t := by
  simp only [Feasible, GoldmanTucker.Feasible, Option.forall, Sum.forall, rows, rhs,
    ite_mul, neg_one_mul, zero_mul, sum_ite_eq', mem_univ, if_true, one_mul,
    neg_nonpos]
  tauto

theorem col_sum (Y : Option (Λ ⊕ Λ) → ℝ) (μ : Λ) :
    ∑ r, Y r * rows a r μ
      = Y none - Y (some (Sum.inl μ)) + ∑ l, Y (some (Sum.inr l)) * a l μ := by
  simp [Fintype.sum_option, Fintype.sum_sum_type, rows]
  ring

omit [DecidableEq Λ] in
theorem rhs_sum (Y : Option (Λ ⊕ Λ) → ℝ) :
    ∑ r, rhs b r * Y r = dualValue b (Y none) (fun l => Y (some (Sum.inr l))) := by
  simp [Fintype.sum_option, Fintype.sum_sum_type, rhs, dualValue]

theorem lift_dualFeasible {u : ℝ} {y : Λ → ℝ} (h : DualFeasible c a u y) :
    GoldmanTucker.DualFeasible (rows a) c (lift c a u y) := by
  refine ⟨fun r => ?_, fun μ => ?_⟩
  · rcases r with _ | μ | l
    · exact h.1
    · simp only [lift]; linarith [h.2.2 μ]
    · exact h.2.1 l
  · rw [col_sum]; simp only [lift]; ring

theorem proj_dualFeasible {Y : Option (Λ ⊕ Λ) → ℝ}
    (h : GoldmanTucker.DualFeasible (rows a) c Y) :
    DualFeasible c a (Y none) (fun l => Y (some (Sum.inr l))) := by
  refine ⟨h.1 none, fun l => h.1 _, fun μ => ?_⟩
  have h2 := h.2 μ
  rw [col_sum] at h2
  linarith [h.1 (some (Sum.inl μ))]

/-- Weak duality for the partition program. -/
theorem weak_duality {t : Λ → ℝ} {u : ℝ} {y : Λ → ℝ} (ht : Feasible a b t)
    (hy : DualFeasible c a u y) : value c t ≤ dualValue b u y := by
  have h := GoldmanTucker.weak_duality ((feasible_iff t).mp ht) (lift_dualFeasible hy)
  rw [show ∑ q, rhs b q * lift c a u y q = dualValue b u y from rhs_sum _] at h
  exact h

/-- **Strong duality and strict complementarity for the partition program.** If every
`b_λ ≥ 0`, there are a primal optimum `t` and a dual optimum `(u, y)` with zero duality
gap, such that every `λ` whose constraint is tight at every primal optimum lies in the
active set of `y`.

The program is feasible (`t = 0`, because `b ≥ 0`) and its dual is feasible
(`u = ∑ |c_μ|`, `y = 0`), so `goldman_tucker` applies to its inequality form. In the
strictly complementary pair it returns, a constraint tight at every primal optimum is
tight at the primal point of the pair, so it cannot be the slack side; it is priced. -/
theorem strict_complementary_optimum (hb : ∀ l, 0 ≤ b l) :
    ∃ t u y, PrimalOptimal c a b t ∧ DualOptimal c a b u y ∧ dualityGap c b t u y = 0 ∧
      ∀ l, (∀ t', PrimalOptimal c a b t' → Tight a b t' l) → l ∈ activeSet y := by
  have hP : ∃ x, GoldmanTucker.Feasible (rows a) (rhs b) x :=
    ⟨0, (feasible_iff 0).mp ⟨fun _ => le_rfl, by simp, fun l => by simpa using hb l⟩⟩
  have hD : ∃ Y, GoldmanTucker.DualFeasible (rows a) c Y := by
    refine ⟨lift c a (∑ μ, |c μ|) 0, lift_dualFeasible ⟨sum_nonneg (fun μ _ => abs_nonneg _),
      fun _ => le_rfl, fun μ => ?_⟩⟩
    simp only [Pi.zero_apply, zero_mul, sum_const_zero, add_zero]
    exact (le_abs_self (c μ)).trans
      (single_le_sum (f := fun μ => |c μ|) (fun _ _ => abs_nonneg _) (mem_univ μ))
  obtain ⟨x, Y, hxo, hYo, heq, hcomp⟩ := goldman_tucker hP hD
  have ht : Feasible a b x := (feasible_iff x).mpr hxo.1
  have hy := proj_dualFeasible hYo.1
  have hval : value c x = dualValue b (Y none) (fun l => Y (some (Sum.inr l))) := by
    rw [← rhs_sum]; exact heq
  have hPO : PrimalOptimal c a b x := ⟨ht, fun t' ht' => hval ▸ weak_duality ht' hy⟩
  refine ⟨x, Y none, fun l => Y (some (Sum.inr l)), hPO,
    ⟨hy, fun u' y' hy' => hval ▸ weak_duality ht hy'⟩, by rw [dualityGap, hval, sub_self],
    fun l hall => ?_⟩
  rcases hcomp (some (Sum.inr l)) with h | h
  · exact h
  · exact absurd (hall x hPO) (ne_of_lt (by simpa [rows, rhs] using h))

/-- **`T₃` (strong duality).** The program and its dual have optimal solutions, and the
duality gap is zero. -/
theorem strong_duality (hb : ∀ l, 0 ≤ b l) :
    ∃ t u y, PrimalOptimal c a b t ∧ DualOptimal c a b u y ∧ dualityGap c b t u y = 0 := by
  obtain ⟨t, u, y, h1, h2, h3, -⟩ := strict_complementary_optimum (c := c) (a := a) hb
  exact ⟨t, u, y, h1, h2, h3⟩

/-- **`T₁` (maximizer in the active set).** There is an optimal dual `(u, y)` whose active
set contains every `λ` whose constraint is tight at every primal optimum. -/
theorem tight_everywhere_mem_activeSet (hb : ∀ l, 0 ≤ b l) :
    ∃ u y, DualOptimal c a b u y ∧
      ∀ l, (∀ t', PrimalOptimal c a b t' → Tight a b t' l) → l ∈ activeSet y := by
  obtain ⟨-, u, y, -, h2, -, h4⟩ := strict_complementary_optimum (c := c) (a := a) hb
  exact ⟨u, y, h2, h4⟩

end PartitionLP

end QOU.Confinement.GoldmanTucker
