import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.IntegralClosure.IntegrallyClosed
import Mathlib.Data.ZMod.Units
import Mathlib.FieldTheory.Finite.GaloisField
import Mathlib.FieldTheory.Minpoly.IsIntegrallyClosed
import Mathlib.NumberTheory.MulChar.Lemmas
import Mathlib.RingTheory.LocalRing.ResidueField.Basic
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.RingTheory.Valuation.LocalSubring
import MathlibExt.Stickelberger.DigitSum

/-!
# Inverse Teichmüller characters of local domains

Let `F` be the field with `q` elements. A local domain whose residue characteristic is that of `F`
and which contains a primitive `(q-1)`-th root of unity `ζ` has an inverse Teichmüller character of
`F` (`exists_embedding`, `exists_inverseTeichmuller`). For a domain `D` of characteristic `0` and any
generator `g` of `Fˣ`, the algebraic integers of `D` embed in such a local domain with `g` equal to
the residue of `ζ` (`exists_localDomain`): take a valuation subring that dominates the localisation of
`ℤ[ζ]` at the kernel of `ζ ↦ g`.
-/

set_option autoImplicit false
open Finset

namespace Stickelberger

section Lift
variable {F : Type*} [CommRing F] {A K : Type*} [CommRing A] [CommRing K]

