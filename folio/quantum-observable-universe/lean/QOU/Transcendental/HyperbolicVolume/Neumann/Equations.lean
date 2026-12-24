import QOU.Transcendental.HyperbolicVolume.Neumann.RealPart

/-!
# Neumann's equations `U Z = πi d` and `U c = d`

The integer matrix `U` and the integer vector `d` of the source, for a gluing `G` with curves `C` in the
vertex links. `N k` counts how often an edge or a curve meets the edge pair `k`; for a curve the corners
on its right count negatively. The row of `U` is `(r', r'')` with `r'ᵢ = N(i,0) − N(i,2)`,
`r''ᵢ = N(i,2) − N(i,1)`.

* `edgeSum_logParam`, `eval_logParam`: the equations (2.2) and (2.6), with
  `d(E) = 2 − Σ ε` (Lemma 2.1) and `d(C) = −Σ ± ε` (Lemma 2.2), where `ε` is `1` at the third edge pair and
  `0` at the others.
* `isSolution_iff`: Proposition 2.3, `U c = d` is equivalent to the conditions C1 and C2 on `η`.
* `symplectic_row`: Lemma 3.2 in terms of the matrix `U`, from `IsTangent.symplectic`.

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for
--   hyperbolic 3-manifolds*, §2, Lemmas 2.1, 2.2, Proposition 2.3; §3, Lemma 3.2.

Archimedean step: T3 edgeSum_logParam
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.AngledGluing Complex Finset

variable {n : ℕ} {G : Gluing n}

/-- How often an edge meets an edge pair. -/
noncomputable def edgeCount (G : Gluing n) (φ : Flag n) (k : Fin n × Fin 3) : ℤ :=
  edgeSum G (Pi.single k 1) φ

/-- How often a curve passes an edge pair, with sign. -/
def curveCount {h : G.WellFormed} (C : (linkSides h).Curve) (k : Fin n × Fin 3) : ℤ :=
  C.eval (linkCochain (Pi.single k 1))

