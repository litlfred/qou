import MathlibExt.Electrical.Kirchhoff

/-!
# Two lids over a facet: the chiral / anti-chiral cone network

A facet is a finite set `E` of points (for a polygon with its centre: the corners and the centre),
joined among themselves by arbitrary symmetric nonnegative conductances `c`. An upper lid `top` is
joined to each point `x` with conductance `w x * q`, a lower lid `bot` with conductance `w x * qi`,
and the two lids to each other by an axial conductance `a`. Here `q * qi = 1`, so `qi = q⁻¹`, and
`w x > 0` counts how many lid edges reach `x` (it is `1` for a single facet; on a surface whose
lids are all joined it is the number of facets at `x`). Write `δ = q + qi` and `W = Σ w x`.

* `lidCone_effRes`: `R_eff(top, bot) = δ / (W + a δ)`, for every facet conductance `c`.
* `lidCone_effCond`: `C_eff(top, bot) = R_eff⁻¹ = W / δ + a` (stated on `effRes⁻¹`, which is
  `Network.effCond` of `TopologicalFoldingRebound`, so this file needs only `Kirchhoff`).
* `lidCone_facet_equipotential`: the potential of the unit current is `q / (W + a δ)` at every
  facet point, so no current runs inside the facet.
* `lidCone_swap`: exchanging the lids (`q ↔ qi`) does not change `R_eff`.
* `lidCone_centred_polygon`: an `n`-gon with its centre and no axis (`2n` tetrahedra sharing the
  centre) has `C_eff = (n + 1)/δ`.
* `lidCone_axis_agree_iff`: the `n`-gon cut round a direct axis `a` without a centre has
  `C_eff = n/δ + a`, and this equals the centred value iff `a = 1/δ`.
* `capCup_path_resistance`: one path `top → x → bot` has resistance `1/q + 1/qi = δ`.

This generalises the triangular bipyramid of `QOU.Core.ElectricalFoldingRebound`
(`bipyramid_conductance_and_pachner23_stiffening`: `3/[2]_q` and `(3 + [2]_q)/[2]_q`), which is the
case `E = Fin 3`, `w = 1`, `a ∈ {0, 1}`. Pure network arithmetic over an ordered
field; no physical claim.
-/

set_option autoImplicit false

namespace MathlibExt.Electrical.FacetLidCone

open Finset Network

variable {E : Type*} [Fintype E] [DecidableEq E]
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The upper lid. -/
abbrev top : Fin 2 ⊕ E := Sum.inl 0
/-- The lower lid. -/
abbrev bot : Fin 2 ⊕ E := Sum.inl 1

/-- The conductance function of the lid cone. -/
def lidC (q qi a : K) (w : E → K) (c : E → E → K) : Fin 2 ⊕ E → Fin 2 ⊕ E → K
  | Sum.inl i, Sum.inl j => if i = j then 0 else a
  | Sum.inl i, Sum.inr x => if i = 0 then w x * q else w x * qi
  | Sum.inr x, Sum.inl i => if i = 0 then w x * q else w x * qi
  | Sum.inr x, Sum.inr y => c x y

/-- The lid cone over a facet `E`. -/
def lidNet (q qi a : K) (w : E → K) (c : E → E → K)
    (hq : 0 ≤ q) (hqi : 0 ≤ qi) (ha : 0 ≤ a) (hw : ∀ x, 0 ≤ w x)
    (hcs : ∀ x y, c x y = c y x) (hcn : ∀ x y, 0 ≤ c x y) : Network (Fin 2 ⊕ E) K where
  c := lidC q qi a w c
  symm u v := by
    rcases u with i | x <;> rcases v with j | y <;> simp only [lidC]
    · by_cases h : i = j
      · simp [h]
      · simp [h, Ne.symm h]
    · exact hcs x y
  nonneg u v := by
    rcases u with i | x <;> rcases v with j | y <;> simp only [lidC]
    · split_ifs <;> first | exact le_rfl | exact ha
    · split_ifs <;> first | exact mul_nonneg (hw y) hq | exact mul_nonneg (hw y) hqi
    · split_ifs <;> first | exact mul_nonneg (hw x) hq | exact mul_nonneg (hw x) hqi
    · exact hcn x y

section

variable {q qi a : K} {w : E → K} {c : E → E → K}
  (hq : 0 < q) (hqi : 0 < qi) (ha : 0 ≤ a) (hw : ∀ x, 0 < w x)
  (hcs : ∀ x y, c x y = c y x) (hcn : ∀ x y, 0 ≤ c x y)

