/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.MixedInvariants.Basic
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Which mixed tensor powers have an invariant

Let `R` be a nonzero commutative ring and `N` the number of elements of `ι`. There is a nonzero invariant form in `a` vectors and `b`
covectors of `R^ι` if and only if `a ≡ b` modulo `N` (`exists_invariant_iff`).

**Proof.** If `a ≡ b`, a product of pairings and determinants has a coefficient equal to one. Conversely let `ζ` be the generator of
the group algebra `S` of `ℤ/N` over `R`. The scalar `ζ` has determinant `ζ^N = 1` on `S^ι`, so an invariant form with coefficients `t`
satisfies `ζ^a t = ζ^b t` in `S`. The powers of `ζ` are a basis of `S`, so `t = 0` unless `a ≡ b`.
-/

set_option autoImplicit false

namespace MathlibExt.MixedInvariants

universe u

variable {R : Type u} [CommRing R] {ι : Type} [Fintype ι] [DecidableEq ι]
variable {α β : Type} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]

/-- There is an invariant form with a coefficient equal to one. -/
def HasUnitInvariant (R : Type u) [CommRing R] (ι : Type) [Fintype ι] [DecidableEq ι] (a b : ℕ) : Prop :=
  ∃ t : Coeff R ι (Fin a) (Fin b), Invariant t ∧ ∃ i j, t i j = 1

theorem hasUnitInvariant_of {t : Coeff R ι α β} (h : Invariant t) {i : α → ι} {j : β → ι} (hij : t i j = 1) :
    HasUnitInvariant R ι (Fintype.card α) (Fintype.card β) := by
  refine ⟨rename (Fintype.equivFin α) (Fintype.equivFin β) t, h.rename _ _, i ∘ (Fintype.equivFin α).symm,
    j ∘ (Fintype.equivFin β).symm, ?_⟩
  simpa [rename, Function.comp_assoc] using hij

theorem HasUnitInvariant.add {a b a' b' : ℕ} (h : HasUnitInvariant R ι a b) (h' : HasUnitInvariant R ι a' b') :
    HasUnitInvariant R ι (a + a') (b + b') := by
  obtain ⟨t, ht, i, j, hij⟩ := h
  obtain ⟨t', ht', i', j', hij'⟩ := h'
  have := hasUnitInvariant_of (ht.mul ht') (i := Sum.elim i i') (j := Sum.elim j j') (by simp [mul, hij, hij'])
  simpa using this

theorem hasUnitInvariant_zero : HasUnitInvariant R ι 0 0 :=
  ⟨fun _ _ => 1, fun S _ _ g _ v φ => by simp [value], Fin.elim0, Fin.elim0, rfl⟩

theorem hasUnitInvariant_pairing [Nonempty ι] : HasUnitInvariant R ι 1 1 := by
  obtain ⟨x⟩ := ‹Nonempty ι›
  simpa using hasUnitInvariant_of (invariant_pairing (R := R) (ι := ι)) (i := fun _ => x) (j := fun _ => x) (by simp [pairing])

theorem hasUnitInvariant_vol : HasUnitInvariant R ι (Fintype.card ι) 0 := by
  simpa using hasUnitInvariant_of (invariant_vol (R := R) (ι := ι)) (i := id) (j := Empty.elim) sgn_id

theorem hasUnitInvariant_covol : HasUnitInvariant R ι 0 (Fintype.card ι) := by
  simpa using hasUnitInvariant_of (invariant_covol (R := R) (ι := ι)) (i := Empty.elim) (j := id) sgn_id

theorem HasUnitInvariant.nsmul {a b : ℕ} (h : HasUnitInvariant R ι a b) (n : ℕ) : HasUnitInvariant R ι (n * a) (n * b) := by
  induction n with
  | zero => simpa using hasUnitInvariant_zero
  | succ n ih => rw [Nat.succ_mul, Nat.succ_mul]; exact ih.add h

