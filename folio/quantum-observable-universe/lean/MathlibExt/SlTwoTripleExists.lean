import MathlibExt.SlTwoTripleRoot
import Mathlib.Algebra.Lie.TraceForm
import Mathlib.Algebra.Lie.CartanExists

/-!
# A Lie algebra of dimension at most 6 spanned by its brackets has an `𝔰𝔩(2)`-triple

Let `L ≠ 0` be a complex Lie algebra of dimension at most 6 that is spanned by its brackets. Then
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
  rw [LieHom.map_smul, LinearMap.smul_comp, LinearMap.comp_smul, map_smul, map_smul]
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

/-- If `2 β` is not a root and the Cartan subalgebra is abelian, then the root space of `β` with the
product `e ∘ e' = [[e, z], e']` is commutative and associative, and its unit gives a triple. -/
theorem triple_of_not_root {β : H → ℂ} {y z : L} {h : H} (hy : y ∈ rootSpace H β)
    (hz : z ∈ rootSpace H (-β)) (e : ⁅y, z⁆ = (h : L)) (y0 : y ≠ 0) (hh : β h ≠ 0)
    (h2 : rootSpace H (β + β) = ⊥) (hab : ∀ a b : H, ⁅a, b⁆ = 0) :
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
      have : ⁅(x : L), (x' : L)⁆ = 0 := by
        have : ⁅(x : L), (x' : L)⁆ ∈ rootSpace H (β + β) :=
          lie_mem_genWeightSpace_of_mem_genWeightSpace x.2 x'.2
        rwa [h2, LieSubmodule.mem_bot] at this
      rw [pv, pv, lie_lie, this, lie_zero, sub_zero, ← lie_skew, ← neg_lie, lie_skew]))
    (fun x x' y => Subtype.ext (by
      have : ⁅⁅(x : L), z⁆, ⁅(x' : L), z⁆⁆ = 0 :=
        congrArg Subtype.val (hab ⟨_, m0 x x.2⟩ ⟨_, m0 x' x'.2⟩)
      rw [pv, pv, pv, pv, leibniz_lie, this, zero_lie, zero_add]))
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

/-- **A Lie algebra of dimension at most 6 that is spanned by its brackets contains an
`𝔰𝔩(2)`-triple.** -/
theorem exists_triple [Nontrivial L] (h6 : finrank ℂ L ≤ 6)
    (hL : Submodule.span ℂ {z : L | ∃ x y : L, ⁅x, y⁆ = z} = ⊤) :
    ∃ h e f : L, IsSl2Triple h e f ∧
      LinearMap.trace ℂ L (ad ℂ L h ∘ₗ ad ℂ L h) ≠ 0 ∧ IsNilpotent (ad ℂ L e) := by
  obtain ⟨H, hH⟩ : ∃ H : LieSubalgebra ℂ L, H.IsCartanSubalgebra := by
    obtain ⟨x, hx⟩ := LieAlgebra.exists_isCartanSubalgebra_engel ℂ L
    exact ⟨_, hx⟩
  obtain ⟨β, y, z, h, hy, hz, e, y0, hh⟩ := exists_root (H := H) hL
  have z0 : z ≠ 0 := fun k => hh (by
    rw [k, lie_zero] at e
    have hb : rootSpace H β ≠ ⊥ := fun hb => y0 (by rwa [hb, LieSubmodule.mem_bot] at hy)
    rw [show h = 0 from Subtype.ext e.symm]; exact map_zero (⟨β, hb⟩ : Weight ℂ H L))
  have hy' : y ∈ rootSpace H (- -β) := by rwa [neg_neg]
  have e' : ⁅z, y⁆ = ((-h : H) : L) := by
    rw [← lie_skew, e]; rfl
  have hh' : (-β) (-h) ≠ 0 := by
    have hb : rootSpace H β ≠ ⊥ := fun hb => y0 (by rwa [hb, LieSubmodule.mem_bot] at hy)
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
  have hne : (h : L) ≠ 0 := fun k => hh (by
    have hb : rootSpace H β ≠ ⊥ := fun hb => y0 (by rwa [hb, LieSubmodule.mem_bot] at hy)
    rw [show h = 0 from Subtype.ext k]; exact map_zero (⟨β, hb⟩ : Weight ℂ H L))
  have p3 := pos 0 h (by rw [rootSpace_zero_eq]; exact h.2) hne
  -- the roots `-2β, -β, 0, β, 2β` are different
  let χ : Fin 5 → H → ℂ := ![0, β, -β, β + β, -β + -β]
  have hχ : Function.Injective χ := by
    have v : ∀ i, χ i h = ![0, 1, -1, 2, -2] i * β h := fun i => by
      fin_cases i <;> simp [χ] <;> ring
    intro i j hij
    have := congrFun hij h
    rw [v, v] at this
    have := mul_right_cancel₀ hh this
    revert this
    fin_cases i <;> fin_cases j <;> norm_num
  have s := (sum_finrank_le (H := H) hχ).trans h6
  rw [Fin.sum_univ_five] at s
  change finrank ℂ (rootSpace H 0) + finrank ℂ (rootSpace H β) + finrank ℂ (rootSpace H (-β)) +
    finrank ℂ (rootSpace H (β + β)) + finrank ℂ (rootSpace H (-β + -β)) ≤ 6 at s
  have hf : finrank ℂ H ≤ 2 := by
    have : finrank ℂ (rootSpace H (0 : H → ℂ)) = finrank ℂ H := by rw [rootSpace_zero_eq]; rfl
    omega
  have hab := abelian_of_finrank_le_two hf
  by_cases k3 : rootSpace H (β + β) = ⊥
  · exact triple_of_not_root hy hz e y0 hh k3 hab
  · refine triple_of_not_root hz hy' e' z0 hh' ?_ hab
    by_contra k4
    have q3 := zero_lt_finrank_genWeightSpace k3
    have q4 := zero_lt_finrank_genWeightSpace k4
    change 0 < finrank ℂ (rootSpace H (β + β)) at q3
    change 0 < finrank ℂ (rootSpace H (-β + -β)) at q4
    omega

end MathlibExt.ThreeSymmetric
