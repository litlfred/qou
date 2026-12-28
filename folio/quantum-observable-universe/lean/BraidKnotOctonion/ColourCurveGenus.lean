import QOU.MathlibExt.RiemannHurwitz.BringOrbitsAndQuotients
import QOU.MathlibExt.RiemannHurwitz.QuotientByGroup
import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed

/-!
# The colour curve is a quotient of Bring's curve, and has genus one

Let `E` be the function field of Bring's curve, with homogeneous coordinates `z₀, …, z₄`, and let `a, b, c` be the
colour indices `2, 3, 4` in some order. The colour curve of `a` has the function field
`k(z₀ / z₁, z_a / z₁)`.

`colour_field`: this field is the field of functions that are invariant under the exchange of `z_b` and `z_c`, and it
has genus one.

Proof. The exchange fixes `z₀, z₁` and `z_a`, so the colour field is contained in the invariant field, over which `E`
has degree two. The sum and the product of `z_b / z₁` and `z_c / z₁` lie in the colour field, by the first two
equations of Bring's curve, so `E` has degree at most two over the colour field as well. So the two are equal. The
genus of the quotient by a transposition is one, by Riemann–Hurwitz with the six fixed points
(`IsBring.orbits_and_quotients`).
-/

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000

open Polynomial Equiv RiemannRoch MulAction IntermediateField

namespace QOU.BraidKnotOctonion.ColourCurveGenus

universe u v

section field

variable {k : Type u} [CommRing k] {E : Type v} [CommRing E]

/-- `K` has genus `g`, for some choice of a coordinate of `K`. -/
def HasGenus (hk : IsField k) (K : Type v) [CommRing K] (hK : IsField K) [Algebra k K] (g : ℕ) : Prop :=
  letI := hk.toField
  letI := hK.toField
  ∃ (_ : Algebra k[X] K) (_ : Algebra (RatFunc k) K) (_ : IsScalarTower k[X] (RatFunc k) K)
    (_ : IsScalarTower k k[X] K) (_ : IsScalarTower k (RatFunc k) K) (_ : FiniteDimensional (RatFunc k) K)
    (_ : Algebra.IsSeparable (RatFunc k) K), genus k K = g

/-- The genus of the field of invariants is the genus of the quotient curve. -/
theorem hasGenus_of_quotient [hc : CharZero k] (hk : IsField k) (hroot : ∀ p : k[X], p.degree ≠ 0 → ∃ x, p.IsRoot x)
    (hE : IsField E) [Algebra k E] :
    letI := hk.toField
    letI := hE.toField
    ∀ {z : Fin 5 → E}, IsBring k z → ∀ (H : Subgroup (E ≃ₐ[k] E)) (K : IntermediateField k E) (g : ℕ),
      (∀ f, f ∈ K ↔ ∀ σ ∈ H, σ f = f) → IsQuotientGenus k H 4 g →
        HasGenus hk K (Field.toIsField K) g := by
  letI := hk.toField
  letI := hE.toField
  haveI : CharZero k := hc
  haveI : IsAlgClosed k := IsAlgClosed.of_exists_root k fun p _ hp => hroot p (degree_pos_of_irreducible hp).ne'
  intro z hz H K g hK hq
  have h2 : (2 : k) ≠ 0 := two_ne_zero
  have h5 : (5 : k) ≠ 0 := by norm_num
  haveI : NeZero ((5 : ℕ) : k) := ⟨by exact_mod_cast h5⟩
  obtain ⟨ζ, hζ⟩ := HasEnoughRootsOfUnity.exists_primitiveRoot k 5
  obtain ⟨⟨h120, -, -⟩, -⟩ := hz.orbits_and_quotients
  haveI : Finite (E ≃ₐ[k] E) := Nat.finite_of_card_ne_zero (by omega)
  obtain ⟨x, t, hm, -⟩ := hz.exists_model hζ h2 h5
  obtain ⟨i1, i2, i3, i4, i5, i6, i7, -, hg, -⟩ := hm.exists_functionField hζ h2 h5
  obtain ⟨j1, j2, j3, j4, j5, j6, j7, hq', -⟩ := exists_quotient_field (k := k) (E := E) (F := K) H fun f =>
    ⟨fun ⟨x, hx⟩ => (hK f).1 (hx ▸ x.2), fun h => ⟨⟨f, (hK f).2 h⟩, rfl⟩⟩
  rw [hg] at hq'
  exact ⟨j1, j2, j3, j4, j5, j6, j7, hq'.unique hq⟩

