import MathlibExt.ThreeSymmetricSu3

/-!
# The subalgebras of `𝔰𝔲(3)` of small rank

Butruille's Lemma 5.1 lists the possible isotropy algebras of a homogeneous nearly Kähler space of
dimension 6: `0`, `𝔲(1)`, `2𝔲(1)`, `𝔰𝔲(2)`, `𝔲(2)` and `𝔰𝔲(3)`. This file proves the list in terms
of brackets (`subalgebra_su3`). For a subalgebra of rank less than eight:

* the rank is at most four;
* rank at most two: the subalgebra is abelian;
* rank three: two elements commute only if they are dependent, as in `𝔰𝔲(2)`;
* rank four: there is a central element `c ≠ 0`, and in its orthogonal complement two elements
  commute only if they are dependent, as in `𝔲(2)`.

The proofs use an invariant form without isotropic vectors, and the fact that what commutes with a
submodule of rank three has rank at most one.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module Domain

variable {k L : Type*} [CommRing k] [IsDomain k] [LieRing L] [LieAlgebra k L]
  [NoZeroSMulDivisors k L] {B : LinearMap.BilinForm k L}

omit [IsDomain k] in
theorem lie_eq_zero_of_dep {x y : L} (h : ¬ LinearIndependent k ![x, y]) : ⁅x, y⁆ = 0 := by
  by_cases hy : y = 0
  · rw [hy, lie_zero]
  obtain ⟨d, c, hd, h1⟩ := Commutant.exists_smul_of_not_li hy h
  refine (eq_zero_or_eq_zero_of_smul_eq_zero (?_ : d • ⁅x, y⁆ = 0)).resolve_left hd
  rw [← smul_lie, h1, smul_lie, lie_self, smul_zero]

omit [NoZeroSMulDivisors k L] in
/-- An element of a submodule that is orthogonal to a maximal independent family is zero. -/
theorem eq_zero_of_orthogonal (hL : Module.rank k L < Cardinal.aleph0)
    (han : ∀ x, B x x = 0 → x = 0) (H : Submodule k L) {n : ℕ} (hn : finrank k H = n)
    {e : Fin n → H} (he : LinearIndependent k e) {v : L} (hv : v ∈ H)
    (h : ∀ i, B v (e i) = 0) : v = 0 := by
  obtain ⟨d, c, hd, h1⟩ := exists_smul_eq_sum (rank_submodule_lt hL H) hn he ⟨v, hv⟩
  have h2 : d • v = ∑ i, c i • (e i : L) := by
    have := congrArg Subtype.val h1
    simpa only [Submodule.coe_sum, Submodule.coe_smul] using this
  refine han v ((smul_eq_zero.1 (?_ : d • B v v = 0)).resolve_left hd)
  rw [← map_smul, h2, map_sum]
  exact Finset.sum_eq_zero fun i _ => by rw [map_smul, h, smul_zero]

/-- What commutes with a maximal independent family commutes with the submodule. -/
theorem lie_eq_zero_of_family (hL : Module.rank k L < Cardinal.aleph0) (H : Submodule k L) {n : ℕ}
    (hn : finrank k H = n) {e : Fin n → H} (he : LinearIndependent k e) {x : L}
    (h : ∀ i, ⁅x, (e i : L)⁆ = 0) {y : L} (hy : y ∈ H) : ⁅x, y⁆ = 0 := by
  obtain ⟨d, c, hd, h1⟩ := exists_smul_eq_sum (rank_submodule_lt hL H) hn he ⟨y, hy⟩
  have h2 : d • y = ∑ i, c i • (e i : L) := by
    have := congrArg Subtype.val h1
    simpa only [Submodule.coe_sum, Submodule.coe_smul] using this
  refine (eq_zero_or_eq_zero_of_smul_eq_zero (?_ : d • ⁅x, y⁆ = 0)).resolve_left hd
  rw [← lie_smul, h2, lie_sum]
  exact Finset.sum_eq_zero fun i _ => by rw [lie_smul, h, smul_zero]

