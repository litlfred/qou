import MathlibExt.SlTwoTripleRoot
import Mathlib.Algebra.Lie.TraceForm
import Mathlib.Algebra.Lie.CartanExists

/-!
# A Lie algebra of dimension at most 7 spanned by its brackets has an `𝔰𝔩(2)`-triple

Let `L ≠ 0` be a complex Lie algebra of dimension at most 7 that is spanned by its brackets. Then
`L` has an `𝔰𝔩(2)`-triple `h, e, f` with `κ(h, h) ≠ 0`, where `κ` is the Killing form
(`exists_triple`).

`exists_root` gives a root `β` with a coroot on which it does not vanish. If the root space of `β`
has dimension 1, the triple is found at once. In the other case the dimension leaves few
possibilities, and the lemma of Morozov or a product on the root space gives the triple.

## References

* J. E. Humphreys, *Introduction to Lie Algebras and Representation Theory*, §§4, 7, 8, 15.
* N. Jacobson, *Lie Algebras*, Chapter III, §11 (the lemma of Morozov).
-/

namespace MathlibExt.ThreeSymmetric

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open LieAlgebra LieModule Module

variable {L : Type*} [LieRing L] [LieAlgebra ℂ L] [Module.Finite ℂ L]
  {H : LieSubalgebra ℂ L} [H.IsCartanSubalgebra]

private theorem eq_zero_of_pow_eq_zero' {c : ℂ} {k : ℕ} (h : c ^ k = 0) : c = 0 :=
  by_contra fun h0 => pow_ne_zero k h0 h

/-- An eigenvector of `ad h` in the root space of `β` has eigenvalue `β h`. -/
theorem eigenvalue_eq {β : H → ℂ} {x : L} (hx : x ∈ rootSpace H β) (x0 : x ≠ 0) {h : H} {c : ℂ}
    (hc : ⁅(h : L), x⁆ = c • x) : c = β h := by
  obtain ⟨k, hk⟩ := (mem_genWeightSpace L β x).1 hx h
  have : ∀ k : ℕ, ((toEnd ℂ H L h - algebraMap ℂ _ (β h)) ^ k) x = (c - β h) ^ k • x := fun k => by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ', Module.End.mul_apply, ih, map_smul, LinearMap.sub_apply, toEnd_apply_apply,
        LieSubalgebra.coe_bracket_of_module, hc, Module.algebraMap_end_apply, ← sub_smul, smul_smul,
        pow_succ]
  have k0 := this k
  rw [Algebra.algebraMap_eq_smul_one, hk] at k0
  exact sub_eq_zero.1 (eq_zero_of_pow_eq_zero' ((smul_eq_zero.1 k0.symm).resolve_right x0))

/-- If `h` is a bracket of the root spaces of `β` and `-β`, and `β h ≠ 0`, then every weight has a
rational multiple of `β h` as value at `h`. So the Killing form is not zero at `(h, h)`. -/
theorem trace_ad_sq_ne_zero {β : H → ℂ} {y z : L} {h : H} (hy : y ∈ rootSpace H β)
    (hz : z ∈ rootSpace H (-β)) (e : ⁅y, z⁆ = (h : L)) (y0 : y ≠ 0) (hh : β h ≠ 0) :
    LinearMap.trace ℂ L (ad ℂ L h ∘ₗ ad ℂ L h) ≠ 0 := by
  have hb : rootSpace H β ≠ ⊥ := fun hb => y0 (by rwa [hb, LieSubmodule.mem_bot] at hy)
  have b0 : β ≠ 0 := fun k => hh (by rw [k]; rfl)
  have r : ∀ χ : Weight ℂ H L, ∃ q : ℚ, χ h = (q : ℂ) * β h := fun χ => by
    obtain ⟨a, b, hb, H1⟩ := exists_forall_mem_corootSpace_smul_add_eq_zero L β χ b0
      χ.genWeightSpace_ne_bot
    have := H1 h ((mem_corootSpace β).2 (Submodule.subset_span ⟨y, hy, z, hz, e⟩))
    rw [Pi.add_apply, Pi.smul_apply, Pi.smul_apply, zsmul_eq_mul, zsmul_eq_mul] at this
    have b1 : (b : ℂ) ≠ 0 := Int.cast_ne_zero.2 hb.ne'
    refine ⟨-a / b, mul_left_cancel₀ b1 ?_⟩
    push_cast
    rw [← mul_assoc, mul_div_cancel₀ _ b1]
    linear_combination this
  choose q hq using r
  have t : LinearMap.trace ℂ L (ad ℂ L h ∘ₗ ad ℂ L h) =
      ((∑ χ : Weight ℂ H L, (finrank ℂ (genWeightSpace L χ) : ℚ) * q χ ^ 2 : ℚ) : ℂ) *
        β h ^ 2 := by
    have := traceForm_eq_sum_finrank_nsmul_mul ℂ H L h h
    refine Eq.trans this ?_
    push_cast
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun χ _ => ?_
    rw [hq, nsmul_eq_mul]; ring
  rw [t]
  refine mul_ne_zero (Rat.cast_ne_zero.2 (ne_of_gt ?_)) (pow_ne_zero 2 hh)
  let β' : Weight ℂ H L := ⟨β, hb⟩
  refine Finset.sum_pos' (fun χ _ => by positivity) ⟨β', Finset.mem_univ _, ?_⟩
  have q0 : q β' ≠ 0 := fun k => hh (by
    have : β h = _ := hq β'
    rw [this, k, Rat.cast_zero, zero_mul])
  have : 0 < finrank ℂ (genWeightSpace L β') := zero_lt_finrank_genWeightSpace hb
  positivity

/-- A true eigenvector gives a triple. -/
theorem triple_of_eigenvector {β : H → ℂ} {u f : L} {h : H} {c : ℂ} (hy : u ∈ rootSpace H β)
    (hz : f ∈ rootSpace H (-β)) (u0 : u ≠ 0) (c0 : c ≠ 0) (h1 : ⁅u, f⁆ = (h : L))
    (h2 : ⁅(h : L), u⁆ = c • u) : ∃ h e f : L, IsSl2Triple h e f ∧
      LinearMap.trace ℂ L (ad ℂ L h ∘ₗ ad ℂ L h) ≠ 0 ∧ IsNilpotent (ad ℂ L e) := by
  have k0 : (2 / c) ≠ 0 := div_ne_zero two_ne_zero c0
  have e : ⁅(2 / c) • (h : L), u⁆ = (2 : ℂ) • u := by
    rw [smul_lie, h2, smul_smul, div_mul_cancel₀ _ c0]
  obtain ⟨f', hf⟩ := exists_isSl2Triple (f := (2 / c) • f) (fun k => by
    rw [k, zero_lie] at e
    exact (smul_ne_zero two_ne_zero u0) e.symm) e (by rw [lie_smul, h1])
  have b0 : β ≠ 0 := fun k => c0 (by rw [eigenvalue_eq hy u0 h2, k]; rfl)
  refine ⟨_, _, _, hf, ?_, isNilpotent_toEnd_of_mem_rootSpace (M := L) H b0 hy⟩
  rw [map_smul, LinearMap.smul_comp, LinearMap.comp_smul, map_smul, map_smul]
  exact smul_ne_zero k0 (smul_ne_zero k0
    (trace_ad_sq_ne_zero hy hz h1 u0 (by rw [← eigenvalue_eq hy u0 h2]; exact c0)))

