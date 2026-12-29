import MathlibExt.ThreeSymmetricAdapted
import Mathlib.Analysis.InnerProductSpace.Rayleigh

/-!
# Adapted bases that diagonalise infinitesimal symmetries

Let `V` be a real space of dimension 6 with a nearly Kähler tensor `P x y = (∇_x J) y` that is not
zero. Two unit vectors `x, y` with `y` orthogonal to `x` and `J x` are the first two vectors of an
adapted basis with the same constant `μ` (`IsAdapted.exists_of_pair`). A skew map `A` that commutes
with `J` has an eigenvector `A v = α • J v` in each subspace that `A` and `J` preserve
(`exists_eigen`). So two commuting infinitesimal symmetries of `(g, J, P)` are diagonal in one
adapted basis (`IsAdapted.exists_diagonal`).

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module

variable {V : Type*} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V]
  {g : LinearMap.BilinForm ℝ V} {J : Module.End ℝ V} {P : V →ₗ[ℝ] V →ₗ[ℝ] V}

/-- An infinitesimal symmetry of the metric, the complex structure and the tensor `P`. -/
structure IsSymmetry {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (g : LinearMap.BilinForm R M) (J : Module.End R M) (P : M →ₗ[R] M →ₗ[R] M)
    (A : Module.End R M) : Prop where
  skew : ∀ x y, g (A x) y = -g x (A y)
  complex : ∀ x, A (J x) = J (A x)
  derivation : ∀ x y, A (P x y) = P (A x) y + P x (A y)

section eigen

variable (hsymm : ∀ x y, g x y = g y x) (hpos : ∀ x, x ≠ 0 → 0 < g x x) (hJ : ∀ x, J (J x) = -x)
  (hgJ : ∀ x y, g (J x) y = -g x (J y))
include hsymm hpos hJ hgJ

/-- **A skew map that commutes with `J` has an eigenvector** in each nonzero subspace that it and
`J` preserve. -/
theorem exists_eigen {A : Module.End ℝ V} (hA : ∀ x y, g (A x) y = -g x (A y))
    (hAJ : ∀ x, A (J x) = J (A x)) {W : Submodule ℝ V} (hW : W ≠ ⊥) (hWA : ∀ x ∈ W, A x ∈ W)
    (hWJ : ∀ x ∈ W, J x ∈ W) : ∃ v ∈ W, g v v = 1 ∧ ∃ α : ℝ, A v = α • J v := by
  letI := (coreOfForm g hsymm hpos).toNormedAddCommGroup
  letI := InnerProductSpace.ofCore (coreOfForm g hsymm hpos).toCore
  have := Submodule.nontrivial_iff_ne_bot.2 hW
  let T : W →ₗ[ℝ] W := (J ∘ₗ A).restrict fun x hx => hWJ _ (hWA _ hx)
  have hT : T.IsSymmetric := fun x y => by
    change g (J (A x)) y = g x (J (A y))
    rw [hgJ, hA, hAJ, neg_neg]
  obtain ⟨u, hu⟩ := hT.hasEigenvalue_iSup_of_finiteDimensional.exists_hasEigenvector
  have hu1 := congrArg Subtype.val hu.apply_eq_smul
  have hu0 : (u : V) ≠ 0 := fun h => hu.2 (Subtype.ext h)
  obtain ⟨t, ht⟩ : ∃ t : ℝ, J (A u) = t • (u : V) := ⟨_, hu1⟩
  obtain ⟨c, -, hc⟩ := exists_unit_smul hsymm hpos hu0
  refine ⟨c • (u : V), W.smul_mem _ u.2, ?_, -t, ?_⟩
  · rw [map_smul, map_smul, LinearMap.smul_apply, smul_eq_mul, smul_eq_mul, hc]
  · have := congrArg J ht
    rw [hJ, map_smul] at this
    rw [map_smul, map_smul, neg_eq_iff_eq_neg.1 this, smul_neg, neg_smul, smul_comm]

/-- Two commuting skew maps that commute with `J` have a common eigenvector. -/
theorem exists_eigen_pair {A B : Module.End ℝ V} (hA : ∀ x y, g (A x) y = -g x (A y))
    (hAJ : ∀ x, A (J x) = J (A x)) (hB : ∀ x y, g (B x) y = -g x (B y))
    (hBJ : ∀ x, B (J x) = J (B x)) (hAB : ∀ x, A (B x) = B (A x)) {W : Submodule ℝ V}
    (hW : W ≠ ⊥) (hWA : ∀ x ∈ W, A x ∈ W) (hWB : ∀ x ∈ W, B x ∈ W) (hWJ : ∀ x ∈ W, J x ∈ W) :
    ∃ v ∈ W, g v v = 1 ∧ (∃ α : ℝ, A v = α • J v) ∧ ∃ β : ℝ, B v = β • J v := by
  obtain ⟨v, hv, hv1, α, hα⟩ := exists_eigen hsymm hpos hJ hgJ hA hAJ hW hWA hWJ
  let W' : Submodule ℝ V := W ⊓ LinearMap.ker (A - α • J)
  have mem : ∀ x, x ∈ W' ↔ x ∈ W ∧ A x = α • J x := fun x => by
    rw [Submodule.mem_inf, LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.smul_apply,
      sub_eq_zero]
  obtain ⟨w, hw, hw1, β, hβ⟩ := exists_eigen (W := W') hsymm hpos hJ hgJ hB hBJ
    (fun h => by
      have : v ∈ W' := (mem v).2 ⟨hv, hα⟩
      rw [h, Submodule.mem_bot] at this
      rw [this, map_zero] at hv1
      exact zero_ne_one hv1)
    (fun x hx => (mem _).2 ⟨hWB _ ((mem x).1 hx).1, by
      rw [hAB, ((mem x).1 hx).2, map_smul, hBJ]⟩)
    (fun x hx => (mem _).2 ⟨hWJ _ ((mem x).1 hx).1, by
      rw [hAJ, ((mem x).1 hx).2, map_smul]⟩)
  exact ⟨w, ((mem w).1 hw).1, hw1, ⟨α, ((mem w).1 hw).2⟩, β, hβ⟩

end eigen

section frame

variable {μ : ℝ} {b : Basis (Fin 3 ⊕ Fin 3) ℝ V} (h : IsAdapted g J P μ b)
  (hμ : 0 < μ) (hsymm : ∀ x y, g x y = g y x) (hJ : ∀ x, J (J x) = -x)
  (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hP : ∀ x y, P x y = -P y x)
  (hPJ : ∀ x y, P x (J y) = -J (P x y)) (hPg : ∀ x y z, g (P x y) z = -g (P x z) y)
include h hμ hsymm hJ hgJ hP hPJ hPg

/-- **Two orthogonal unit vectors extend to an adapted basis** with the same constant `μ`. The third
vector is `μ⁻¹ • P x y`. -/
theorem IsAdapted.exists_of_pair {x y : V} (hx : g x x = 1) (hy : g y y = 1) (hxy : g x y = 0)
    (hxy' : g (J x) y = 0) : ∃ b' : Basis (Fin 3 ⊕ Fin 3) ℝ V, IsAdapted g J P μ b' ∧
      b' (Sum.inl 0) = x ∧ b' (Sum.inl 1) = y := by
  have h6 : finrank ℝ V = 6 := by rw [finrank_eq_card_basis b]; rfl
  have s0 : ∀ x, g x (J x) = 0 := fun x => by have := hgJ x x; rw [hsymm] at this; linarith
  have z2 : ∀ x y, g y (P x y) = 0 := fun x y => by
    have := hPg x y y; rw [hsymm] at this; linarith
  have z1 : ∀ x y, g x (P x y) = 0 := fun x y => by rw [hP, map_neg, z2, neg_zero]
  have z2' : ∀ x y, g (J y) (P x y) = 0 := fun x y => by
    have h1 := hPg x y (J y)
    have h2 := hgJ (P x y) y
    rw [hPJ, map_neg, LinearMap.neg_apply] at h1
    rw [hsymm]; linarith
  have z1' : ∀ x y, g (J x) (P x y) = 0 := fun x y => by rw [hP, map_neg, z2', neg_zero]
  have n : g (P x y) (P x y) = μ ^ 2 := by
    have k := hPg x y (P x y)
    rw [cross_cross h hJ hgJ hP (fun w => by
        have h2 : (2 : ℝ) • P w w = 0 := by
          rw [two_smul]; exact add_eq_zero_iff_eq_neg.2 (hP w w)
        exact (smul_eq_zero.1 h2).resolve_left two_ne_zero) hPJ x x y, hxy, hxy', hx,
      hgJ, s0] at k
    simp only [map_smul, map_sub, map_add, LinearMap.smul_apply, LinearMap.sub_apply,
      LinearMap.add_apply, hy, smul_eq_mul, zero_smul, neg_zero, LinearMap.zero_apply,
      map_zero] at k
    linarith
  have hμ' := hμ.ne'
  obtain ⟨b', hb', hb⟩ := isAdapted_of_frame hsymm hJ hgJ hP hPJ hPg h6 (e := ![x, y, μ⁻¹ • P x y])
    (fun i => by
      fin_cases i
      · exact hx
      · exact hy
      · change g (μ⁻¹ • P x y) (μ⁻¹ • P x y) = 1
        rw [map_smul, map_smul, LinearMap.smul_apply, smul_eq_mul, smul_eq_mul, n,
          sq, inv_mul_cancel_left₀ hμ', inv_mul_cancel₀ hμ']) hxy hxy'
    (by change g x (μ⁻¹ • P x y) = 0; rw [map_smul, z1, smul_zero])
    (by change g (J x) (μ⁻¹ • P x y) = 0; rw [map_smul, z1', smul_zero])
    (by change g y (μ⁻¹ • P x y) = 0; rw [map_smul, z2, smul_zero])
    (by change g (J y) (μ⁻¹ • P x y) = 0; rw [map_smul, z2', smul_zero])
    (by change g (P x y) (J (μ⁻¹ • P x y)) = 0; rw [map_smul, map_smul, s0, smul_zero])
  have e : g (P (![x, y, μ⁻¹ • P x y] 0) (![x, y, μ⁻¹ • P x y] 1)) (![x, y, μ⁻¹ • P x y] 2) =
      μ := by
    change g (P x y) (μ⁻¹ • P x y) = μ
    rw [map_smul, n, smul_eq_mul, sq, inv_mul_cancel_left₀ hμ']
  rw [e] at hb'
  exact ⟨b', hb', hb 0, hb 1⟩

omit hμ hsymm hJ hgJ hPg [FiniteDimensional ℝ V] in
/-- A symmetry that is diagonal on two vectors of an adapted basis is diagonal, with trace zero. -/
theorem IsAdapted.diagonal_two (hμ : μ ≠ 0) {A : Module.End ℝ V} (hA : IsSymmetry g J P A)
    {α β : ℝ} (h0 : A (b (Sum.inl 0)) = α • J (b (Sum.inl 0)))
    (h1 : A (b (Sum.inl 1)) = β • J (b (Sum.inl 1))) :
    A (b (Sum.inl 2)) = (-(α + β)) • J (b (Sum.inl 2)) := by
  have k := hA.derivation (b (Sum.inl 0)) (b (Sum.inl 1))
  rw [h0, h1, map_smul, LinearMap.smul_apply, apply_J_left hP hPJ, map_smul, hPJ, h.p01,
    map_smul, map_smul] at k
  apply smul_right_injective V hμ
  change μ • _ = μ • _
  rw [k]
  module

/-- **Two commuting infinitesimal symmetries are diagonal in one adapted basis.** -/
theorem IsAdapted.exists_diagonal (hpos : ∀ x, x ≠ 0 → 0 < g x x) {A B : Module.End ℝ V}
    (hA : IsSymmetry g J P A) (hB : IsSymmetry g J P B) (hAB : ∀ x, A (B x) = B (A x)) :
    ∃ b' : Basis (Fin 3 ⊕ Fin 3) ℝ V, IsAdapted g J P μ b' ∧ ∃ α β : Fin 3 → ℝ,
      (∀ i, A (b' (Sum.inl i)) = α i • J (b' (Sum.inl i))) ∧
      (∀ i, B (b' (Sum.inl i)) = β i • J (b' (Sum.inl i))) ∧
      α 0 + α 1 + α 2 = 0 ∧ β 0 + β 1 + β 2 = 0 := by
  have h6 : finrank ℝ V = 6 := by rw [finrank_eq_card_basis b]; rfl
  have := nontrivial_of_finrank_pos (R := ℝ) (M := V) (by omega)
  obtain ⟨x, -, hx, ⟨α, hα⟩, β, hβ⟩ := exists_eigen_pair (W := ⊤) hsymm hpos hJ hgJ hA.skew
    hA.complex hB.skew hB.complex hAB top_ne_bot (fun _ _ => trivial) (fun _ _ => trivial)
    fun _ _ => trivial
  let W : Submodule ℝ V := LinearMap.ker (g x) ⊓ LinearMap.ker (g (J x))
  have mem : ∀ y, y ∈ W ↔ g x y = 0 ∧ g (J x) y = 0 := fun y => by
    rw [Submodule.mem_inf, LinearMap.mem_ker, LinearMap.mem_ker]
  have stable : ∀ {C : Module.End ℝ V} {γ : ℝ}, IsSymmetry g J P C → C x = γ • J x →
      ∀ y ∈ W, C y ∈ W := fun {C γ} hC hγ y hy => by
    obtain ⟨y1, y2⟩ := (mem y).1 hy
    have e1 := hC.skew x y
    have e2 := hC.skew (J x) y
    rw [hγ, map_smul, LinearMap.smul_apply, y2, smul_zero] at e1
    rw [hC.complex, hγ, map_smul, hJ, map_smul, map_neg, LinearMap.smul_apply, LinearMap.neg_apply,
      y1, neg_zero, smul_zero] at e2
    exact (mem _).2 ⟨by linarith, by linarith⟩
  obtain ⟨y0, hy0, hy0'⟩ := exists_unit_orth hsymm hpos ![x, J x] (by omega)
  obtain ⟨y, hy, hy1, ⟨α', hα'⟩, β', hβ'⟩ := exists_eigen_pair (W := W) hsymm hpos hJ hgJ hA.skew
    hA.complex hB.skew hB.complex hAB (fun hW => by
      have : y0 ∈ W := (mem _).2 ⟨hy0' 0, hy0' 1⟩
      rw [hW, Submodule.mem_bot] at this
      rw [this, map_zero] at hy0
      exact zero_ne_one hy0) (stable hA hα) (stable hB hβ) fun y hy => by
    obtain ⟨y1, y2⟩ := (mem y).1 hy
    have e := hgJ (J x) y
    rw [hJ, map_neg, LinearMap.neg_apply, y1] at e
    exact (mem _).2 ⟨by have := hgJ x y; linarith, by linarith⟩
  obtain ⟨b', hb', rfl, rfl⟩ := h.exists_of_pair hμ hsymm hJ hgJ hP hPJ hPg hx hy1 ((mem y).1 hy).1
    ((mem y).1 hy).2
  refine ⟨b', hb', ![α, α', -(α + α')], ![β, β', -(β + β')], fun i => ?_, fun i => ?_, ?_, ?_⟩
  · fin_cases i
    exacts [hα, hα', hb'.diagonal_two hP hPJ hμ.ne' hA hα hα']
  · fin_cases i
    exacts [hβ, hβ', hb'.diagonal_two hP hPJ hμ.ne' hB hβ hβ']
  · exact add_neg_cancel (α + α')
  · exact add_neg_cancel (β + β')

end frame

end MathlibExt.ThreeSymmetric
