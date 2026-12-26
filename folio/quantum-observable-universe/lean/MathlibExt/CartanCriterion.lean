/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.Lie.CartanExists
import Mathlib.Algebra.Lie.Derivation.AdjointAction
import Mathlib.Algebra.Lie.Killing
import Mathlib.Algebra.Lie.Semisimple.Defs
import Mathlib.Algebra.Lie.Weights.Chain
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure

/-!
# Cartan's criterion

* `CartanCriterion.isSolvable_of_traceForm_eq_zero`: a Lie algebra that acts faithfully with trace form zero is solvable.
* `CartanCriterion.isKilling_of_hasTrivialRadical`: a Lie algebra with trivial radical has a non-degenerate Killing form.

Both hold for finite free modules over every domain of characteristic zero. Over an algebraically closed field the proof compares the
weights of the module with the roots, on the span of the `[J_α, J_-α]`. Characteristic zero is needed: over `ZMod p` the trace form of
`p` copies of a representation is zero.

Source: Humphreys, Introduction to Lie Algebras and Representation Theory, 4.3 and 5.1.
-/

set_option autoImplicit false

open LieAlgebra LieModule Module TensorProduct

namespace CartanCriterion

variable {K J M : Type*} [Field K] [CharZero K] [IsAlgClosed K] [LieRing J] [LieAlgebra K J] [FiniteDimensional K J]
  [AddCommGroup M] [Module K M] [FiniteDimensional K M] [LieRingModule J M] [LieModule K J M]

