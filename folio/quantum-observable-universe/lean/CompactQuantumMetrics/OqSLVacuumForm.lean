import CompactQuantumMetrics.OqSLCrossingBasis
import Mathlib.Algebra.Polynomial.Laurent

/-!
# The involution that inverts the crossings

`V` is the strand of `O_q(SL_n)` over a commutative ring `R` with a unit `q`, and `θ` a ring endomorphism of `R` with
`θ q = q⁻¹`.

* `bar θ`: the involution on operators on words that applies `θ` to the entries and reverses the order of the alphabet.
* `bar_hook`: it fixes the hooks, that is, each crossing plus `q⁻¹`. So it takes a crossing to its inverse.
* `bar_asym`: it fixes the antisymmetrisers up to a power of `q`.
* `strandRings_fixed`: the combinations of crossings that it fixes contain, for every pair of lattice words of the same content, an
  operator in which this pair leads. `Leading.fixed_coeff`: in such a family the coefficients of a fixed combination are fixed by `θ`.
* `qtr_bar`: the quantum trace of the image is the image of the quantum trace.
* `exists_aeval_of_invert`: a Laurent polynomial over `ℤ` fixed by `T ↦ T⁻¹` is a polynomial in `T + T⁻¹`.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat.WordTower

open Finset Function

variable {n M : ℕ} {R : Type*} [CommRing R] {q : Rˣ}

/-! ### The involution that inverts the crossings -/

/-- The word with every letter replaced by its mirror image in the alphabet. -/
def mir (c : W n M) : W n M := fun k => Fin.rev (c k)

@[simp] theorem mir_mir (c : W n M) : mir (mir c) = c := funext fun _ => Fin.rev_rev _

theorem mir_inj {c d : W n M} : mir c = mir d ↔ c = d := ⟨fun h => by rw [← mir_mir c, h, mir_mir], fun h => by rw [h]⟩

@[simp] theorem mir_con (i : Fin n) (c : W n M) : mir (con i c) = con (Fin.rev i) (mir c) := by
  funext k; exact Fin.cases rfl (fun _ => rfl) k

theorem mir_app {m : ℕ} : ∀ (k : ℕ) (σ : W n k) (J : W n m), mir (app k σ J) = app k (mir σ) (mir J)
  | 0, _, _ => rfl
  | k + 1, σ, J => by
    change mir (con (σ 0) (app k (Fin.tail σ) J)) = con (mir σ 0) (app k (Fin.tail (mir σ)) (mir J))
    rw [mir_con, mir_app k]; rfl

/-- The mirror image as a permutation of the words. -/
def mirEquiv : W n M ≃ W n M := ⟨mir, mir, mir_mir, mir_mir⟩

/-- Apply `θ` to the entries and mirror the alphabet. -/
def bar (θ : R →+* R) : Op R n M →+* Op R n M where
  toFun X := ofKer fun c d => θ (ker X (mir c) (mir d))
  map_one' := ker_ext fun c d => by simp only [ker_ofKer, ker_one, mir_inj]; split_ifs <;> simp
  map_mul' X Y := ker_ext fun c d => by
    simp only [ker_ofKer, ker_mul, map_sum, map_mul]
    exact (Equiv.sum_comp mirEquiv fun e => θ (ker X (mir c) e) * θ (ker Y e (mir d))).symm
  map_zero' := ker_ext fun c d => by rw [ker_ofKer, ker_zero, ker_zero, map_zero]
  map_add' X Y := ker_ext fun c d => by simp only [ker_ofKer, ker_add, map_add]

@[simp] theorem ker_bar (θ : R →+* R) (X : Op R n M) (c d : W n M) : ker (bar θ X) c d = θ (ker X (mir c) (mir d)) :=
  ker_ofKer _ _ _

variable {θ : R →+* R}

