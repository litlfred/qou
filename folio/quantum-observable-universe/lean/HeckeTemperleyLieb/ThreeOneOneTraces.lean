import HeckeTemperleyLieb.ProductTrace

/-!
# The pair and triple characters of `S^{[3,1,1]}` in `H₅`, ring-first

Over any commutative ring `R` and any seminormal data `D` (so `q q⁻¹ = 1`, `a(1) = q`,
`a(x) + a(−x) = h` with `h = q − q⁻¹`, and the Yang–Baxter relation for `a`), the seminormal
representation of `H₅` on the six standard tableaux of shape `[3,1,1]` has

  `tr(σ_i σ_j) = h² − 2`       for `|i − j| ≥ 2`,
  `tr(σ_i σ_{i+1}) = h²`,
  `tr(σ_i σ_{i+1} σ_{i+2}) = −h`,

for every admissible `i, j`. By `ProductTrace` each trace is the sum over the six tableaux of
the products of the diagonal weights `a(ρ)`. The multiset of axial-distance tuples is read off
by kernel evaluation over the finitely many fillings of the five cells, and the resulting
polynomial identities use only `q q⁻¹ = 1`, `a(1) = q`, `a(x) + a(−x) = h`,
`a(2)(q + q⁻¹) = q²`, `a(3)(a(2) + q⁻¹) = q a(2)` and `a(4)(a(3) + q⁻¹) = q a(3)` (the last
three are Yang–Baxter at `(1, 1)`, `(2, 1)` and `(3, 1)`).

Base ring: generic `[CommRing R]`. No division, no matrix statement.

-- Ref: [hoefsmit1974] Hoefsmit, PhD thesis (UBC 1974), the seminormal form.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.ThreeOneOneTraces

open QOU.BraidKnot.SeminormalGeneral QOU.SchurWeyl.ProductTrace

/-- The Young diagram `[3, 1, 1]`. -/
def mu311 : YoungDiagram where
  cells := {(0, 0), (0, 1), (0, 2), (1, 0), (2, 0)}
  isLowerSet := by
    intro a b hab ha
    simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff,
      Set.mem_singleton_iff] at ha ⊢
    obtain ⟨h1, h2⟩ := Prod.mk_le_mk.mp hab
    rcases b with ⟨b1, b2⟩; rcases a with ⟨a1, a2⟩
    simp only [Prod.mk.injEq] at ha ⊢
    omega

/-- The shape has six standard tableaux. -/
theorem card_syt : Fintype.card (SYT mu311 5) = 6 := by decide +kernel

/-! ## Axial-distance tuples, by kernel evaluation -/

theorem ax02 : (Finset.univ : Finset (SYT mu311 5)).val.map
    (fun T => (ax T.1 0, ax T.1 2)) = {(1, -3), (1, 3), (1, -1), (-1, 1), (-1, -3), (-1, 3)} := by
  decide +kernel

theorem ax03 : (Finset.univ : Finset (SYT mu311 5)).val.map
    (fun T => (ax T.1 0, ax T.1 3)) = {(1, -1), (1, -4), (1, 4), (-1, -4), (-1, 4), (-1, 1)} := by
  decide +kernel

theorem ax13 : (Finset.univ : Finset (SYT mu311 5)).val.map
    (fun T => (ax T.1 1, ax T.1 3)) = {(1, -1), (-2, -4), (-2, 4), (2, -4), (2, 4), (-1, 1)} := by
  decide +kernel

theorem ax01 : (Finset.univ : Finset (SYT mu311 5)).val.map
    (fun T => (ax T.1 0, ax T.1 1)) = {(1, 1), (1, -2), (1, -2), (-1, 2), (-1, 2), (-1, -1)} := by
  decide +kernel

theorem ax12 : (Finset.univ : Finset (SYT mu311 5)).val.map
    (fun T => (ax T.1 1, ax T.1 2)) = {(1, -3), (-2, 3), (-2, -1), (2, 1), (2, -3), (-1, 3)} := by
  decide +kernel

theorem ax23 : (Finset.univ : Finset (SYT mu311 5)).val.map
    (fun T => (ax T.1 2, ax T.1 3)) = {(-3, -1), (3, -4), (-1, 4), (1, -4), (-3, 4), (3, 1)} := by
  decide +kernel

theorem ax012 : (Finset.univ : Finset (SYT mu311 5)).val.map
    (fun T => (ax T.1 0, ax T.1 1, ax T.1 2)) =
      {(1, 1, -3), (1, -2, 3), (1, -2, -1), (-1, 2, 1), (-1, 2, -3), (-1, -1, 3)} := by
  decide +kernel