/-- A root space of dimension one. -/
theorem triple_of_finrank_one {β : H → ℂ} {y z : L} {h : H} (hy : y ∈ rootSpace H β)
    (hz : z ∈ rootSpace H (-β)) (e : ⁅y, z⁆ = (h : L)) (y0 : y ≠ 0) (hh : β h ≠ 0)
    (h1 : finrank ℂ (rootSpace H β) = 1) :
    ∃ h e f : L, IsSl2Triple h e f ∧
      LinearMap.trace ℂ L (ad ℂ L h ∘ₗ ad ℂ L h) ≠ 0 ∧ IsNilpotent (ad ℂ L e) := by
  obtain ⟨c, hc⟩ := (finrank_eq_one_iff_of_nonzero' (⟨y, hy⟩ : rootSpace H β)
    (fun k => y0 (congrArg Subtype.val k))).1 h1 ⟨⁅(h : L), y⁆, (rootSpace H β).lie_mem (x := h) hy⟩
  have hc : ⁅(h : L), y⁆ = c • y := (congrArg Subtype.val hc).symm
  exact triple_of_eigenvector hy hz y0 (by rw [eigenvalue_eq hy y0 hc]; exact hh) e hc

/-- If the root space of `β` is commutative and the commutators of the Cartan subalgebra act on it by
zero, then the product `e ∘ e' = [[e, z], e']` is commutative and associative, and its unit gives a
triple. -/
theorem triple_of_commute {β : H → ℂ} {y z : L} {h : H} (hy : y ∈ rootSpace H β)
    (hz : z ∈ rootSpace H (-β)) (e : ⁅y, z⁆ = (h : L)) (y0 : y ≠ 0) (hh : β h ≠ 0)
    (h2 : ∀ x ∈ rootSpace H β, ∀ x' ∈ rootSpace H β, ⁅x, x'⁆ = 0)
    (hab : ∀ a b : H, ∀ x ∈ rootSpace H β, ⁅⁅(a : L), (b : L)⁆, x⁆ = 0) :
    ∃ h e f : L, IsSl2Triple h e f ∧
      LinearMap.trace ℂ L (ad ℂ L h ∘ₗ ad ℂ L h) ≠ 0 ∧ IsNilpotent (ad ℂ L e) := by
  have m0 : ∀ x ∈ rootSpace H β, ⁅x, z⁆ ∈ H := fun x hx => by
    have : ⁅x, z⁆ ∈ rootSpace H (β + -β) := lie_mem_genWeightSpace_of_mem_genWeightSpace hx hz
    rwa [add_neg_cancel, rootSpace_zero_eq] at this
  have m1 : ∀ x ∈ rootSpace H β, ∀ x' ∈ rootSpace H β, ⁅⁅x, z⁆, x'⁆ ∈ rootSpace H β :=
    fun x hx x' hx' => (rootSpace H β).lie_mem (x := ⟨_, m0 x hx⟩) hx'
  let p : rootSpace H β →ₗ[ℂ] rootSpace H β →ₗ[ℂ] rootSpace H β := LinearMap.mk₂ ℂ
    (fun x x' => ⟨⁅⁅(x : L), z⁆, (x' : L)⁆, m1 x x.2 x' x'.2⟩)
    (fun x x' y => Subtype.ext (by simp)) (fun c x y => Subtype.ext (by simp))
    (fun x x' y => Subtype.ext (by simp)) (fun c x y => Subtype.ext (by simp))
  have pv : ∀ x x', ((p x x' : rootSpace H β) : L) = ⁅⁅(x : L), z⁆, (x' : L)⁆ := fun _ _ => rfl
  obtain ⟨u, hu, hu'⟩ := exists_unit_of_injective (p := p) (a := ⟨y, hy⟩)
    (fun x x' => Subtype.ext (by
      have := h2 x x.2 x' x'.2
      rw [pv, pv, lie_lie, this, lie_zero, sub_zero, ← lie_skew, ← neg_lie, lie_skew]))
    (fun x x' y => Subtype.ext (by
      have : ⁅⁅⁅(x : L), z⁆, ⁅(x' : L), z⁆⁆, (y : L)⁆ = 0 :=
        hab ⟨_, m0 x x.2⟩ ⟨_, m0 x' x'.2⟩ y y.2
      rw [pv, pv, pv, pv, leibniz_lie, this, zero_add]))
    (by
      rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      intro x hx
      by_contra x0
      have : ⁅(h : L), (x : L)⁆ = (0 : ℂ) • (x : L) := by
        rw [zero_smul, ← e]; exact congrArg Subtype.val hx
      exact hh (eigenvalue_eq x.2 (fun k => x0 (Subtype.ext k)) this).symm)
  have u0 : (u : L) ≠ 0 := fun k => y0 (by
    have k : u = 0 := Subtype.ext k
    rw [k, map_zero] at hu
    exact (congrArg Subtype.val hu).symm)
  exact triple_of_eigenvector (h := ⟨_, m0 u u.2⟩) u.2 hz u0 one_ne_zero rfl (by
    rw [one_smul]; exact congrArg Subtype.val (hu' u))

omit [H.IsCartanSubalgebra] [Module.Finite ℂ L] in
/-- Nilpotent maps of a space of dimension at most 2 commute if their sum is nilpotent too. -/
theorem mul_eq_zero_of_nilpotent {V : Type*} [AddCommGroup V] [Module ℂ V] [Module.Finite ℂ V]
    (h2 : finrank ℂ V ≤ 2) {A B : Module.End ℂ V} (hA : IsNilpotent A) (hB : IsNilpotent B)
    (hAB : IsNilpotent (A + B)) : A * B = 0 := by
  have sq : ∀ C : Module.End ℂ V, IsNilpotent C → ∀ x, C (C x) = 0 := fun C hC x => by
    have h : C ^ finrank ℂ V = 0 := by
      have := LinearMap.aeval_self_charpoly C
      rwa [hC.charpoly_eq_X_pow_finrank, map_pow, Polynomial.aeval_X] at this
    have h : C ^ 2 = 0 := pow_eq_zero_of_le h2 h
    rw [pow_two] at h
    exact LinearMap.congr_fun h x
  have a := sq A hA
  have b := sq B hB
  have c : ∀ x, A (B x) = -B (A x) := fun x => by
    have := sq _ hAB x
    simp only [LinearMap.add_apply, map_add, a, b, zero_add, add_zero] at this
    exact eq_neg_of_add_eq_zero_right this
  ext v
  by_contra w0
  change ¬ A (B v) = 0 at w0
  have Bv : B v ≠ 0 := fun k => w0 (by rw [k, map_zero])
  have li : LinearIndependent ℂ ![v, B v, A (B v)] := by
    rw [Fintype.linearIndependent_iff]
    intro k hk
    rw [Fin.sum_univ_three] at hk
    change k 0 • v + k 1 • B v + k 2 • A (B v) = 0 at hk
    have e1 := congrArg B hk
    have bab : B (A (B v)) = 0 := by
      have := c (B v)
      rw [b, map_zero] at this
      exact neg_eq_zero.1 this.symm
    simp only [map_add, map_smul, b, bab, smul_zero, add_zero, map_zero] at e1
    have k0 := (smul_eq_zero.1 e1).resolve_right Bv
    rw [k0, zero_smul, zero_add] at hk
    have e2 := congrArg A hk
    simp only [map_add, map_smul, a, smul_zero, add_zero, map_zero] at e2
    have k1 := (smul_eq_zero.1 e2).resolve_right w0
    rw [k1, zero_smul, zero_add] at hk
    have k2 := (smul_eq_zero.1 hk).resolve_right w0
    intro i
    fin_cases i <;> assumption
  have := li.fintype_card_le_finrank
  rw [Fintype.card_fin] at this
  omega

/-- The commutators of the Cartan subalgebra act by zero on a root space of dimension at most 2. -/
theorem lie_lie_eq_zero_of_finrank_le_two {β : H → ℂ} (h2 : finrank ℂ (rootSpace H β) ≤ 2)
    (a b : H) (x : L) (hx : x ∈ rootSpace H β) : ⁅⁅(a : L), (b : L)⁆, x⁆ = 0 := by
  by_cases hb : rootSpace H β = ⊥
  · rw [hb, LieSubmodule.mem_bot] at hx
    rw [hx, lie_zero]
  let β' : Weight ℂ H L := ⟨β, hb⟩
  let N : H → Module.End ℂ (rootSpace H β) := fun a =>
    toEnd ℂ H (rootSpace H β) a - algebraMap ℂ _ (β a)
  have hN : ∀ a, IsNilpotent (N a) := fun a =>
    isNilpotent_toEnd_sub_algebraMap (R := ℂ) (L := H) L β a
  have hadd : N (a + b) = N a + N b := by
    have : β (a + b) = β a + β b := map_add β' a b
    simp only [N]
    rw [this, map_add, map_add]; abel
  have hadd' : N (b + a) = N b + N a := by
    have : β (b + a) = β b + β a := map_add β' b a
    simp only [N]
    rw [this, map_add, map_add]; abel
  have e1 := mul_eq_zero_of_nilpotent h2 (hN a) (hN b) (hadd ▸ hN (a + b))
  have e2 := mul_eq_zero_of_nilpotent h2 (hN b) (hN a) (hadd' ▸ hN (b + a))
  have e3 : toEnd ℂ H (rootSpace H β) ⁅a, b⁆ = N a * N b - N b * N a := by
    rw [LieHom.map_lie, Ring.lie_def]
    simp only [N, Algebra.algebraMap_eq_smul_one]
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_sub]
    rw [smul_comm (β b)]; abel
  rw [e1, e2, sub_zero] at e3
  exact congrArg Subtype.val (LinearMap.congr_fun e3 ⟨x, hx⟩)

omit [H.IsCartanSubalgebra] [Module.Finite ℂ L] in
/-- A nilpotent Lie algebra of dimension at most two is abelian. -/
theorem abelian_of_finrank_le_two [Module.Finite ℂ H] [LieRing.IsNilpotent H]
    (h2 : finrank ℂ H ≤ 2) (a b : H) : ⁅a, b⁆ = 0 := by
  by_contra h0
  -- `[a, b]` is a combination of `a` and `b`, so one of the two maps is not nilpotent
  have ind : LinearIndependent ℂ ![a, b] := by
    rw [LinearIndependent.pair_iff]
    intro s t hst
    have e1 : t • ⁅a, b⁆ = 0 := by
      have := congrArg (fun x => ⁅a, x⁆) hst
      simpa using this
    have e2 : s • ⁅a, b⁆ = 0 := by
      have := congrArg (fun x => ⁅x, b⁆) hst
      simpa using this
    exact ⟨(smul_eq_zero.1 e2).resolve_right h0, (smul_eq_zero.1 e1).resolve_right h0⟩
  have top : Submodule.span ℂ (Set.range ![a, b]) = ⊤ :=
    ind.span_eq_top_of_card_eq_finrank'
      (le_antisymm ind.fintype_card_le_finrank (by simpa using h2))
  obtain ⟨s, t, hst⟩ := Submodule.mem_span_pair.1 (by
    have e : Set.range ![a, b] = {a, b} := by
      ext x; simp only [Set.mem_range, Fin.exists_fin_two]; simp [eq_comm]
    rw [← e, top]; trivial : ⁅a, b⁆ ∈ Submodule.span ℂ {a, b})
  have nil : ∀ (x : H) (r : ℂ), ⁅x, ⁅a, b⁆⁆ = r • ⁅a, b⁆ → r = 0 := fun x r hr => by
    obtain ⟨k, hk⟩ := exists_forall_pow_toEnd_eq_zero ℂ H H
    have : ∀ k : ℕ, ((toEnd ℂ H H x) ^ k) ⁅a, b⁆ = r ^ k • ⁅a, b⁆ := fun k => by
      induction k with
      | zero => simp
      | succ k ih =>
        rw [pow_succ', Module.End.mul_apply, ih, map_smul, toEnd_apply_apply, hr, smul_smul,
          pow_succ]
    have := this k
    rw [hk, LinearMap.zero_apply] at this
    exact eq_zero_of_pow_eq_zero' ((smul_eq_zero.1 this.symm).resolve_right h0)
  have t0 : t = 0 := nil a t (by
    conv_lhs => rw [← hst]
    simp)
  have s0 : s = 0 := by
    have := nil b (-s) (by
      conv_lhs => rw [← hst]
      rw [lie_add, lie_smul, lie_smul, lie_self, smul_zero, add_zero, ← lie_skew, smul_neg,
        neg_smul])
    simpa using this
  rw [t0, s0, zero_smul, zero_smul, add_zero] at hst
  exact h0 hst.symm

/-- Different roots give independent root spaces. -/
theorem sum_finrank_le {ι : Type} [Fintype ι] [DecidableEq ι]
    {χ : ι → H → ℂ} (hχ : Function.Injective χ) :
    ∑ i, finrank ℂ (rootSpace H (χ i)) ≤ finrank ℂ L := by
  have ind : iSupIndep fun i => (rootSpace H (χ i)).toSubmodule :=
    (LieSubmodule.iSupIndep_toSubmodule.2 (iSupIndep_genWeightSpace ℂ H L)).comp hχ
  have := LinearMap.finrank_le_finrank_of_injective ind.dfinsupp_lsum_injective
  rwa [show finrank ℂ (Π₀ i, (rootSpace H (χ i)).toSubmodule) =
    ∑ i, finrank ℂ (rootSpace H (χ i)) from
      Module.finrank_directSum (R := ℂ) fun i => (rootSpace H (χ i)).toSubmodule] at this

omit [LieAlgebra ℂ L] [LieRing L] [Module.Finite ℂ L] [H.IsCartanSubalgebra] in
/-- A nonzero vector of a plane is part of a basis. -/
theorem exists_span_pair {V : Type*} [AddCommGroup V] [Module ℂ V] {W : Submodule ℂ V}
    [Module.Finite ℂ W] (h2 : finrank ℂ W = 2) {y : V} (hy : y ∈ W) (y0 : y ≠ 0) :
    ∃ x ∈ W, ∀ v ∈ W, ∃ p q : ℂ, v = p • y + q • x := by
  have li : LinearIndependent ℂ ![(⟨y, hy⟩ : W)] :=
    linearIndependent_unique_iff.2 fun k => y0 (congrArg Subtype.val k)
  obtain ⟨x, hx⟩ := exists_linearIndependent_cons_of_lt_finrank (R := ℂ) li (by rw [h2]; omega)
  let b : Basis (Fin 2) ℂ W := basisOfLinearIndependentOfCardEqFinrank hx (by rw [h2]; rfl)
  have b0 : b 0 = x := by rw [coe_basisOfLinearIndependentOfCardEqFinrank]; rfl
  have b1 : b 1 = ⟨y, hy⟩ := by rw [coe_basisOfLinearIndependentOfCardEqFinrank]; rfl
  refine ⟨x, x.2, fun v hv => ⟨b.repr ⟨v, hv⟩ 1, b.repr ⟨v, hv⟩ 0, ?_⟩⟩
  have := congrArg Subtype.val (b.sum_repr ⟨v, hv⟩)
  rw [Fin.sum_univ_two, b0, b1, add_comm] at this
  exact this.symm

/-- The case in which `±β` have root spaces of dimension 2 and `±2β` have root spaces of
dimension 1. -/
theorem triple_of_double_root {β : H → ℂ} {y z : L} {h : H} (hy : y ∈ rootSpace H β)
    (hz : z ∈ rootSpace H (-β)) (e : ⁅y, z⁆ = (h : L)) (y0 : y ≠ 0) (z0 : z ≠ 0) (hh : β h ≠ 0)
    (d0 : finrank ℂ H = 1) (d1 : finrank ℂ (rootSpace H β) = 2)
    (d2 : finrank ℂ (rootSpace H (-β)) = 2) (d3 : finrank ℂ (rootSpace H (β + β)) = 1)
    (d5 : rootSpace H (β + (β + β)) = ⊥)
    (c1 : ¬ ∀ x ∈ rootSpace H β, ∀ x' ∈ rootSpace H β, ⁅x, x'⁆ = 0)
    (c2 : ¬ ∀ x ∈ rootSpace H (-β), ∀ x' ∈ rootSpace H (-β), ⁅x, x'⁆ = 0) :
    ∃ h e f : L, IsSl2Triple h e f ∧
      LinearMap.trace ℂ L (ad ℂ L h ∘ₗ ad ℂ L h) ≠ 0 ∧ IsNilpotent (ad ℂ L e) := by
  have hb : rootSpace H β ≠ ⊥ := fun hb => y0 (by rwa [hb, LieSubmodule.mem_bot] at hy)
  have h0 : h ≠ 0 := fun k => hh (by rw [k]; exact map_zero (⟨β, hb⟩ : Weight ℂ H L))
  have h0' : (h : L) ≠ 0 := fun k => h0 (Subtype.ext k)
  have hH : ∀ x : L, x ∈ H → ∃ c : ℂ, x = c • (h : L) := fun x hx => by
    obtain ⟨c, hc⟩ := (finrank_eq_one_iff_of_nonzero' h h0).1 d0 ⟨x, hx⟩
    exact ⟨c, (congrArg Subtype.val hc).symm⟩
  have hB : ∀ χ ψ : H → ℂ, χ + ψ = 0 → ∀ x ∈ rootSpace H χ, ∀ x' ∈ rootSpace H ψ,
      ∃ c : ℂ, ⁅x, x'⁆ = c • (h : L) := fun χ ψ k x hx x' hx' => hH _ (by
    have : ⁅x, x'⁆ ∈ rootSpace H (χ + ψ) := lie_mem_genWeightSpace_of_mem_genWeightSpace hx hx'
    rwa [k, rootSpace_zero_eq] at this)
  have hst : ∀ χ : H → ℂ, ∀ x ∈ rootSpace H χ, ⁅(h : L), x⁆ ∈ rootSpace H χ := fun χ x hx =>
    (rootSpace H χ).lie_mem (x := h) hx
  -- bases of the two planes
  obtain ⟨x₁, mx, sx, ex⟩ : ∃ x₁ ∈ rootSpace H β, (∀ v ∈ rootSpace H β, ∃ p q : ℂ,
      v = p • y + q • x₁) ∧ ⁅x₁, z⁆ = 0 := by
    obtain ⟨x, hx, s⟩ := exists_span_pair (W := (rootSpace H β).toSubmodule) d1 hy y0
    obtain ⟨c, hc⟩ := hB β (-β) (add_neg_cancel β) x hx z hz
    refine ⟨x - c • y, sub_mem hx (Submodule.smul_mem _ _ hy), fun v hv => ?_, by
      rw [sub_lie, smul_lie, e, hc, sub_self]⟩
    obtain ⟨p, q, k⟩ := s v hv
    exact ⟨p + q * c, q, by rw [k]; module⟩
  obtain ⟨z₁, mz, sz, ez⟩ : ∃ z₁ ∈ rootSpace H (-β), (∀ v ∈ rootSpace H (-β), ∃ p q : ℂ,
      v = p • z + q • z₁) ∧ ⁅y, z₁⁆ = 0 := by
    obtain ⟨x, hx, s⟩ := exists_span_pair (W := (rootSpace H (-β)).toSubmodule) d2 hz z0
    obtain ⟨c, hc⟩ := hB β (-β) (add_neg_cancel β) y hy x hx
    refine ⟨x - c • z, sub_mem hx (Submodule.smul_mem _ _ hz), fun v hv => ?_, by
      rw [lie_sub, lie_smul, e, hc, sub_self]⟩
    obtain ⟨p, q, k⟩ := s v hv
    exact ⟨p + q * c, q, by rw [k]; module⟩
  obtain ⟨w, dw⟩ : ∃ w, w = ⁅y, x₁⁆ := ⟨_, rfl⟩
  obtain ⟨w', dw'⟩ : ∃ w', w' = ⁅z, z₁⁆ := ⟨_, rfl⟩
  have dw1 : ⁅x₁, y⁆ = -w := by rw [dw, lie_skew]
  have dw1' : ⁅z₁, z⁆ = -w' := by rw [dw', lie_skew]
  have w0 : w ≠ 0 := fun k => c1 fun x hx x' hx' => by
    obtain ⟨p, q, rfl⟩ := sx x hx
    obtain ⟨p', q', rfl⟩ := sx x' hx'
    simp only [add_lie, lie_add, smul_lie, lie_smul, lie_self, ← dw, dw1, k, neg_zero, smul_zero,
      add_zero]
  have w0' : w' ≠ 0 := fun k => c2 fun x hx x' hx' => by
    obtain ⟨p, q, rfl⟩ := sz x hx
    obtain ⟨p', q', rfl⟩ := sz x' hx'
    simp only [add_lie, lie_add, smul_lie, lie_smul, lie_self, ← dw', dw1', k, neg_zero, smul_zero,
      add_zero]
  have mw : w ∈ rootSpace H (β + β) := by
    rw [dw]; exact lie_mem_genWeightSpace_of_mem_genWeightSpace hy mx
  have mw' : w' ∈ rootSpace H (-β + -β) := by
    rw [dw']; exact lie_mem_genWeightSpace_of_mem_genWeightSpace hz mz
  obtain ⟨t, ht⟩ := hB (β + β) (-β + -β) (by abel) w mw w' mw'
  have hh2 : (β + β) h ≠ 0 := by
    rw [Pi.add_apply, ← two_mul]; exact mul_ne_zero two_ne_zero hh
  by_cases t0 : t = 0
  swap
  · refine triple_of_finrank_one (h := t • h) mw (by rwa [neg_add]) ht w0 ?_ d3
    have hb2 : rootSpace H (β + β) ≠ ⊥ := fun hb => w0 (by rwa [hb, LieSubmodule.mem_bot] at mw)
    have : (β + β) (t • h) = t • (β + β) h :=
      map_smul (Weight.toLinear ℂ H L ⟨β + β, hb2⟩) t h
    rw [this]
    exact smul_ne_zero t0 hh2
  rw [t0, zero_smul] at ht
  exfalso
  obtain ⟨b, hb1⟩ := hB β (-β) (add_neg_cancel β) x₁ mx z₁ mz
  obtain ⟨p, q, e1⟩ := sx _ (hst _ _ mx)
  obtain ⟨r, s, e2⟩ := sx _ (hst _ _ hy)
  obtain ⟨r', s', e3⟩ := sz _ (hst _ _ hz)
  have e4 : ⁅(h : L), w⁆ = (r + q) • w := by
    rw [dw, leibniz_lie, e1, e2]
    simp only [add_lie, lie_add, smul_lie, lie_smul, lie_self, ← dw]
    module
  have e5 : r + q = (β + β) h := eigenvalue_eq mw w0 e4
  have f1 : ⁅w, z⁆ = ⁅(h : L), x₁⁆ := by
    rw [dw, lie_lie, ex, e, lie_zero, zero_sub, lie_skew]
  have f2 : ⁅w, z₁⁆ = -(b • ⁅(h : L), y⁆) := by
    rw [dw, lie_lie, hb1, ez, lie_zero, sub_zero, lie_smul, ← lie_skew, smul_neg]
  have b0 : b = 0 := by
    have k : ⁅w, w'⁆ = (b * (r + q)) • (h : L) := by
      rw [dw', leibniz_lie, f1, f2, e1, e2, lie_neg, lie_smul, ← lie_skew z]
      simp only [add_lie, smul_lie, ez, hb1, e, ex]
      module
    rw [ht] at k
    have := (smul_eq_zero.1 k.symm).resolve_right h0'
    rw [e5] at this
    exact (mul_eq_zero.1 this).resolve_right hh2
  rw [b0, zero_smul] at hb1
  have p0 : p = 0 := by
    have k : ⁅⁅(h : L), x₁⁆, z⁆ + ⁅x₁, ⁅(h : L), z⁆⁆ = 0 := by rw [← leibniz_lie, ex, lie_zero]
    simp only [e1, e3, add_lie, lie_add, smul_lie, lie_smul, e, ex, hb1,
      smul_zero, add_zero] at k
    exact (smul_eq_zero.1 k).resolve_right h0'
  rw [p0, zero_smul, zero_add] at e1
  have x0 : x₁ ≠ 0 := fun k => w0 (by rw [dw, k, lie_zero])
  have q1 : q = β h := eigenvalue_eq mx x0 e1
  have yw : ⁅y, w⁆ = 0 := by
    have : ⁅y, w⁆ ∈ rootSpace H (β + (β + β)) :=
      lie_mem_genWeightSpace_of_mem_genWeightSpace hy mw
    rwa [d5, LieSubmodule.mem_bot] at this
  have k : ⁅(h : L), w⁆ = (-q) • w := by
    rw [← e, lie_lie, yw, lie_zero, sub_zero, ← lie_skew z, f1, e1, lie_neg, lie_smul, ← dw,
      neg_smul]
  have k2 := eigenvalue_eq mw w0 k
  rw [Pi.add_apply, q1] at k2
  exact hh (by linear_combination (-1 / 3 : ℂ) * k2)

/-- **A Lie algebra of dimension at most 7 that is spanned by its brackets contains an
`𝔰𝔩(2)`-triple.** -/
theorem exists_triple [Nontrivial L] (h7 : finrank ℂ L ≤ 7)
    (hL : Submodule.span ℂ {z : L | ∃ x y : L, ⁅x, y⁆ = z} = ⊤) :
    ∃ h e f : L, IsSl2Triple h e f ∧
      LinearMap.trace ℂ L (ad ℂ L h ∘ₗ ad ℂ L h) ≠ 0 ∧ IsNilpotent (ad ℂ L e) := by
  obtain ⟨H, hH⟩ : ∃ H : LieSubalgebra ℂ L, H.IsCartanSubalgebra := by
    obtain ⟨x, hx⟩ := LieAlgebra.exists_isCartanSubalgebra_engel ℂ L
    exact ⟨_, hx⟩
  obtain ⟨β, y, z, h, hy, hz, e, y0, hh⟩ := exists_root (H := H) hL
  have hb : rootSpace H β ≠ ⊥ := fun hb => y0 (by rwa [hb, LieSubmodule.mem_bot] at hy)
  have hne : (h : L) ≠ 0 := fun k => hh (by
    rw [show h = 0 from Subtype.ext k]; exact map_zero (⟨β, hb⟩ : Weight ℂ H L))
  have z0 : z ≠ 0 := fun k => hne (by rw [← e, k, lie_zero])
  have hy' : y ∈ rootSpace H (- -β) := by rwa [neg_neg]
  have e' : ⁅z, y⁆ = ((-h : H) : L) := by
    rw [← lie_skew, e]; rfl
  have hh' : (-β) (-h) ≠ 0 := by
    have : β (-h) = -β h := map_neg (⟨β, hb⟩ : Weight ℂ H L) h
    rw [Pi.neg_apply, this, neg_neg]; exact hh
  have pos : ∀ (χ : H → ℂ) (x : L), x ∈ rootSpace H χ → x ≠ 0 → 0 < finrank ℂ (rootSpace H χ) :=
    fun χ x hx x0 => finrank_pos_iff_exists_ne_zero.2
      ⟨⟨x, hx⟩, fun k => x0 (congrArg Subtype.val k)⟩
  by_cases k1 : finrank ℂ (rootSpace H β) = 1
  · exact triple_of_finrank_one hy hz e y0 hh k1
  by_cases k2 : finrank ℂ (rootSpace H (-β)) = 1
  · exact triple_of_finrank_one hz hy' e' z0 hh' k2
  have p1 := pos β y hy y0
  have p2 := pos (-β) z hz z0
  have p3 := pos 0 h (by rw [rootSpace_zero_eq]; exact h.2) hne
  -- the roots `-2β, -β, 0, β, 2β, 3β` are different
  let χ : Fin 6 → H → ℂ := ![0, β, -β, β + β, -β + -β, β + (β + β)]
  have hχ : Function.Injective χ := by
    have v : ∀ i, χ i h = ![0, 1, -1, 2, -2, 3] i * β h := fun i => by
      fin_cases i <;> simp [χ] <;> ring
    intro i j hij
    have := congrFun hij h
    rw [v, v] at this
    have := mul_right_cancel₀ hh this
    revert this
    fin_cases i <;> fin_cases j <;> norm_num
  have s := (sum_finrank_le (H := H) hχ).trans h7
  rw [Fin.sum_univ_six] at s
  change finrank ℂ (rootSpace H 0) + finrank ℂ (rootSpace H β) + finrank ℂ (rootSpace H (-β)) +
    finrank ℂ (rootSpace H (β + β)) + finrank ℂ (rootSpace H (-β + -β)) +
    finrank ℂ (rootSpace H (β + (β + β))) ≤ 7 at s
  have hf : finrank ℂ (rootSpace H (0 : H → ℂ)) = finrank ℂ H := by rw [rootSpace_zero_eq]; rfl
  have hab : ∀ χ : H → ℂ, (finrank ℂ H ≤ 2 ∨ finrank ℂ (rootSpace H χ) ≤ 2) → ∀ a b : H,
      ∀ x ∈ rootSpace H χ, ⁅⁅(a : L), (b : L)⁆, x⁆ = 0 := fun χ k a b x hx => by
    rcases k with k | k
    · have : ⁅(a : L), (b : L)⁆ = 0 := congrArg Subtype.val (abelian_of_finrank_le_two k a b)
      rw [this, zero_lie]
    · exact lie_lie_eq_zero_of_finrank_le_two k a b x hx
  by_cases c1 : ∀ x ∈ rootSpace H β, ∀ x' ∈ rootSpace H β, ⁅x, x'⁆ = 0
  · exact triple_of_commute hy hz e y0 hh c1 (hab β (by omega))
  by_cases c2 : ∀ x ∈ rootSpace H (-β), ∀ x' ∈ rootSpace H (-β), ⁅x, x'⁆ = 0
  · exact triple_of_commute hz hy' e' z0 hh' c2 (hab (-β) (by omega))
  have q : ∀ χ : H → ℂ, (¬ ∀ x ∈ rootSpace H χ, ∀ x' ∈ rootSpace H χ, ⁅x, x'⁆ = 0) →
      0 < finrank ℂ (rootSpace H (χ + χ)) := fun χ k => by
    push_neg at k
    obtain ⟨x, hx, x', hx', k⟩ := k
    exact pos _ _ (lie_mem_genWeightSpace_of_mem_genWeightSpace hx hx') k
  have q3 := q β c1
  have q4 := q (-β) c2
  refine triple_of_double_root hy hz e y0 z0 hh (by omega) (by omega) (by omega) (by omega) ?_ c1 c2
  by_contra k
  have := zero_lt_finrank_genWeightSpace k
  change 0 < finrank ℂ (rootSpace H (β + (β + β))) at this
  omega

end MathlibExt.ThreeSymmetric