theorem bar_smul (r : R) (X : Op R n M) : bar θ (r • X) = θ r • bar θ X := ker_ext fun c d => by
  rw [ker_bar, ker_smul, ker_smul, ker_bar, map_mul]

theorem bar_tr (X : Op R n M) : bar θ (tr X) = tr (bar θ X) := ker_ext fun c d => by simp

theorem bar_up (X : Op R n M) : bar θ (up X) = up (bar θ X) := by
  refine ker_ext (forall_con.2 fun i c => forall_con.2 fun j d => ?_)
  rw [ker_bar, mir_con, mir_con, up_con, up_con, ker_bar]
  simp only [Fin.rev_inj]
  split_ifs <;> simp

theorem bar_upk (k : ℕ) {m : ℕ} (X : Op R n m) : bar θ (upk k X) = upk k (bar θ X) := by
  refine ker_ext (forall_app.2 fun σ c => forall_app.2 fun τ d => ?_)
  rw [ker_bar, mir_app, mir_app, upk_app, upk_app, ker_bar]
  simp only [mir_inj]
  split_ifs <;> simp

theorem bar_emb (m k : ℕ) (X : Op R n k) : bar θ (emb m k X) = emb m k (bar θ X) := by
  refine ker_ext (forall_app.2 fun σ c => forall_app.2 fun τ d => ?_)
  rw [ker_bar, mir_app, mir_app, emb_app, emb_app, ker_bar]
  simp only [mir_inj]
  split_ifs <;> simp

section Involution

variable (hθ : θ q = ((q⁻¹ : Rˣ) : R))

