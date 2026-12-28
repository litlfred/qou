import QOU.Core.MilnorK.EigenvalueVariety
import QOU.Core.MilnorK.FiniteExtension
import Mathlib.Algebra.CharP.Algebra

/-!
# SymbolTorsion

**Li–Wang, Proposition 3.2, algebraic form**: on every irreducible component of the eigenvalue variety of commuting `λ, μ`, the symbol `{l, m}` is torsion in `K₂` of the function field.

Cited result: arxiv-math-0604057v2#proposition:3.2
-/

set_option autoImplicit false
universe u
namespace QOU.Core.MilnorK
open SL2 MvPolynomial

variable {𝕜 : Type u} [Field 𝕜] [CharZero 𝕜] {n : ℕ} (β : BraidClosure n) (lw mw : FreeGroup (Fin n))

/-- the last step: a representation over a finite extension `L` of `K` with commuting upper triangular
images, whose diagonal entries come from `x, y ∈ K`, makes `{x, y}` torsion in `K₂(K)` -/
theorem torsion_of_rep {K L : Type*} [Field K] [CharZero K] [Field L] [Algebra K L] [Module.Finite K L]
    (ρ : β.group →* SL2 L) (g h : β.group) (hcomm : g * h = h * g) (hg : (ρ g).c = 0) (hh : (ρ h).c = 0)
    (x y : K) (hx : algebraMap K L x = (ρ g).a) (hy : algebraMap K L y = (ρ h).a) :
    ∃ (hx0 : x ≠ 0) (hy0 : y ≠ 0), ∃ N : ℕ, 0 < N ∧ N • sym2 (Units.mk0 x hx0) (Units.mk0 y hy0) = 0 := by
  obtain ⟨dec⟩ : Nonempty (DecidableEq L) := inferInstance
  have hx0 : x ≠ 0 := fun h0 => upper_a_ne hg (by rw [← hx, h0, map_zero])
  have hy0 : y ≠ 0 := fun h0 => upper_a_ne hh (by rw [← hy, h0, map_zero])
  refine ⟨hx0, hy0, ?_⟩
  haveI : Algebra.IsSeparable K L := Algebra.IsSeparable.of_integral K L
  have h2 := two_sym2_eq_zero_of_braid β ρ g h hcomm hg hh
  have e : map2 (algebraMap K L) (2 • sym2 (Units.mk0 x hx0) (Units.mk0 y hy0)) = 0 := by
    rw [map_nsmul, map2_sym2]
    convert h2 using 3
    · exact Units.ext hx
    · exact Units.ext hy
  obtain ⟨N, hN, hNx⟩ := kernel_finite L _ e
  exact ⟨2 * N, by omega, by rw [mul_nsmul]; exact hNx⟩

/-- `torsion_of_rep` with "`L` is a field" given as a property of the ring `L` -/
private theorem torsion_of_rep_isField {K L : Type*} [Field K] [CharZero K] [CommRing L] (hL : IsField L)
    [Algebra K L] [Algebra.FiniteType K L] (ρ : β.group →* SL2 L) (g h : β.group) (hcomm : g * h = h * g)
    (hg : (ρ g).c = 0) (hh : (ρ h).c = 0) (x y : K) (hx : algebraMap K L x = (ρ g).a)
    (hy : algebraMap K L y = (ρ h).a) :
    ∃ (hx0 : x ≠ 0) (hy0 : y ≠ 0), ∃ N : ℕ, 0 < N ∧ N • sym2 (Units.mk0 x hx0) (Units.mk0 y hy0) = 0 := by
  letI : Field L := hL.toField
  haveI : Module.Finite K L := finite_of_finite_type_of_isJacobsonRing K L
  exact torsion_of_rep β ρ g h hcomm hg hh x y hx hy

/-- a minimal prime over the kernel of an algebra map is the preimage of a prime of the target -/
private theorem exists_prime_comap_of_ker {k S T : Type*} [CommRing k] [CommRing S] [CommRing T]
    [Algebra k S] [Algebra k T] (f : S →ₐ[k] T) (I P : Ideal S) (hI : ∀ x, x ∈ I ↔ f x = 0)
    (hP : P ∈ I.minimalPrimes) : ∃ Q : Ideal T, Q.IsPrime ∧ Q.comap f.toRingHom = P := by
  have hk : I = (⊥ : Ideal T).comap f.toRingHom := by
    ext x; rw [hI, Ideal.mem_comap, Ideal.mem_bot]; rfl
  rw [hk] at hP
  obtain ⟨Q, hQ, -, hQc⟩ := Ideal.exists_comap_eq_of_mem_minimalPrimes (I := ⊥) f.toRingHom P hP
  exact ⟨Q, hQ, hQc⟩

