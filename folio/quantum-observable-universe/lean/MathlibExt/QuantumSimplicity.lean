import MathlibExt.WeylSimplicity

/-!
# Highest-weight modules of `U_q(𝔤)` are simple when `q` specialises to `1`

Let `A` be a principal ideal domain with field of fractions `K`, `q ∈ Aˣ`, and `k` a field that is
an `A`-algebra in which `q` becomes `1`. For example `A = k[t, t⁻¹]`, `q = t`; or `A` the local ring
of `ℚ[q]` at `q = 1` for a transcendental number `q`, and `k = ℚ`.

**Theorem** (`isSimple_of_specialisation`). If the highest-weight modules of `𝔤` of weight `λ` over
`k` are simple, then so are those of `U_q(𝔤)` over `K`.

*Proof.* Let `w ≠ 0` be a vector of weight `μ` killed by all `E_i`, in the module `V` of highest
weight `λ`. A multiple of `w` lies in the lattice, and can be divided there until its image `w̄` over
`k` is not zero (`exists_reduction`). Then `w̄` generates a stable submodule, which is everything, so
`λ` is a weight of a module of highest weight `μ`. But `μ` is a weight of `V`, so `μ = λ`. ∎

For type `A_n` and `k` of characteristic `0` no hypothesis is left (`isSimple_quantum_typeA`), and
two highest-weight modules with the same highest weight are isomorphic (`exists_iso_typeA`): this is
the uniqueness of `L_q(λ)`. A root of unity `q ≠ 1` has no such specialisation. An algebraic number
that is not a root of unity has none either, so it is not covered here.

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-/

universe u

open TensorProduct

namespace QuantumWeight

/-- Over a principal ideal domain, a nonzero vector of a free module of finite rank is a multiple of
one whose image over any given nonzero algebra is not zero. -/
lemma exists_reduction {A L : Type*} (k : Type*) [CommRing A] [IsDomain A] [IsPrincipalIdealRing A]
    [AddCommGroup L] [Module A L] [Module.Free A L] [Module.Finite A L] [CommRing k] [Nontrivial k]
    [Algebra A k] {w : L} (hw : w ≠ 0) :
    ∃ (c : A) (w' : L), c • w' = w ∧ (1 : k) ⊗ₜ[A] w' ≠ 0 := by
  let b := Module.Free.chooseBasis A L
  obtain ⟨g, hg⟩ := IsPrincipalIdealRing.principal (Ideal.span (Set.range (b.equivFun w)))
  have hdvd : ∀ i, ∃ c, b.equivFun w i = g * c := fun i =>
    Ideal.mem_span_singleton.mp (hg.le (Ideal.subset_span ⟨i, rfl⟩))
  choose c hc using hdvd
  have hg0 : g ≠ 0 := by
    rintro rfl
    refine hw (b.equivFun.injective (funext fun i => ?_))
    rw [hc i, zero_mul, map_zero]; rfl
  have hgm : g ∈ Ideal.span (Set.range (b.equivFun w)) := by
    rw [hg]; exact Submodule.mem_span_singleton_self g
  obtain ⟨t, ht⟩ := (Submodule.mem_span_range_iff_exists_fun A).mp hgm
  have h1 : ∑ i, t i * c i = 1 := by
    refine mul_left_cancel₀ hg0 ?_
    rw [Finset.mul_sum, mul_one]
    refine Eq.trans (Finset.sum_congr rfl fun i _ => ?_) ht
    rw [smul_eq_mul, hc i]; ring
  refine ⟨g, b.equivFun.symm c, ?_, fun h0 => ?_⟩
  · refine b.equivFun.injective (funext fun i => ?_)
    rw [map_smul, LinearEquiv.apply_symm_apply, Pi.smul_apply, smul_eq_mul, hc i]
  · have h2 : ∀ i, algebraMap A k (c i) = 0 := by
      intro i
      have h3 := Algebra.TensorProduct.basis_repr_tmul (A := k) b 1 (b.equivFun.symm c)
      rw [h0, map_zero] at h3
      have h4 := (DFunLike.congr_fun h3 i).symm
      rw [Finsupp.smul_apply, Finsupp.mapRange_apply, one_smul, ← Module.Basis.equivFun_apply,
        LinearEquiv.apply_symm_apply] at h4
      exact h4
    have h5 := congrArg (algebraMap A k) h1
    rw [map_sum, map_one, Finset.sum_eq_zero fun i _ => by rw [map_mul, h2, mul_zero]] at h5
    exact zero_ne_one h5

namespace QWt

section Main

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}
  {A K V : Type u} [CommRing A] [IsDomain A] [IsPrincipalIdealRing A] {q : Aˣ} [Field K]
  [Algebra A K] [IsFractionRing A K] [AddCommGroup V] [Module K V]