/-- The first two equations of Bring's curve, divided by `x₁`: the last colour is determined by the others, and the
colour `b` satisfies a quadratic equation over the first two ratios. -/
theorem quadratic {F : Type*} [CommRing F] (h2 : IsUnit (2 : F)) {x₀ x₁ xa xb xc w : F} (hw : x₁ * w = 1)
    (p1 : x₀ + x₁ + xa + xb + xc = 0) (p2 : x₀ ^ 2 + x₁ ^ 2 + xa ^ 2 + xb ^ 2 + xc ^ 2 = 0) :
    xc * w = -(1 + x₀ * w + xa * w + xb * w) ∧ (xb * w) ^ 2 + (1 + x₀ * w + xa * w) * (xb * w) +
      (1 + (x₀ * w) ^ 2 + (xa * w) ^ 2 + x₀ * w * (xa * w) + x₀ * w + xa * w) = 0 := by
  have q : xc * w = -(1 + x₀ * w + xa * w + xb * w) := by linear_combination w * p1 - hw
  refine ⟨q, h2.mul_right_eq_zero.1 ?_⟩
  linear_combination w ^ 2 * p2 - (x₁ * w + 1) * hw - (xc * w - (1 + x₀ * w + xa * w + xb * w)) * q

/-- **The function field of the colour curve** is the field of invariants of the exchange of the other two colours,
of index two in the function field of Bring's curve, and it has genus one. -/
theorem colour_field [hc : CharZero k] (hk : IsField k) (hroot : ∀ p : k[X], p.degree ≠ 0 → ∃ x, p.IsRoot x)
    (hE : IsField E) [Algebra k E] :
    letI := hk.toField
    letI := hE.toField
    ∀ {z : Fin 5 → E}, IsBring k z → ∀ a b c : Fin 5, ({a, b, c} : Finset (Fin 5)) = {2, 3, 4} →
      ∃ σ : E ≃ₐ[k] E, (∀ i j, σ (z i / z j) = z (swap b c i) / z (swap b c j)) ∧ orderOf σ = 2 ∧
        (∀ f, f ∈ adjoin k {z 0 / z 1, z a / z 1} ↔ σ f = f) ∧
        HasGenus hk (adjoin k {z 0 / z 1, z a / z 1}) (Field.toIsField _) 1 := by
  letI := hk.toField
  letI := hE.toField
  haveI : CharZero k := hc
  haveI : IsAlgClosed k := IsAlgClosed.of_exists_root k fun p _ hp => hroot p (degree_pos_of_irreducible hp).ne'
  intro z hz a b c habc
  obtain ⟨⟨h120, -, -⟩, φ, hφ, hr⟩ := hz.orbits_and_quotients
  haveI : Finite (E ≃ₐ[k] E) := Nat.finite_of_card_ne_zero (by omega)
  have hidx : b ≠ c ∧ swap b c 0 = 0 ∧ swap b c 1 = 1 ∧ swap b c a = a ∧ (swap b c).cycleType = {2} ∧
      (Finset.univ : Finset (Fin 5)) = {0, 1, a, b, c} ∧ a ≠ b ∧ a ≠ c ∧ a ≠ 0 ∧ a ≠ 1 ∧ b ≠ 0 ∧ b ≠ 1 ∧ c ≠ 0 ∧ c ≠ 1 := by
    revert a b c; decide +kernel
  obtain ⟨hbc, s0, s1, sa, hcy, huniv, nab, nac, na0, na1, nb0, nb1, nc0, nc1⟩ := hidx
  set σ := φ (swap b c) with hσ
  set K := adjoin k {z 0 / z 1, z a / z 1} with hKdef
  have hord : orderOf σ = 2 := by rw [hσ, φ.orderOf_eq, ← Perm.lcm_cycleType, hcy, Multiset.lcm_singleton]; rfl
  have hsub : ∀ f ∈ K, σ f = f := fun f hf => by
    have : K ≤ fixedField (Subgroup.zpowers σ) := by
      rw [hKdef, adjoin_le_iff]
      have key : ∀ f, σ f = f → f ∈ fixedField (Subgroup.zpowers σ) := fun f h ⟨τ, hτ⟩ => by
        obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.1 hτ
        exact mem_fixedBy_zpow (α := E) (g := σ) (a := f) h n
      rintro _ (rfl | rfl) <;> refine key _ ?_
      · rw [hσ, hφ, s0, s1]
      · rw [hσ, hφ, sa, s1]
    exact this hf ⟨σ, Subgroup.mem_zpowers σ⟩
  have h1 : z 1 ≠ 0 := fun h0 => hz.e5_ne_zero (by unfold bringE5; rw [h0]; ring)
  have p1 := hz.eqs.e1
  have p2 : ∑ i, z i ^ 2 = 0 := by
    have e : ∑ i, z i ^ 2 = (∑ i, z i) ^ 2 - 2 * bringE2 z := by simp only [Fin.sum_univ_five, bringE2]; ring
    rw [e, p1, hz.eqs.e2]; ring
  have expand : ∀ g : Fin 5 → E, ∑ i, g i = g 0 + g 1 + g a + g b + g c := fun g => by
    rw [huniv]
    rw [Finset.sum_insert, Finset.sum_insert, Finset.sum_insert, Finset.sum_insert, Finset.sum_singleton]
    · ring
    all_goals simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
    · exact hbc
    · exact ⟨nab, nac⟩
    · exact ⟨na1.symm, nb1.symm, nc1.symm⟩
    · exact ⟨zero_ne_one, na0.symm, nb0.symm, nc0.symm⟩
  rw [expand] at p1 p2
  let u : K := ⟨z 0 / z 1, subset_adjoin _ _ (Or.inl rfl)⟩
  let v : K := ⟨z a / z 1, subset_adjoin _ _ (Or.inr rfl)⟩
  set t := z b / z 1 with ht
  obtain ⟨q1, q2⟩ := quadratic (F := E) (by
    have : algebraMap k E 2 ≠ 0 := (_root_.map_ne_zero _).2 two_ne_zero
    rw [map_ofNat] at this
    exact isUnit_iff_ne_zero.2 this) (mul_inv_cancel₀ h1) p1 p2
  simp only [← div_eq_mul_inv] at q1 q2
  let p : K[X] := X ^ 2 + C (1 + u + v) * X + C (1 + u ^ 2 + v ^ 2 + u * v + u + v)
  have hpd : p.natDegree = 2 := by
    show (X ^ 2 + C _ * X + C _ : K[X]).natDegree = 2
    compute_degree!
  have hpm : p.Monic := by
    show (X ^ 2 + C _ * X + C _ : K[X]).Monic
    monicity!
  have hroot' : aeval t p = 0 := by
    show aeval t (X ^ 2 + C _ * X + C _ : K[X]) = 0
    rw [map_add, map_add, map_mul, map_pow, aeval_X, aeval_C, aeval_C]
    exact q2
  have hint : IsIntegral K t := ⟨p, hpm, hroot'⟩
  have htop : adjoin K {t} = ⊤ := by
    rw [eq_top_iff]
    have hz1 : ∀ i, z i / z 1 ∈ adjoin K {t} := by
      have m0 : z 0 / z 1 ∈ adjoin K {t} := (adjoin K {t}).algebraMap_mem u
      have ma : z a / z 1 ∈ adjoin K {t} := (adjoin K {t}).algebraMap_mem v
      have mb : t ∈ adjoin K {t} := mem_adjoin_simple_self K t
      have mc : z c / z 1 ∈ adjoin K {t} := by
        rw [q1]; exact neg_mem (add_mem (add_mem (add_mem (one_mem _) m0) ma) mb)
      intro i
      have hi : i ∈ ({0, 1, a, b, c} : Finset (Fin 5)) := huniv ▸ Finset.mem_univ i
      simp only [Finset.mem_insert, Finset.mem_singleton] at hi
      rcases hi with rfl | rfl | rfl | rfl | rfl
      · exact m0
      · rw [div_self h1]; exact one_mem _
      · exact ma
      · exact mb
      · exact mc
    have hle : (⊤ : IntermediateField k E) ≤ (adjoin K {t}).restrictScalars k := by
      rw [← hz.gen, adjoin_le_iff]
      rintro _ ⟨⟨i, j⟩, rfl⟩
      show z i / z j ∈ adjoin K {t}
      rw [← div_div_div_cancel_right₀ h1 (z i) (z j)]
      exact div_mem (hz1 i) (hz1 j)
    exact fun x _ => hle (mem_top : x ∈ (⊤ : IntermediateField k E))
  have hdeg : Module.finrank K E ≤ 2 := by
    rw [← finrank_top', ← htop, adjoin.finrank hint, ← hpd]
    exact natDegree_le_of_dvd (minpoly.dvd _ _ hroot') hpm.ne_zero
  haveI : FiniteDimensional K E := by
    have := adjoin.finiteDimensional hint
    rw [htop] at this
    exact Module.Finite.equiv (topEquiv (F := K) (E := E)).toLinearEquiv
  have hKL : K ≤ fixedField (Subgroup.zpowers σ) := fun f hf ⟨τ, hτ⟩ => by
    obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.1 hτ
    exact mem_fixedBy_zpow (α := E) (g := σ) (a := f) (hsub f hf) n
  have hL : Module.finrank (fixedField (Subgroup.zpowers σ)) E = 2 := by
    haveI : Fintype (Subgroup.zpowers σ) := Fintype.ofFinite _
    refine (FixedPoints.finrank_eq_card (Subgroup.zpowers σ) E).trans ?_
    rw [← Nat.card_eq_fintype_card, Nat.card_zpowers, hord]
  have heq : K = fixedField (Subgroup.zpowers σ) := eq_of_le_of_finrank_le' hKL (by rw [hL]; exact hdeg)
  have mem : ∀ f, f ∈ K ↔ σ f = f := fun f => ⟨hsub f, fun h => heq ▸ fun ⟨τ, hτ⟩ => by
    obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.1 hτ
    exact mem_fixedBy_zpow (α := E) (g := σ) (a := f) h n⟩
  refine ⟨σ, hφ _, hord, mem, hasGenus_of_quotient hk hroot hE hz (Subgroup.zpowers σ) K 1 (fun f => ?_)
    (hr _ ({2}, 6, 1) (List.mem_cons_self) hcy).2⟩
  rw [mem]
  refine ⟨fun h τ hτ => ?_, fun h => h σ (Subgroup.mem_zpowers σ)⟩
  obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.1 hτ
  exact mem_fixedBy_zpow (α := E) (g := σ) (a := f) h n

end field

end QOU.BraidKnotOctonion.ColourCurveGenus