include hθ in
theorem theta_inv : θ ((q⁻¹ : Rˣ) : R) = q := by
  have h1 : θ ((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) = 1 := by
    have h := congrArg θ q.inv_mul
    rwa [map_mul, map_one, hθ] at h
  calc _ = θ ((q⁻¹ : Rˣ) : R) * (((q⁻¹ : Rˣ) : R) * q) := by rw [q.inv_mul, mul_one]
    _ = q := by rw [← mul_assoc, h1, one_mul]

include hθ in
/-- **The involution fixes the hooks.** So it takes a crossing to its inverse. -/
theorem bar_hook : ∀ {M p : ℕ}, p < M → bar θ (hook (n := n) q M p) = hook q M p
  | M + 1, 0, _ => by
    have hθ' := theta_inv hθ
    refine ker_ext (forall_con.2 fun i => forall_con.2 fun k c => forall_con.2 fun j => forall_con.2 fun l d => ?_)
    simp only [ker_bar, hook, ker_add, ker_smul, ker_one, mir_con, g_zero, tw_con, con_inj, mir_inj, Fin.rev_inj, braidDiag, braidSwap,
      Fin.rev_lt_rev]
    by_cases hc : c = d
    · by_cases h1 : i = j ∧ k = l
      · obtain ⟨rfl, rfl⟩ := h1
        rcases lt_trichotomy i k with h | rfl | h
        · simp [hc, h.ne, h, h.not_gt, hθ]
        · simp [hc]
        · simp [hc, h.ne', h.ne, h, h.not_gt, hθ']
      · have h2 : ¬(i = j ∧ k = l ∧ c = d) := fun h => h1 ⟨h.1, h.2.1⟩
        by_cases h3 : i = l ∧ k = j
        · obtain ⟨rfl, rfl⟩ := h3
          by_cases h4 : i = k
          · exact absurd ⟨h4, h4.symm⟩ h1
          · simp [hc, h4]
        · simp [hc, h1, h3]
    · have h2 : ¬(i = j ∧ k = l ∧ c = d) := fun h => hc h.2.2
      simp [hc]
  | M + 1, p + 1, hp => by
    have h1 : ∀ X : Op R n (M + 1), up X + ((q⁻¹ : Rˣ) : R) • 1 = up (X + ((q⁻¹ : Rˣ) : R) • 1) := fun X => by
      rw [map_add, map_smul, map_one]
    have h2 : hook (n := n) q (M + 1) (p + 1) = up (hook q M p) := h1 _
    rw [h2, bar_up, bar_hook (Nat.lt_of_succ_lt_succ hp)]

/-- The number of pairs of positions. -/
def npairs (l : ℕ) : ℕ := #{x : Fin l × Fin l | x.1 < x.2}

theorem inversions_mir {l : ℕ} {c : W n l} (hc : Injective c) : inversions (mir c) + inversions c = npairs l := by
  rw [inversions, inversions, npairs, ← card_union_of_disjoint]
  · congr 1
    ext ⟨a, b⟩
    simp only [mem_union, mem_filter, mem_univ, true_and, mir, Fin.rev_lt_rev]
    constructor
    · rintro (h | h) <;> exact h.1
    · intro h
      rcases lt_trichotomy (c a) (c b) with h1 | h1 | h1
      · exact Or.inl ⟨h, h1⟩
      · exact absurd (hc h1) h.ne
      · exact Or.inr ⟨h, h1⟩
  · refine disjoint_left.2 fun x h1 h2 => ?_
    simp only [mem_filter, mem_univ, true_and, mir, Fin.rev_lt_rev] at h1 h2
    exact lt_asymm h1.2 h2.2

theorem ker_asym {l : ℕ} (c d : W n l) : ker (asym q n l) c d =
    if Injective c ∧ Injective d ∧ univ.image c = univ.image d then (-(q : R)) ^ (inversions c + inversions d) else 0 := by
  rw [asym, ker_ofKer, sum_eq_single (univ.image c)]
  · simp only [ext, and_true]
    by_cases h1 : Injective c <;> by_cases h2 : Injective d <;> by_cases h3 : univ.image c = univ.image d <;>
      simp [h1, h2, h3, pow_add, eq_comm]
  · intro I _ hI; rw [ext, ite_eq_right fun h => hI h.2.symm, zero_mul]
  · exact fun h => absurd (mem_univ _) h

theorem mir_injective {l : ℕ} {c : W n l} : Injective (mir c) ↔ Injective c :=
  ⟨fun h _ _ hab => h (congrArg Fin.rev hab), fun h _ _ hab => h (Fin.rev_injective hab)⟩

theorem image_mir {l : ℕ} (c : W n l) : univ.image (mir c) = (univ.image c).image Fin.rev := by rw [image_image]; rfl

include hθ in
/-- The involution fixes the antisymmetriser, divided by a power of `q`. -/
theorem bar_asym (l : ℕ) : bar θ ((((q⁻¹ : Rˣ) ^ npairs l : Rˣ) : R) • asym q n l) = (((q⁻¹ : Rˣ) ^ npairs l : Rˣ) : R) • asym q n l := by
  have hθ' := theta_inv hθ
  refine ker_ext fun c d => ?_
  rw [bar_smul, ker_smul, ker_smul, ker_bar, ker_asym, ker_asym]
  simp only [mir_injective, image_mir, (image_injective Fin.rev_injective).eq_iff]
  by_cases h : Injective c ∧ Injective d ∧ univ.image c = univ.image d
  · rw [ite_eq_left h, ite_eq_left h, map_pow, map_neg, hθ, Units.val_pow_eq_pow_val, map_pow, hθ']
    have h1 := inversions_mir h.1
    have h2 := inversions_mir h.2.1
    have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    have h3 : (-(q : R)) * (-((q⁻¹ : Rˣ) : R)) = 1 := by rw [neg_mul_neg, hq]
    have h4 : ∀ a b N : ℕ, a + b = N → (-((q⁻¹ : Rˣ) : R)) ^ a = (-((q⁻¹ : Rˣ) : R)) ^ N * (-(q : R)) ^ b := fun a b N hab => by
      rw [← hab, pow_add, mul_assoc, ← mul_pow, mul_comm (-((q⁻¹ : Rˣ) : R)), h3, one_pow, mul_one]
    rw [pow_add, h4 _ _ _ h1, h4 _ _ _ h2, pow_add, neg_pow ((q⁻¹ : Rˣ) : R)]
    have h5 : (q : R) ^ npairs l * ((q⁻¹ : Rˣ) : R) ^ npairs l = 1 := by rw [← mul_pow, hq, one_pow]
    have h6 : ((-1 : R) ^ npairs l) * (-1) ^ npairs l = 1 := by rw [← mul_pow]; simp
    linear_combination ((q⁻¹ : Rˣ) : R) ^ npairs l * (-(q : R)) ^ inversions c * (-(q : R)) ^ inversions d *
      ((q : R) ^ npairs l * ((q⁻¹ : Rˣ) : R) ^ npairs l * h6 + h5)
  · rw [ite_eq_right h, ite_eq_right h, map_zero, mul_zero, mul_zero]

/-- The combinations of crossings that the involution fixes. -/
def fixedRing (q : Rˣ) (θ : R →+* R) (n M : ℕ) : Subring (Op R n M) := (BB n q M).toSubring ⊓ (bar θ).eqLocus (RingHom.id _)

theorem mem_fixedRing {X : Op R n M} : X ∈ fixedRing q θ n M ↔ X ∈ BB n q M ∧ bar θ X = X := Iff.rfl

include hθ in
theorem strandRings_fixed : StrandRings q (fixedRing q θ n) where
  hook_mem h := ⟨strandRings_BB.hook_mem h, bar_hook hθ h⟩
  tr_mem h := ⟨strandRings_BB.tr_mem h.1, (bar_tr _).trans (congrArg tr h.2)⟩
  asym_mem {l} h := ⟨(q⁻¹ : Rˣ) ^ npairs l, Subalgebra.smul_mem _ ((comm_asym _).mem_BB h) _, bar_asym hθ l⟩
  emb_mem m {k X} h := ⟨WordTower.emb_mem m h.1, (bar_emb m k X).trans (congrArg (emb m k) h.2)⟩
  upk_mem k {_ X} h := ⟨WordTower.upk_mem q h.1 k, (bar_upk k X).trans (congrArg (upk k) h.2)⟩

/-- In a basis of fixed leading pairs, a combination is fixed exactly when its coefficients are. -/
theorem Leading.fixed_coeff {b : LatPair n M → Op R n M} (hb : Leading b) (hf : ∀ p, bar θ (b p) = b p) {a : LatPair n M → R}
    (h : bar θ (∑ p, a p • b p) = ∑ p, a p • b p) (p : LatPair n M) : θ (a p) = a p := by
  have h0 : ∑ p, θ (a p) • b p = ∑ p, a p • b p :=
    ((map_sum (bar θ) _ _).trans (sum_congr rfl fun p _ => by rw [bar_smul, hf])).symm.trans h
  have h1 : ∑ p, (θ (a p) - a p) • b p = 0 :=
    (sum_congr rfl fun p _ => sub_smul _ _ _).trans ((sum_sub_distrib _ _).trans (sub_eq_zero.2 h0))
  exact sub_eq_zero.1 (Fintype.linearIndependent_iff.1 hb.linearIndependent _ h1 p)

end Involution

/-! ### The trace -/

/-- The quantum trace, normalised so that the strand has trace `q^(n-1) + q^(n-3) + ⋯ + q^(1-n)`. -/
def qtr (q : Rˣ) (X : Op R n M) : R := ∑ c, ((∏ k, q ^ ((n : ℤ) - 1 - 2 * (c k : ℕ)) : Rˣ) : R) * ker X c c

theorem qtr_sum_smul {ι : Type*} (s : Finset ι) (a : ι → R) (b : ι → Op R n M) : qtr q (∑ p ∈ s, a p • b p) = ∑ p ∈ s, a p * qtr q (b p) := by
  have h : ∀ c, ker (∑ p ∈ s, a p • b p) c c = ∑ p ∈ s, a p * ker (b p) c c := fun c => by
    simp only [ker, LinearMap.sum_apply, Finset.sum_apply]; rfl
  simp only [qtr, h, mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => mul_left_comm _ _ _

/-- The trace of the image under the involution is the image of the trace. -/
theorem qtr_bar (hθ : θ q = ((q⁻¹ : Rˣ) : R)) (X : Op R n M) : qtr q (bar θ X) = θ (qtr q X) := by
  have h1 : Units.map θ.toMonoidHom q = q⁻¹ := Units.ext hθ
  have h2 : ∀ u : Rˣ, θ (u : R) = (Units.map θ.toMonoidHom u : Rˣ) := fun _ => rfl
  rw [qtr, qtr, map_sum, ← Equiv.sum_comp mirEquiv]
  refine sum_congr rfl fun c _ => ?_
  rw [ker_bar, map_mul, h2, map_prod]
  change ((∏ k, q ^ ((n : ℤ) - 1 - 2 * (mir c k : ℕ)) : Rˣ) : R) * θ (ker X (mir (mir c)) (mir (mir c))) = _
  rw [mir_mir]
  congr 2
  refine prod_congr rfl fun k _ => ?_
  rw [map_zpow, h1, inv_zpow', mir, Fin.val_rev]
  congr 1
  have := (c k).2
  push_cast [Nat.cast_sub (show (c k : ℕ) + 1 ≤ n from this)]
  ring

/-! ### Symmetric Laurent polynomials -/

open LaurentPolynomial in
/-- A Laurent polynomial fixed by `T ↦ T⁻¹` is a polynomial in `T + T⁻¹`. -/
theorem exists_aeval_of_invert {f : ℤ[T;T⁻¹]} (hf : invert f = f) :
    ∃ P : Polynomial ℤ, Polynomial.aeval (T 1 + T (-1) : ℤ[T;T⁻¹]) P = f := by
  let δ : ℤ[T;T⁻¹] := T 1 + T (-1)
  have h1 : ∀ m : ℕ, T (m : ℤ) + T (-(m : ℤ)) ∈ (Polynomial.aeval δ : Polynomial ℤ →ₐ[ℤ] ℤ[T;T⁻¹]).range := by
    have h2 : ∀ m : ℕ, (T (m : ℤ) + T (-(m : ℤ)) ∈ (Polynomial.aeval δ : Polynomial ℤ →ₐ[ℤ] ℤ[T;T⁻¹]).range) ∧
        T ((m + 1 : ℕ) : ℤ) + T (-((m + 1 : ℕ) : ℤ)) ∈ (Polynomial.aeval δ : Polynomial ℤ →ₐ[ℤ] ℤ[T;T⁻¹]).range := by
      intro m
      induction m with
      | zero =>
        refine ⟨?_, ⟨Polynomial.X, by simp [δ]⟩⟩
        simp only [Nat.cast_zero, neg_zero, T_zero]
        exact add_mem (one_mem _) (one_mem _)
      | succ m ih =>
        refine ⟨ih.2, ?_⟩
        have h3 : T ((m + 1 + 1 : ℕ) : ℤ) + T (-((m + 1 + 1 : ℕ) : ℤ)) =
            δ * (T ((m + 1 : ℕ) : ℤ) + T (-((m + 1 : ℕ) : ℤ))) - (T (m : ℤ) + T (-(m : ℤ)) : ℤ[T;T⁻¹]) := by
          simp only [δ, add_mul, mul_add, ← T_add]
          push_cast
          rw [show (1 : ℤ) + (m + 1) = m + 1 + 1 by ring, show (1 : ℤ) + -(m + 1) = -m by ring, show (-1 : ℤ) + (m + 1) = m by ring,
            show (-1 : ℤ) + -(m + 1) = -(m + 1 + 1) by ring]
          ring
        rw [h3]
        exact sub_mem (mul_mem ⟨Polynomial.X, by simp⟩ ih.2) ih.1
    exact fun m => (h2 m).1
  have hf' : ∀ m : ℤ, f.coeff (-m) = f.coeff m := fun m => by rw [← invert_apply, hf]
  let N := f.coeff.support.sup Int.natAbs
  have hN : ∀ m : ℤ, N < m.natAbs → f.coeff m = 0 := fun m hm => by
    by_contra h
    exact absurd (Finset.le_sup (f := Int.natAbs) (Finsupp.mem_support_iff.2 h)) (not_le_of_gt hm)
  have h3 : f = (C (f.coeff 0) : ℤ[T;T⁻¹]) + ∑ i ∈ range N, C (f.coeff ((i + 1 : ℕ) : ℤ)) * (T ((i + 1 : ℕ) : ℤ) + T (-((i + 1 : ℕ) : ℤ))) := by
    have hc : ∀ (z k m : ℤ), (C z * T k : ℤ[T;T⁻¹]).coeff m = if k = m then z else 0 := fun z k m => by
      rw [← single_eq_C_mul_T, AddMonoidAlgebra.coeff_single, Finsupp.single_apply]
    refine LaurentPolynomial.ext fun m => ?_
    simp only [mul_add, AddMonoidAlgebra.coeff_add, AddMonoidAlgebra.coeff_sum, Finsupp.add_apply, Finsupp.finsetSum_apply, C_apply, hc]
    rcases lt_trichotomy m 0 with h | rfl | h
    · obtain ⟨k, rfl⟩ : ∃ k : ℕ, m = -((k + 1 : ℕ) : ℤ) := ⟨m.natAbs - 1, by omega⟩
      rw [ite_eq_right h.ne, zero_add]
      by_cases hk : k < N
      · rw [sum_eq_single k, ite_eq_right (by omega), ite_eq_left rfl, zero_add, hf']
        · intro i _ hi; rw [ite_eq_right (by omega), ite_eq_right (by omega), add_zero]
        · exact fun h => absurd (mem_range.2 hk) h
      · rw [hN _ (by omega), sum_eq_zero]
        intro i hi
        have := mem_range.1 hi
        rw [ite_eq_right (by omega), ite_eq_right (by omega), add_zero]
    · rw [ite_eq_left rfl, sum_eq_zero, add_zero]
      intro i _
      rw [ite_eq_right (by omega), ite_eq_right (by omega), add_zero]
    · obtain ⟨k, rfl⟩ : ∃ k : ℕ, m = ((k + 1 : ℕ) : ℤ) := ⟨m.natAbs - 1, by omega⟩
      rw [ite_eq_right h.ne', zero_add]
      by_cases hk : k < N
      · rw [sum_eq_single k, ite_eq_left rfl, ite_eq_right (by omega), add_zero]
        · intro i _ hi; rw [ite_eq_right (by omega), ite_eq_right (by omega), add_zero]
        · exact fun h => absurd (mem_range.2 hk) h
      · rw [hN _ (by omega), sum_eq_zero]
        intro i hi
        have := mem_range.1 hi
        rw [ite_eq_right (by omega), ite_eq_right (by omega), add_zero]
  have h4 : ∀ z : ℤ, C z ∈ (Polynomial.aeval δ : Polynomial ℤ →ₐ[ℤ] ℤ[T;T⁻¹]).range := fun z => ⟨Polynomial.C z, by simp⟩
  have h5 : f ∈ (Polynomial.aeval δ : Polynomial ℤ →ₐ[ℤ] ℤ[T;T⁻¹]).range := by
    rw [h3]
    exact add_mem (h4 _) (sum_mem fun i _ => mul_mem (h4 _) (h1 _))
  exact h5

end QOU.AlgebraicSubstrate.OqMat.WordTower