omit [Fintype E] [DecidableEq E] in
/-- The lid cone over a nonempty facet is connected. -/
theorem lidNet_connected [Nonempty E] :
    (lidNet q qi a w c hq.le hqi.le ha (fun x => (hw x).le) hcs hcn).Connected := by
  set N := lidNet q qi a w c hq.le hqi.le ha (fun x => (hw x).le) hcs hcn
  obtain ⟨x₀⟩ := ‹Nonempty E›
  have hTx : ∀ x, N.Adj top (Sum.inr x) := fun x => by
    simp [Network.Adj, N, lidNet, lidC, mul_pos (hw x) hq]
  have hxT : ∀ x, N.Adj (Sum.inr x) top := fun x => by
    simp [Network.Adj, N, lidNet, lidC, mul_pos (hw x) hq]
  have hBx : N.Adj bot (Sum.inr x₀) := by
    simp [Network.Adj, N, lidNet, lidC, mul_pos (hw x₀) hqi]
  have hxB : N.Adj (Sum.inr x₀) bot := by
    simp [Network.Adj, N, lidNet, lidC, mul_pos (hw x₀) hqi]
  have hto : ∀ u, Relation.ReflTransGen N.Adj u top := by
    rintro (i | x)
    · fin_cases i
      · exact Relation.ReflTransGen.refl
      · exact (Relation.ReflTransGen.single hBx).tail (hxT x₀)
    · exact Relation.ReflTransGen.single (hxT x)
  have fr : ∀ v, Relation.ReflTransGen N.Adj top v := by
    rintro (j | y)
    · fin_cases j
      · exact Relation.ReflTransGen.refl
      · exact (Relation.ReflTransGen.single (hTx x₀)).tail hxB
    · exact Relation.ReflTransGen.single (hTx y)
  exact fun u v => (hto u).trans (fr v)

/-- The potential of the unit current from `top` to `bot`. -/
noncomputable def lidPot (q qi a W : K) : Fin 2 ⊕ E → K
  | Sum.inl i => if i = 0 then (q + qi) / (W + a * (q + qi)) else 0
  | Sum.inr _ => q / (W + a * (q + qi))

theorem lidNet_lap_lidPot [Nonempty E] (hqq : q * qi = 1) :
    (lidNet q qi a w c hq.le hqi.le ha (fun x => (hw x).le) hcs hcn).lap
      (lidPot q qi a (∑ x, w x)) = unitSrc top bot := by
  obtain ⟨x₀⟩ := ‹Nonempty E›
  have hW : 0 < ∑ x, w x := Finset.sum_pos (fun x _ => hw x) ⟨x₀, Finset.mem_univ _⟩
  have hD : ∑ x, w x + a * (q + qi) ≠ 0 := by positivity
  funext u
  rcases u with i | x
  · fin_cases i
    · simp only [Network.lap, Fintype.sum_sum_type, Fin.sum_univ_two, lidNet, lidC, lidPot,
        unitSrc]
      simp only [Fin.isValue, Fin.zero_eta, Sum.inl.injEq, if_true, if_false,
        one_ne_zero, zero_ne_one, sub_self, mul_zero, zero_add, sub_zero]
      simp only [← Finset.sum_mul]
      field_simp
      linear_combination (∑ x, w x) * hqq
    · simp only [Network.lap, Fintype.sum_sum_type, Fin.sum_univ_two, lidNet, lidC, lidPot,
        unitSrc]
      simp only [Fin.isValue, Fin.mk_one, Sum.inl.injEq, if_true, if_false,
        one_ne_zero, sub_self, mul_zero, add_zero, zero_sub]
      simp only [← Finset.sum_mul]
      field_simp
      linear_combination (-(∑ x, w x)) * hqq
  · simp only [Network.lap, Fintype.sum_sum_type, Fin.sum_univ_two, lidNet, lidC, lidPot,
      unitSrc]
    simp only [Fin.isValue, reduceCtorEq, if_true, if_false, one_ne_zero, sub_self, mul_zero,
      Finset.sum_const_zero, add_zero, sub_zero]
    field_simp
    ring

/-- **Effective resistance between the lids.** `R_eff(top, bot) = δ / (W + a δ)`, `δ = q + qi`,
`W = Σ w`, for every facet conductance `c`. -/
theorem lidCone_effRes [Nonempty E] (hqq : q * qi = 1) :
    (lidNet q qi a w c hq.le hqi.le ha (fun x => (hw x).le) hcs hcn).effRes top bot =
      (q + qi) / (∑ x, w x + a * (q + qi)) := by
  rw [Network.effRes_eq _ (Network.liouville_of_connected _ (lidNet_connected hq hqi ha hw hcs hcn))
    (lidNet_lap_lidPot hq hqi ha hw hcs hcn hqq)]
  simp [lidPot]