set_option synthInstance.maxHeartbeats 400000 in
set_option maxHeartbeats 4000000 in
/-- **Proposition 3.2 of Li–Wang, algebraic form**: let `λ, μ` be commuting elements of the knot group
of a closed braid, and `P` a minimal prime over the kernel of the eigenvalue map (an irreducible
component of the closure of the set of eigenvalue pairs `(ρ(λ)₁₁, ρ(μ)₁₁)` of the representations with
`ρ(λ), ρ(μ)` upper triangular). Then `l, m` are nonzero in the function field `K` of the component and
the symbol `{l, m}` has finite order in `K₂(K)`. -/
theorem symbol_torsion_alg (hcomm : PresentedGroup.mk β.rels lw * PresentedGroup.mk β.rels mw =
      PresentedGroup.mk β.rels mw * PresentedGroup.mk β.rels lw)
    (P : Ideal (MvPolynomial (Fin 2) 𝕜)) (hP : P ∈ (RingHom.ker (eig 𝕜 β lw mw)).minimalPrimes) :
    ∃ l m : (FractionRing (MvPolynomial (Fin 2) 𝕜 ⧸ P))ˣ,
      (l : FractionRing (MvPolynomial (Fin 2) 𝕜 ⧸ P)) = algebraMap _ _ (Ideal.Quotient.mk P (X 0)) ∧
      (m : FractionRing (MvPolynomial (Fin 2) 𝕜 ⧸ P)) = algebraMap _ _ (Ideal.Quotient.mk P (X 1)) ∧
      ∃ N : ℕ, 0 < N ∧ N • sym2 l m = 0 := by
  haveI hPp : P.IsPrime := hP.1.1
  let R := RU 𝕜 β lw mw
  let ε : MvPolynomial (Fin 2) 𝕜 →+* R := (eig 𝕜 β lw mw).toRingHom
  have hI : ∀ x, x ∈ RingHom.ker (eig 𝕜 β lw mw) ↔ eig 𝕜 β lw mw x = 0 := fun x => RingHom.mem_ker
  obtain ⟨Q, hQ, hQc⟩ := @exists_prime_comap_of_ker 𝕜 (MvPolynomial (Fin 2) 𝕜) (RU 𝕜 β lw mw) _ _ _ _ _
    (eig 𝕜 β lw mw) (RingHom.ker (eig 𝕜 β lw mw)) P hI hP
  haveI := hQ
  haveI : IsDomain (R ⧸ Q) := Ideal.Quotient.isDomain Q
  let A := MvPolynomial (Fin 2) 𝕜 ⧸ P
  let D := R ⧸ Q
  let K := FractionRing A
  have hle : P ≤ Q.comap ε := hQc.ge
  let φ : A →+* D := Ideal.quotientMap Q ε hle
  have hφ : Function.Injective φ := Ideal.quotientMap_injective' hQc.le
  letI : Algebra A D := φ.toAlgebra
  -- the localization of `D` at the nonzero elements of `A`
  let M := Algebra.algebraMapSubmonoid D (nonZeroDivisors A)
  let Loc := Localization M
  have hM : M ≤ nonZeroDivisors D := by
    rintro _ ⟨s, hs, rfl⟩
    exact mem_nonZeroDivisors_of_ne_zero fun h => nonZeroDivisors.ne_zero hs (hφ (h.trans (map_zero φ).symm))
  haveI : IsDomain Loc := IsLocalization.isDomain_localization hM
  letI : Algebra K Loc := localizationAlgebra (nonZeroDivisors A) D
  -- `K → Loc` is of finite type
  haveI : Algebra.FiniteType 𝕜 (Coords 𝕜 (n := n)) := inferInstance
  haveI : Algebra.FiniteType 𝕜 R :=
    Algebra.FiniteType.of_surjective
      ((Ideal.Quotient.mkₐ 𝕜 (relIdeal 𝕜 β lw mw)).comp (Ideal.Quotient.mkₐ 𝕜 (detIdeal 𝕜 (n := n))))
      ((Ideal.Quotient.mkₐ_surjective 𝕜 (relIdeal 𝕜 β lw mw)).comp
        (Ideal.Quotient.mkₐ_surjective 𝕜 (detIdeal 𝕜 (n := n))))
  have hAD : (algebraMap A D).FiniteType := by
    refine RingHom.FiniteType.of_comp_finiteType (f := algebraMap 𝕜 A) ?_
    have e : (algebraMap A D).comp (algebraMap 𝕜 A) = (Ideal.Quotient.mk Q).comp (algebraMap 𝕜 R) := RingHom.ext fun c => by
      change φ (Ideal.Quotient.mk P (C c)) = _
      rw [Ideal.quotientMap_mk]; change Ideal.Quotient.mk Q (eig 𝕜 β lw mw (algebraMap 𝕜 _ c)) = _
      rw [AlgHom.commutes]; rfl
    rw [e]
    exact (RingHom.FiniteType.of_surjective _ Ideal.Quotient.mk_surjective).comp (RingHom.finiteType_algebraMap.2 inferInstance)
  haveI : IsLocalization (Submonoid.map (algebraMap A D) (nonZeroDivisors A)) Loc :=
    Localization.isLocalization
  have hKL : (algebraMap K Loc).FiniteType := by
    rw [localizationAlgebraMap_def]
    exact RingHom.finiteType_localizationPreserves (algebraMap A D) (nonZeroDivisors A) K Loc hAD
  obtain ⟨Mx, hMx⟩ := Ideal.exists_maximal Loc
  have hfld : IsField (Loc ⧸ Mx) := (Ideal.Quotient.maximal_ideal_iff_isField_quotient Mx).1 hMx
  letI algL : Algebra K (Loc ⧸ Mx) := Ideal.Quotient.algebra K
  haveI finL : Algebra.FiniteType K (Loc ⧸ Mx) := (RingHom.FiniteType.of_surjective _ Ideal.Quotient.mk_surjective).comp hKL
  haveI : CharZero K := charZero_of_injective_ringHom (R := 𝕜)
    (f := (algebraMap A K).comp (algebraMap 𝕜 A)) (RingHom.injective _)
  let ψ : R →+* (Loc ⧸ Mx) := (Ideal.Quotient.mk Mx).comp ((algebraMap D Loc).comp (Ideal.Quotient.mk Q))
  let g := PresentedGroup.mk β.rels lw
  let h := PresentedGroup.mk β.rels mw
  have hm : ∀ x ∈ ({(U 𝕜 lw).c, (U 𝕜 mw).c} : Set (B0 𝕜 (n := n))),
      Ideal.Quotient.mk (relIdeal 𝕜 β lw mw) x = 0 := fun x hx =>
    Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span (Or.inr hx))
  have hg : ψ (ρU 𝕜 β lw mw g).c = 0 := by rw [ρU_mk, SL2.map_c, hm _ (Or.inl rfl), map_zero]
  have hh : ψ (ρU 𝕜 β lw mw h).c = 0 := by rw [ρU_mk, SL2.map_c, hm _ (Or.inr rfl), map_zero]
  let aL : K →+* Loc ⧸ Mx := (Ideal.Quotient.mk Mx).comp (algebraMap K Loc)
  -- the square `A → K → (Loc ⧸ Mx)` equals `A → D → (Loc ⧸ Mx)`
  have sq : ∀ a : A, aL (algebraMap A K a) = Ideal.Quotient.mk Mx (algebraMap D Loc (φ a)) := by
    intro a
    change Ideal.Quotient.mk Mx (algebraMap K Loc (algebraMap A K a)) = _
    rw [localizationAlgebraMap_def, IsLocalization.map_eq]; rfl
  have ev : ∀ i : Fin 2, aL (algebraMap A K (Ideal.Quotient.mk P (X i))) =
      ψ (![(ρU 𝕜 β lw mw g).a, (ρU 𝕜 β lw mw h).a] i) := by
    intro i
    rw [sq]
    change Ideal.Quotient.mk Mx (algebraMap D Loc (Ideal.Quotient.mk Q (eig 𝕜 β lw mw (X i)))) = _
    rw [eig, aeval_X]; rfl
  let ρ' : β.group →* SL2 (Loc ⧸ Mx) :=
    (@SL2.map (RU 𝕜 β lw mw) _ (Loc ⧸ Mx) _ ψ).comp (ρU 𝕜 β lw mw)
  obtain ⟨h0, h1, N, hN, hNx⟩ := @torsion_of_rep_isField n β K (Loc ⧸ Mx) _ _ _ hfld algL finL
    ρ' g h hcomm hg hh _ _ (ev 0) (ev 1)
  exact ⟨_, _, rfl, rfl, N, hN, hNx⟩
end QOU.Core.MilnorK
