/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.ConeTransform
import MathlibExt.LatticeConeCount
import MathlibExt.PolytopeEdges

/-!
# The vertex formula for the weighted lattice points of a polytope

Let `P` be a lattice polytope with vertices `s₁, …, sₙ` in `ℤᵈ`, of any dimension, and `ℓ` an
integral linear form that takes different values at the two ends of every edge of `P`. For a unit
`q` of infinite order in a commutative domain put `W(t) = Σ q^ℓ(x)`, over the lattice points `x`
of `t P`.

* `exists_denominator_at`, `exists_denominator`: the integer-point transform of the vertex cone `Kᵢ`
  at `sᵢ` is rational, with denominator `∏ (1 - z^(sₖ - sᵢ))` over the edges `sᵢsₖ`; genericity
  makes its value `ρᵢ` at `z^x = q^ℓ(x)` meaningful.
* `vertex_formula`: `W(t) = Σᵢ ρᵢ q^(t ℓ(sᵢ))` for every `t ≥ 0`. This is Beck and Kunze,
  arXiv 2505.22900, Theorem 2: since `(q - 1)[t] + 1 = q^t`, the right side is
  `Σᵢ ρᵢ ((q - 1)[t] + 1)^ℓ(sᵢ)`.

The transform of a set `K` at `q^ℓ` is `HasValue (wt q ℓ) (ind K)`: the value is `φ N / φ D` for any
`D · 1_K = N` with `φ D ≠ 0`.
-/

set_option autoImplicit false

namespace MathlibExt.LatticePolytopeVertexFormula

open Finset LexMinimalCone GenericConeDecomposition LatticeConeCount LatticeFunctionTorsion
  BrionVertexCones ConeTransform PolytopeEdges
open scoped Pointwise

variable {n d : ℕ}

/-- A lattice point as a rational point. -/
def rat : (Fin d → ℤ) →+ (Fin d → ℚ) where
  toFun x j := x j
  map_zero' := by ext; simp
  map_add' x y := by ext; simp

theorem rat_injective : Function.Injective (rat (d := d)) := fun _ _ h =>
  funext fun j => Int.cast_injective (α := ℚ) (congrFun h j)

/-- The points `s` as rational points. -/
def ratPts (s : Fin n → Fin d → ℤ) (i : Fin n) : Fin d → ℚ := rat (s i)

/-- `s` lists the vertices of a polytope, each once. -/
def IsVertexList (s : Fin n → Fin d → ℤ) : Prop :=
  Function.Injective s ∧ ∀ i, ratPts s i ∈ (hull (ratPts s)).extremePoints ℚ

/-- `ℓ` takes different values at the ends of every edge. -/
def IsGeneric (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) : Prop :=
  ∀ i k, IsEdge (ratPts s) i k → ℓ (s i) ≠ ℓ (s k)

/-- The lattice points of the `t`-fold polytope. -/
def latticePts (s : Fin n → Fin d → ℤ) (t : ℕ) : Set (Fin d → ℤ) :=
  {x | rat x ∈ (t : ℚ) • hull (ratPts s)}

/-- The lattice points of the cone at the vertex `sᵢ`, spanned by the `sₖ - sᵢ`. -/
def vertexCone (s : Fin n → Fin d → ℤ) (i : Fin n) : Set (Fin d → ℤ) :=
  {x | InCone (diff (ratPts s) i) (rat x)}

theorem IsVertexList.inj {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) :
    Function.Injective (ratPts s) := rat_injective.comp hs.1

theorem comb_ratPts (s : Fin n → Fin d → ℤ) (a : Fin n → ℚ) :
    comb (vec s) a = (comb (ratPts s) a, ∑ k, a k) := by
  rw [comb_vec]
  ext j
  · simp [comb, ratPts, rat, Finset.sum_apply]
  · rfl

theorem inCone_vec_iff {s : Fin n → Fin d → ℤ} {x : Fin d → ℤ} {t : ℕ} :
    InCone (vec s) (pt x t) ↔
      ∃ a : Fin n → ℚ, (∀ k, 0 ≤ a k) ∧ ∑ k, a k = t ∧ comb (ratPts s) a = rat x := by
  refine exists_congr fun a => and_congr_right fun _ => ?_
  rw [comb_ratPts, pt, Prod.mk.injEq, and_comm]; rfl

