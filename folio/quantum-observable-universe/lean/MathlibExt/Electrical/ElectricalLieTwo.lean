import MathlibExt.Electrical.ElectricalLieTheorem
import Mathlib.RingTheory.Ideal.Quotient.Basic
import Mathlib.Tactic.FinCases

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Theorem 3.1 of Lam–Pylyavskyy needs `2` to be invertible

The electrical Lie algebra on `2n` generators over a commutative ring `k` is isomorphic to
`sp_{2n}(k)` exactly when `n ≤ 1` or `2` is invertible in `k`
(`ElectricalLie.nonempty_equiv_symplectic_iff`).

If `2` is not invertible, then `S = k/2k` is not zero, and there is a Lie algebra of rank `7` over
`S` (`TwoLie S`) with three elements that satisfy the relations of the electrical Lie algebra but
not the relation `IsMiddle` on three consecutive generators, which holds in `sp_{2n}`.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Theorem 3.1. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical

/-- The free module of rank `7`, with basis `a, b, c, [a,b], [b,c], [a,[b,c]], [b,[a,[b,c]]]`. -/
def TwoLie (S : Type*) : Type _ := Fin 7 → S

namespace TwoLie

variable {S : Type*} [CommRing S]

instance : AddCommGroup (TwoLie S) := inferInstanceAs (AddCommGroup (Fin 7 → S))

instance {k : Type*} [CommRing k] [Algebra k S] : Module k (TwoLie S) :=
  inferInstanceAs (Module k (Fin 7 → S))

/-- The coordinates of the bracket. -/
def br (u v : TwoLie S) : TwoLie S :=
  ![0, 0, 0, u 0 * v 1 - u 1 * v 0, u 1 * v 2 - u 2 * v 1,
    u 0 * v 4 - u 4 * v 0 + (u 3 * v 2 - u 2 * v 3),
    u 1 * v 5 - u 5 * v 1 + (u 3 * v 4 - u 4 * v 3)]

omit [CommRing S] in
theorem ext {u v : TwoLie S} (h : ∀ i, u i = v i) : u = v := funext h

theorem add_apply (u v : TwoLie S) (i : Fin 7) : (u + v) i = u i + v i := rfl

theorem zero_apply (i : Fin 7) : (0 : TwoLie S) i = 0 := rfl

theorem smul_apply {k : Type*} [CommRing k] [Algebra k S] (c : k) (u : TwoLie S) (i : Fin 7) :
    (c • u) i = c • u i := rfl

/-- The Lie ring structure, in characteristic two. -/
instance [h2 : Fact ((2 : S) = 0)] : LieRing (TwoLie S) where
  bracket := br
  add_lie u v w := by
    refine ext fun i => ?_
    fin_cases i <;> simp [br, add_apply] <;> ring
  lie_add u v w := by
    refine ext fun i => ?_
    fin_cases i <;> simp [br, add_apply] <;> ring
  lie_self u := by
    refine ext fun i => ?_
    fin_cases i <;> simp [br, zero_apply] <;> ring
  leibniz_lie u v w := by
    refine ext fun i => ?_
    have := h2.out
    fin_cases i <;> simp [br, add_apply]
    · ring
    · linear_combination (-u 0 * v 1 * w 4 + u 0 * v 4 * w 1 + u 1 * v 0 * w 4 - u 1 * v 4 * w 0
        - u 4 * v 0 * w 1 + u 4 * v 1 * w 0) * this

theorem lie_def [Fact ((2 : S) = 0)] (u v : TwoLie S) : ⁅u, v⁆ = br u v := rfl

instance [Fact ((2 : S) = 0)] {k : Type*} [CommRing k] [Algebra k S] : LieAlgebra k (TwoLie S) where
  lie_smul c u v := by
    refine ext fun i => ?_
    fin_cases i <;> simp [lie_def, br, smul_apply, smul_sub, smul_add]

variable (S) in
/-- The images of the generators: `a, b, c, 0, 0, …`. -/
def gen (i : ℕ) : TwoLie S := fun l => if (l : ℕ) = i ∧ i < 3 then 1 else 0

theorem gen_of_le {i : ℕ} (hi : 3 ≤ i) : gen S i = 0 :=
  ext fun l => by simp [gen, zero_apply, Nat.not_lt.mpr hi]

variable [h2 : Fact ((2 : S) = 0)]

omit h2 in
theorem zsmul_two_eq_zero (h2 : (2 : S) = 0) (u : TwoLie S) : (-2 : ℤ) • u = 0 := by
  refine ext fun i => ?_
  have h : ((-2 : ℤ) • u) i = -(2 * u i) := by
    change (-2 : ℤ) • (u i) = _
    simp
  rw [h, h2, zero_mul, neg_zero, zero_apply]

