import BraidKnotOctonion.OneLoop.Invariant

/-!
# The one-loop invariant does not depend on the choices: the proof

* `twiceOneLoop_quad`: a change of the quad type.
* `twiceOneLoop_omitted`: a change of the edge that is left out.
* `twiceOneLoop_isotopic`: a change of the meridian loop in its isotopy class.
* `twiceOneLoop_reverse`: a change of the direction of the meridian loop.
* `twiceOneLoop_flat`: a change of the flattening.
* `dimofte_garoufalidis_theorem_1_3`, `dimofte_garoufalidis_theorem_1_3_domain`: the theorem.

*Proof.* A change of the quad type multiplies a column by `-z` and the monomial by `± z⁻¹`. The rows
of all edges add up to `0`, so a change of the omitted edge does not change the determinant. A
fundamental move of the curve adds the row of an edge to its row. For two flattenings,
`exists_double` gives the square of the quotient of the monomials as `(-1)^s` with an even number
`s`.

-- Ref: [dimofte-garoufalidis-2013] arXiv:1202.6268, Theorem 1.3 and §§3.2–3.5.
-/

set_option autoImplicit false

namespace OneLoop

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing Finset

variable {n : ℕ} (T : Triangulation n) {R : Type*} [CommRing R]

/-! ### The quad type -/

theorem IsShape.prod {x : Fin n × Fin 3 → Rˣ} (hx : IsShape x) (i : Fin n) (c : Fin 3) :
    x (i, c) * x (i, c + 1) * x (i, c + 2) = -1 := by
  have h1 := hx i c
  have h2 := hx i (c + 1)
  rw [show c + 1 + 1 = c + 2 by omega] at h2
  ext
  push_cast
  linear_combination -h2 - (x (i, c + 2) : R) * h1