theorem ax123 : (Finset.univ : Finset (SYT mu311 5)).val.map
    (fun T => (ax T.1 1, ax T.1 2, ax T.1 3)) =
      {(1, -3, -1), (-2, 3, -4), (-2, -1, 4), (2, 1, -4), (2, -3, 4), (-1, 3, 1)} := by
  decide +kernel

/-- A sum over the tableaux through a computed multiset of tuples. -/
theorem sum_of_map {β : Type*} {R : Type*} [CommRing R] (φ : SYT mu311 5 → β) (g : β → R)
    {M : Multiset β} (h : (Finset.univ : Finset (SYT mu311 5)).val.map φ = M) :
    ∑ T : SYT mu311 5, g (φ T) = (M.map g).sum := by
  rw [Finset.sum_eq_multiset_sum, ← h, Multiset.map_map]
  rfl

/-! ## The values -/

variable {R : Type*} [CommRing R] (D : SeminormalData R)

/-- The scalar relations used below. -/
theorem a_neg (x : ℤ) (hx : x ≠ 0) : D.a (-x) = (D.q - D.qi) - D.a x := by
  linear_combination D.a_add_neg x hx

theorem a_neg_one : D.a (-1) = -D.qi := by
  rw [a_neg D 1 one_ne_zero, D.a_one]; ring

theorem a_two : D.a 2 * (D.q + D.qi) = D.q ^ 2 := by
  have := D.yb 1 1 one_ne_zero one_ne_zero (by norm_num)
  rw [D.a_one] at this
  norm_num at this
  linear_combination -this

theorem a_three : D.a 3 * (D.a 2 + D.qi) = D.q * D.a 2 := by
  have := D.yb 2 1 (by norm_num) one_ne_zero (by norm_num)
  rw [D.a_one] at this
  norm_num at this
  linear_combination -this

theorem a_four : D.a 4 * (D.a 3 + D.qi) = D.q * D.a 3 := by
  have := D.yb 3 1 (by norm_num) one_ne_zero (by norm_num)
  rw [D.a_one] at this
  norm_num at this
  linear_combination -this

/-- The operator `σ_{i+1}` on `S^{[3,1,1]}`. -/
abbrev s (i : Fin 4) : Module.End R (SYT mu311 5 → R) := G D i

/-- **`χ(σ_i σ_j) = h² − 2` for `|i − j| ≥ 2`** (the three pairs `(1,3), (1,4), (2,4)`). -/
theorem trace_far :
    LinearMap.trace R _ (s D 0 * s D 2) = (D.q - D.qi) ^ 2 - 2 ∧
    LinearMap.trace R _ (s D 0 * s D 3) = (D.q - D.qi) ^ 2 - 2 ∧
    LinearMap.trace R _ (s D 1 * s D 3) = (D.q - D.qi) ^ 2 - 2 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [trace_pair D (by decide),
      sum_of_map (fun T => (ax T.1 0, ax T.1 2)) (fun x => D.a x.1 * D.a x.2) ax02]
    simp only [Multiset.insert_eq_cons, Multiset.map_cons, Multiset.sum_cons,
      Multiset.map_singleton, Multiset.sum_singleton]
    rw [a_neg D 3 (by norm_num), a_neg_one, D.a_one]
    linear_combination (-2 : R) * D.q_mul_qi
  · rw [trace_pair D (by decide),
      sum_of_map (fun T => (ax T.1 0, ax T.1 3)) (fun x => D.a x.1 * D.a x.2) ax03]
    simp only [Multiset.insert_eq_cons, Multiset.map_cons, Multiset.sum_cons,
      Multiset.map_singleton, Multiset.sum_singleton]
    rw [a_neg D 4 (by norm_num), a_neg_one, D.a_one]
    linear_combination (-2 : R) * D.q_mul_qi
  · rw [trace_pair D (by decide),
      sum_of_map (fun T => (ax T.1 1, ax T.1 3)) (fun x => D.a x.1 * D.a x.2) ax13]
    simp only [Multiset.insert_eq_cons, Multiset.map_cons, Multiset.sum_cons,
      Multiset.map_singleton, Multiset.sum_singleton]
    rw [a_neg D 4 (by norm_num), a_neg D 2 (by norm_num), a_neg_one, D.a_one]
    linear_combination (-2 : R) * D.q_mul_qi

