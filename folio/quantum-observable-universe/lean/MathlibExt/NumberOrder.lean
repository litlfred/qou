import Mathlib.LinearAlgebra.FreeModule.IdealQuotient
import Mathlib.RingTheory.Localization.Integral
import MathlibExt.DedekindStability

/-!
# Domains that are finite over the integers

`IsNumberOrder R`: the commutative ring `R` is a domain of characteristic zero, finite as a
`ℤ`-module. These are the orders of number fields: the ring of integers is the largest, and `ℤ[√-3]`
is one that is not integrally closed.

* `IsNumberOrder.stableRange_two`: `R` has stable range `2`.
* `IsNumberOrder.exists_nat_mul_mem`: a ring `S`, finite over `ℤ`, in a ring of fractions `K` of `R` has
  `n S ⊆ R` for some integer `n ≠ 0`.
-/

/-- `R` is a domain of characteristic zero, finite over `ℤ`: an order of a number field. -/
class IsNumberOrder (R : Type*) [CommRing R] : Prop where
  isDomain : IsDomain R
  charZero : CharZero R
  finite : Module.Finite ℤ R

namespace IsNumberOrder

attribute [instance] isDomain charZero finite

instance (priority := 100) of_isDomain (R : Type*) [CommRing R] [IsDomain R] [CharZero R]
    [Module.Finite ℤ R] : IsNumberOrder R := ⟨inferInstance, inferInstance, inferInstance⟩

variable (R : Type*) [CommRing R] [IsNumberOrder R]

/-- Equality in `R` is decided on the coordinates in a basis over `ℤ`. -/
noncomputable def decidableEq : DecidableEq R :=
  let _ : DecidableEq (Module.Free.ChooseBasisIndex ℤ R →₀ ℤ) := inferInstance
  (Module.Free.chooseBasis ℤ R).repr.toEquiv.decidableEq

/-- Orders have stable range `2`. -/
theorem stableRange_two : StableRange 2 R := by
  refine stableRange_two_of_finite_maximal R fun a ha => ?_
  have hfin : Finite (R ⧸ Ideal.span {a}) :=
    Ideal.finiteQuotientOfFreeOfNeBot _ (by simpa using ha)
  have hsub : Finite (Ideal (R ⧸ Ideal.span {a})) := Finite.of_injective _ SetLike.coe_injective
  refine (Set.finite_range fun J : Ideal (R ⧸ Ideal.span {a}) =>
    J.comap (Ideal.Quotient.mk _)).subset fun P hP => ⟨P.map (Ideal.Quotient.mk _), ?_⟩
  refine (Ideal.comap_map_of_surjective _ Ideal.Quotient.mk_surjective P).trans ?_
  refine sup_eq_left.2 fun x hx => ?_
  have hx' : x ∈ Ideal.span {a} := Ideal.Quotient.eq_zero_iff_mem.1 hx
  exact (Ideal.span_singleton_le_iff_mem _).2 hP.2 hx'

variable {R}

/-- Every nonzero element of `R` divides a nonzero integer. -/
theorem exists_dvd_nat {a : R} (ha : a ≠ 0) : ∃ n : ℕ, n ≠ 0 ∧ a ∣ (n : R) := by
  have hfin : Finite (R ⧸ Ideal.span {a}) :=
    Ideal.finiteQuotientOfFreeOfNeBot _ (by simpa using ha)
  refine ⟨Nat.card (R ⧸ Ideal.span {a}), Nat.card_pos.ne', Ideal.mem_span_singleton.1 ?_⟩
  refine Ideal.Quotient.eq_zero_iff_mem.1 ?_
  rw [map_natCast, ← nsmul_one, card_nsmul_eq_zero']

variable {S K : Type*} [CommRing S] [CommRing K] [Algebra R K] [Algebra S K] [IsFractionRing R K]

omit [CommRing S] [Algebra S K] in
variable (R) in
/-- Every element of a ring of fractions of `R` has a nonzero integral multiple in `R`. -/
theorem exists_nsmul_eq (x : K) : ∃ n : ℕ, n ≠ 0 ∧ ∃ r : R, n • x = algebraMap R K r := by
  obtain ⟨⟨a, b⟩, h⟩ := IsLocalization.surj (nonZeroDivisors R) x
  obtain ⟨n, hn, c, hc⟩ := exists_dvd_nat (nonZeroDivisors.ne_zero b.2)
  refine ⟨n, hn, a * c, ?_⟩
  rw [nsmul_eq_mul, ← map_natCast (algebraMap R K), hc, map_mul, map_mul, ← h]
  ring

/-- A ring `S`, finite over `ℤ`, in a ring of fractions of `R` has `n S ⊆ R` for an integer `n ≠ 0`. -/
theorem exists_nat_mul_mem [Module.Finite ℤ S] : ∃ n : ℕ, n ≠ 0 ∧ ∀ s : S, ∃ r : R,
    n • algebraMap S K s = algebraMap R K r := by
  obtain ⟨T, hT⟩ := (Module.Finite.fg_top : (⊤ : Submodule ℤ S).FG)
  choose n hn hr using exists_nsmul_eq (K := K) R
  refine ⟨∏ t ∈ T, n (algebraMap S K t), Finset.prod_ne_zero_iff.2 fun _ _ => hn _, fun s => ?_⟩
  have hs : s ∈ Submodule.span ℤ (T : Set S) := hT ▸ Submodule.mem_top
  induction hs using Submodule.span_induction with
  | mem t ht =>
    obtain ⟨r, h⟩ := hr (algebraMap S K t)
    obtain ⟨m, hm⟩ := Finset.dvd_prod_of_mem (fun t => n (algebraMap S K t)) ht
    exact ⟨m • r, by rw [hm, mul_comm, mul_nsmul', h, map_nsmul]⟩
  | zero => exact ⟨0, by simp⟩
  | add x y _ _ hx hy =>
    obtain ⟨a, ha⟩ := hx
    obtain ⟨b, hb⟩ := hy
    exact ⟨a + b, by rw [map_add, nsmul_add, ha, hb, map_add]⟩
  | smul z x _ hx =>
    obtain ⟨a, ha⟩ := hx
    exact ⟨z • a, by rw [map_zsmul, smul_comm, ha, map_zsmul]⟩

end IsNumberOrder