/-- The data of a tetrahedron for the quad types `q` and `q'` differ by a factor of the column, by
its inverse, and by a sign. -/
def QuadRel (x : Fin n × Fin 3 → Rˣ) (f : Fin n × Fin 3 → ℤ) (i : Fin n) (q q' : Fin 3) : Prop :=
  ∃ m s : Rˣ, s * s = 1 ∧ (∀ H, entry x q' H i = entry x q H i * m) ∧
    monomial x q' f i = m⁻¹ * s * monomial x q f i

theorem quadRel_succ {x : Fin n × Fin 3 → Rˣ} (hx : IsShape x) {f : Fin n × Fin 3 → ℤ}
    (hf : ∀ i, ∑ c, f (i, c) = 1) (i : Fin n) (q : Fin 3) : QuadRel x f i q (q + 1) := by
  have e2 : q + 1 + 2 = q := by omega
  have e3 : q + 2 + 1 = q := by omega
  refine ⟨-x (i, q), -(-1) ^ f (i, q), ?_, fun H => ?_, ?_⟩
  · rw [neg_mul_neg, ← mul_zpow, neg_one_mul, neg_neg, one_zpow]
  · have h0 := hx i q
    have h2 := hx i (q + 2)
    rw [e3] at h2
    have k1 : (((x (i, q + 1))⁻¹ : Rˣ) : R) = 1 - x (i, q) :=
      Units.inv_eq_of_mul_eq_one_left h0
    have k2 : (((x (i, q))⁻¹ : Rˣ) : R) * x (i, q) = 1 := Units.inv_mul _
    simp only [entry, show q + 1 + 1 = q + 2 by omega, e2, k1]
    push_cast
    linear_combination -((H (i, q) : R) - H (i, q + 1)) *
        h2 + ((H (i, q + 2) : R) - H (i, q + 1)) * k2
  · have hs : f (i, q) + f (i, q + 1) + f (i, q + 2) = 1 := by
      rw [← hf i, Fin.sum_univ_three]
      fin_cases q <;> simp <;> ring
    have h1 : x (i, q + 1) = -1 * (x (i, q))⁻¹ * (x (i, q + 2))⁻¹ := by
      rw [← hx.prod i q, mul_comm (x (i, q)), mul_right_comm _ (x (i, q + 2)), mul_inv_cancel_right,
        mul_inv_cancel_right]
    have h2 : -f (i, q + 1) = f (i, q) + f (i, q + 2) - 1 := by linarith
    rw [monomial, monomial, e2, h1, h2, mul_zpow, mul_zpow, inv_zpow, inv_zpow, zpow_sub, zpow_add,
      zpow_one, zpow_neg, inv_neg, neg_mul_neg]
    have h3 := Units.inv_mul (x (i, q) ^ f (i, q))
    ext
    simp only [Units.val_mul]
    linear_combination (((-1 : Rˣ) ^ f (i, q) : Rˣ) : R) *
        (((x (i, q + 2) ^ f (i, q))⁻¹ : Rˣ) : R) *
      ((x (i, q) ^ f (i, q + 2) : Rˣ) : R) * (((x (i, q))⁻¹ : Rˣ) : R) * h3

theorem QuadRel.trans {x : Fin n × Fin 3 → Rˣ} {f : Fin n × Fin 3 → ℤ} {i :
    Fin n} {q q' q'' : Fin 3}
    (h : QuadRel x f i q q') (h' : QuadRel x f i q' q'') : QuadRel x f i q q'' := by
  obtain ⟨m, s, hs, h1, h2⟩ := h
  obtain ⟨m', s', hs', h1', h2'⟩ := h'
  refine ⟨m * m', s * s', by rw [mul_mul_mul_comm, hs, hs', one_mul], fun H => ?_, ?_⟩
  · rw [h1', h1, Units.val_mul, mul_assoc]
  · rw [h2', h2, mul_inv]
    simp only [mul_assoc, mul_comm, mul_left_comm]

theorem quadRel {x : Fin n × Fin 3 → Rˣ} (hx : IsShape x) {f : Fin n × Fin 3 → ℤ}
    (hf : ∀ i, ∑ c, f (i, c) = 1) (i : Fin n) (q q' : Fin 3) : QuadRel x f i q q' := by
  have h := quadRel_succ hx hf i
  have h3 : ∀ q q' : Fin 3, q' = q + 1 ∨ q' = q + 1 + 1 ∨ q' = q + 1 + 1 + 1 := by decide
  rcases h3 q q' with rfl | rfl | rfl
  · exact h q
  · exact (h q).trans (h _)
  · exact ((h q).trans (h _)).trans (h _)

theorem twiceOneLoop_quad {x : Fin n × Fin 3 → Rˣ} (hx : IsShape x) {f : Fin n × Fin 3 → ℤ}
    (hf : ∀ i, ∑ c, f (i, c) = 1) (I₀ : Fin n) (L : Loop T.gluing) (q q' : Fin n → Fin 3) :
    SameUpToSign (twiceOneLoop T x q I₀ L f) (twiceOneLoop T x q' I₀ L f) := by
  choose m s hs h1 h2 using fun i => quadRel hx hf i (q i) (q' i)
  refine ⟨((∏ i, s i : Rˣ) : R), ?_, ?_⟩
  · rw [← Units.val_mul, ← prod_mul_distrib, prod_congr rfl fun i _ => hs i, prod_const_one,
      Units.val_one]
  · have e : (fun I i => entry x (q' i) (row T I₀ L I) i) =
        fun I i => entry x (q i) (row T I₀ L I) i * (m i : R) :=
      funext fun I => funext fun i => h1 i _
    have hm : (∏ i, (m i : R)) * ((∏ i, (m i)⁻¹ : Rˣ) : R) = 1 := by
      rw [← Units.coe_prod, ← Units.val_mul, ← prod_mul_distrib]
      simp
    rw [twiceOneLoop, twiceOneLoop, e, vol_scale, prod_congr rfl fun i _ => h2 i, prod_mul_distrib,
      prod_mul_distrib, Units.val_mul, Units.val_mul]
    linear_combination (vol fun I i => entry x (q i) (row T I₀ L I) i) * ((∏ i, s i : Rˣ) : R) *
      ((∏ i, monomial x (q i) f i : Rˣ) : R) * hm

/-! ### The rows of the edges -/

section Rows

variable (x : Fin n × Fin 3 → Rˣ) (q : Fin n → Fin 3)

/-- The row of the matrix `A Δ_{z''} + B Δ_z⁻¹` for the exponents `H`. -/
def vec (H : Fin n × Fin 3 → ℤ) (i : Fin n) : R := entry x (q i) H i

theorem vec_edge_sum : ∑ I, vec x q (edgeRow T I) = 0 := by
  funext i
  have h : ∀ c, ∑ I, (edgeRow T I (i, c) : R) = 2 := fun c => by
    exact_mod_cast congrArg (Int.cast : ℤ → R) (sum_edgeRow T (i, c))
  rw [Finset.sum_apply]
  simp only [vec, entry]
  push_cast
  rw [sum_add_distrib, ← sum_mul, ← sum_mul, sum_sub_distrib, sum_sub_distrib, h, h, h]
  simp

theorem vec_edge (I₀ : Fin n) :
    vec x q (edgeRow T I₀) = ∑ J ∈ univ.erase I₀, (-1 : R) • vec x q (edgeRow T J) := by
  have h := vec_edge_sum T x q
  rw [← add_sum_erase _ _ (mem_univ I₀)] at h
  rw [← smul_sum, neg_one_smul]
  exact eq_neg_of_add_eq_zero_left h

/-- The determinant with the row `u` in the place of the edge `I₀`. -/
noncomputable def bordered (I₀ : Fin n) (u : Fin n → R) : R :=
  vol (Function.update (fun I => vec x q (edgeRow T I)) I₀ u)

theorem twiceOneLoop_eq (I₀ : Fin n) (L : Loop T.gluing) (f : Fin n × Fin 3 → ℤ) :
    twiceOneLoop T x q I₀ L f =
      bordered T x q I₀ (vec x q (curveRow T L)) * (∏ i, monomial x (q i) f i : Rˣ) := by
  rw [twiceOneLoop, bordered]
  congr 2
  funext I
  rw [Function.update_apply, row]
  split_ifs <;> rfl

theorem bordered_edge_ne {I₀ J : Fin n} (h : J ≠ I₀) :
    bordered T x q I₀ (vec x q (edgeRow T J)) = 0 :=
  vol_eq_zero (I := I₀) (J := J)
    (by rw [Function.update_self, Function.update_of_ne h]) h.symm

theorem bordered_edge (I₀ J : Fin n) : bordered T x q I₀ (vec x q (edgeRow T J)) = 0 := by
  by_cases h : J = I₀
  · rw [h, vec_edge, bordered, vol_update_sum]
    refine sum_eq_zero fun J hJ => ?_
    rw [vol_update_smul]
    exact (congrArg _ (bordered_edge_ne T x q (ne_of_mem_erase hJ))).trans (mul_zero _)
  · exact bordered_edge_ne T x q h

theorem bordered_omitted (I₀ I₁ : Fin n) (u : Fin n → R) :
    bordered T x q I₁ u = bordered T x q I₀ u := by
  by_cases h : I₀ = I₁
  · rw [h]
  set E := fun I => vec x q (edgeRow T I) with hE
  have h1 : Function.update E I₁ u = Function.update (Function.update E I₁ u) I₀ (E I₀) := by
    have h0 : Function.update E I₁ u I₀ = E I₀ := Function.update_of_ne h _ _
    rw [← h0, Function.update_eq_self]
  have h2 : vol (Function.update (Function.update E I₁ u) I₀ (E I₁)) =
      -vol (Function.update E I₀ u) := by
    rw [vol, vol, ← AlternatingMap.map_swap _ _ h]
    congr 1
    funext I
    rw [Function.comp_apply]
    by_cases a : I = I₀
    · rw [a, Equiv.swap_apply_left, Function.update_self, Function.update_of_ne (Ne.symm h)]
    by_cases b : I = I₁
    · rw [b, Equiv.swap_apply_right, Function.update_self, Function.update_of_ne (Ne.symm h),
        Function.update_self]
    rw [Equiv.swap_apply_of_ne_of_ne a b, Function.update_of_ne a, Function.update_of_ne b,
      Function.update_of_ne a]
  change vol (Function.update E I₁ u) = vol (Function.update E I₀ u)
  rw [h1, show E I₀ = _ from vec_edge T x q I₀, vol_update_sum, sum_eq_single I₁]
  · rw [vol_update_smul]
    change -1 * vol (Function.update (Function.update E I₁ u) I₀ (E I₁)) = _
    rw [h2]
    ring
  · intro J hJ hne
    rw [vol_update_smul, vol_eq_zero (I := I₀) (J := J), mul_zero]
    · rw [Function.update_self, Function.update_of_ne (ne_of_mem_erase hJ),
          Function.update_of_ne hne]
    · exact (ne_of_mem_erase hJ).symm
  · exact fun hh => absurd (mem_erase.2 ⟨Ne.symm h, mem_univ _⟩) hh

theorem twiceOneLoop_omitted (I₀ I₁ : Fin n) (L : Loop T.gluing) (f : Fin n × Fin 3 → ℤ) :
    twiceOneLoop T x q I₁ L f = twiceOneLoop T x q I₀ L f := by
  rw [twiceOneLoop_eq, twiceOneLoop_eq, bordered_omitted T x q I₀ I₁]

/-! ### The meridian loop -/

theorem bordered_isotopic (I₀ : Fin n) {L L' : Loop T.gluing} (h : L.Isotopic L') :
    bordered T x q I₀ (vec x q (curveRow T L')) = bordered T x q I₀ (vec x q (curveRow T L)) := by
  induction h with
  | rel L L' hm =>
    rcases curveRow_move T hm with e | ⟨I, a, b, e⟩
    · rw [e]
    · have : vec x q (curveRow T L') = vec x q (curveRow T L) + vec x q (edgeRow T I) := by
        funext i
        simp only [vec, entry, Pi.add_apply, e]
        push_cast
        ring
      rw [this, bordered, vol_update_add]
      change _ + bordered T x q I₀ (vec x q (edgeRow T I)) = _
      rw [bordered_edge, add_zero]
      rfl
  | refl L => rfl
  | symm L L' _ ih => exact ih.symm
  | trans L L' L'' _ _ ih ih' => exact ih'.trans ih

theorem twiceOneLoop_isotopic (I₀ : Fin n) {L L' : Loop T.gluing} (h : L.Isotopic L')
    (f : Fin n × Fin 3 → ℤ) : twiceOneLoop T x q I₀ L' f = twiceOneLoop T x q I₀ L f := by
  rw [twiceOneLoop_eq, twiceOneLoop_eq, bordered_isotopic T x q I₀ h]

/-- The opposite direction of the curve changes the sign. -/
theorem twiceOneLoop_reverse (I₀ : Fin n) (L : Loop T.gluing) (f : Fin n × Fin 3 → ℤ) :
    twiceOneLoop T x q I₀ (L.reverse T.wellFormed) f = -twiceOneLoop T x q I₀ L f := by
  have : vec x q (-curveRow T L) = (-1 : R) • vec x q (curveRow T L) := by
    funext i
    simp only [vec, entry, Pi.neg_apply, Pi.smul_apply, smul_eq_mul]
    push_cast
    ring
  rw [twiceOneLoop_eq, twiceOneLoop_eq, curveRow_reverse, this, bordered, vol_update_smul, bordered]
  ring

end Rows

theorem curve_isotopic {f : Fin n × Fin 3 → ℤ} (ht : ∀ i, ∑ c, f (i, c) = 1)
    (he : ∀ I, ∑ p, edgeRow T I p * f p = 2) {L L' : Loop T.gluing} (h : L.Isotopic L') :
    ∑ p, curveRow T L' p * f p = ∑ p, curveRow T L p * f p := by
  have h1 : ∀ a : Fin n, ∑ p : Fin n × Fin 3, (if p.1 = a then 1 else 0) * f p = 1 := fun a => by
    rw [Fintype.sum_prod_type, sum_eq_single a]
    · simpa using ht a
    · exact fun b _ hb => sum_eq_zero fun c _ => by simp [hb]
    · exact fun hh => absurd (mem_univ _) hh
  induction h with
  | rel L L' hm =>
    rcases curveRow_move T hm with e | ⟨I, a, b, e⟩
    · rw [e]
    · simp only [e, add_mul, sub_mul, sum_add_distrib, sum_sub_distrib, h1, he]
      ring
  | refl L => rfl
  | symm L L' _ ih => exact ih.symm
  | trans L L' L'' _ _ ih ih' => exact ih'.trans ih

/-- A flattening for a curve is a flattening for every isotopic curve. -/
theorem IsFlattening.isotopic {f : Fin n × Fin 3 → ℤ} {L L' : Loop T.gluing}
    (hf : IsFlattening T L' f) (h : L.Isotopic L') : IsFlattening T L f :=
  ⟨hf.tet, hf.edge, (curve_isotopic T hf.tet hf.edge h).symm.trans hf.curve⟩

theorem IsFlattening.of_reverse {f : Fin n × Fin 3 → ℤ} {L : Loop T.gluing}
    (hf : IsFlattening T (L.reverse T.wellFormed) f) : IsFlattening T L f := by
  refine ⟨hf.tet, hf.edge, ?_⟩
  have h := hf.curve
  simp only [curveRow_reverse, Pi.neg_apply, neg_mul, sum_neg_distrib] at h
  exact neg_eq_zero.1 h

/-! ### The flattening -/

theorem isCurved {L : Loop T.gluing} (hL : IsPrimitive T L) : IsCurved T.gluing T.edge L.count :=
  ⟨T.wellFormed, T.oneCusp, T.edgeFun, T.edge_surjective, L.isTurning T.wellFormed, hL⟩

theorem zpow_sum (u : Rˣ) (s : Finset (Fin n)) (g : Fin n → ℤ) :
    u ^ ∑ i ∈ s, g i = ∏ i ∈ s, u ^ g i := by
  induction s using Finset.induction with
  | empty => simp
  | insert a s ha ih => rw [sum_insert ha, prod_insert ha, zpow_add, ih]

theorem monomial_flat {x : Fin n × Fin 3 → Rˣ} (hx : IsShape x) (he : ∀ I, Solves x (edgeRow T I))
    {L : Loop T.gluing} (hc : Solves x (curveRow T L)) (hL : IsPrimitive T L) (I₀ : Fin n)
    {f f' : Fin n × Fin 3 → ℤ} (hf : IsFlattening T L f) (hf' : IsFlattening T L f') :
    ∃ s : Rˣ, s * s = 1 ∧ ∏ i, monomial x 0 f' i = s * ∏ i, monomial x 0 f i := by
  set t : Fin n × Fin 3 → ℤ := fun p => f' p - f p with ht
  have hr : ∀ I, rows T.edge I₀ L.count I = row T I₀ L I := fun I => rfl
  have hrow : ∀ g, IsFlattening T L g → ∀ I, ∑ p, row T I₀ L I p * g p = if I =
      I₀ then 0 else 2 := by
    intro g hg I
    rw [row]
    split_ifs
    · exact hg.curve
    · exact hg.edge I
  obtain ⟨c, hc'⟩ := (isCurved T hL).exists_double I₀ t
    (fun i => by simp only [ht, sum_sub_distrib, hf.tet, hf'.tet, sub_self])
    (fun I => by
      simp only [ht, hr, mul_sub, sum_sub_distrib, hrow f hf, hrow f' hf', sub_self])
  set H := pairSum (comb T.edge I₀ L.count c) with hH
  have hHr : ∀ p, H p = ∑ I, row T I₀ L I p * c I := fun p => by
    rw [hH, pairSum_comb]
    rfl
  -- the monomial of the combination of the rows is `1`
  have hsol : ∏ p, x p ^ H p = 1 := by
    have h1 : ∀ I, ∏ p, x p ^ row T I₀ L I p = 1 := fun I => by
      rw [row]
      split_ifs
      · exact hc
      · exact he I
    have h2 : ∀ p, x p ^ H p = ∏ I, (x p ^ row T I₀ L I p) ^ c I := fun p => by
      rw [hHr, zpow_sum]
      exact prod_congr rfl fun I _ => zpow_mul _ _ _
    rw [prod_congr rfl fun p _ => h2 p, prod_comm]
    exact prod_eq_one fun I _ => by rw [prod_zpow, h1, one_zpow]
  -- the sign is even
  have hev : Even (∑ i, H (i, 1)) := by
    have h1 : ∑ p, H p * f p = 2 * ∑ I, if I = I₀ then 0 else c I := by
      simp only [hHr, sum_mul]
      rw [sum_comm, mul_sum]
      refine sum_congr rfl fun I _ => ?_
      have := hrow f hf I
      rw [sum_congr rfl fun p _ => mul_right_comm _ (c I) (f p), ← sum_mul, this]
      split_ifs <;> ring
    have h2 : ∑ p, H p * f p = ∑ i, H (i, 1) + 2 * ∑ i, (t (i, 0) * f (i, 2) - t (i,
        2) * f (i, 0)) := by
      rw [Fintype.sum_prod_type, mul_sum, ← sum_add_distrib]
      refine sum_congr rfl fun i _ => ?_
      have h3 := hf.tet i
      obtain ⟨h4, h5⟩ := hc' i
      rw [Fin.sum_univ_three] at h3 ⊢
      linear_combination H (i, 1) * h3 - f (i, 2) * h4 + f (i, 0) * h5
    exact ⟨(∑ I, if I = I₀ then 0 else c I) - ∑ i, (t (i, 0) * f (i, 2) - t (i, 2) * f (i, 0)),
      by linarith⟩
  refine ⟨∏ i, (x (i, 0) ^ t (i, 2) * x (i, 2) ^ (-t (i, 0))), ?_, ?_⟩
  · have h1 : ∀ i, (x (i, 0) ^ t (i, 2) * x (i, 2) ^ (-t (i, 0))) *
        (x (i, 0) ^ t (i, 2) * x (i, 2) ^ (-t (i, 0))) * ∏ c, x (i, c) ^ H (i, c) =
          (-1) ^ H (i, 1) := by
      intro i
      obtain ⟨h4, h5⟩ := hc' i
      have h6 : x (i, 0) * x (i, 1) * x (i, 2) = -1 := hx.prod i 0
      have h7 : t (i, 2) + t (i, 2) + H (i, 0) = H (i, 1) := by linarith
      have h8 : -t (i, 0) + -t (i, 0) + H (i, 2) = H (i, 1) := by linarith
      have h9 : x (i, 0) ^ H (i, 1) = x (i, 0) ^ t (i, 2) * x (i, 0) ^ t (i, 2) *
          x (i, 0) ^ H (i, 0) := by
        rw [← zpow_add, ← zpow_add, h7]
      have h10 : x (i, 2) ^ H (i, 1) =
          x (i, 2) ^ (-t (i, 0)) * x (i, 2) ^ (-t (i, 0)) * x (i, 2) ^ H (i, 2) := by
        rw [← zpow_add, ← zpow_add, h8]
      rw [← h6, mul_zpow, mul_zpow, h9, h10, Fin.prod_univ_three]
      ext
      simp only [Units.val_mul]
      ring
    have h2 := prod_congr rfl fun i (_ : i ∈ univ) => h1 i
    rw [prod_mul_distrib, prod_mul_distrib, ← Fintype.prod_prod_type', hsol, mul_one,
      ← zpow_sum, hev.neg_one_zpow] at h2
    exact h2
  · rw [← prod_mul_distrib]
    refine prod_congr rfl fun i _ => ?_
    have h1 : f' (i, 2) = t (i, 2) + f (i, 2) := by simp [ht]
    have h2 : -f' (i, 0) = -t (i, 0) + -f (i, 0) := by simp only [ht]; ring
    change x (i, 0) ^ f' (i, 2) * x (i, 2) ^ (-f' (i, 0)) =
      _ * (x (i, 0) ^ f (i, 2) * x (i, 2) ^ (-f (i, 0)))
    rw [h1, h2, zpow_add, zpow_add, mul_mul_mul_comm]

theorem twiceOneLoop_flat {x : Fin n × Fin 3 → Rˣ} (hx : IsShape x)
    (he : ∀ I, Solves x (edgeRow T I)) {L : Loop T.gluing} (hc : Solves x (curveRow T L))
    (hL : IsPrimitive T L) (I₀ : Fin n) {f f' : Fin n × Fin 3 → ℤ} (hf : IsFlattening T L f)
    (hf' : IsFlattening T L f') :
    SameUpToSign (twiceOneLoop T x (fun _ => 0) I₀ L f) (twiceOneLoop T x (fun _ => 0) I₀ L f') :=
        by
  obtain ⟨s, hs, h⟩ := monomial_flat T hx he hc hL I₀ hf hf'
  refine ⟨s, by rw [← Units.val_mul, hs, Units.val_one], ?_⟩
  rw [twiceOneLoop, twiceOneLoop, h, Units.val_mul]
  ring

/-! ### The theorem -/

/-- The curves of the two choices are isotopic, in the same or in opposite directions. -/
def SameMeridian (L L' : Loop T.gluing) : Prop :=
  L.Isotopic L' ∨ (L.reverse T.wellFormed).Isotopic L'

/-- **Theorem 1.3 of Dimofte and Garoufalidis.** Let `x` be shape parameters in a commutative ring
in which `2` is invertible, such that the gluing equations of all edges and of the curve of `c`
hold. Let `c'` be any other choice of the quad type, of the edge that is left out, of the meridian
loop in the isotopy class (in either direction), and of the flattening. Then the one-loop invariants
for `c` and `c'` differ by a factor with square `1`.

Cited result: arxiv-1202.6268v2#theorem:1.3 -/
theorem dimofte_garoufalidis_theorem_1_3 [Invertible (2 : R)] {x : Fin n × Fin 3 → Rˣ}
    (hx : IsShape x) (he : ∀ I, Solves x (edgeRow T I)) (c c' : Choice T)
    (hc : Solves x (curveRow T c.loop)) (h : SameMeridian T c.loop c'.loop) :
    ∃ u : R, u * u = 1 ∧ oneLoop T x c' = u * oneLoop T x c := by
  have hf' : IsFlattening T c.loop c'.flat :=
    h.elim (c'.isFlattening.isotopic T) fun h => (c'.isFlattening.isotopic T h).of_reverse
  have h1 := twiceOneLoop_quad T hx c.isFlattening.tet c.omitted c.loop c.quad fun _ => 0
  have h2 := twiceOneLoop_flat T hx he hc c.primitive c.omitted c.isFlattening hf'
  have h3 := twiceOneLoop_quad T hx c'.isFlattening.tet c'.omitted c'.loop (fun _ => 0) c'.quad
  have h4 : SameUpToSign (twiceOneLoop T x (fun _ => 0) c.omitted c.loop c'.flat)
      (twiceOneLoop T x (fun _ => 0) c'.omitted c'.loop c'.flat) := by
    rw [twiceOneLoop_omitted T x _ c.omitted c'.omitted]
    rcases h with h | h
    · rw [twiceOneLoop_isotopic T x _ c.omitted h]
      exact SameUpToSign.refl _
    · rw [twiceOneLoop_isotopic T x _ c.omitted h, twiceOneLoop_reverse]
      exact ⟨-1, by ring, by ring⟩
  obtain ⟨u, hu, e⟩ := ((h1.trans h2).trans h4).trans h3
  exact ⟨u, hu, by rw [oneLoop, oneLoop, e, mul_left_comm]⟩

/-- **Theorem 1.3 of Dimofte and Garoufalidis, over an integral domain:** the one-loop invariant is
well defined up to sign. -/
theorem dimofte_garoufalidis_theorem_1_3_domain [IsDomain R] [Invertible (2 : R)]
    {x : Fin n × Fin 3 → Rˣ} (hx : IsShape x) (he : ∀ I, Solves x (edgeRow T I)) (c c' : Choice T)
    (hc : Solves x (curveRow T c.loop)) (h : SameMeridian T c.loop c'.loop) :
    oneLoop T x c' = oneLoop T x c ∨ oneLoop T x c' = -oneLoop T x c := by
  obtain ⟨u, hu, e⟩ := dimofte_garoufalidis_theorem_1_3 T hx he c c' hc h
  rcases mul_self_eq_one_iff.1 hu with rfl | rfl
  · exact Or.inl (e.trans (one_mul _))
  · exact Or.inr (e.trans (neg_one_mul _))

end OneLoop