/-- **`χ(σ_i σ_{i+1}) = h²`** for `i = 1, 2, 3`. -/
theorem trace_adjacent :
    LinearMap.trace R _ (s D 0 * s D 1) = (D.q - D.qi) ^ 2 ∧
    LinearMap.trace R _ (s D 1 * s D 2) = (D.q - D.qi) ^ 2 ∧
    LinearMap.trace R _ (s D 2 * s D 3) = (D.q - D.qi) ^ 2 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [trace_pair D (by decide),
      sum_of_map (fun T => (ax T.1 0, ax T.1 1)) (fun x => D.a x.1 * D.a x.2) ax01]
    simp only [Multiset.insert_eq_cons, Multiset.map_cons, Multiset.sum_cons,
      Multiset.map_singleton, Multiset.sum_singleton]
    rw [a_neg D 2 (by norm_num), a_neg_one, D.a_one]
    linear_combination (-2 : R) * a_two D
  · rw [trace_pair D (by decide),
      sum_of_map (fun T => (ax T.1 1, ax T.1 2)) (fun x => D.a x.1 * D.a x.2) ax12]
    simp only [Multiset.insert_eq_cons, Multiset.map_cons, Multiset.sum_cons,
      Multiset.map_singleton, Multiset.sum_singleton]
    rw [a_neg D 3 (by norm_num), a_neg D 2 (by norm_num), a_neg_one, D.a_one]
    linear_combination (-2 : R) * a_three D
  · rw [trace_pair D (by decide),
      sum_of_map (fun T => (ax T.1 2, ax T.1 3)) (fun x => D.a x.1 * D.a x.2) ax23]
    simp only [Multiset.insert_eq_cons, Multiset.map_cons, Multiset.sum_cons,
      Multiset.map_singleton, Multiset.sum_singleton]
    rw [a_neg D 4 (by norm_num), a_neg D 3 (by norm_num), a_neg_one, D.a_one]
    linear_combination (-2 : R) * a_four D

/-- **`χ(σ_i σ_{i+1} σ_{i+2}) = −h`** for `i = 1, 2`. -/
theorem trace_triple_adjacent :
    LinearMap.trace R _ (s D 0 * s D 1 * s D 2) = -(D.q - D.qi) ∧
    LinearMap.trace R _ (s D 1 * s D 2 * s D 3) = -(D.q - D.qi) := by
  refine ⟨?_, ?_⟩
  · rw [trace_triple D (by decide) (by decide) (by decide),
      sum_of_map (fun T => (ax T.1 0, ax T.1 1, ax T.1 2))
        (fun x => D.a x.1 * D.a x.2.1 * D.a x.2.2) ax012]
    simp only [Multiset.insert_eq_cons, Multiset.map_cons, Multiset.sum_cons,
      Multiset.map_singleton, Multiset.sum_singleton]
    rw [a_neg D 3 (by norm_num), a_neg D 2 (by norm_num), a_neg_one, D.a_one]
    linear_combination -(D.q - D.qi) * (D.q_mul_qi + a_two D + a_three D)
  · rw [trace_triple D (by decide) (by decide) (by decide),
      sum_of_map (fun T => (ax T.1 1, ax T.1 2, ax T.1 3))
        (fun x => D.a x.1 * D.a x.2.1 * D.a x.2.2) ax123]
    simp only [Multiset.insert_eq_cons, Multiset.map_cons, Multiset.sum_cons,
      Multiset.map_singleton, Multiset.sum_singleton]
    rw [a_neg D 4 (by norm_num), a_neg D 3 (by norm_num), a_neg D 2 (by norm_num), a_neg_one,
      D.a_one]
    linear_combination -(D.q - D.qi) * (D.q_mul_qi + a_three D + a_four D)

/-- **The pair and triple characters of `S^{[3,1,1]}`**, all admissible indices. -/
theorem pair_triple_characters :
    (LinearMap.trace R _ (s D 0 * s D 2) = (D.q - D.qi) ^ 2 - 2 ∧
      LinearMap.trace R _ (s D 0 * s D 3) = (D.q - D.qi) ^ 2 - 2 ∧
      LinearMap.trace R _ (s D 1 * s D 3) = (D.q - D.qi) ^ 2 - 2) ∧
    (LinearMap.trace R _ (s D 0 * s D 1) = (D.q - D.qi) ^ 2 ∧
      LinearMap.trace R _ (s D 1 * s D 2) = (D.q - D.qi) ^ 2 ∧
      LinearMap.trace R _ (s D 2 * s D 3) = (D.q - D.qi) ^ 2) ∧
    (LinearMap.trace R _ (s D 0 * s D 1 * s D 2) = -(D.q - D.qi) ∧
      LinearMap.trace R _ (s D 1 * s D 2 * s D 3) = -(D.q - D.qi)) :=
  ⟨trace_far D, trace_adjacent D, trace_triple_adjacent D⟩

end QOU.SchurWeyl.ThreeOneOneTraces