theorem mem_latticePts_iff (hn : 0 < n) {s : Fin n → Fin d → ℤ} {x : Fin d → ℤ} {t : ℕ} :
    x ∈ latticePts s t ↔ InCone (vec s) (pt x t) := by
  rw [inCone_vec_iff]
  constructor
  · rintro ⟨y, hy, hyx⟩
    obtain ⟨a, h0, h1, rfl⟩ := mem_hull_iff.1 hy
    refine ⟨(t : ℚ) • a, fun k => mul_nonneg t.cast_nonneg (h0 k), ?_, ?_⟩
    · simp [← mul_sum, h1]
    · rw [comb_smul]; exact hyx
  · rintro ⟨a, h0, h1, h2⟩
    rcases Nat.eq_zero_or_pos t with rfl | ht
    · have ha : a = 0 := funext fun k =>
        (sum_eq_zero_iff_of_nonneg fun k _ => h0 k).1 (by simpa using h1) k (mem_univ k)
      refine ⟨ratPts s ⟨0, hn⟩, subset_convexHull ℚ _ ⟨_, rfl⟩, ?_⟩
      rw [← h2, ha]; simp [comb]
    · have ht : (t : ℚ) ≠ 0 := by exact_mod_cast ht.ne'
      refine ⟨comb (ratPts s) ((t : ℚ)⁻¹ • a), mem_hull_iff.2
        ⟨_, fun k => mul_nonneg (by positivity) (h0 k), ?_, rfl⟩, ?_⟩
      · simp only [← mul_sum, h1, inv_mul_cancel₀ ht]
      · show (t : ℚ) • comb (ratPts s) ((t : ℚ)⁻¹ • a) = rat x
        rw [comb_smul, smul_smul, mul_inv_cancel₀ ht, one_smul, h2]

/-- The vertex cones of the slices are translates of the cones `Kᵢ`. -/
theorem vertexCone_vec_iff {s : Fin n → Fin d → ℤ} {i : Fin n} {x : Fin d → ℤ} {t : ℕ} :
    VertexCone (vec s) i (pt x t) ↔ x - t • s i ∈ vertexCone s i := by
  have hadd : ∀ N : ℕ, pt x t + (N : ℚ) • vec s i = pt (x + N • s i) (t + N) := fun N => by
    ext j <;> simp [pt, vec]
  have hrat : ∀ N : ℕ, rat (x + N • s i) = rat x + (N : ℚ) • ratPts s i := fun N => by
    rw [map_add, map_nsmul, Nat.cast_smul_eq_nsmul]; rfl
  have hsub : rat (x - t • s i) = rat x - (t : ℚ) • ratPts s i := by
    rw [map_sub, map_nsmul, Nat.cast_smul_eq_nsmul]; rfl
  simp only [VertexCone, hadd, inCone_vec_iff, hrat]
  simp only [vertexCone, Set.mem_setOf_eq, hsub, InCone, comb_diff]
  constructor
  · rintro ⟨N, a, h0, h1, h2⟩
    refine ⟨a, h0, ?_⟩
    rw [h1, h2, Nat.cast_add, add_smul]; abel
  · rintro ⟨a, h0, h1⟩
    obtain ⟨N, hN⟩ := exists_nat_ge (∑ k, a k)
    refine ⟨N, a + ((t + N : ℕ) - ∑ k, a k) • e i, fun k => ?_, ?_, ?_⟩
    · refine add_nonneg (h0 k) (mul_nonneg ?_ ?_)
      · push_cast; linarith [(t.cast_nonneg : (0 : ℚ) ≤ t)]
      · by_cases hk : k = i
        · subst hk; simp
        · simp [hk]
    · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, sum_add_distrib, ← mul_sum, sum_e]
      ring
    · rw [comb_add, comb_smul, comb_single, sub_smul, Nat.cast_add, add_smul,
        sub_eq_iff_eq_add.1 h1]
      abel