/-- A row of the matrix `U`, applied to `(a', a'')`. -/
noncomputable def row (N : Fin n × Fin 3 → ℤ) (a' a'' : Fin n → ℂ) : ℂ :=
  ∑ i, (((N (i, 0) - N (i, 2) : ℤ) : ℂ) * a' i + ((N (i, 2) - N (i, 1) : ℤ) : ℂ) * a'' i)

/-- The sum of the numbers `ε`. -/
def epsilonSum (N : Fin n × Fin 3 → ℤ) : ℤ := ∑ i, N (i, 2)

private theorem eq_sum_single {M : Type*} [AddCommGroup M] (x : Fin n × Fin 3 → M)
    (y : Fin n × Fin 3) : x y = ∑ k, (Pi.single k 1 : Fin n × Fin 3 → ℤ) y • x k := by
  simp [Pi.single_apply]

theorem edgeSum_eq_count (x : Fin n × Fin 3 → ℂ) (φ : Flag n) :
    edgeSum G x φ = ∑ k, edgeCount G φ k • x k := by
  simp only [edgeCount, edgeSum, cycleSum_eq_sum_range, sum_smul]
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => eq_sum_single x _

theorem eval_eq_count {h : G.WellFormed} (C : (linkSides h).Curve) (x : Fin n × Fin 3 → ℂ) :
    C.eval (linkCochain x) = ∑ k, curveCount C k • x k := by
  simp only [curveCount, Sides.Curve.eval, Sides.period, Sides.arc, linkCochain, sum_smul,
    smul_assoc]
  rw [sum_comm]
  refine sum_congr rfl fun _ _ => ?_
  rw [← smul_sum, ← eq_sum_single]

theorem sum_count_eta (N : Fin n × Fin 3 → ℤ) (c' c'' : Fin n → ℂ) :
    ∑ k, N k • eta c' c'' k = row N c' c'' + epsilonSum N := by
  rw [Fintype.sum_prod_type, row, epsilonSum, Int.cast_sum, ← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  rw [Fin.sum_univ_three]
  show N (i, 0) • c' i + N (i, 1) • -c'' i + N (i, 2) • (1 - c' i + c'' i) = _
  simp only [zsmul_eq_mul]
  push_cast
  ring

theorem sum_count_logParam (N : Fin n × Fin 3 → ℤ) (z : Fin n → ℂ) :
    ∑ k, N k • logParam z k = row N (fun i => log (z i)) (fun i => log (1 - z i)) +
      epsilonSum N * (Real.pi * I) := by
  rw [Fintype.sum_prod_type, row, epsilonSum, Int.cast_sum, sum_mul, ← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  rw [Fin.sum_univ_three]
  show N (i, 0) • log (z i) + N (i, 1) • -log (1 - z i) +
    N (i, 2) • (log (1 - z i) - log (z i) + Real.pi * I) = _
  simp only [zsmul_eq_mul]
  push_cast
  ring

/-- **The consistency equation** (2.2), with `d(E) = 2 − Σ ε` (Lemma 2.1). -/
theorem edgeSum_logParam (z : Fin n → ℂ) (φ : Flag n) :
    edgeSum G (logParam z) φ = 2 * Real.pi * I ↔
      row (edgeCount G φ) (fun i => log (z i)) (fun i => log (1 - z i)) =
        ((2 - epsilonSum (edgeCount G φ) : ℤ) : ℂ) * (Real.pi * I) := by
  rw [edgeSum_eq_count, sum_count_logParam, ← eq_sub_iff_add_eq]
  push_cast
  ring_nf

/-- **The cusp equation** (2.6), with `d(C) = −Σ ± ε` (Lemma 2.2). -/
theorem eval_logParam {h : G.WellFormed} (C : (linkSides h).Curve) (z : Fin n → ℂ) :
    C.eval (linkCochain (logParam z)) =
      row (curveCount C) (fun i => log (z i)) (fun i => log (1 - z i)) -
        ((-epsilonSum (curveCount C) : ℤ) : ℂ) * (Real.pi * I) := by
  rw [eval_eq_count, sum_count_logParam]
  push_cast
  ring

/-- **Proposition 2.3**: the equation `U c = d`. -/
theorem isSolution_iff (h : G.WellFormed) {ι : Type*} (l m : ι → (linkSides h).Curve)
    (c' c'' : Fin n → ℂ) : IsSolution h l m c' c'' ↔
      (∀ φ : Flag n, φ.2.1 ≠ φ.2.2 →
        row (edgeCount G φ) c' c'' = ((2 - epsilonSum (edgeCount G φ) : ℤ) : ℂ)) ∧
      (∀ j, row (curveCount (l j)) c' c'' = ((-epsilonSum (curveCount (l j)) : ℤ) : ℂ)) ∧
      ∀ j, row (curveCount (m j)) c' c'' = ((-epsilonSum (curveCount (m j)) : ℤ) : ℂ) := by
  have h1 : ∀ φ, edgeSum G (eta c' c'') φ = 2 ↔
      row (edgeCount G φ) c' c'' = ((2 - epsilonSum (edgeCount G φ) : ℤ) : ℂ) := fun φ => by
    rw [edgeSum_eq_count, sum_count_eta, ← eq_sub_iff_add_eq]
    push_cast
    rfl
  have h2 : ∀ C : (linkSides h).Curve, C.eval (linkCochain (eta c' c'')) = 0 ↔
      row (curveCount C) c' c'' = ((-epsilonSum (curveCount C) : ℤ) : ℂ) := fun C => by
    rw [eval_eq_count, sum_count_eta, ← eq_sub_iff_add_eq, zero_sub]
    push_cast
    rfl
  simp only [← h1, ← h2]
  exact ⟨fun H => ⟨H.edge, H.l, H.m⟩, fun H => ⟨H.1, H.2.1, H.2.2⟩⟩

/-- **Lemma 3.2**: if `R x = R y = 0` for the rows `R` of the edges, then `xᵗ J y = ½ (C x)ᵗ J (C y)` for
the rows `C` of the curves `m j`, `l j`. -/
theorem symplectic_row (h : G.WellFormed) {ι : Type*} [Fintype ι] {l m : ι → (linkSides h).Curve}
    (hB : Sides.IsSymplecticBasis ℂ l m) (x' x'' y' y'' : Fin n → ℂ)
    (hx : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → row (edgeCount G φ) x' x'' = 0)
    (hy : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → row (edgeCount G φ) y' y'' = 0) :
    ∑ i, (x' i * y'' i - x'' i * y' i) =
      1 / 2 * ∑ j, (row (curveCount (m j)) x' x'' * row (curveCount (l j)) y' y'' -
        row (curveCount (l j)) x' x'' * row (curveCount (m j)) y' y'') := by
  let t : (Fin n → ℂ) → (Fin n → ℂ) → Fin n × Fin 3 → ℂ := fun a' a'' k =>
    ![a' k.1, -a'' k.1, a'' k.1 - a' k.1] k.2
  have h1 : ∀ (N : Fin n × Fin 3 → ℤ) (a' a'' : Fin n → ℂ),
      ∑ k, N k • t a' a'' k = row N a' a'' := fun N a' a'' => by
    rw [Fintype.sum_prod_type, row]
    refine sum_congr rfl fun i _ => ?_
    rw [Fin.sum_univ_three]
    show N (i, 0) • a' i + N (i, 1) • -a'' i + N (i, 2) • (a'' i - a' i) = _
    simp only [zsmul_eq_mul]
    push_cast
    ring
  have h2 : ∀ a' a'' : Fin n → ℂ,
      (∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → row (edgeCount G φ) a' a'' = 0) → IsTangent G (t a' a'') :=
    fun a' a'' ha => ⟨fun i => by
      rw [Fin.sum_univ_three]
      show a' i + -a'' i + (a'' i - a' i) = 0
      ring, fun φ hφ => by rw [edgeSum_eq_count, h1, ha φ hφ]⟩
  have h48 : IsLeftRegular (48 : ℂ) := IsLeftCancelMulZero.mul_left_cancel_of_ne_zero (by norm_num)
  have key := (h2 _ _ hx).symplectic h48 h hB (h2 _ _ hy)
  simp only [eval_eq_count, h1] at key
  rw [← key, omega, ← mul_assoc, one_div, inv_mul_cancel₀ two_ne_zero, one_mul]
  refine sum_congr rfl fun i _ => ?_
  show _ = -x'' i * y' i - x' i * -y'' i
  ring

end QOU.HyperbolicVolume.Neumann
