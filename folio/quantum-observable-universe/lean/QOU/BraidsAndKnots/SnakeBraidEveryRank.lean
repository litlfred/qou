import Mathlib.Tactic

/-!
# The braid relation holds at every fibre rank (the every-model side of the Noetherian cleave)

Transcription sends the coform `η = τ(coev)` of the fundamental object to a family
`E : Fin n → Fin n → R` and the volume form `ε = τ(ev)` to `F : Fin n → Fin n → R`. The two snake
identities are `Σ_r F a r * E r b = δ_ab` and `Σ_r E a r * F r b = δ_ab`.

On three strands the cup–cap `e = η ∘ ε` acts on the first two or the last two factors, with kernels
`e₁ ((i,j,k),(i',j',k')) = E i j * F i' j' * [k = k']` and
`e₂ ((i,j,k),(i',j',k')) = [i = i'] * E j k * F j' k'`.

* `e121`, `e212`: the snake identities give `e₁ e₂ e₁ = e₁` and `e₂ e₁ e₂ = e₂`, at **every** rank `n`;
  `e11`, `e22`: `e_i² = δ e_i` with `δ = Σ F_{pr} E_{pr}` the loop value.
* `braid_of_tl`: in any ring, if `e₁² = δ e₁`, `e₂² = δ e₂`, `e₁e₂e₁ = e₁` and `e₂e₁e₂ = e₂`, then
  `σ = a + b e` satisfies
  `σ₁σ₂σ₁ - σ₂σ₁σ₂ = b (a² + a b δ + b²) (e₁ - e₂)`,
  so the braid relation holds exactly when `a² + a b δ + b² = 0` (given `e₁ ≠ e₂`, `b` regular).

So the braid relation, and with it the R-matrix and the transfer matrices built from it, sits on the
every-model side: it needs only rigidity (the snake identities), not condition 3(b). Noetherianity
enters only through fibre counts. Ring-first: `R` any commutative ring, no field, no `Matrix`.
-/

namespace QOU.BraidsAndKnots.SnakeBraidEveryRank

open Finset

variable {R : Type*} [CommRing R] {n : ℕ}

/-- Three-strand index. -/
abbrev Idx (n : ℕ) := Fin n × Fin n × Fin n

/-- Composition of kernels. -/
def comp (K L : Idx n → Idx n → R) : Idx n → Idx n → R :=
  fun x z => ∑ y : Idx n, K x y * L y z

/-- Cup–cap on strands one and two. -/
def e1 (E F : Fin n → Fin n → R) : Idx n → Idx n → R :=
  fun x y => E x.1 x.2.1 * F y.1 y.2.1 * (if x.2.2 = y.2.2 then 1 else 0)

/-- Cup–cap on strands two and three. -/
def e2 (E F : Fin n → Fin n → R) : Idx n → Idx n → R :=
  fun x y => (if x.1 = y.1 then 1 else 0) * E x.2.1 x.2.2 * F y.2.1 y.2.2

/-- Snake identities give `e₁ e₂ = E_{ij} [w₁ = k] F_{w₂ w₃}`. -/
theorem e12_apply (E F : Fin n → Fin n → R)
    (hFE : ∀ a b, ∑ r, F a r * E r b = if a = b then 1 else 0)
    (i j k : Fin n) (w : Idx n) :
    comp (e1 E F) (e2 E F) (i, j, k) w
      = E i j * (if w.1 = k then 1 else 0) * F w.2.1 w.2.2 := by
  obtain ⟨w1, w2, w3⟩ := w
  simp only [comp, e1, e2, Fintype.sum_prod_type]
  have : ∀ p r : Fin n, ∑ s : Fin n,
      E i j * F p r * (if k = s then (1 : R) else 0) *
        ((if p = w1 then 1 else 0) * E r s * F w2 w3)
      = E i j * F p r * ((if p = w1 then 1 else 0) * E r k * F w2 w3) := by
    intro p r
    simp [mul_ite, mul_zero, mul_one, Finset.sum_ite_eq]
  simp_rw [this]
  have h2 : ∀ p : Fin n, ∑ r : Fin n, E i j * F p r * ((if p = w1 then 1 else 0) * E r k * F w2 w3)
      = E i j * (if p = w1 then 1 else 0) * F w2 w3 * ∑ r, F p r * E r k := by
    intro p; rw [mul_sum]; refine sum_congr rfl (fun r _ => by ring)
  simp_rw [h2, hFE]
  simp only [mul_ite, mul_one, mul_zero, ite_mul, zero_mul]
  by_cases h : w1 = k
  · subst h; simp
  · simp [h, Ne.symm h]