/-- Bounded combinations give finitely many lattice points. -/
theorem finite_of_bounded {m : ℕ} (w : Fin m → Fin d → ℚ) (B : ℚ) :
    {x : Fin d → ℤ | ∃ a : Fin m → ℚ, (∀ k, 0 ≤ a k ∧ a k ≤ B) ∧ comb w a = rat x}.Finite := by
  let M : Fin d → ℤ := fun j => ⌈∑ k, B * |w k j|⌉
  refine (Set.finite_Icc (-M) M).subset ?_
  rintro x ⟨a, ha, hax⟩
  have habs : ∀ j, |x j| ≤ M j := fun j => by
    have h1 : (x j : ℚ) = ∑ k, a k * w k j := by
      have := congrFun hax j
      simpa [comb, rat, Finset.sum_apply] using this.symm
    have h2 : |(x j : ℚ)| ≤ ∑ k, B * |w k j| := by
      rw [h1]
      refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun k _ => ?_)
      rw [abs_mul, abs_of_nonneg (ha k).1]
      exact mul_le_mul_of_nonneg_right (ha k).2 (abs_nonneg _)
    have h3 := h2.trans (Int.le_ceil _)
    exact_mod_cast h3
  exact ⟨fun j => (abs_le.1 (habs j)).1, fun j => (abs_le.1 (habs j)).2⟩

theorem finite_latticePts (hn : 0 < n) (s : Fin n → Fin d → ℤ) (t : ℕ) :
    (latticePts s t).Finite := by
  refine (finite_of_bounded (ratPts s) t).subset fun x hx => ?_
  obtain ⟨a, h0, h1, h2⟩ := inCone_vec_iff.1 ((mem_latticePts_iff hn).1 hx)
  exact ⟨a, fun k => ⟨h0 k, h1 ▸ single_le_sum (fun k _ => h0 k) (mem_univ k)⟩, h2⟩

/-! ### Specialisation `z^x ↦ q^ℓ(x)` -/

variable {R : Type*} [CommRing R]