/-- **Simplicity by specialisation.** -/
theorem isSimple_of_specialisation (k : Type u) [Field k] [Algebra A k]
    (hq : Units.map (algebraMap A k).toMonoidHom q = 1)
    {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i)) {lam : I → ℤ}
    (hW : ∀ (L : Type u) [AddCommGroup L] [Module k L] (τ : QWt (1 : kˣ) a d (Module.End k L))
      (x : L), τ.IsHighest lam x → τ.IsSimple)
    {ρ : QWt (Units.map (algebraMap A K).toMonoidHom q) a d (Module.End K V)} {v : V}
    (hv : ρ.IsHighest lam v) : ρ.IsSimple := by
  intro N hN
  refine or_iff_not_imp_left.mpr fun hbot => ?_
  letI : Module A V := Module.compHom V (algebraMap A K)
  haveI : IsScalarTower A K V := ⟨fun c x y => by
    rw [Algebra.smul_def, mul_smul]; rfl⟩
  obtain ⟨μ, w, hwN, hw0, hPw, hEw⟩ := exists_primitive hht hN hbot
  haveI : Module.Finite A (lattice A ρ v) :=
    Module.Finite.iff_fg.mpr (Submodule.fg_span (finite_words hv.P_v ht hht))
  have hreg : ∀ (c : A) (x : V), c ≠ 0 → c • x = 0 → x = 0 := by
    intro c x hc h
    rw [← algebraMap_smul K c, smul_eq_zero] at h
    exact h.resolve_left fun h => hc ((map_eq_zero_iff _ (IsFractionRing.injective A K)).mp h)
  haveI : NoZeroSMulDivisors A (lattice A ρ v) := ⟨fun {c x} h => by
    refine or_iff_not_imp_left.mpr fun hc => Subtype.ext (hreg c x hc ?_)
    exact congrArg Subtype.val h⟩
  haveI : Module.Free A (lattice A ρ v) := Module.free_of_finite_type_torsion_free'
  haveI := (isLocalizedModule_iff_isBaseChange (nonZeroDivisors A) K _).mpr
    (isBaseChange_lattice (K := K) hv)
  obtain ⟨⟨w₁, s⟩, hs⟩ := IsLocalizedModule.surj (nonZeroDivisors A) (lattice A ρ v).subtype w
  have hs : (s : A) • w = (w₁ : V) := hs
  have hw₁ : w₁ ≠ 0 := by
    rintro rfl
    exact hw0 (hreg s w (nonZeroDivisors.ne_zero s.2) hs)
  obtain ⟨c, w', hc, hred⟩ := exists_reduction (A := A) k hw₁
  have hc0 : c ≠ 0 := by rintro rfl; exact hw₁ (by rw [← hc, zero_smul])
  have hc' : c • (w' : V) = (s : A) • w := by rw [hs, ← hc]; rfl
  have hsm : ∀ (T : Module.End K V) (r : A) (x : V), T (r • x) = r • T x := fun T r x => by
    rw [← algebraMap_smul K r, map_smul, algebraMap_smul]
  have hPw' : ρ.P μ (w' : V) = w' := by
    refine sub_eq_zero.mp (hreg c _ hc0 ?_)
    rw [smul_sub, ← hsm, hc', hsm, hPw, sub_self]
  have hEw' : ∀ i, ρ.E i (w' : V) = 0 := fun i => by
    refine hreg c _ hc0 ?_
    rw [← hsm, hc', hsm, hEw, smul_zero]
  have hP2 : (latticeRep hv).P μ w' = w' := Subtype.ext hPw'
  have hE2 : ∀ i, (latticeRep hv).E i w' = 0 := fun i => Subtype.ext (hEw' i)
  -- over `k`, the reduction of `w'` generates a module that contains the highest weight
  have aux : ∀ (q₁ : kˣ) (_ : q₁ = 1) (β : QWt q₁ a d (Module.End k (k ⊗[A] lattice A ρ v)))
      (x y : k ⊗[A] lattice A ρ v), β.IsHighest lam x → β.P μ y = y → (∀ i, β.E i y = 0) →
      y ≠ 0 → ht lam ≤ ht μ := by
    rintro _ rfl β x y hx hPy hEy hy
    have h1 : Submodule.span k (Set.range (β.word y)) = ⊤ :=
      (hW _ β x hx _ (stable_span β hPy hEy)).resolve_left fun h =>
        hy ((Submodule.mem_bot k).mp (h ▸ Submodule.subset_span ⟨[], rfl⟩))
    obtain ⟨l, hl⟩ := exists_word (ρ := β) ⟨hPy, hEy, h1⟩ hx.P_v (hx.ne_zero hy)
    have := ht_wtOf (lam := μ) hht l
    rw [← hl] at this
    omega
  have h1 : ht lam ≤ ht μ := by
    refine aux _ hq ((latticeRep hv).baseChange k) _ (1 ⊗ₜ[A] w')
      (isHighest_baseChange (lattice_isHighest hv) k) ?_ (fun i => ?_) hred
    · change ((latticeRep hv).P μ).baseChange k _ = _
      rw [LinearMap.baseChange_tmul, hP2]
    · change ((latticeRep hv).E i).baseChange k _ = _
      rw [LinearMap.baseChange_tmul, hE2, tmul_zero]
  obtain ⟨l, hl⟩ := exists_word hv hPw hw0
  have h2 := ht_wtOf (lam := lam) hht l
  rw [← hl] at h2
  have h3 : l = [] := List.eq_nil_of_length_eq_zero (by omega)
  have hμ : μ = lam := by rw [hl, h3]; rfl
  exact eq_top_of_mem hht hv hN hwN (hμ ▸ hPw) hw0

end Main

section TypeA

variable {n : ℕ} {A K : Type u} [CommRing A] [IsDomain A] [IsPrincipalIdealRing A] {q : Aˣ}
  [Field K] [Algebra A K] [IsFractionRing A K] (k : Type u) [Field k] [CharZero k] [Algebra A k]

/-- Highest-weight modules of `U_q(𝔰𝔩_{n+1})` are simple, for `q` that specialises to `1` in a field
of characteristic `0`. -/
theorem isSimple_quantum_typeA {V : Type u} [AddCommGroup V] [Module K V]
    (hq : Units.map (algebraMap A k).toMonoidHom q = 1) {lam : Fin n → ℤ}
    {ρ : QWt (Units.map (algebraMap A K).toMonoidHom q) (cartanA n) (fun _ => 1) (Module.End K V)}
    {v : V} (hv : ρ.IsHighest lam v) : ρ.IsSimple :=
  isSimple_of_specialisation k hq (ht := htA n) (fun i => by rw [htA_root]; norm_num)
    (fun _ _ _ _ _ h => isSimple_typeA h) hv

/-- **Uniqueness of `L_q(λ)`** for `𝔰𝔩_{n+1}`: nonzero highest-weight modules with the same highest
weight are isomorphic. -/
theorem exists_iso_typeA {V W : Type u} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
    (hq : Units.map (algebraMap A k).toMonoidHom q = 1) {lam : Fin n → ℤ}
    {ρ : QWt (Units.map (algebraMap A K).toMonoidHom q) (cartanA n) (fun _ => 1) (Module.End K V)}
    {σ : QWt (Units.map (algebraMap A K).toMonoidHom q) (cartanA n) (fun _ => 1) (Module.End K W)}
    {v : V} {w : W} (hv : ρ.IsHighest lam v) (hw : σ.IsHighest lam w) (hv0 : v ≠ 0)
    (hw0 : w ≠ 0) : ∃ e : ρ.Iso σ, e.toEquiv v = w :=
  exists_iso_of_simple (fun _ _ _ _ _ h => isSimple_quantum_typeA k hq h) hv hw hv0 hw0

end TypeA

end QWt

end QuantumWeight