variable (S) in
theorem isElectrical_gen (m : ℕ) : IsElectrical (fun i : Fin m => gen S i) where
  far i j hij := by
    generalize (i : ℕ) = i at *
    generalize (j : ℕ) = j at *
    by_cases hi : i < 3
    · by_cases hj : j < 3
      · refine ext fun l => ?_
        interval_cases i <;> interval_cases j <;> first | omega |
          (fin_cases l <;> simp [lie_def, br, gen, zero_apply])
      · rw [gen_of_le (Nat.not_lt.mp hj), lie_zero]
    · rw [gen_of_le (Nat.not_lt.mp hi), zero_lie]
  near i j hij := by
    rw [zsmul_two_eq_zero h2.out]
    generalize (i : ℕ) = i at *
    generalize (j : ℕ) = j at *
    by_cases hi : i < 3
    · by_cases hj : j < 3
      · refine ext fun l => ?_
        interval_cases i <;> interval_cases j <;> first | omega |
          (fin_cases l <;> simp [lie_def, br, gen, zero_apply])
      · rw [gen_of_le (Nat.not_lt.mp hj), lie_zero, lie_zero]
    · rw [gen_of_le (Nat.not_lt.mp hi), zero_lie]

variable (S) in
/-- The relation on three consecutive generators fails. -/
theorem not_isMiddle_gen [Nontrivial S] {m : ℕ} (hm : 3 ≤ m) :
    ¬ IsMiddle (fun i : Fin m => gen S i) := by
  intro h
  have h1 := congrFun (h ⟨0, by omega⟩ ⟨1, by omega⟩ ⟨2, by omega⟩ rfl rfl) 6
  have h3 : ∀ u v : TwoLie S, (u - v) 6 = u 6 - v 6 := fun _ _ => rfl
  rw [h3] at h1
  simp [lie_def, br, gen] at h1

end TwoLie

namespace ElectricalLie

variable {k : Type*} [CommRing k]

/-- The relation on three consecutive generators holds in the electrical Lie algebra on at least
three generators exactly when `2` is invertible. -/
theorem isMiddle_iff_isUnit_two {m : ℕ} (hm : 3 ≤ m) :
    IsMiddle (gen k : Fin m → ElectricalLie k m) ↔ IsUnit (2 : k) := by
  refine ⟨fun h => ?_, fun h2 => (isElectrical k m).isMiddle h2⟩
  by_contra hu
  have hI : Ideal.span {(2 : k)} ≠ ⊤ := fun h => hu (Ideal.span_singleton_eq_top.mp h)
  haveI : Nontrivial (k ⧸ Ideal.span {(2 : k)}) := Ideal.Quotient.nontrivial_iff.mpr hI
  haveI : Fact ((2 : k ⧸ Ideal.span {(2 : k)}) = 0) :=
    ⟨(Ideal.Quotient.eq_zero_iff_mem (a := (2 : k))).mpr (Ideal.mem_span_singleton_self 2)⟩
  let f := lift (R := k) (TwoLie.isElectrical_gen (k ⧸ Ideal.span {(2 : k)}) m)
  refine TwoLie.not_isMiddle_gen (k ⧸ Ideal.span {(2 : k)}) hm fun i j l hij hjl => ?_
  have h1 := congrArg f (h i j l hij hjl)
  simpa only [LieHom.map_lie, map_sub, f, lift_gen] using h1

/-- **Lam–Pylyavskyy, Theorem 3.1, with the exact condition on the base ring.** The electrical Lie
algebra on `2n` generators is isomorphic to `sp_{2n}` exactly when `n ≤ 1` or `2` is invertible. The
paper has the real numbers.
Ref: [lam-pylyavskyy2015] Theorem 3.1. Cited result: arxiv-1103.3475v3#theorem:3.1 -/
theorem nonempty_equiv_symplectic_iff (n : ℕ) :
    Nonempty (ElectricalLie k (2 * n) ≃ₗ⁅k⁆ Symplectic k n) ↔ n ≤ 1 ∨ IsUnit (2 : k) := by
  constructor
  · rintro ⟨ψ⟩
    rcases Nat.lt_or_ge 1 n with hn | hn
    · right
      rw [← isMiddle_iff_isUnit_two (m := 2 * n) (by omega), ← toInt_injective_iff]
      let E := (ElectricalLieInt.equivSymplectic (k := k) n).trans ψ.symm
      haveI : Module.Finite k (ElectricalLieInt k (2 * n)) :=
        .of_basis (ElectricalLieInt.basis k (2 * n))
      have hs : Function.Surjective ((toInt k (2 * n)).comp E.toLieHom :
          ElectricalLieInt k (2 * n) →ₗ[k] ElectricalLieInt k (2 * n)) :=
        (toInt_surjective k (2 * n)).comp E.surjective
      have hi := OrzechProperty.injective_of_surjective_endomorphism _ hs
      intro a b hab
      obtain ⟨a, rfl⟩ := E.surjective a
      obtain ⟨b, rfl⟩ := E.surjective b
      exact congrArg E (hi hab)
    · exact .inl hn
  · rintro (hn | h2)
    · have h : IsMiddle (gen k : Fin (2 * n) → ElectricalLie k (2 * n)) :=
        fun i j l hij hjl => by have := l.2; omega
      exact ⟨(LieEquiv.ofBijective (toInt k (2 * n))
        ⟨toInt_injective_iff.mpr h, toInt_surjective k _⟩).trans
          (ElectricalLieInt.equivSymplectic n)⟩
    · exact ⟨equivSymplectic h2 n⟩

end ElectricalLie

end MathlibExt.Electrical