/-- `m` pairings, `n` determinants of vectors and `n'` determinants of covectors. -/
theorem hasUnitInvariant_composite [Nonempty ι] (m n n' : ℕ) :
    HasUnitInvariant R ι (m + n * Fintype.card ι) (m + n' * Fintype.card ι) := by
  simpa using ((hasUnitInvariant_pairing.nsmul m).add (hasUnitInvariant_vol.nsmul n)).add (hasUnitInvariant_covol.nsmul n')

theorem value_smul (S : Type u) [CommRing S] [Algebra R S] (t : Coeff R ι α β) (z w : S) (v : α → ι → S)
    (φ : β → (ι → S) →ₗ[S] S) :
    value S t (fun k => z • v k) (fun l => w • φ l) = z ^ Fintype.card α * w ^ Fintype.card β * value S t v φ := by
  unfold value
  simp only [Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  simp only [Pi.smul_apply, LinearMap.smul_apply, smul_eq_mul, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ]
  ring

theorem value_basis (S : Type u) [CommRing S] [Algebra R S] (t : Coeff R ι α β) (i : α → ι) (j : β → ι) :
    value S t (fun k => Pi.single (i k) 1) (fun l => LinearMap.proj (j l)) = algebraMap R S (t i j) := by
  unfold value
  rw [Finset.sum_eq_single i, Finset.sum_eq_single j]
  · simp
  · intro j' _ h
    obtain ⟨l, hl⟩ := Function.ne_iff.1 h
    rw [Finset.prod_eq_zero (i := l) (Finset.mem_univ _) (by simp [Pi.single_apply, Ne.symm hl]), mul_zero, mul_zero]
  · simp
  · intro i' _ h
    obtain ⟨k, hk⟩ := Function.ne_iff.1 h
    refine Finset.sum_eq_zero fun j' _ => ?_
    rw [Finset.prod_eq_zero (i := k) (Finset.mem_univ _) (by simp [Pi.single_apply, hk]), zero_mul, mul_zero]
  · simp

/-- **A scalar decides.** Let `z` be a scalar with inverse `w` in an `R`-algebra `S`. If the value of a form does not change under
the automorphism `z`, then `z ^ a * t = z ^ b * t` for each coefficient `t`. -/
theorem scalar_coeff (S : Type u) [CommRing S] [Algebra R S] (t : Coeff R ι α β) {z w : S} (hzw : z * w = 1)
    (h : ∀ v φ, value S t (fun k => z • v k) (fun l => w • φ l) = value S t v φ) (i : α → ι) (j : β → ι) :
    z ^ Fintype.card α * algebraMap R S (t i j) = z ^ Fintype.card β * algebraMap R S (t i j) := by
  have h1 := h (fun k => Pi.single (i k) 1) fun l => LinearMap.proj (j l)
  rw [value_smul, value_basis] at h1
  have h2 : z ^ Fintype.card β * w ^ Fintype.card β = 1 := by rw [← mul_pow, hzw, one_pow]
  linear_combination (z ^ Fintype.card β) * h1 - (z ^ Fintype.card α * algebraMap R S (t i j)) * h2

/-- The scalar `z` as an automorphism. -/
def scalarAut {S : Type u} [CommRing S] (ι : Type) {z w : S} (hzw : z * w = 1) : (ι → S) ≃ₗ[S] (ι → S) :=
  LinearEquiv.ofLinear (z • LinearMap.id) (w • LinearMap.id)
    (LinearMap.ext fun x => by simp [smul_smul, hzw, (mul_comm w z).trans hzw]) (LinearMap.ext fun x => by simp [smul_smul, hzw, (mul_comm w z).trans hzw])

theorem value_scalarAut (S : Type u) [CommRing S] [Algebra R S] (t : Coeff R ι α β) {z w : S} (hzw : z * w = 1) (v : α → ι → S)
    (φ : β → (ι → S) →ₗ[S] S) :
    value S t (fun k => scalarAut ι hzw (v k)) (fun l => φ l ∘ₗ ((scalarAut ι hzw).symm : (ι → S) →ₗ[S] ι → S)) =
      value S t (fun k => z • v k) (fun l => w • φ l) := by
  have h : (fun l => φ l ∘ₗ ((scalarAut ι hzw).symm : (ι → S) →ₗ[S] ι → S)) = fun l => w • φ l :=
    funext fun l => LinearMap.ext fun x => (φ l).map_smul w x
  rw [h]; rfl

theorem det_scalarAut {S : Type u} [CommRing S] {z w : S} (hzw : z * w = 1) :
    LinearMap.det (scalarAut ι hzw : (ι → S) →ₗ[S] ι → S) = z ^ Fintype.card ι := by
  rcases subsingleton_or_nontrivial S with h | h
  · exact Subsingleton.elim _ _
  · change LinearMap.det (z • LinearMap.id) = _
    rw [LinearMap.det_smul, LinearMap.det_id, mul_one, Module.finrank_fintype_fun_eq_card]

/-- The group algebra of `ℤ/N` contains a unit `z` with `z ^ N = 1` whose different powers are independent. -/
theorem exists_cyclic (R : Type u) [CommRing R] (N : ℕ) : ∃ (S : Type u) (_ : CommRing S) (_ : Algebra R S) (z w : S),
    z * w = 1 ∧ z ^ N = 1 ∧ ∀ (a b : ℕ) (x : R), (a : ZMod N) ≠ b → z ^ a * algebraMap R S x = z ^ b * algebraMap R S x → x = 0 := by
  have hp : ∀ n : ℕ, (AddMonoidAlgebra.single 1 1 : AddMonoidAlgebra R (ZMod N)) ^ n = AddMonoidAlgebra.single (n : ZMod N) 1 :=
    fun n => by rw [AddMonoidAlgebra.single_pow, one_pow, nsmul_eq_mul, mul_one]
  refine ⟨AddMonoidAlgebra R (ZMod N), inferInstance, inferInstance, AddMonoidAlgebra.single 1 1, AddMonoidAlgebra.single (-1) 1,
    ?_, ?_, fun a b x hab h => ?_⟩
  · rw [AddMonoidAlgebra.single_mul_single, add_neg_cancel, mul_one]; rfl
  · rw [hp, ZMod.natCast_self]; rfl
  · have e : ∀ n : ℕ, (AddMonoidAlgebra.single 1 1 : AddMonoidAlgebra R (ZMod N)) ^ n * algebraMap R _ x =
        AddMonoidAlgebra.single (n : ZMod N) x := fun n => by
      rw [hp, AddMonoidAlgebra.coe_algebraMap, Function.comp_apply, Algebra.algebraMap_self, RingHom.id_apply,
        AddMonoidAlgebra.single_mul_single, add_zero, one_mul]
    rw [e, e] at h
    rcases AddMonoidAlgebra.single_inj.1 h with h1 | h1
    · exact absurd h1.1 hab
    · exact h1.1

/-- **An invariant form vanishes** unless the numbers of vectors and covectors agree modulo the rank. -/
theorem eq_zero_of_invariant {t : Coeff R ι α β} (h : Invariant t)
    (hab : (Fintype.card α : ZMod (Fintype.card ι)) ≠ Fintype.card β) : t = 0 := by
  obtain ⟨S, _, _, z, w, hzw, hz, hS⟩ := exists_cyclic R (Fintype.card ι)
  refine funext fun i => funext fun j => hS _ _ _ hab (scalar_coeff S t hzw (fun v φ => ?_) i j)
  rw [← value_scalarAut S t hzw]
  exact h S (scalarAut ι hzw) (by rw [det_scalarAut, hz]) v φ

/-- **The singlet criterion.** Over a nonzero commutative ring, `a` vectors and `b` covectors of a free module of rank `N ≥ 1` have a
nonzero invariant form if and only if `a ≡ b` modulo `N`. -/
theorem exists_invariant_iff [Nontrivial R] [Nonempty ι] (a b : ℕ) :
    (∃ t : Coeff R ι (Fin a) (Fin b), Invariant t ∧ t ≠ 0) ↔ (a : ZMod (Fintype.card ι)) = b := by
  constructor
  · rintro ⟨t, h, h0⟩
    by_contra hab
    exact h0 (eq_zero_of_invariant h (by simpa using hab))
  · intro hab
    have key : ∃ m n n', a = m + n * Fintype.card ι ∧ b = m + n' * Fintype.card ι := by
      have h := (ZMod.natCast_eq_natCast_iff a b _).1 hab
      rcases le_total a b with hl | hl
      · obtain ⟨k, hk⟩ := (Nat.modEq_iff_dvd' hl).1 h
        exact ⟨a, 0, k, by simp, by rw [mul_comm k]; omega⟩
      · obtain ⟨k, hk⟩ := (Nat.modEq_iff_dvd' hl).1 h.symm
        exact ⟨b, k, 0, by rw [mul_comm k]; omega, by simp⟩
    obtain ⟨m, n, n', rfl, rfl⟩ := key
    obtain ⟨t, ht, i, j, hij⟩ := hasUnitInvariant_composite (R := R) (ι := ι) m n n'
    exact ⟨t, ht, fun h0 => one_ne_zero (hij.symm.trans (congrFun (congrFun h0 i) j))⟩

/-- **The criterion for a group.** Let `G` be a set of automorphisms of `R^ι` with determinant one that contains a scalar `z`, and let
`z ^ a - z ^ b` not be a zero divisor unless `a ≡ b` modulo the rank. Then the same criterion holds for the forms that are invariant
under `G`. For the complex numbers this applies to the special unitary group. -/
theorem exists_invariant_iff_of_scalar [Nontrivial R] [Nonempty ι] {G : Set ((ι → R) ≃ₗ[R] (ι → R))}
    (hG : ∀ g ∈ G, LinearMap.det (g : (ι → R) →ₗ[R] ι → R) = 1) {z w : R} (hzw : z * w = 1) (hz : scalarAut ι hzw ∈ G) (a b : ℕ)
    (hr : (a : ZMod (Fintype.card ι)) ≠ b → ∀ x : R, (z ^ a - z ^ b) * x = 0 → x = 0) :
    (∃ t : Coeff R ι (Fin a) (Fin b), t ≠ 0 ∧ ∀ g ∈ G, ∀ v φ,
        value R t (fun k => g (v k)) (fun l => φ l ∘ₗ (g.symm : (ι → R) →ₗ[R] ι → R)) = value R t v φ) ↔
      (a : ZMod (Fintype.card ι)) = b := by
  constructor
  · rintro ⟨t, h0, h⟩
    by_contra hab
    refine h0 (funext fun i => funext fun j => hr hab _ ?_)
    have h1 := scalar_coeff R t hzw (fun v φ => (value_scalarAut R t hzw v φ).symm.trans (h _ hz v φ)) i j
    simp only [Fintype.card_fin, Algebra.algebraMap_self, RingHom.id_apply] at h1
    linear_combination h1
  · intro hab
    obtain ⟨t, ht, h0⟩ := (exists_invariant_iff (R := R) (ι := ι) a b).2 hab
    exact ⟨t, h0, fun g hg => ht R g (hG g hg)⟩

end MathlibExt.MixedInvariants