omit [IsDomain k] in
/-- An alternating three-form in four variables has a kernel vector. -/
theorem alternating_kernel (p : Fin 4 → Fin 4 → Fin 4 → k) (p1 : ∀ i j l, p i j l = -p j i l)
    (p2 : ∀ i j l, p i j l = -p i l j) (p3 : ∀ i l, p i i l = 0) (p4 : ∀ i l, p i l l = 0)
    (p5 : ∀ i l, p i l i = 0) :
    (∀ j l, p 1 2 3 * p 0 j l - p 0 2 3 * p 1 j l + p 0 1 3 * p 2 j l - p 0 1 2 * p 3 j l = 0) ∧
      (p 1 2 3 = 0 → p 0 2 3 = 0 → p 0 1 3 = 0 → p 0 1 2 = 0 → ∀ i j l, p i j l = 0) := by
  have s021 : p 0 2 1 = -p 0 1 2 := by rw [p2 0 2 1]
  have s102 : p 1 0 2 = -p 0 1 2 := by rw [p1 1 0 2]
  have s120 : p 1 2 0 = p 0 1 2 := by rw [p2 1 2 0, p1 1 0 2, neg_neg]
  have s201 : p 2 0 1 = p 0 1 2 := by rw [p1 2 0 1, p2 0 2 1, neg_neg]
  have s210 : p 2 1 0 = -p 0 1 2 := by rw [p1 2 1 0, p2 1 2 0, p1 1 0 2, neg_neg]
  have s031 : p 0 3 1 = -p 0 1 3 := by rw [p2 0 3 1]
  have s103 : p 1 0 3 = -p 0 1 3 := by rw [p1 1 0 3]
  have s130 : p 1 3 0 = p 0 1 3 := by rw [p2 1 3 0, p1 1 0 3, neg_neg]
  have s301 : p 3 0 1 = p 0 1 3 := by rw [p1 3 0 1, p2 0 3 1, neg_neg]
  have s310 : p 3 1 0 = -p 0 1 3 := by rw [p1 3 1 0, p2 1 3 0, p1 1 0 3, neg_neg]
  have s032 : p 0 3 2 = -p 0 2 3 := by rw [p2 0 3 2]
  have s203 : p 2 0 3 = -p 0 2 3 := by rw [p1 2 0 3]
  have s230 : p 2 3 0 = p 0 2 3 := by rw [p2 2 3 0, p1 2 0 3, neg_neg]
  have s302 : p 3 0 2 = p 0 2 3 := by rw [p1 3 0 2, p2 0 3 2, neg_neg]
  have s320 : p 3 2 0 = -p 0 2 3 := by rw [p1 3 2 0, p2 2 3 0, p1 2 0 3, neg_neg]
  have s132 : p 1 3 2 = -p 1 2 3 := by rw [p2 1 3 2]
  have s213 : p 2 1 3 = -p 1 2 3 := by rw [p1 2 1 3]
  have s231 : p 2 3 1 = p 1 2 3 := by rw [p2 2 3 1, p1 2 1 3, neg_neg]
  have s312 : p 3 1 2 = p 1 2 3 := by rw [p1 3 1 2, p2 1 3 2, neg_neg]
  have s321 : p 3 2 1 = -p 1 2 3 := by rw [p1 3 2 1, p2 2 3 1, p1 2 1 3, neg_neg]
  constructor
  · intro j l
    fin_cases j <;> fin_cases l <;>
      simp only [Fin.isValue, Fin.mk_zero, Fin.mk_one, Fin.reduceFinMk, p3, p4, p5,
        s021, s102, s120, s201, s210, s031, s103, s130, s301, s310, s032, s203, s230, s302,
        s320, s132, s213, s231, s312, s321] <;> ring
  · intro q0 q1 q2 q3 i j l
    fin_cases i <;> fin_cases j <;> fin_cases l <;>
      simp only [Fin.isValue, Fin.mk_zero, Fin.mk_one, Fin.reduceFinMk, p3, p4, p5,
        s021, s102, s120, s201, s210, s031, s103, s130, s301, s310, s032, s203, s230, s302,
        s320, s132, s213, s231, s312, s321, q0, q1, q2, q3, neg_zero]

section invariant

variable (hinv : ∀ x y z : L, B ⁅x, y⁆ z = -B y ⁅x, z⁆)
include hinv

omit [IsDomain k] [NoZeroSMulDivisors k L] in
theorem form_lie_left (x y : L) : B ⁅x, y⁆ x = 0 := by rw [hinv, lie_self, map_zero, neg_zero]

omit [IsDomain k] [NoZeroSMulDivisors k L] in
theorem form_lie_right (x y : L) : B ⁅x, y⁆ y = 0 := by
  rw [← lie_skew, map_neg, LinearMap.neg_apply, form_lie_left hinv, neg_zero]

variable (hL : Module.rank k L < Cardinal.aleph0) (han : ∀ x, B x x = 0 → x = 0)
include hL han