/-- Let `H` be a Cartan subalgebra of `J`, acting on `M` with trace form zero. On `[J_α, J_-α]` every weight of `M` is a rational multiple
of `α`, and `∑ dim M_χ χ(h)² = 0`, so every weight is zero there. -/
theorem weight_corootSpace (H : LieSubalgebra K J) [H.IsCartanSubalgebra]
    (h0 : ∀ x : J, traceForm K J M x x = 0) (α : H → K) {h : H} (hh : h ∈ corootSpace α)
    (χ : Weight K H M) : χ h = 0 := by
  by_cases hα : α = 0
  · subst hα
    rw [mem_corootSpace'] at hh
    change χ.toLinear K H M h = 0
    induction hh using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨y, hy, z, hz, hyz⟩ := hx
      rw [neg_zero, rootSpace_zero_eq] at hz
      rw [rootSpace_zero_eq] at hy
      have : x = ⁅(⟨y, hy⟩ : H), (⟨z, hz⟩ : H)⁆ := Subtype.ext hyz.symm
      rw [this]
      exact LinearWeights.map_lie χ χ.genWeightSpace_ne_bot _ _
    | zero => simp
    | add x y _ _ h h' => rw [map_add, h, h', add_zero]
    | smul c x _ h => rw [map_smul, h, smul_zero]
  have h1 : ∀ χ : Weight K H M, ∃ q : ℚ, χ h = q * α h := fun χ => by
    obtain ⟨a, b, hb, hab⟩ := exists_forall_mem_corootSpace_smul_add_eq_zero M α χ hα χ.genWeightSpace_ne_bot
    have := hab h hh
    refine ⟨-a / b, ?_⟩
    have hb' : (b : K) ≠ 0 := by exact_mod_cast hb.ne'
    rw [Pi.add_apply, Pi.smul_apply, Pi.smul_apply, zsmul_eq_mul, zsmul_eq_mul] at this
    rw [Rat.cast_div, Rat.cast_neg, Rat.cast_intCast, Rat.cast_intCast, div_mul_eq_mul_div, eq_div_iff hb']
    linear_combination this
  choose q hq using h1
  have h2 : ∑ χ : Weight K H M, finrank K (genWeightSpace M χ) • (χ h * χ h) = 0 := by
    rw [← traceForm_eq_sum_finrank_nsmul_mul]
    exact h0 h
  have h3 : ((∑ χ : Weight K H M, (finrank K (genWeightSpace M χ) : ℚ) * (q χ * q χ) : ℚ) : K) * (α h * α h) = 0 := by
    rw [← h2, Rat.cast_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun χ _ => ?_
    rw [hq χ, nsmul_eq_mul]
    push_cast
    ring
  rcases mul_eq_zero.1 h3 with h4 | h4
  · have h5 := (Finset.sum_eq_zero_iff_of_nonneg fun χ _ => mul_nonneg (Nat.cast_nonneg _) (mul_self_nonneg _)).1 (Rat.cast_eq_zero.1 h4) χ (Finset.mem_univ _)
    have h6 : (finrank K (genWeightSpace M χ) : ℚ) ≠ 0 := by
      exact_mod_cast (finrank_pos_iff.2 ((LieSubmodule.nontrivial_iff_ne_bot ..).2 χ.genWeightSpace_ne_bot)).ne'
    have h7 : q χ = 0 := mul_self_eq_zero.1 ((mul_eq_zero.1 h5).resolve_left h6)
    rw [hq χ, h7]
    simp
  · rw [hq χ, mul_self_eq_zero.1 h4, mul_zero]

/-- If `J = [J, J]` and the trace form of `M` is zero, then every weight of `M` is zero, because `H` is the sum of the `[J_α, J_-α]`. -/
theorem weight_eq_zero (H : LieSubalgebra K J) [H.IsCartanSubalgebra]
    (h0 : ∀ x : J, traceForm K J M x x = 0) (hJ : derivedSeries K J 1 = ⊤) (χ : Weight K H M) (h : H) : χ h = 0 := by
  have hc : IsCompl H.toSubmodule (⨆ α : H → K, ⨆ _ : α ≠ 0, (rootSpace H α).toSubmodule) := by
    have h1 := (LieSubmodule.iSupIndep_toSubmodule.2 (iSupIndep_genWeightSpace K H J)) (0 : H → K)
    have h2 : ⨆ α : H → K, (rootSpace H α).toSubmodule = ⊤ := by
      rw [← LieSubmodule.iSup_toSubmodule, iSup_genWeightSpace_eq_top K H J, LieSubmodule.top_toSubmodule]
    rw [iSup_split_single _ (0 : H → K)] at h2
    have h3 : (rootSpace H (0 : H → K)).toSubmodule = H.toSubmodule := by
      rw [rootSpace_zero_eq, LieSubalgebra.coe_toLieSubmodule]
    beta_reduce at h1
    rw [h3] at h1 h2
    exact ⟨h1, codisjoint_iff.2 h2⟩
  let π : J →ₗ[K] H := Submodule.linearProjOfIsCompl _ _ hc
  have hroot : ∀ α : H → K, α ≠ 0 → ∀ x ∈ rootSpace H α, π x = 0 := fun α hα x hx =>
    (Submodule.linearProjOfIsCompl_apply_eq_zero_iff hc).2 (Submodule.mem_iSup_of_mem α (Submodule.mem_iSup_of_mem hα hx))
  have key : ∀ x y : J, χ (π ⁅x, y⁆) = 0 := by
    have htop : ∀ x : J, x ∈ ⨆ α : H → K, (rootSpace H α).toSubmodule := fun x => by
      rw [← LieSubmodule.iSup_toSubmodule, iSup_genWeightSpace_eq_top K H J]
      trivial
    intro x y
    induction htop x using Submodule.iSup_induction' with
    | zero => simp
    | add x x' _ _ h h' => rw [add_lie, map_add, map_add, h, h', add_zero]
    | mem α x hx =>
      induction htop y using Submodule.iSup_induction' with
      | zero => simp
      | add x x' _ _ h h' => rw [lie_add, map_add, map_add, h, h', add_zero]
      | mem β y hy =>
        have hxy : ⁅x, y⁆ ∈ rootSpace H (α + β) := lie_mem_genWeightSpace_of_mem_genWeightSpace hx hy
        by_cases hab : α + β = 0
        · have hβ : β = -α := by rw [← sub_eq_zero, sub_neg_eq_add, add_comm, hab]
          subst hβ
          rw [hab] at hxy
          have hH : ⁅x, y⁆ ∈ H := by
            rw [rootSpace_zero_eq] at hxy
            exact hxy
          have : π ⁅x, y⁆ = ⟨_, hH⟩ := Submodule.linearProjOfIsCompl_apply_left hc ⟨_, hH⟩
          rw [this]
          exact weight_corootSpace H h0 α ((mem_corootSpace' α).2 (Submodule.subset_span ⟨x, hx, y, hy, rfl⟩)) χ
        · rw [hroot _ hab _ hxy]
          exact map_zero (χ.toLinear K H M)
  have h1 : ∀ x : J, χ.toLinear K H M (π x) = 0 := fun x => by
    have hx : x ∈ derivedSeries K J 1 := by rw [hJ]; trivial
    rw [derivedSeries_def, derivedSeriesOfIdeal_succ, derivedSeriesOfIdeal_zero, ← LieSubmodule.mem_toSubmodule,
      LieSubmodule.lieIdeal_oper_eq_linear_span'] at hx
    induction hx using Submodule.span_induction with
    | mem x hx => obtain ⟨a, _, b, _, rfl⟩ := hx; exact key a b
    | zero => simp
    | add x y _ _ h h' => rw [map_add, map_add, h, h', add_zero]
    | smul c x _ h => rw [map_smul, map_smul, h, smul_zero]
  have h2 : π h = h := Submodule.linearProjOfIsCompl_apply_left hc h
  have := h1 h
  rwa [h2] at this

/-- A perfect Lie algebra with a faithful representation whose trace form is zero is zero. A Cartan subalgebra acts nilpotently, so it is
all of `J`, and `J` is nilpotent and perfect. -/
theorem subsingleton_of_perfect [LieModule.IsFaithful K J M]
    (h0 : ∀ x : J, traceForm K J M x x = 0) (hJ : derivedSeries K J 1 = ⊤) : Subsingleton J := by
  obtain ⟨x, hx⟩ := exists_isCartanSubalgebra_engel K J
  set H := LieSubalgebra.engel K x
  have hxH : x ∈ H := LieSubalgebra.self_mem_engel K x
  have h1 : genWeightSpace M (0 : H → K) = ⊤ := by
    rw [← iSup_genWeightSpace_eq_top K H M]
    refine le_antisymm (le_iSup (fun χ : H → K => genWeightSpace M χ) 0) (iSup_le fun χ => ?_)
    by_cases hχ : genWeightSpace M χ = ⊥
    · rw [hχ]; exact bot_le
    · have : χ = 0 := funext fun h => weight_eq_zero H h0 hJ ⟨χ, hχ⟩ h
      rw [this]
  have h2 : IsNilpotent (toEnd K J M x) := by
    rw [Module.End.isNilpotent_iff_of_finite]
    intro m
    have hm : m ∈ genWeightSpace M (0 : H → K) := by rw [h1]; trivial
    rw [mem_genWeightSpace] at hm
    obtain ⟨k, hk⟩ := hm ⟨x, hxH⟩
    rw [Pi.zero_apply, zero_smul, sub_zero] at hk
    exact ⟨k, hk⟩
  obtain ⟨k, hk⟩ := LieAlgebra.ad_nilpotent_of_nilpotent K h2
  have h3 : ∀ (k : ℕ) (y : J), toEnd K J M ((ad K J x ^ k) y) = (ad K (Module.End K M) (toEnd K J M x) ^ k) (toEnd K J M y) := fun k => by
    induction k with
    | zero => intro y; simp
    | succ k ih => intro y; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, ad_apply, ad_apply, LieHom.map_lie]
  have h4 : H = ⊤ := eq_top_iff.2 fun y _ => (LieSubalgebra.mem_engel_iff K x y).2 ⟨k, by
    apply (toEnd_eq_zero_iff (R := K) (L := J) (M := M)).1
    rw [h3, hk, LinearMap.zero_apply]⟩
  have h5 : LieRing.IsNilpotent J := by
    have : LieRing.IsNilpotent H := inferInstance
    rw [h4] at this
    exact (LieEquiv.nilpotent_iff_equiv_nilpotent (LieSubalgebra.topEquiv : (⊤ : LieSubalgebra K J) ≃ₗ⁅K⁆ J)).1 this
  by_contra h6
  rw [not_subsingleton_iff_nontrivial] at h6
  exact (derivedSeries_lt_top_of_solvable K J).ne hJ

/-- The last term of the derived series is perfect, so it is zero. -/
theorem isSolvable_of_isAlgClosed {K J M : Type*} [Field K] [CharZero K] [IsAlgClosed K] [LieRing J] [LieAlgebra K J] [FiniteDimensional K J]
    [AddCommGroup M] [Module K M] [FiniteDimensional K M] [LieRingModule J M] [LieModule K J M] [LieModule.IsFaithful K J M]
    (h0 : ∀ x : J, traceForm K J M x x = 0) : LieAlgebra.IsSolvable J := by
  have : WellFoundedLT (LieIdeal K J) := LieSubmodule.wellFoundedLT_of_isArtinian K J J
  obtain ⟨n, hn⟩ := WellFoundedGT.monotone_chain_condition (α := (LieIdeal K J)ᵒᵈ)
    ⟨fun k => OrderDual.toDual (derivedSeries K J k), fun a b hab => derivedSeriesOfIdeal_antitone ⊤ hab⟩
  have h1 : derivedSeriesOfIdeal K J n ⊤ = derivedSeriesOfIdeal K J (n + 1) ⊤ := hn (n + 1) n.le_succ
  have h2 : Subsingleton (derivedSeriesOfIdeal K J n ⊤) := by
    have : LieModule.IsFaithful K (derivedSeriesOfIdeal K J n ⊤) M :=
      ⟨fun a b hab => Subtype.ext (IsFaithful.injective_toEnd (R := K) (M := M) hab)⟩
    refine subsingleton_of_perfect (K := K) (M := M) (fun x => h0 x) ?_
    rw [LieIdeal.derivedSeries_eq_derivedSeriesOfIdeal_comap, ← derivedSeriesOfIdeal_add, add_comm, ← h1]
    exact LieIdeal.comap_incl_self (derivedSeriesOfIdeal K J n ⊤)
  exact LieAlgebra.IsSolvable.mk (R := K) (k := n) ((eq_bot_iff).2 fun x hx => congrArg Subtype.val (Subsingleton.elim (⟨x, hx⟩ : derivedSeriesOfIdeal K J n ⊤) 0))

/-- The criterion over a ring `R` inside an algebraically closed field `K`: the span over `K` of the operators of `L` has trace form zero. -/
theorem isSolvable_of_algebra {R L M K : Type*} [CommRing R] [Field K] [CharZero K] [IsAlgClosed K] [Algebra R K] (hK : Function.Injective (algebraMap R K)) [LieRing L] [LieAlgebra R L]
    [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M] [LieRingModule L M] [LieModule R L M] [LieModule.IsFaithful R L M]
    (h0 : traceForm R L M = 0) : LieAlgebra.IsSolvable L := by
  let V := K ⊗[R] M
  let φ : L → End K V := fun x => (toEnd R L M x).baseChange K
  have hφ : ∀ x y, φ ⁅x, y⁆ = ⁅φ x, φ y⁆ := fun x y => by
    change (toEnd R L M ⁅x, y⁆).baseChange K = _
    rw [LieHom.map_lie, Ring.lie_def, Ring.lie_def, LinearMap.baseChange_sub, LinearMap.baseChange_mul, LinearMap.baseChange_mul]
  have hadd : ∀ x y, φ (x + y) = φ x + φ y := fun x y => by
    change (toEnd R L M (x + y)).baseChange K = _
    rw [LieHom.map_add, LinearMap.baseChange_add]
  let S : LieSubalgebra K (End K V) :=
    { Submodule.span K (Set.range φ) with
      lie_mem' := fun {a b} ha hb => by
        induction ha, hb using Submodule.span_induction₂ with
        | mem_mem a b ha hb =>
          obtain ⟨x, rfl⟩ := ha
          obtain ⟨y, rfl⟩ := hb
          exact Submodule.subset_span ⟨⁅x, y⁆, hφ x y⟩
        | zero_left b _ => rw [zero_lie]; exact Submodule.zero_mem _
        | zero_right b _ => rw [lie_zero]; exact Submodule.zero_mem _
        | add_left a b c _ _ _ h h' => rw [add_lie]; exact Submodule.add_mem _ h h'
        | add_right a b c _ _ _ h h' => rw [lie_add]; exact Submodule.add_mem _ h h'
        | smul_left r a b _ _ h => rw [smul_lie]; exact Submodule.smul_mem _ r h
        | smul_right r a b _ _ h => rw [lie_smul]; exact Submodule.smul_mem _ r h }
  have hS : ∀ a ∈ S, ∀ b ∈ S, LinearMap.trace K V (a * b) = 0 := fun a ha b hb => by
    change a ∈ Submodule.span K (Set.range φ) at ha
    change b ∈ Submodule.span K (Set.range φ) at hb
    induction ha, hb using Submodule.span_induction₂ with
    | mem_mem a b ha hb =>
      obtain ⟨x, rfl⟩ := ha
      obtain ⟨y, rfl⟩ := hb
      change LinearMap.trace K V ((toEnd R L M x).baseChange K * (toEnd R L M y).baseChange K) = 0
      rw [← LinearMap.baseChange_mul, LinearMap.trace_baseChange]
      have : traceForm R L M x y = 0 := by rw [h0]; rfl
      rw [traceForm_apply_apply] at this
      exact (congrArg (algebraMap R K) this).trans (map_zero _)
    | zero_left b _ => rw [zero_mul, map_zero]
    | zero_right b _ => rw [mul_zero, map_zero]
    | add_left a b c _ _ _ h h' => rw [add_mul, map_add, h, h', add_zero]
    | add_right a b c _ _ _ h h' => rw [mul_add, map_add, h, h', add_zero]
    | smul_left r a b _ _ h => rw [smul_mul_assoc, map_smul, h, smul_zero]
    | smul_right r a b _ _ h => rw [mul_smul_comm, map_smul, h, smul_zero]
  have hSs : LieAlgebra.IsSolvable S := by
    have : LieModule.IsFaithful K S V := ⟨fun a b hab => Subtype.ext (LinearMap.ext fun v => LinearMap.congr_fun hab v)⟩
    exact isSolvable_of_isAlgClosed (K := K) (M := V) fun a => hS a a.2 a a.2
  let f : L →ₗ⁅ℤ⁆ S :=
    { toFun := fun x => ⟨φ x, Submodule.subset_span ⟨x, rfl⟩⟩
      map_add' := fun x y => Subtype.ext (hadd x y)
      map_smul' := fun n x => map_zsmul (AddMonoidHom.mk' (fun x : L => (⟨φ x, Submodule.subset_span ⟨x, rfl⟩⟩ : S)) fun x y => Subtype.ext (hadd x y)) n x
      map_lie' := fun {x y} => Subtype.ext (hφ x y) }
  have hf : Function.Injective f := fun x y hxy => by
    have h1 : φ x = φ y := congrArg Subtype.val hxy
    apply (IsFaithful.injective_toEnd (R := R) (L := L) (M := M))
    ext m
    have h2 := LinearMap.congr_fun h1 (1 ⊗ₜ m)
    have h3 : (1 : K) ⊗ₜ[R] (toEnd R L M x m) = 1 ⊗ₜ (toEnd R L M y m) := h2
    let e := Free.chooseBasis R M
    refine e.repr.injective (Finsupp.ext fun i => hK ?_)
    have h4 := DFunLike.congr_fun (congrArg (e.baseChange K).repr h3) i
    simpa [Basis.baseChange_repr_tmul, Algebra.smul_def] using h4
  exact hf.lieAlgebra_isSolvable

/-- **Cartan's criterion for solvability**, over every domain of characteristic zero: a Lie algebra with a faithful
representation on a finite free module whose trace form is zero is solvable. No assumption on the size of `L` is needed. -/
theorem isSolvable_of_traceForm_eq_zero {R L M : Type*} [CommRing R] [IsDomain R] [CharZero R] [LieRing L] [LieAlgebra R L]
    [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M] [LieRingModule L M] [LieModule R L M] [LieModule.IsFaithful R L M]
    (h0 : traceForm R L M = 0) : LieAlgebra.IsSolvable L := by
  have h1 : Function.Injective (algebraMap R (AlgebraicClosure (FractionRing R))) := by
    rw [IsScalarTower.algebraMap_eq R (FractionRing R)]
    exact (algebraMap (FractionRing R) _).injective.comp (IsFractionRing.injective R _)
  have : CharZero (AlgebraicClosure (FractionRing R)) := charZero_of_injective_algebraMap h1
  exact isSolvable_of_algebra h1 h0

/-- **Cartan's criterion for semisimplicity**, over every domain of characteristic zero: if the radical is zero, the Killing form is
non-degenerate. In particular this holds for a simple Lie algebra over a field of characteristic zero. -/
theorem isKilling_of_hasTrivialRadical {R L : Type*} [CommRing R] [IsDomain R] [CharZero R] [LieRing L] [LieAlgebra R L]
    [Module.Free R L] [Module.Finite R L] [HasTrivialRadical R L] : IsKilling R L := by
  set I := LieIdeal.killingCompl R L ⊤ with hdef
  have hc : LieAlgebra.center R L = ⊥ := by
    rw [eq_bot_iff, ← HasTrivialRadical.radical_eq_bot (R := R) (L := L)]
    exact le_sSup (inferInstance : LieAlgebra.IsSolvable (LieAlgebra.center R L))
  have hI : LieAlgebra.IsSolvable I := by
    have : LieModule.IsFaithful R I L :=
      ⟨fun x y hxy => Subtype.ext (LieDerivation.injective_ad_of_center_eq_bot hc (LieDerivation.ext fun m => by simpa using LinearMap.congr_fun hxy m))⟩
    refine isSolvable_of_traceForm_eq_zero (R := R) (M := L) ?_
    ext x y
    exact ((LieIdeal.mem_killingCompl R L ⊤).1 y.2 x trivial)
  exact ⟨eq_bot_iff.2 ((le_sSup hI : I ≤ radical R L).trans_eq HasTrivialRadical.radical_eq_bot)⟩

end CartanCriterion