/-- **`e₁ e₂ e₁ = e₁` at every rank**, from the two snake identities. -/
theorem e121 (E F : Fin n → Fin n → R)
    (hFE : ∀ a b, ∑ r, F a r * E r b = if a = b then 1 else 0)
    (hEF : ∀ a b, ∑ r, E a r * F r b = if a = b then 1 else 0) :
    comp (comp (e1 E F) (e2 E F)) (e1 E F) = e1 E F := by
  funext x z
  obtain ⟨i, j, k⟩ := x
  obtain ⟨z1, z2, z3⟩ := z
  show ∑ w : Idx n, comp (e1 E F) (e2 E F) (i, j, k) w * e1 E F w (z1, z2, z3) = _
  simp_rw [e12_apply E F hFE i j k]
  simp only [e1, Fintype.sum_prod_type]
  have : ∀ w1 w2 : Fin n, ∑ w3 : Fin n,
      E i j * (if w1 = k then (1 : R) else 0) * F w2 w3 *
        (E w1 w2 * F z1 z2 * (if w3 = z3 then 1 else 0))
      = E i j * (if w1 = k then 1 else 0) * F w2 z3 * (E w1 w2 * F z1 z2) := by
    intro w1 w2; simp [mul_ite, mul_zero, mul_one, Finset.sum_ite_eq']
  simp_rw [this]
  simp only [ite_mul, zero_mul, mul_ite, mul_zero, mul_one]
  have hk : ∀ x : Fin n, (∑ x1 : Fin n, if x = k then E i j * F x1 z3 * (E x x1 * F z1 z2) else 0)
      = if x = k then ∑ x1, E i j * F x1 z3 * (E x x1 * F z1 z2) else 0 := by
    intro x; split_ifs <;> simp
  simp_rw [hk, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  have h3 : ∑ w2 : Fin n, E i j * F w2 z3 * (E k w2 * F z1 z2)
      = E i j * F z1 z2 * ∑ w2, E k w2 * F w2 z3 := by
    rw [mul_sum]; refine sum_congr rfl (fun r _ => by ring)
  rw [h3, hEF]
  simp [e1]

/-- Snake identities give `e₂ e₁ = E_{jk} [i = w₃] F_{w₁ w₂}`. -/
theorem e21_apply (E F : Fin n → Fin n → R)
    (hEF : ∀ a b, ∑ r, E a r * F r b = if a = b then 1 else 0)
    (i j k : Fin n) (w : Idx n) :
    comp (e2 E F) (e1 E F) (i, j, k) w
      = E j k * (if i = w.2.2 then 1 else 0) * F w.1 w.2.1 := by
  obtain ⟨w1, w2, w3⟩ := w
  simp only [comp, e1, e2, Fintype.sum_prod_type]
  have step : ∀ p : Fin n, (∑ r : Fin n, ∑ t : Fin n,
      (if i = p then (1 : R) else 0) * E j k * F r t * (E p r * F w1 w2 * (if t = w3 then 1 else 0)))
      = if i = p then E j k * F w1 w2 * ∑ r, E p r * F r w3 else 0 := by
    intro p
    split_ifs with h
    · simp only [one_mul, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]
      rw [mul_sum]; exact sum_congr rfl (fun r _ => by ring)
    · simp
  simp_rw [step, Finset.sum_ite_eq, Finset.mem_univ, if_true, hEF]
  simp only [mul_ite, mul_one, mul_zero, ite_mul, zero_mul]

/-- **`e₂ e₁ e₂ = e₂` at every rank**, the mirror of `e121`. -/
theorem e212 (E F : Fin n → Fin n → R)
    (hFE : ∀ a b, ∑ r, F a r * E r b = if a = b then 1 else 0)
    (hEF : ∀ a b, ∑ r, E a r * F r b = if a = b then 1 else 0) :
    comp (comp (e2 E F) (e1 E F)) (e2 E F) = e2 E F := by
  funext x z
  obtain ⟨i, j, k⟩ := x
  obtain ⟨z1, z2, z3⟩ := z
  show ∑ w : Idx n, comp (e2 E F) (e1 E F) (i, j, k) w * e2 E F w (z1, z2, z3) = _
  simp_rw [e21_apply E F hEF i j k]
  simp only [e2, Fintype.sum_prod_type]
  have step : ∀ w1 : Fin n, (∑ w2 : Fin n, ∑ w3 : Fin n,
      E j k * (if i = w3 then (1 : R) else 0) * F w1 w2 *
        ((if w1 = z1 then 1 else 0) * E w2 w3 * F z2 z3))
      = if w1 = z1 then E j k * F z2 z3 * ∑ w2, F w1 w2 * E w2 i else 0 := by
    intro w1
    split_ifs with h
    · simp only [one_mul, mul_ite, mul_one, mul_zero, ite_mul, zero_mul, Finset.sum_ite_eq,
        Finset.mem_univ, if_true]
      rw [mul_sum]; exact sum_congr rfl (fun r _ => by ring)
    · simp
  simp_rw [step, Finset.sum_ite_eq', Finset.mem_univ, if_true, hFE]
  simp only [mul_ite, mul_one, mul_zero]
  by_cases h : z1 = i
  · subst h; simp
  · simp [h, Ne.symm h]

/-- The loop value `δ = ε ∘ η = Σ F_{pr} E_{pr}`. -/
def loop (E F : Fin n → Fin n → R) : R := ∑ p, ∑ r, F p r * E p r

/-- **`e₁² = δ e₁`**: closing the cup against the cap gives the loop value. -/
theorem e11 (E F : Fin n → Fin n → R) :
    comp (e1 E F) (e1 E F) = fun x z => loop E F * e1 E F x z := by
  funext x z
  obtain ⟨i, j, k⟩ := x
  obtain ⟨z1, z2, z3⟩ := z
  simp only [comp, e1, loop, Fintype.sum_prod_type]
  have step : ∀ p r : Fin n, (∑ s : Fin n,
      E i j * F p r * (if k = s then (1 : R) else 0) * (E p r * F z1 z2 * (if s = z3 then 1 else 0)))
      = F p r * E p r * (E i j * F z1 z2 * (if k = z3 then 1 else 0)) := by
    intro p r
    rw [Finset.sum_eq_single k]
    · by_cases h : k = z3
      · subst h; simp; ring
      · simp [h]
    · intro b _ hb; simp [Ne.symm hb]
    · simp
  simp_rw [step, ← Finset.sum_mul]

/-- **`e₂² = δ e₂`**. -/
theorem e22 (E F : Fin n → Fin n → R) :
    comp (e2 E F) (e2 E F) = fun x z => loop E F * e2 E F x z := by
  funext x z
  obtain ⟨i, j, k⟩ := x
  obtain ⟨z1, z2, z3⟩ := z
  simp only [comp, e2, loop, Fintype.sum_prod_type]
  have step : ∀ p : Fin n, (∑ r : Fin n, ∑ s : Fin n,
      (if i = p then (1 : R) else 0) * E j k * F r s * ((if p = z1 then 1 else 0) * E r s * F z2 z3))
      = if i = p then (∑ r, ∑ s, F r s * E r s) * ((if p = z1 then 1 else 0) * E j k * F z2 z3)
        else 0 := by
    intro p
    by_cases h : i = p
    · simp only [h, if_true]
      rw [Finset.sum_mul]; refine Finset.sum_congr rfl (fun r _ => ?_)
      rw [Finset.sum_mul]; refine Finset.sum_congr rfl (fun s _ => by ring)
    · simp [h]
  simp_rw [step, Finset.sum_ite_eq, Finset.mem_univ, if_true]

/-- **Braid relation from Temperley–Lieb**, in any algebra over a commutative ring. -/
theorem braid_of_tl {A : Type*} [Ring A] [Algebra R A] (e₁ e₂ : A) (a b δ : R)
    (h1 : e₁ * e₁ = δ • e₁) (h2 : e₂ * e₂ = δ • e₂)
    (h121 : e₁ * e₂ * e₁ = e₁) (h212 : e₂ * e₁ * e₂ = e₂) :
    (a • 1 + b • e₁) * (a • 1 + b • e₂) * (a • 1 + b • e₁)
        - (a • 1 + b • e₂) * (a • 1 + b • e₁) * (a • 1 + b • e₂)
      = (b * (a * a + a * b * δ + b * b)) • (e₁ - e₂) := by
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_smul, one_mul, mul_one,
    ← mul_assoc, h1, h2, h121, h212]
  module

end QOU.BraidsAndKnots.SnakeBraidEveryRank