/-- A subalgebra of rank at most two is abelian. -/
theorem lie_eq_zero_of_finrank_le_two (H : LieSubalgebra k L) (hH : finrank k H ≤ 2) {x y : L}
    (hx : x ∈ H) (hy : y ∈ H) : ⁅x, y⁆ = 0 := by
  by_cases h : LinearIndependent k ![x, y]
  swap
  · exact lie_eq_zero_of_dep h
  have he : LinearIndependent k ![(⟨x, hx⟩ : H.toSubmodule), ⟨y, hy⟩] := by
    refine LinearIndependent.of_comp H.toSubmodule.subtype ?_
    convert h using 1
    funext i
    fin_cases i <;> rfl
  have h2 := card_le (rank_submodule_lt hL H.toSubmodule) he
  refine eq_zero_of_orthogonal hL han H.toSubmodule (le_antisymm hH h2) he (H.lie_mem hx hy)
    fun i => ?_
  fin_cases i
  exacts [form_lie_left hinv x y, form_lie_right hinv x y]

omit hinv han in
omit [NoZeroSMulDivisors k L] in
/-- Three independent elements do not commute with each other. -/
theorem not_commute_three
    (hc : ∀ W : Submodule k L, 3 ≤ finrank k W → finrank k (centralizerOf W) ≤ 1)
    {e : Fin 3 → L} (he : LinearIndependent k e) (h : ∀ i j, ⁅e i, e j⁆ = 0) : False := by
  have h3 : finrank k (Submodule.span k (Set.range e)) = 3 := by
    rw [finrank_span_eq_card he, Fintype.card_fin]
  have hle : Submodule.span k (Set.range e) ≤ centralizerOf (Submodule.span k (Set.range e)) := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨i, rfl⟩ w hw
    induction hw using Submodule.span_induction with
    | mem x hx => obtain ⟨j, rfl⟩ := hx; exact h i j
    | zero => exact lie_zero _
    | add a b _ _ ha hb => rw [lie_add, ha, hb, add_zero]
    | smul c a _ ha => rw [lie_smul, ha, smul_zero]
  have h1 := finrank_mono hL hle
  have h2 := hc _ h3.ge
  omega