/-- **Effective conductance between the lids.** `C_eff(top, bot) = W/δ + a`. -/
theorem lidCone_effCond [Nonempty E] (hqq : q * qi = 1) :
    ((lidNet q qi a w c hq.le hqi.le ha (fun x => (hw x).le) hcs hcn).effRes top bot)⁻¹ =
      (∑ x, w x) / (q + qi) + a := by
  rw [lidCone_effRes hq hqi ha hw hcs hcn hqq]
  have : q + qi ≠ 0 := by positivity
  field_simp

omit [DecidableEq E] [LinearOrder K] [IsStrictOrderedRing K] in
/-- **No current inside the facet.** Every facet point carries the same potential `q/(W + a δ)`,
so every facet edge carries zero current. -/
theorem lidCone_facet_equipotential (x y : E) :
    lidPot (E := E) q qi a (∑ x, w x) (Sum.inr x) = q / (∑ x, w x + a * (q + qi)) ∧
    c x y * (lidPot (E := E) q qi a (∑ x, w x) (Sum.inr x) -
      lidPot (E := E) q qi a (∑ x, w x) (Sum.inr y)) = 0 := by
  simp [lidPot]

end

/-- **An `n`-gon with its centre** (`E = Fin (n + 1)`, `w = 1`, no axis): the `2n` tetrahedra
sharing the centre give `C_eff = (n + 1)/δ`, for every rim and spoke conductance. -/
theorem lidCone_centred_polygon (n : ℕ) {q qi : K} (hq : 0 < q) (hqi : 0 < qi) (hqq : q * qi = 1)
    (c : Fin (n + 1) → Fin (n + 1) → K)
    (hcs : ∀ x y, c x y = c y x) (hcn : ∀ x y, 0 ≤ c x y) :
    ((lidNet q qi 0 (fun _ => (1 : K)) c hq.le hqi.le le_rfl (fun _ => zero_le_one) hcs hcn).effRes
      top bot)⁻¹ = (n + 1) / (q + qi) := by
  rw [lidCone_effCond hq hqi le_rfl (fun _ => one_pos) hcs hcn hqq]
  simp

/-- **Centre or axis.** The `n`-gon cut round a direct axis `a` without a centre has
`C_eff = n/δ + a`; it equals the centred value `(n + 1)/δ` iff `a = 1/δ`, which is the series of
the two half-spokes `q`, `qi` through the centre. -/
theorem lidCone_axis_agree_iff (n : ℕ) [NeZero n] {q qi a : K} (hq : 0 < q) (hqi : 0 < qi)
    (ha : 0 ≤ a) (hqq : q * qi = 1)
    (c : Fin n → Fin n → K) (hcs : ∀ x y, c x y = c y x) (hcn : ∀ x y, 0 ≤ c x y) :
    ((lidNet q qi a (fun _ => (1 : K)) c hq.le hqi.le ha (fun _ => zero_le_one) hcs hcn).effRes
      top bot)⁻¹ = n / (q + qi) + a ∧
    ((n : K) / (q + qi) + a = (n + 1) / (q + qi) ↔ a = 1 / (q + qi)) := by
  have hd : q + qi ≠ 0 := by positivity
  refine ⟨?_, ?_⟩
  · rw [lidCone_effCond hq hqi ha (fun _ => one_pos) hcs hcn hqq]
    simp
  · constructor
    · intro h
      field_simp at h ⊢
      linear_combination h
    · intro h
      rw [h]
      field_simp

/-- **Exchanging the lids does not change the response.** The value `δ/(W + a δ)` is symmetric
under the bar involution `q ↔ qi`. -/
theorem lidCone_swap {F : Type*} [Field F] (q qi a W : F) :
    (q + qi) / (W + a * (q + qi)) = (qi + q) / (W + a * (qi + q)) := by
  rw [add_comm q qi]

/-- **One cap–cup path through a corner** (`top → x` of conductance `q`, then `x → bot` of
conductance `qi`) has resistance `1/q + 1/qi = q + qi`, the loop value `δ`. -/
theorem capCup_path_resistance {F : Type*} [Field F] {q qi : F} (hqq : q * qi = 1) :
    1 / q + 1 / qi = q + qi := by
  have hq : q ≠ 0 := left_ne_zero_of_mul_eq_one hqq
  have hqi : qi ≠ 0 := right_ne_zero_of_mul_eq_one hqq
  field_simp
  linear_combination (-(q + qi)) * hqq

end MathlibExt.Electrical.FacetLidCone