/-- The ring homomorphism `ℤ[ℤᵈ] → R` with `z^x ↦ q^ℓ(x)`. -/
noncomputable def wt (q : Rˣ) (ℓ : (Fin d → ℤ) →+ ℤ) : AddMonoidAlgebra ℤ (Fin d → ℤ) →+* R :=
  (AddMonoidAlgebra.lift ℤ R (Fin d → ℤ)
    { toFun := fun x => ((q ^ ℓ x.toAdd : Rˣ) : R)
      map_one' := by simp
      map_mul' := fun x y => by simp [zpow_add] }).toRingHom

theorem wt_apply (q : Rˣ) (ℓ : (Fin d → ℤ) →+ ℤ) (N : AddMonoidAlgebra ℤ (Fin d → ℤ)) :
    wt q ℓ N = ∑ x ∈ N.coeff.support, (N.coeff x : R) * ((q ^ ℓ x : Rˣ) : R) := by
  show AddMonoidAlgebra.lift ℤ R (Fin d → ℤ) _ N = _
  rw [AddMonoidAlgebra.lift_apply, Finsupp.sum]
  refine sum_congr rfl fun x _ => ?_
  rw [zsmul_eq_mul]; rfl

theorem wt_mon (q : Rˣ) (ℓ : (Fin d → ℤ) →+ ℤ) (x : Fin d → ℤ) :
    wt q ℓ (mon x) = ((q ^ ℓ x : Rˣ) : R) := by
  show AddMonoidAlgebra.lift ℤ R (Fin d → ℤ) _ (AddMonoidAlgebra.single x 1) = _
  rw [AddMonoidAlgebra.lift_single, one_smul]; rfl

/-- The weighted count `W(t) = Σ q^ℓ(x)` over the lattice points of `t P`. -/
noncomputable def weight (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) (t : ℕ) : R :=
  ∑ᶠ x ∈ latticePts s t, ((q ^ ℓ x : Rˣ) : R)

theorem hasValue_weight [Nontrivial R] (hn : 0 < n) (s : Fin n → Fin d → ℤ)
    (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) (t : ℕ) :
    HasValue (wt q ℓ) (ind (· ∈ latticePts s t)) (weight s ℓ q t) := by
  have hfin := finite_latticePts hn s t
  have h := hasValue_coe (wt q ℓ) (∑ x ∈ hfin.toFinset, mon x)
  have h1 : wt q ℓ (∑ x ∈ hfin.toFinset, mon x) = weight s ℓ q t := by
    rw [map_sum, sum_congr rfl fun x _ => wt_mon q ℓ x, weight,
      ← finsum_mem_coe_finset, Set.Finite.coe_toFinset]
  have h2 : (fun x => (∑ y ∈ hfin.toFinset, mon y : AddMonoidAlgebra ℤ (Fin d → ℤ)).coeff x) =
      ind (· ∈ latticePts s t) := by
    funext x
    rw [AddMonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply]
    show (∑ y ∈ hfin.toFinset, Finsupp.single y (1 : ℤ) x) = _
    simp only [Finsupp.single_apply, sum_ite_eq']
    by_cases hx : x ∈ latticePts s t
    · rw [if_pos (hfin.mem_toFinset.2 hx), ind_of hx]
    · rw [if_neg (mt hfin.mem_toFinset.1 hx), ind_of_not hx]
  rwa [h1, h2] at h

/-- The vertices joined to `sᵢ` by an edge. -/
noncomputable def nbrs (s : Fin n → Fin d → ℤ) (i : Fin n) : Finset (Fin n) :=
  (Set.toFinite {k | IsEdge (ratPts s) i k}).toFinset

theorem mem_nbrs {s : Fin n → Fin d → ℤ} {i k : Fin n} :
    k ∈ nbrs s i ↔ IsEdge (ratPts s) i k := by simp [nbrs]

/-- The lattice points of the translate by `u sᵢ` of the cone at the vertex `sᵢ`. -/
def coneAt (s : Fin n → Fin d → ℤ) (i : Fin n) (u : ℚ) : Set (Fin d → ℤ) :=
  {x | InCone (diff (ratPts s) i) (rat x - u • ratPts s i)}

theorem coneAt_zero (s : Fin n → Fin d → ℤ) (i : Fin n) : coneAt s i 0 = vertexCone s i := by
  ext x; simp [coneAt, vertexCone]

/-- Lattice vectors `gₖ` that point along the edges at `sᵢ`: `sₖ - sᵢ` is a positive multiple
of `gₖ`. -/
def IsEdgeDirection (s : Fin n → Fin d → ℤ) (i : Fin n) (g : Fin n → Fin d → ℤ) : Prop :=
  ∀ k ∈ nbrs s i, ∃ c : ℕ, 0 < c ∧ s k - s i = c • g k

theorem isEdgeDirection_sub (s : Fin n → Fin d → ℤ) (i : Fin n) :
    IsEdgeDirection s i fun k => s k - s i := fun _ _ => ⟨1, one_pos, (one_smul _ _).symm⟩

/-- **The denominator of a vertex cone with a rational apex** is the product over the edges at the
vertex, for any choice of lattice vectors along the edges. The numerator is supported in the
zonotope of these vectors, translated to the apex. -/
theorem exists_denominator_at {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) {i : Fin n}
    {g : Fin n → Fin d → ℤ} (hg : IsEdgeDirection s i g) (u : ℚ) :
    ∃ N : AddMonoidAlgebra ℤ (Fin d → ℤ),
      act (∏ k ∈ nbrs s i, (1 - mon (g k))) (ind (· ∈ coneAt s i u)) = (fun x => N.coeff x) ∧
        ∀ x, N.coeff x ≠ 0 → InZonotope (fun k => rat (g k)) (nbrs s i) (rat x - u • ratPts s i) := by
  let E := nbrs s i
  let ε : Fin E.card ≃ E := E.equivFin.symm
  let w : Fin E.card → Fin d → ℚ := fun l => rat (g (ε l))
  choose! c hc hcg using hg
  have hdiff : ∀ k ∈ E, diff (ratPts s) i k = (c k : ℚ) • rat (g k) := fun k hk => by
    rw [diff, ratPts, ratPts, ← map_sub, hcg k hk, map_nsmul, Nat.cast_smul_eq_nsmul]
  -- combinations of the edges and combinations supported in `E`
  have hsumE : ∀ (a : Fin n → ℚ), SuppIn E a →
      comb w (fun l => a (ε l)) = comb (fun k => rat (g k)) a := fun a ha => by
    show ∑ l, a (ε l) • rat (g (ε l)) = _
    rw [Equiv.sum_comp ε fun k : E => a k • rat (g k), sum_coe_sort E fun k => a k • rat (g k)]
    exact sum_subset (subset_univ E) fun k _ hk => by rw [ha k hk, zero_smul]
  have hback : ∀ b : Fin E.card → ℚ, ∃ a, SuppIn E a ∧ (fun l => a (ε l)) = b := fun b =>
    ⟨fun k => if h : k ∈ E then b (ε.symm ⟨k, h⟩) else 0, fun k hk => dif_neg hk,
      funext fun l => by simp⟩
  have hcone : ∀ y, InCone w y ↔ InCone (diff (ratPts s) i) y := fun y => by
    constructor
    · rintro ⟨b, hb, rfl⟩
      obtain ⟨a, ha, rfl⟩ := hback b
      refine ⟨fun k => a k / c k, fun k => ?_, ?_⟩
      · by_cases hk : k ∈ E
        · exact div_nonneg (by simpa using hb (ε.symm ⟨k, hk⟩)) (Nat.cast_nonneg _)
        · simp [ha k hk]
      · rw [hsumE a ha]
        refine sum_congr rfl fun k _ => ?_
        by_cases hk : k ∈ E
        · have h1 : (c k : ℚ) ≠ 0 := by exact_mod_cast (hc k hk).ne'
          rw [hdiff k hk, smul_smul, div_mul_cancel₀ _ h1]
        · simp [ha k hk]
    · intro hy
      obtain ⟨a, h0, h1, rfl⟩ := exists_edge_comb hs.inj hs.2 i hy
      have ha : SuppIn E a := fun k hk => h1 k (mt mem_nbrs.2 hk)
      refine ⟨fun l => a (ε l) * c (ε l), fun l => mul_nonneg (h0 _) (Nat.cast_nonneg _), ?_⟩
      rw [hsumE (fun k => a k * c k) fun k hk => by simp [ha k hk]]
      refine sum_congr rfl fun k _ => ?_
      by_cases hk : k ∈ E
      · rw [hdiff k hk, smul_smul]
      · simp [ha k hk]
  have hfin : {x : Fin d → ℤ | InZonotope w univ (rat x - u • ratPts s i)}.Finite := by
    let w' : Fin (E.card + 1 + 1) → Fin d → ℚ :=
      Fin.cons (ratPts s i) (Fin.cons (-ratPts s i) w)
    refine (finite_of_bounded w' (1 + |u|)).subset fun x ⟨a, _, ha, hax⟩ => ?_
    refine ⟨Fin.cons (max u 0) (Fin.cons (max (-u) 0) a), ?_, ?_⟩
    · have h1 := le_abs_self u
      have h2 := neg_abs_le u
      have h3 := abs_nonneg u
      refine Fin.cases ⟨le_max_right _ _, max_le (by linarith) (by positivity)⟩ fun k => ?_
      refine Fin.cases ⟨le_max_right _ _, max_le (by linarith) (by positivity)⟩ (fun l => ?_) k
      exact ⟨(ha l).1, by simpa using (ha l).2.trans (by linarith)⟩
    · have h1 : max u 0 - max (-u) 0 = u := by
        rcases le_total u 0 with h | h
        · rw [max_eq_right h, max_eq_left (by linarith)]; ring
        · rw [max_eq_left h, max_eq_right (by linarith)]; ring
      rw [comb, Fin.sum_univ_succ, Fin.sum_univ_succ]
      simp only [w', Fin.cons_zero, Fin.cons_succ]
      have h2 : ∑ l, a l • w l = rat x - u • ratPts s i := hax
      rw [h2, smul_neg, ← add_assoc, ← sub_eq_add_neg, ← sub_smul, h1, add_sub_cancel]
  obtain ⟨N, hN, hsupp⟩ := exists_numerator (g := fun l => g (ε l))
    (fun x : Fin d → ℤ => rat x - u • ratPts s i) (w := w)
    (fun x l => by
      show rat (x - g (ε l)) - _ = _
      rw [map_sub, sub_right_comm]) hfin
  refine ⟨N, ?_, fun x hx => ?_⟩
  · rw [← hN]
    have h1 : ∏ l, (1 - mon (g (ε l))) = ∏ k ∈ nbrs s i, (1 - mon (g k)) := by
      rw [Equiv.prod_comp ε fun k : E => (1 - mon (g k) : AddMonoidAlgebra ℤ (Fin d → ℤ)),
        prod_coe_sort E fun k => (1 - mon (g k) : AddMonoidAlgebra ℤ (Fin d → ℤ))]
    rw [h1]
    exact congrArg _ (funext fun x => ind_congr (hcone _).symm)
  · obtain ⟨b, -, hb, hbx⟩ := hsupp x hx
    obtain ⟨a, ha, rfl⟩ := hback b
    refine ⟨a, ha, fun k => ?_, by rw [← hsumE a ha, hbx]⟩
    by_cases hk : k ∈ E
    · simpa using hb (ε.symm ⟨k, hk⟩)
    · rw [ha k hk]; simp

/-- **The denominator of a vertex cone** is the product over the edges at the vertex. The numerator
is supported in the zonotope of the edges. -/
theorem exists_denominator {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) (i : Fin n) :
    ∃ N : AddMonoidAlgebra ℤ (Fin d → ℤ),
      act (∏ k ∈ nbrs s i, (1 - mon (s k - s i))) (ind (· ∈ vertexCone s i)) = (fun x => N.coeff x) ∧
        ∀ x, N.coeff x ≠ 0 → InZonotope (diff (ratPts s) i) (nbrs s i) (rat x) := by
  have h := exists_denominator_at hs (isEdgeDirection_sub s i) 0
  have h1 : (fun k => rat (s k - s i)) = diff (ratPts s) i := funext fun k => map_sub _ _ _
  simpa only [coneAt_zero, zero_smul, sub_zero, h1] using h

/-- The denominator does not vanish at `q^ℓ`, for a generic `ℓ`. -/
theorem wt_denominator [IsDomain R] {s : Fin n → Fin d → ℤ} {ℓ : (Fin d → ℤ) →+ ℤ}
    (hℓ : IsGeneric s ℓ) {q : Rˣ} (hq : ∀ k : ℤ, k ≠ 0 → q ^ k ≠ 1) (i : Fin n) :
    wt q ℓ (∏ k ∈ nbrs s i, (1 - mon (s k - s i))) ≠ 0 := by
  rw [map_prod, prod_ne_zero_iff]
  intro k hk h0
  rw [map_sub, map_one, wt_mon, sub_eq_zero, map_sub] at h0
  exact hq _ (sub_ne_zero.2 (hℓ i k (mem_nbrs.1 hk)).symm) (Units.ext h0.symm)

/-- **The vertex formula** (Beck and Kunze, Theorem 2). If `ρᵢ` is the value at `q^ℓ` of the
integer-point transform of the vertex cone at `sᵢ`, then `W(t) = Σᵢ ρᵢ q^(t ℓ(sᵢ))` for every
`t ≥ 0`. -/
theorem vertex_formula [IsDomain R] (hn : 0 < n) {s : Fin n → Fin d → ℤ} (hs : IsVertexList s)
    {ℓ : (Fin d → ℤ) →+ ℤ} {q : Rˣ} {ρ : Fin n → R}
    (hρ : ∀ i, HasValue (wt q ℓ) (ind (· ∈ vertexCone s i)) (ρ i)) (t : ℕ) :
    weight s ℓ q t = ∑ i, ρ i * ((q ^ (t * ℓ (s i)) : Rˣ) : R) := by
  have hv : ∀ i, (LinearMap.snd ℚ (Fin d → ℚ) ℚ) (vec s i) = 1 := fun _ => rfl
  have htor : IsTorsion fun x : Fin d → ℤ =>
      ind (InCone (vec s)) (pt x t) - ∑ i, ind (VertexCone (vec s) i) (pt x t) := by
    refine isTorsion_slice_sub (s := s) (p := fun x => pt x t) (fun x i k => ?_) hn hs.1 hv
      (fun i a h0 ha => ?_) fun x => ?_
    · ext j <;> simp [pt, vec]
    · rw [comb_ratPts] at ha
      have h1 := congrArg Prod.fst ha
      have h2 := congrArg Prod.snd ha
      exact eq_single hs.inj hs.2 h0 h2 h1
    · exact t.cast_nonneg
  have hval : HasValue (wt q ℓ)
      (fun x : Fin d → ℤ =>
        ind (InCone (vec s)) (pt x t) - ∑ i, ind (VertexCone (vec s) i) (pt x t))
      (weight s ℓ q t + -∑ i, wt q ℓ (mon (t • s i)) * ρ i) := by
    have h1 := (hasValue_weight hn s ℓ q t).add _
      ((hasValue_sum (wt q ℓ) univ _ _ fun i _ => (hρ i).shift _ (t • s i)).neg _)
    convert h1 using 1
    funext x
    rw [Pi.add_apply, Pi.neg_apply, Finset.sum_apply, ← sub_eq_add_neg]
    exact congrArg₂ _ (ind_congr (mem_latticePts_iff hn).symm)
      (sum_congr rfl fun i _ => ind_congr vertexCone_vec_iff)
  have h0 := hval.eq_zero_of_isTorsion _ htor
  rw [add_neg_eq_zero] at h0
  rw [h0]
  refine sum_congr rfl fun i _ => ?_
  rw [wt_mon, map_nsmul, nsmul_eq_mul, mul_comm]

end MathlibExt.LatticePolytopeVertexFormula