omit [NoZeroSMulDivisors k L] in
/-- In a subalgebra of rank three, two elements that commute are dependent. -/
theorem dep_of_finrank_three
    (hc : ∀ W : Submodule k L, 3 ≤ finrank k W → finrank k (centralizerOf W) ≤ 1)
    (H : LieSubalgebra k L) (hH : finrank k H = 3) {x y : L} (hx : x ∈ H) (hy : y ∈ H)
    (hxy : ⁅x, y⁆ = 0) : ¬ LinearIndependent k ![x, y] := by
  intro h
  have he : LinearIndependent k ![(⟨x, hx⟩ : H.toSubmodule), ⟨y, hy⟩] := by
    refine LinearIndependent.of_comp H.toSubmodule.subtype ?_
    convert h using 1
    funext i
    fin_cases i <;> rfl
  have hH' : finrank k H.toSubmodule = 3 := hH
  obtain ⟨z, hz⟩ := exists_linearIndependent_cons_of_lt_finrank he (by omega)
  have hyx : ⁅y, x⁆ = 0 := by rw [← lie_skew, hxy, neg_zero]
  have hxz : ⁅x, (z : L)⁆ = 0 :=
    eq_zero_of_orthogonal hL han H.toSubmodule hH' hz (H.lie_mem hx z.2) fun i => by
      fin_cases i
      · exact form_lie_right hinv x z
      · exact form_lie_left hinv x z
      · change B ⁅x, (z : L)⁆ y = 0
        rw [hinv, hxy, map_zero, neg_zero]
  have hyz : ⁅y, (z : L)⁆ = 0 :=
    eq_zero_of_orthogonal hL han H.toSubmodule hH' hz (H.lie_mem hy z.2) fun i => by
      fin_cases i
      · exact form_lie_right hinv y z
      · change B ⁅y, (z : L)⁆ x = 0
        rw [hinv, hyx, map_zero, neg_zero]
      · exact form_lie_left hinv y z
  have hzx : ⁅(z : L), x⁆ = 0 := by rw [← lie_skew, hxz, neg_zero]
  have hzy : ⁅(z : L), y⁆ = 0 := by rw [← lie_skew, hyz, neg_zero]
  refine not_commute_three hL hc (hz.map' H.toSubmodule.subtype (Submodule.ker_subtype _))
    fun i j => ?_
  fin_cases i <;> fin_cases j
  exacts [lie_self _, hzx, hzy, hxz, lie_self _, hxy, hyz, hyx, lie_self _]

/-- A subalgebra of rank four has a central element `c ≠ 0`, and in the orthogonal complement of `c`
two elements that commute are dependent. -/
theorem exists_center_of_finrank_four (hsymm : ∀ x y, B x y = B y x)
    (hc : ∀ W : Submodule k L, 3 ≤ finrank k W → finrank k (centralizerOf W) ≤ 1)
    (H : LieSubalgebra k L) (hH : finrank k H = 4) :
    ∃ c ∈ H, c ≠ 0 ∧ (∀ x ∈ H, ⁅c, x⁆ = 0) ∧
      ∀ x ∈ H, ∀ y ∈ H, B c x = 0 → B c y = 0 → ⁅x, y⁆ = 0 → ¬ LinearIndependent k ![x, y] := by
  have hH' : finrank k H.toSubmodule = 4 := hH
  obtain ⟨e, he⟩ := exists_linearIndependent_of_le_finrank (R := k) (M := H.toSubmodule) hH'.ge
  -- the invariant three-form in this family
  let p : Fin 4 → Fin 4 → Fin 4 → k := fun i j l => B ⁅(e i : L), (e j : L)⁆ (e l)
  have p1 : ∀ i j l, p i j l = -p j i l := fun i j l => by
    change B _ _ = -B _ _
    rw [← lie_skew, map_neg, LinearMap.neg_apply]
  have p2 : ∀ i j l, p i j l = -p i l j := fun i j l => by
    change B _ _ = -B _ _
    rw [hinv, hsymm]
  have p3 : ∀ i l, p i i l = 0 := fun i l => by
    change B _ _ = 0
    rw [lie_self, map_zero, LinearMap.zero_apply]
  have p4 : ∀ i l, p i l l = 0 := fun i l => form_lie_right hinv _ _
  have p5 : ∀ i l, p i l i = 0 := fun i l => form_lie_left hinv _ _
  -- its kernel
  let c : H.toSubmodule := p 1 2 3 • e 0 - p 0 2 3 • e 1 + p 0 1 3 • e 2 - p 0 1 2 • e 3
  have hcL : (c : L) = p 1 2 3 • (e 0 : L) - p 0 2 3 • (e 1 : L) + p 0 1 3 • (e 2 : L) -
      p 0 1 2 • (e 3 : L) := rfl
  have hker : ∀ j l, B ⁅(c : L), (e j : L)⁆ (e l) = 0 := fun j l => by
    have h1 : B ⁅(c : L), (e j : L)⁆ (e l) =
        p 1 2 3 * p 0 j l - p 0 2 3 * p 1 j l + p 0 1 3 * p 2 j l - p 0 1 2 * p 3 j l := by
      rw [hcL]
      simp only [sub_lie, add_lie, smul_lie, map_sub, map_add, map_smul, LinearMap.sub_apply,
        LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, p]
    rw [h1]
    exact (alternating_kernel p p1 p2 p3 p4 p5).1 j l
  have hcent : ∀ x ∈ H, ⁅(c : L), x⁆ = 0 := fun x hx =>
    lie_eq_zero_of_family hL H.toSubmodule hH' he (fun j =>
      eq_zero_of_orthogonal hL han H.toSubmodule hH' he (H.lie_mem c.2 (e j).2) (hker j)) hx
  have hc0 : (c : L) ≠ 0 := by
    intro h0
    have h1 := Fintype.linearIndependent_iff.1 he ![p 1 2 3, -p 0 2 3, p 0 1 3, -p 0 1 2] (by
      rw [Fin.sum_univ_four]
      refine Eq.trans ?_ (Subtype.ext h0 : c = 0)
      change p 1 2 3 • e 0 + -p 0 2 3 • e 1 + p 0 1 3 • e 2 + -p 0 1 2 • e 3 =
        p 1 2 3 • e 0 - p 0 2 3 • e 1 + p 0 1 3 • e 2 - p 0 1 2 • e 3
      module)
    have q0 : p 1 2 3 = 0 := h1 0
    have q1 : p 0 2 3 = 0 := neg_eq_zero.1 (h1 1)
    have q2 : p 0 1 3 = 0 := h1 2
    have q3 : p 0 1 2 = 0 := neg_eq_zero.1 (h1 3)
    have hz : ∀ i j l, p i j l = 0 :=
      (alternating_kernel p p1 p2 p3 p4 p5).2 q0 q1 q2 q3
    have hab : ∀ i j, ⁅(e i : L), (e j : L)⁆ = 0 := fun i j =>
      eq_zero_of_orthogonal hL han H.toSubmodule hH' he (H.lie_mem (e i).2 (e j).2) (hz i j)
    have he3 := (he.comp Fin.castSucc (Fin.castSucc_injective 3)).map' H.toSubmodule.subtype
      (Submodule.ker_subtype _)
    exact not_commute_three hL hc he3 fun i j => hab _ _
  refine ⟨c, c.2, hc0, hcent, fun x hx y hy hcx hcy hxy h => ?_⟩
  have hB : B (c : L) c ≠ 0 := fun h => hc0 (han _ h)
  have h3 : LinearIndependent k ![(c : L), x, y] := Commutant.li_iff.2 fun r s t H0 => by
    have h1 := congrArg (B (c : L)) H0
    simp only [map_add, map_smul, hcx, hcy, map_zero, smul_eq_mul, mul_zero, add_zero,
      mul_eq_zero, hB, or_false] at h1
    rw [h1, zero_smul, zero_add] at H0
    exact ⟨h1, LinearIndependent.pair_iff.1 h s t H0⟩
  have hxc : ⁅x, (c : L)⁆ = 0 := by rw [← lie_skew, hcent x hx, neg_zero]
  have hyc : ⁅y, (c : L)⁆ = 0 := by rw [← lie_skew, hcent y hy, neg_zero]
  have hyx : ⁅y, x⁆ = 0 := by rw [← lie_skew, hxy, neg_zero]
  refine not_commute_three hL hc h3 fun i j => ?_
  fin_cases i <;> fin_cases j
  exacts [lie_self _, hcent x hx, hcent y hy, hxc, lie_self _, hxy, hyc, hyx, lie_self _]

end invariant

section su3

open Commutant

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {R K : Type*} [CommRing R] [CommRing K] [Algebra R K] [StarRing K] [IsDomain K]

/-- **The possible isotropy algebras in Lemma 5.1 of Butruille.** A subalgebra of `𝔰𝔲(3)` of rank
less than eight has rank at most four. In rank at most two it is abelian. In rank three only
dependent elements commute. In rank four there is a central element `c ≠ 0`, and only dependent
elements commute in its orthogonal complement for an invariant form `B` without isotropic vectors. -/
theorem subalgebra_su3 (hR : ∀ r : R, star (algebraMap R K r) = algebraMap R K r)
    (hinj : Function.Injective (algebraMap R K))
    (hfix : ∀ s : K, star s = s → ∃ r : R, algebraMap R K r = s)
    (hstar : ∃ s : K, star s ≠ s) (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0)
    (hpos : ∀ a : Fin 3 → Fin 3 → K, ∑ i, ∑ k, star (a i k) * a i k = 0 → a = 0) :
    ∃ B : LinearMap.BilinForm R (su3 R K hR), (∀ x y, B x y = B y x) ∧
      (∀ x y z : su3 R K hR, B ⁅x, y⁆ z = -B y ⁅x, z⁆) ∧ (∀ x, B x x = 0 → x = 0) ∧
      ∀ H : LieSubalgebra R (su3 R K hR), finrank R H < 8 →
        finrank R H ≤ 4 ∧
        (finrank R H ≤ 2 → ∀ x ∈ H, ∀ y ∈ H, ⁅x, y⁆ = 0) ∧
        (finrank R H = 3 → ∀ x ∈ H, ∀ y ∈ H, ⁅x, y⁆ = 0 → ¬ LinearIndependent R ![x, y]) ∧
        (finrank R H = 4 → ∃ c ∈ H, c ≠ 0 ∧ (∀ x ∈ H, ⁅c, x⁆ = 0) ∧
          ∀ x ∈ H, ∀ y ∈ H, B c x = 0 → B c y = 0 → ⁅x, y⁆ = 0 →
            ¬ LinearIndependent R ![x, y]) := by
  have : IsDomain R := hinj.isDomain (algebraMap R K)
  have := noZeroSMulDivisors_su3 hR hinj
  obtain ⟨B, hsymm, hinv, han⟩ := exists_form_su3 hR hinj hfix hpos
  have hL : Module.rank R (su3 R K hR) < Cardinal.aleph0 := by
    by_contra H
    have h : finrank R (su3 R K hR) = 0 := Cardinal.toNat_apply_of_aleph0_le (not_lt.1 H)
    rw [finrank_su3 hR hinj hfix hstar h2] at h
    exact absurd h (by decide)
  have hc := finrank_centralizer_su3_le_one hR hfix hstar h2 h3
  exact ⟨B, hsymm, hinv, han, fun H hH =>
    ⟨finrank_subalgebra_su3_le hR hinj hfix hstar h2 h3 hpos H hH,
      fun h _ hx _ hy => lie_eq_zero_of_finrank_le_two hinv hL han H h hx hy,
      fun h _ hx _ hy => dep_of_finrank_three hinv hL han hc H h hx hy,
      fun h => exists_center_of_finrank_four hinv hL han hsymm hc H h⟩⟩

end su3

end MathlibExt.ThreeSymmetric