/-- A multiplicative character with values in the image of an injective ring homomorphism lifts. -/
theorem exists_mulChar_lift (j : A →+* K) (hj : Function.Injective j) (χ : MulChar F K)
    (h : ∀ x, χ x ∈ j.range) : ∃ χ' : MulChar F A, χ'.ringHomComp j = χ := by
  choose c hc using fun x => RingHom.mem_range.mp (h x)
  let f : F →* A :=
    { toFun := c
      map_one' := hj (by rw [hc, map_one, map_one])
      map_mul' := fun x y => hj (by rw [hc, map_mul, map_mul, hc, hc]) }
  refine ⟨⟨f, fun x hx => hj ?_⟩, ?_⟩
  · change j (c x) = j 0
    rw [hc, map_zero, MulChar.map_nonunit χ hx]
  · ext x; exact hc x

/-- An additive character with values in the image of an injective ring homomorphism lifts. -/
theorem exists_addChar_lift (j : A →+* K) (hj : Function.Injective j) (ψ : AddChar F K)
    (h : ∀ x, ψ x ∈ j.range) : ∃ ψ' : AddChar F A, (j : A →* K).compAddChar ψ' = ψ := by
  choose c hc using fun x => RingHom.mem_range.mp (h x)
  refine ⟨⟨c, hj (by rw [hc, AddChar.map_zero_eq_one, map_one]), fun x y => hj (by
    rw [hc, AddChar.map_add_eq_mul, map_mul, hc, hc])⟩, ?_⟩
  ext x; exact hc x

/-- Gauss sums commute with ring homomorphisms. -/
theorem gaussSum_map [Fintype F] (j : A →+* K) (χ : MulChar F A) (ψ : AddChar F A) :
    gaussSum (χ.ringHomComp j) ((j : A →* K).compAddChar ψ) = j (gaussSum χ ψ) := by
  rw [gaussSum, gaussSum, map_sum]
  exact sum_congr rfl fun x _ => (map_mul j _ _).symm

end Lift

section Residue
open IsLocalRing
variable {F : Type*} [CommRing F] [IsDomain F] [Fintype F]

section
variable {O : Type*} [CommRing O] [IsDomain O] [IsLocalRing O]

omit [IsDomain O] in
/-- The inverse Teichmüller character attached to matching generators: if `ι : F → κ` sends the
generator `g` of `Fˣ` to the residue of a root of unity `ζ`, the character with `g ↦ ζ⁻¹` is an
inverse Teichmüller character. -/
theorem exists_inverseTeichmuller (ι : F →+* ResidueField O) {g : Fˣ}
    (hg : ∀ x, x ∈ Subgroup.zpowers g) (ζ : Oˣ) (hζ : ζ ^ (Fintype.card F - 1) = 1)
    (hι : ι g = residue O ζ) :
    ∃ τ : MulChar F O, InverseTeichmuller (residue O) ι τ ∧ τ g = (ζ⁻¹ : Oˣ) := by
  obtain ⟨_, rfl⟩ := exists_field F
  have h1 : orderOf ζ⁻¹ ∣ orderOf g := by
    rw [orderOf_eq_card_of_forall_mem_zpowers hg, Nat.card_units, Nat.card_eq_fintype_card]
    exact orderOf_dvd_of_pow_eq_one (by rw [inv_pow, hζ, inv_one])
  let φ : Fˣ →* Oˣ := monoidHomOfForallMemZpowers hg h1
  have hφ : φ g = ζ⁻¹ := monoidHomOfForallMemZpowers_apply_gen hg h1
  have hgen : ∀ y : Fˣ, residue O (φ y : O) * ι y = 1 := by
    have h2 : ((Units.map (residue O : O →* ResidueField O)).comp φ)
        * Units.map (ι : F →* ResidueField O) = 1 := by
      rw [MonoidHom.eq_iff_eq_on_generator hg]
      refine Units.ext ?_
      change residue O (φ g : O) * ι g = 1
      rw [hφ, hι, ← map_mul, Units.inv_mul, map_one]
    exact fun y => congrArg Units.val (DFunLike.congr_fun h2 y)
  refine ⟨MulChar.ofUnitHom φ, ⟨fun x hx => (residue_ne_zero_iff_isUnit x).mp hx,
    fun x hx => ?_⟩, by rw [MulChar.ofUnitHom_coe, hφ]⟩
  have h3 : MulChar.ofUnitHom φ x = (φ (Units.mk0 x hx) : O) :=
    MulChar.ofUnitHom_coe φ (Units.mk0 x hx)
  rw [h3]; exact hgen (Units.mk0 x hx)

/-- A local domain of residue characteristic `p` with a primitive `(q-1)`-th root of unity `ζ`: the
finite field `F` embeds in the residue field, and some generator of `Fˣ` goes to the residue of
`ζ`. -/
theorem exists_embedding (p : ℕ) [Fact p.Prime] [CharP F p]
    (hp : residue O (p : O) = 0) {ζ : O} (hζ : IsPrimitiveRoot ζ (Fintype.card F - 1)) :
    ∃ (ι : F →+* ResidueField O) (g : Fˣ), (∀ x, x ∈ Subgroup.zpowers g) ∧ ι g = residue O ζ := by
  obtain ⟨_, rfl⟩ := exists_field F
  have h1q := Fintype.one_lt_card (α := F)
  haveI hcp : CharP (ResidueField O) p := by
    rw [map_natCast] at hp
    exact ringChar.of_eq (CharP.ringChar_of_prime_eq_zero Fact.out hp)
  letI := ZMod.algebra F p
  letI := ZMod.algebra (ResidueField O) p
  have hq0 : ((Fintype.card F - 1 : ℕ) : ResidueField O) ≠ 0 := by
    rw [Ne, CharP.cast_eq_zero_iff _ p]
    intro h
    have h2 : p ∣ Fintype.card F := (CharP.cast_eq_zero_iff F p _).mp (FiniteField.cast_card_eq_zero F)
    have h3 := (Nat.dvd_sub h2 h)
    rw [Nat.sub_sub_self h1q.le] at h3
    exact (Fact.out : p.Prime).one_lt.ne' (Nat.dvd_one.mp h3)
  haveI : NeZero ((Fintype.card F - 1 : ℕ) : ResidueField O) := ⟨hq0⟩
  haveI : NeZero (Fintype.card F - 1) := ⟨by omega⟩
  have hr : IsPrimitiveRoot (residue O ζ) (Fintype.card F - 1) := by
    rw [← Polynomial.isRoot_cyclotomic_iff, ← Polynomial.map_cyclotomic _ (residue O)]
    exact (hζ.isRoot_cyclotomic (by omega)).map
  have hs : (((Polynomial.X ^ Fintype.card F - Polynomial.X : Polynomial (ZMod p))).map
      (algebraMap (ZMod p) (ResidueField O))).Splits := by
    have h2 : (Polynomial.X ^ Fintype.card F - Polynomial.X : Polynomial (ZMod p))
        = Polynomial.X * (Polynomial.X ^ (Fintype.card F - 1) - 1) := by
      rw [mul_sub, mul_one, ← pow_succ', Nat.sub_add_cancel h1q.le]
    rw [h2, Polynomial.map_mul]
    refine Polynomial.Splits.mul (by simpa using Polynomial.Splits.X) ?_
    rw [Polynomial.map_sub, Polynomial.map_pow, Polynomial.map_X, Polynomial.map_one]
    simpa using Polynomial.X_pow_sub_one_splits hr
  let ι : F →+* ResidueField O :=
    (Polynomial.IsSplittingField.lift F (Polynomial.X ^ Fintype.card F - Polynomial.X) hs).toRingHom
  obtain ⟨g₀, hg₀⟩ := IsCyclic.exists_generator (α := Fˣ)
  have hord : orderOf g₀ = Fintype.card F - 1 := by
    rw [orderOf_eq_card_of_forall_mem_zpowers hg₀, Nat.card_units, Nat.card_eq_fintype_card]
  have hg1 : IsPrimitiveRoot (ι g₀) (Fintype.card F - 1) := by
    have h3 : IsPrimitiveRoot (g₀ : F) (Fintype.card F - 1) := by
      rw [← hord]; exact IsPrimitiveRoot.coe_units_iff.mpr (IsPrimitiveRoot.orderOf g₀)
    exact h3.map_of_injective ι.injective
  obtain ⟨i, -, hco, hi⟩ := hg1.isPrimitiveRoot_iff.mp hr
  refine ⟨ι, g₀ ^ i, fun x => ?_, by rw [Units.val_pow_eq_pow_val, map_pow, hi]⟩
  obtain ⟨m, hm⟩ := exists_pow_eq_self_of_coprime (hord ▸ hco)
  have h4 : g₀ ∈ Subgroup.zpowers (g₀ ^ i) := ⟨m, by rw [← hm]; simp [hm]⟩
  exact (Subgroup.zpowers_le.mpr h4) (hg₀ x)

end

universe u

/-- A domain embeds in a field. -/
theorem exists_field_embedding (D : Type u) [CommRing D] [IsDomain D] :
    ∃ (K : Type u) (_ : Field K) (j : D →+* K), Function.Injective j :=
  ⟨FractionRing D, inferInstance, algebraMap D _, IsFractionRing.injective D _⟩

/-- **Existence of a prime with prescribed Teichmüller character.** Let `ζ` be a primitive
`(q-1)`-th root of unity of a domain `D` of characteristic `0`, and `g` a generator of `Fˣ`. The ring
of algebraic integers of `D` embeds in a local domain `O` whose residue field contains `F`, with `g`
equal to the residue of `ζ`. -/
theorem exists_localDomain {D : Type u} [CommRing D] [IsDomain D] [CharZero D]
    {ζ : integralClosure ℤ D} (hζ : IsPrimitiveRoot ζ (Fintype.card F - 1))
    {g : Fˣ} (hg : ∀ x, x ∈ Subgroup.zpowers g) :
    ∃ (O : Type u) (_ : CommRing O) (_ : IsDomain O) (_ : IsLocalRing O)
      (i : integralClosure ℤ D →+* O) (ι : F →+* ResidueField O),
      Function.Injective i ∧ ι g = residue O (i ζ) := by
  obtain ⟨_, rfl⟩ := exists_field F
  obtain ⟨K, _, jD, hjD⟩ := exists_field_embedding D
  haveI : CharZero K := charZero_of_injective_ringHom hjD
  let j₀ : integralClosure ℤ D →+* K := jD.comp (integralClosure ℤ D).subtype
  have hj₀ : Function.Injective j₀ := hjD.comp Subtype.val_injective
  have hζK : IsPrimitiveRoot (j₀ ζ) (Fintype.card F - 1) := hζ.map_of_injective hj₀
  obtain ⟨B, hmem, ι, hι⟩ : ∃ (B : ValuationSubring K) (h : j₀ ζ ∈ B) (ι : F →+* ResidueField B),
      ι g = residue B ⟨j₀ ζ, h⟩ := by
    generalize j₀ ζ = ζ at hζK
    clear hj₀
    have h1q := Fintype.one_lt_card (α := F)
    have hpos : 0 < Fintype.card F - 1 := by omega
    have hint : IsIntegral ℤ ζ := hζK.isIntegral hpos
    have hord : IsPrimitiveRoot (g : F) (Fintype.card F - 1) := by
      have h2 : orderOf g = Fintype.card F - 1 := by
        rw [orderOf_eq_card_of_forall_mem_zpowers hg, Nat.card_units, Nat.card_eq_fintype_card]
      rw [← h2]; exact IsPrimitiveRoot.coe_units_iff.mpr (IsPrimitiveRoot.orderOf g)
    let A := Algebra.adjoin ℤ ({ζ} : Set K)
    let ζA : A := ⟨ζ, Algebra.self_mem_adjoin_singleton ℤ ζ⟩
    let e := minpoly.equivAdjoin hint
    have heval : (minpoly ℤ ζ).eval₂ (Int.castRingHom F) (g : F) = 0 := by
      rw [← Polynomial.cyclotomic_eq_minpoly hζK hpos, Polynomial.eval₂_eq_eval_map,
        Polynomial.map_cyclotomic]
      exact hord.isRoot_cyclotomic hpos
    let φ : A →+* F := (AdjoinRoot.lift (Int.castRingHom F) (g : F) heval).comp (e.symm : A →+* _)
    have hφ : φ ζA = g := by
      have h2 : e.symm ζA = AdjoinRoot.root _ := by
        rw [AlgEquiv.symm_apply_eq]
        exact Subtype.ext (by simp [e, ζA])
      change AdjoinRoot.lift _ _ heval (e.symm ζA) = _
      rw [h2, AdjoinRoot.lift_root]
    have hsurj : Function.Surjective φ := fun x => by
      by_cases hx : x = 0
      · exact ⟨0, by rw [map_zero, hx]⟩
      · obtain ⟨n, hn⟩ := (isOfFinOrder_of_finite g).mem_powers_iff_mem_zpowers.mpr (hg (Units.mk0 x hx))
        refine ⟨ζA ^ n, ?_⟩
        rw [map_pow, hφ]
        exact congrArg Units.val hn
    haveI : (RingHom.ker φ).IsPrime := RingHom.ker_isPrime φ
    let P := RingHom.ker φ
    let f : Localization.AtPrime P →+* K :=
      IsLocalization.lift (M := P.primeCompl) (g := (algebraMap A K)) fun y => by
        rw [isUnit_iff_ne_zero, Ne, FaithfulSMul.algebraMap_eq_zero_iff]
        rintro h; exact y.2 (h ▸ P.zero_mem)
    have hf : ∀ a : A, f (algebraMap A _ a) = (a : K) := fun a => IsLocalization.lift_eq _ a
    obtain ⟨B, hB, hloc⟩ := IsLocalRing.exists_factor_valuationRing f
    let j : A →+* B := (f.codRestrict B.toSubring hB).comp (algebraMap A _)
    have hker : RingHom.ker φ ≤ RingHom.ker ((residue B).comp j) := fun a ha => by
      rw [RingHom.mem_ker, RingHom.comp_apply]
      by_contra hcon
      have h2 := (residue_ne_zero_iff_isUnit _).mp hcon
      have h3 := hloc.map_nonunit _ h2
      exact (IsLocalization.AtPrime.isUnit_to_map_iff (Localization.AtPrime P) P a).mp h3 ha
    have hmem : ζ ∈ B := by
      have h := hB (algebraMap A _ ζA)
      rw [hf] at h; exact h
    refine ⟨B, hmem, φ.liftOfSurjective hsurj ⟨_, hker⟩, ?_⟩
    rw [← hφ]
    refine (RingHom.liftOfRightInverse_comp_apply φ _ _ _ ζA).trans ?_
    exact congrArg (residue B) (Subtype.ext (hf ζA))
  -- algebraic integers lie in the valuation subring
  have hint : ∀ x, j₀ x ∈ B := fun x => by
    have h1 : IsIntegral ℤ (j₀ x) := (x.2.map jD.toIntAlgHom : IsIntegral ℤ (jD x))
    have h2 : IsIntegral B (j₀ x) := h1.tower_top
    obtain ⟨y, hy⟩ := IsIntegrallyClosed.isIntegral_iff.mp h2
    rw [← hy]; exact y.2
  exact ⟨B, inferInstance, inferInstance, inferInstance, j₀.codRestrict B.toSubring hint, ι,
    fun x y h => hj₀ (congrArg Subtype.val h), hι⟩

end Residue
end Stickelberger
