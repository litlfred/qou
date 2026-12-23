/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.RingTheory.Polynomial.UniqueFactorization
import MathlibExt.OrderPolytopeNewtonPolygon
import MathlibExt.QEhrhartPolynomial

/-!
# Chapoton's conjecture on the Newton polygon of an order polytope

Let `P` be a finite poset with `m` elements and `E(x)`, over `ℚ(q)`, the `q`-Ehrhart polynomial of its
order polytope. Write `E = N / D` with `N ∈ ℤ[q, x]` and `D ∈ ℤ[q]` without a common factor. Let
`a₁ ≤ ⋯ ≤ a_m` be the largest sizes of the chains that start at the elements of `P`, in increasing
order. Chapoton conjectured (arXiv 1301.1844, Conjecture 5.3) that the Newton polygon of `N` is
`C(a₁, …, a_m; h)` for some `h ≥ a₁ + ⋯ + a_m`: the convex hull of `(0, 0)`, the points
`(a₁ + ⋯ + a_i, i)`, `(h, m)` and `(h - m, 0)`. Kim and Song proved it (arXiv 1704.05621).

* `chapoton_conjecture`: the statement, for every labelling of the poset.
* `exists_reduced`: `N` and `D` exist.
* `chapoton_conjecture_natural`: for the labelling in which the order of `P` reverses the labels,
  `h = m (m + 1) / 2 - deg φ`, where `φ = [m]! / D`.

The product `[m]! E` has integral coefficients and the polygon with `h = m (m + 1) / 2`. It equals
`φ N`, where `φ` divides `[m]!` and so has a non-zero constant term. Every row of exponents of `N`
therefore has the same start and is shorter by `deg φ`.
-/

set_option autoImplicit false

namespace MathlibExt.ChapotonNewtonConjecture

open Finset Polynomial MathlibExt.PPartitionLinearExtension
  MathlibExt.LinearExtensionMajorIndex MathlibExt.OrderPolytopeQEhrhart
  MathlibExt.OrderPolytopeNewtonPolygon MathlibExt.QEhrhartPolynomial

variable {m : ℕ}

/-! ### Change of ring -/

section Map

variable {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (q : Rˣ)

theorem map_zpow_val (k : ℤ) : f ((q ^ k : Rˣ) : R) = ((Units.map (f : R →* S) q ^ k : Sˣ) : S) := by
  rw [← map_zpow]; rfl

theorem map_qz (k : ℤ) : f (qz q k) = qz (Units.map (f : R →* S) q) k := by
  have hstep : ∀ k, f (qz q (k + 1)) - qz (Units.map (f : R →* S) q) (k + 1) =
      f (qz q k) - qz (Units.map (f : R →* S) q) k := fun k => by
    rw [qz_succ, qz_succ, map_add, map_zpow_val]; ring
  refine sub_eq_zero.1 ?_
  induction k using Int.induction_on with
  | zero => simp
  | succ k ih => rw [hstep, ih]
  | pred k ih => rw [← hstep, sub_add_cancel, ih]

theorem map_numerator (r : Fin m → Fin m → Prop) [DecidableRel r] :
    (numerator r q).map f = numerator r (Units.map (f : R →* S) q) := by
  rw [numerator, numerator, Polynomial.map_sum]
  refine sum_congr rfl fun π _ => ?_
  rw [Polynomial.map_mul, Polynomial.map_C, map_pow, Polynomial.map_prod]
  refine congrArg _ (prod_congr rfl fun i _ => ?_)
  rw [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_C, Polynomial.map_C, Polynomial.map_X,
    map_qz, map_zpow_val]

end Map

/-! ### The numerator with denominator `[m]!` -/

/-- The value of a polynomial in `q` at a Laurent exponent. -/
theorem sub_apply (P : ℤ[X]) (n : ℕ) : (sub 1 P : LaurentPolynomial ℤ) (n : ℤ) = P.coeff n := by
  have h := apply_T_mul_sub 1 0 P n
  rw [LaurentPolynomial.T_zero, one_mul] at h
  rw [h]
  have h1 : ∀ k : ℕ, (0 : ℤ) + 1 * k = n ↔ k = n := fun k => by omega
  simp only [h1, sum_ite_eq']
  split_ifs with h2
  · rfl
  · exact (notMem_support_iff.1 h2).symm

/-- `F` has integral coefficients in `q` and `x`; the exponents of `x^k` run from `b₁ + ⋯ + b_k` to
`m (m - 1) / 2 + k`. -/
theorem exists_integral (r : Fin m → Fin m → Prop) [DecidableRel r] (hr : ∀ x y, r x y → x ≤ y) :
    ∃ F : ℤ[X][X], F.map (sub 1) = numerator (fun i j => r j i) qv ∧
      (∀ k ≤ m, F.coeff k ≠ 0 ∧ (F.coeff k).natTrailingDegree = smallSum (depth r) k ∧
        (F.coeff k).natDegree = m.choose 2 + k) ∧ ∀ k, m < k → F.coeff k = 0 := by
  have hF : numerator (fun i j => r j i) qv = ∑ π ∈ linearExtensions r, term π := rfl
  have hP : ∀ k, ∃ P : ℤ[X], k ≤ m →
      (∑ π ∈ linearExtensions r, term π).coeff k = sub 1 P := fun k => by
    by_cases hk : k ≤ m
    · obtain ⟨c, -, P, hP, -⟩ := lead_low hr hk
      refine ⟨X ^ smallSum (depth r) k * P, fun _ => ?_⟩
      rw [hP, map_mul, map_pow, sub_X, LaurentPolynomial.T_pow, mul_one]
    · exact ⟨0, fun h => absurd h hk⟩
  choose P hP using hP
  have hcoeff : ∀ k, (∑ k ∈ range (m + 1), Polynomial.C (P k) * X ^ k : ℤ[X][X]).coeff k =
      if k ≤ m then P k else 0 := fun k => by
    rw [finset_sum_coeff]
    simp only [coeff_C_mul_X_pow, sum_ite_eq, mem_range, Nat.lt_succ_iff]
  refine ⟨∑ k ∈ range (m + 1), Polynomial.C (P k) * X ^ k, ?_, fun k hk => ?_, fun k hk => ?_⟩
  · ext1 k
    rw [coeff_map, hcoeff, hF]
    split_ifs with hk
    · exact (hP k hk).symm
    · rw [map_zero, finset_sum_coeff, sum_eq_zero fun π _ => coeff_eq_zero π (not_le.1 hk)]
  · rw [hcoeff, if_pos hk]
    obtain ⟨c, hc0, hc⟩ := lead_low hr hk
    obtain ⟨c', hc0', hc'⟩ := lead_high hr hk
    rw [hP k hk] at hc hc'
    have h1 : (P k).coeff (smallSum (depth r) k) = c := by
      rw [← sub_apply]; exact hc.apply one_ne_zero
    have h2 : (P k).coeff (m.choose 2 + k) = c' := by
      rw [← sub_apply]; push_cast; exact hc'.apply (by norm_num)
    have h0 : P k ≠ 0 := fun h => hc0.ne' (by rw [← h1, h, coeff_zero])
    refine ⟨h0, le_antisymm (natTrailingDegree_le_of_ne_zero (h1 ▸ hc0.ne'))
      (le_natTrailingDegree h0 fun i hi => ?_), ?_⟩
    · by_contra h
      rw [← sub_apply] at h
      have := hc.apply_low h
      omega
    · refine natDegree_eq_of_le_of_coeff_ne_zero (natDegree_le_iff_coeff_eq_zero.2 fun i hi => ?_)
        (h2 ▸ hc0'.ne')
      by_contra h
      rw [← sub_apply] at h
      have := hc'.apply_high h
      omega
  · rw [hcoeff, if_neg (not_le.2 hk)]

/-- The `q`-factorial as a polynomial. -/
noncomputable def factPoly (m : ℕ) : ℤ[X] := ∏ i ∈ range m, ∑ j ∈ range (i + 1), X ^ j

theorem factPoly_coeff_zero (m : ℕ) : (factPoly m).coeff 0 = 1 := by
  rw [factPoly, coeff_zero_prod]
  refine prod_eq_one fun i _ => ?_
  rw [finset_sum_coeff, sum_eq_single_of_mem 0 (mem_range.2 (Nat.succ_pos i))]
  · simp
  · intro j _ hj; rw [coeff_X_pow, if_neg hj.symm]

theorem ev_factPoly (m : ℕ) : ev (ratQ : RatFunc ℚ) (factPoly m) = qfact ratQ m := by
  rw [factPoly, qfact, map_prod]
  refine prod_congr rfl fun i _ => ?_
  have h := qz_natCast ratQ (i + 1)
  push_cast at h
  rw [h, map_sum]
  exact sum_congr rfl fun j _ => by rw [map_pow, ev_X]

theorem ev_ratQ_injective : Function.Injective (ev (ratQ : RatFunc ℚ)) :=
  (injective_iff_map_eq_zero _).2 fun _ h => by_contra fun hP => ev_ratQ_ne_zero hP h

/-- The numerator over `ℚ(q)` comes from the one over `ℤ[q, x]`. -/
theorem map_ev {r : Fin m → Fin m → Prop} [DecidableRel r] {F : ℤ[X][X]}
    (hF : F.map (sub 1) = numerator r qv) :
    F.map (ev (ratQ : RatFunc ℚ)) = numerator r ratQ := by
  let θ : LaurentPolynomial ℤ →+* RatFunc ℚ :=
    LaurentPolynomial.eval₂ (Int.castRingHom (RatFunc ℚ)) ratQ
  have h1 : Units.map (θ : LaurentPolynomial ℤ →* RatFunc ℚ) qv = ratQ := Units.ext (by
    show θ (LaurentPolynomial.T 1) = ratQ
    rw [LaurentPolynomial.eval₂_T, zpow_one])
  have h2 : θ.comp (sub 1) = ev (ratQ : RatFunc ℚ) := by
    refine Polynomial.ringHom_ext (fun a => by simp) ?_
    rw [RingHom.comp_apply, sub_X, ev_X, LaurentPolynomial.eval₂_T, zpow_one]
  rw [← h2, ← Polynomial.map_map, hF, map_numerator, h1]

/-! ### The reduced numerator -/

/-- The Newton polygon of a polynomial in `q` and `x`: the convex hull of the exponents `(i, k)` of its
monomials `q^i x^k`. -/
def newtonPolygon (N : ℤ[X][X]) : Set (ℚ × ℚ) :=
  convexHull ℚ {p | ∃ i k : ℕ, (N.coeff k).coeff i ≠ 0 ∧ p = ((i : ℚ), (k : ℚ))}

/-- `E` is the `q`-Ehrhart polynomial of the order polytope of `r`. -/
def IsQEhrhart (r : Fin m → Fin m → Prop) (E : (RatFunc ℚ)[X]) : Prop :=
  ∀ n : ℕ, E.eval (qz ratQ n) = weight r ratQ n

/-- `E = N / D` with `N ∈ ℤ[q, x]` and `D ∈ ℤ[q]` without a common factor. -/
def IsReduced (E : (RatFunc ℚ)[X]) (N : ℤ[X][X]) (D : ℤ[X]) : Prop :=
  D ≠ 0 ∧ IsRelPrime (Polynomial.C D) N ∧
    Polynomial.C (ev (ratQ : RatFunc ℚ) D) * E = N.map (ev (ratQ : RatFunc ℚ))

theorem reduced_eq {r : Fin m → Fin m → Prop} [DecidableRel r] (hr : ∀ i j, r i j → j ≤ i)
    {E : (RatFunc ℚ)[X]} (hE : IsQEhrhart r E) {N : ℤ[X][X]} {D : ℤ[X]} (h : IsReduced E N D)
    {F : ℤ[X][X]} (hF : F.map (sub 1) = numerator r qv) :
    ∃ φ : ℤ[X], factPoly m = D * φ ∧ F = Polynomial.C φ * N := by
  obtain ⟨hD, hrel, hN⟩ := h
  have h1 : Polynomial.C (factPoly m) * N = Polynomial.C D * F := by
    refine Polynomial.map_injective _ ev_ratQ_injective ?_
    rw [Polynomial.map_mul, Polynomial.map_mul, Polynomial.map_C, Polynomial.map_C, map_ev hF,
      ← kimSong r hr ratQ qz_ratQ_injective E hE, ← hN, ev_factPoly]
    ring
  have h2 := (C_dvd_iff_dvd_coeff _ _).1 (hrel.dvd_of_dvd_mul_right ⟨F, h1⟩) 0
  rw [coeff_C_zero] at h2
  obtain ⟨φ, hφ⟩ := h2
  refine ⟨φ, hφ, mul_left_cancel₀ (C_ne_zero.2 hD) ?_⟩
  rw [← h1, hφ, C_mul]; ring

/-- **Chapoton's conjecture** when the order reverses the labels, with the value of `h`. -/
theorem chapoton_conjecture_natural {r : Fin m → Fin m → Prop} [DecidableRel r]
    (hr : ∀ i j, r i j → j ≤ i) {E : (RatFunc ℚ)[X]} (hE : IsQEhrhart r E) {N : ℤ[X][X]} {D : ℤ[X]}
    (h : IsReduced E N D) : ∃ φ : ℤ[X], factPoly m = D * φ ∧
      smallSum (depth fun i j => r j i) m + φ.natDegree ≤ (m + 1).choose 2 ∧
      newtonPolygon N = polygon m (fun k => smallSum (depth fun i j => r j i) k)
        (((m + 1).choose 2 : ℕ) - φ.natDegree) := by
  obtain ⟨F, hF, hF1, hF2⟩ := exists_integral (fun i j => r j i) fun x y h => hr y x h
  obtain ⟨φ, hφ, hFN⟩ := reduced_eq hr hE h hF
  have hφ0 : φ.coeff 0 ≠ 0 := fun h0 => by
    have h1 := factPoly_coeff_zero m
    rw [hφ, mul_coeff_zero, h0, mul_zero] at h1
    exact zero_ne_one h1
  have hφ1 : φ ≠ 0 := fun h => hφ0 (by rw [h, coeff_zero])
  have hφt : φ.natTrailingDegree = 0 := Nat.le_zero.1 (natTrailingDegree_le_of_ne_zero hφ0)
  have hchoose : (m + 1).choose 2 = m + m.choose 2 := by exact_mod_cast choose_two_succ m
  have hN : ∀ k ≤ m, N.coeff k ≠ 0 ∧
      (N.coeff k).natTrailingDegree = smallSum (depth fun i j => r j i) k ∧
        φ.natDegree + (N.coeff k).natDegree = m.choose 2 + k := fun k hk => by
    obtain ⟨h1, h2, h3⟩ := hF1 k hk
    rw [hFN, coeff_C_mul] at h1 h2 h3
    have h4 := right_ne_zero_of_mul h1
    rw [natTrailingDegree_mul hφ1 h4, hφt, zero_add] at h2
    rw [natDegree_mul hφ1 h4] at h3
    exact ⟨h4, h2, h3⟩
  have hle : ∀ p : ℤ[X], p ≠ 0 → p.natTrailingDegree ≤ p.natDegree := fun p _ =>
    natTrailingDegree_le_natDegree p
  refine ⟨φ, hφ, ?_, ?_⟩
  · obtain ⟨h1, h2, h3⟩ := hN m le_rfl
    have := hle _ h1
    omega
  · have hset : {p : ℚ × ℚ | ∃ i k : ℕ, (N.coeff k).coeff i ≠ 0 ∧ p = ((i : ℚ), (k : ℚ))} =
        (fun p : ℤ × ℕ => ((p.1 : ℚ), (p.2 : ℚ))) ''
          {p | ∃ i : ℕ, p.1 = i ∧ (N.coeff p.2).coeff i ≠ 0} := by
      ext p
      constructor
      · rintro ⟨i, k, h, rfl⟩
        exact ⟨((i : ℤ), k), ⟨i, rfl, h⟩, by simp⟩
      · rintro ⟨⟨_, k⟩, ⟨i, rfl, h⟩, rfl⟩
        exact ⟨i, k, h, by simp⟩
    rw [newtonPolygon, hset]
    refine hull_eq_polygon (by simp [smallSum, firstPlaces]) ?_ (fun k hk => ?_) fun k hk => ?_
    · rintro ⟨_, k⟩ ⟨i, rfl, hi⟩
      have hi : (N.coeff k).coeff i ≠ 0 := hi
      have hk : k ≤ m := by
        by_contra hk
        have h1 := hF2 k (not_le.1 hk)
        rw [hFN, coeff_C_mul] at h1
        exact hi (by rw [(mul_eq_zero.1 h1).resolve_left hφ1, coeff_zero])
      obtain ⟨-, h2, h3⟩ := hN k hk
      have h4 := natTrailingDegree_le_of_ne_zero hi
      have h5 := le_natDegree_of_ne_zero hi
      refine ⟨hk, ?_, ?_⟩ <;> simp only <;> omega
    · obtain ⟨h1, h2, -⟩ := hN k hk
      refine ⟨_, rfl, ?_⟩
      rw [← h2]
      exact mt coeff_natTrailingDegree_eq_zero.1 h1
    · obtain ⟨h1, -, h3⟩ := hN k hk
      refine ⟨(N.coeff k).natDegree, by simp only; omega, ?_⟩
      exact mt leadingCoeff_eq_zero.1 h1

/-! ### Every labelling -/

/-- The largest size of a chain that starts at `y`. -/
noncomputable def chainsFrom (r : Fin m → Fin m → Prop) (y : Fin m) : ℕ :=
  sSup {c | ∃ S : Finset (Fin m), (∀ a ∈ S, ∀ b ∈ S, r a b ∨ r b a) ∧ y ∈ S ∧
    (∀ a ∈ S, r y a) ∧ S.card = c}

theorem chainsFrom_eq_depth {r : Fin m → Fin m → Prop} [DecidableRel r] (hr : ∀ i j, r i j → j ≤ i)
    (hrefl : ∀ x, r x x) (htrans : ∀ x y z, r x y → r y z → r x z) :
    chainsFrom r = depth fun i j => r j i := by
  funext y
  have h := isGreatest_depth (r := fun i j => r j i) (fun x y h => hr y x h) hrefl
    (fun x y z h1 h2 => htrans _ _ _ h2 h1) y
  rw [← h.csSup_eq, chainsFrom]
  refine congrArg _ (Set.ext fun c => exists_congr fun S => and_congr_left' ?_)
  exact forall₂_congr fun a _ => forall₂_congr fun b _ => or_comm

theorem chainsFrom_relabel (r : Fin m → Fin m → Prop) (σ : Equiv.Perm (Fin m)) (y : Fin m) :
    chainsFrom (fun i j => r (σ i) (σ j)) y = chainsFrom r (σ y) := by
  rw [chainsFrom, chainsFrom]
  refine congrArg _ (Set.ext fun c => ⟨?_, ?_⟩)
  · rintro ⟨S, h1, h2, h3, h4⟩
    refine ⟨S.map σ.toEmbedding, ?_, mem_map_of_mem _ h2, ?_, by rw [card_map, h4]⟩
    · intro a ha b hb
      obtain ⟨a, ha', rfl⟩ := mem_map.1 ha
      obtain ⟨b, hb', rfl⟩ := mem_map.1 hb
      exact h1 a ha' b hb'
    · intro a ha
      obtain ⟨a, ha', rfl⟩ := mem_map.1 ha
      exact h3 a ha'
  · rintro ⟨S, h1, h2, h3, h4⟩
    have hmem : ∀ a, a ∈ S.map σ.symm.toEmbedding ↔ σ a ∈ S := fun a => by
      rw [mem_map_equiv, Equiv.symm_symm]
    exact ⟨S.map σ.symm.toEmbedding, fun a ha b hb => h1 _ ((hmem a).1 ha) _ ((hmem b).1 hb),
      (hmem y).2 h2, fun a ha => h3 _ ((hmem a).1 ha), by rw [card_map, h4]⟩

theorem smallSum_comp (f : Fin m → ℕ) (σ : Equiv.Perm (Fin m)) (k : ℕ) :
    smallSum (f ∘ σ) k = smallSum f k := by
  rw [smallSum_eq (f := f) (τ := (Tuple.sort (f ∘ σ)).trans σ) (Tuple.monotone_sort (f ∘ σ))]
  rfl

theorem weight_relabel (r : Fin m → Fin m → Prop) (σ : Equiv.Perm (Fin m)) (n : ℕ) :
    weight (fun i j => r (σ i) (σ j)) ratQ n = weight r ratQ n := by
  rw [weight, weight]
  refine finsum_mem_eq_of_bijOn (fun z => z ∘ σ.symm) ⟨fun z hz => ?_, ?_, fun z hz => ?_⟩ ?_
  · obtain ⟨h1, h2⟩ := mem_latticePoints_iff.1 hz
    exact mem_latticePoints_iff.2 ⟨fun i => h1 _, fun i j hij => h2 _ _ (by simpa using hij)⟩
  · intro z _ z' _ h
    funext i
    simpa using congrFun h (σ i)
  · obtain ⟨h1, h2⟩ := mem_latticePoints_iff.1 hz
    exact ⟨z ∘ σ, mem_latticePoints_iff.2 ⟨fun i => h1 _, fun i j hij => h2 _ _ hij⟩, by
      funext i; simp⟩
  · intro z _
    rw [show ∑ i, (z ∘ σ.symm) i = ∑ i, z i from Equiv.sum_comp σ.symm z]

/-- A partial order becomes a relation that reverses the labels after a permutation. -/
theorem exists_relabel {r : Fin m → Fin m → Prop} [DecidableRel r]
    (htrans : ∀ x y z, r x y → r y z → r x z) (hanti : ∀ x y, r x y → r y x → x = y)
    (hrefl : ∀ x, r x x) : ∃ σ : Equiv.Perm (Fin m), ∀ i j, r (σ i) (σ j) → j ≤ i := by
  let f : Fin m → ℕ := fun x => (univ.filter fun z => r x z).card
  have hf : ∀ x y, r x y → x ≠ y → f y < f x := fun x y h hne => by
    refine card_lt_card (Finset.ssubset_iff_of_subset (fun z hz => ?_) |>.2 ⟨x, ?_, ?_⟩)
    · exact mem_filter.2 ⟨mem_univ z, htrans _ _ _ h (mem_filter.1 hz).2⟩
    · exact mem_filter.2 ⟨mem_univ x, hrefl x⟩
    · exact fun hx => hne (hanti _ _ h (mem_filter.1 hx).2)
  refine ⟨Tuple.sort f, fun i j h => ?_⟩
  by_contra hij
  have hij := not_le.1 hij
  have h1 := hf _ _ h ((Tuple.sort f).injective.ne hij.ne)
  exact absurd (Tuple.monotone_sort f hij.le) (not_le.2 h1)

/-- **Chapoton's conjecture** (Conjecture 5.3 of arXiv 1301.1844; Kim and Song, Conjecture 1.2). Let
`r` be a partial order on `m` elements, `E` the `q`-Ehrhart polynomial of its order polytope and
`E = N / D` in lowest terms, with `N ∈ ℤ[q, x]` and `D ∈ ℤ[q]`. Let `a₁ ≤ ⋯ ≤ a_m` be the largest
sizes of the chains that start at the elements, in increasing order. Then the Newton polygon of `N`
is `C(a₁, …, a_m; h)` for some integer `h ≥ a₁ + ⋯ + a_m`. -/
theorem chapoton_conjecture {r : Fin m → Fin m → Prop} (hrefl : ∀ x, r x x)
    (htrans : ∀ x y z, r x y → r y z → r x z) (hanti : ∀ x y, r x y → r y x → x = y)
    {E : (RatFunc ℚ)[X]} (hE : IsQEhrhart r E) {N : ℤ[X][X]} {D : ℤ[X]} (h : IsReduced E N D) :
    ∃ H : ℤ, (smallSum (chainsFrom r) m : ℤ) ≤ H ∧
      newtonPolygon N = polygon m (fun k => smallSum (chainsFrom r) k) H := by
  haveI : DecidableRel r := Classical.decRel r
  obtain ⟨σ, hσ⟩ := exists_relabel htrans hanti hrefl
  have hE' : IsQEhrhart (fun i j => r (σ i) (σ j)) E := fun n => by rw [hE n, weight_relabel]
  obtain ⟨φ, -, h1, h2⟩ := chapoton_conjecture_natural hσ hE' h
  have h3 : ∀ k, smallSum (depth fun i j => r (σ j) (σ i)) k = smallSum (chainsFrom r) k :=
    fun k => by
      have h4 := chainsFrom_eq_depth hσ (fun x => hrefl _) fun x y z => htrans _ _ _
      rw [← smallSum_comp (chainsFrom r) σ, ← h4]
      exact congrArg (smallSum · k) (funext fun y => chainsFrom_relabel r σ y)
  simp only [h3] at h1 h2
  exact ⟨_, by omega, h2⟩

/-- Every partial order has a `q`-Ehrhart polynomial, and it is a reduced fraction. -/
theorem exists_reduced {r : Fin m → Fin m → Prop} (hrefl : ∀ x, r x x)
    (htrans : ∀ x y z, r x y → r y z → r x z) (hanti : ∀ x y, r x y → r y x → x = y) :
    ∃ E N D, IsQEhrhart r E ∧ IsReduced E N D := by
  haveI : DecidableRel r := Classical.decRel r
  obtain ⟨σ, hσ⟩ := exists_relabel htrans hanti hrefl
  obtain ⟨F, hF, -⟩ := exists_integral (fun i j => r (σ j) (σ i)) fun x y h => hσ y x h
  have hE := (existsUnique_ratFunc (fun i j => r (σ i) (σ j)) hσ).1
  have hM : factPoly m ≠ 0 := fun h => by
    have := factPoly_coeff_zero m; rw [h, coeff_zero] at this; exact zero_ne_one this
  obtain ⟨A, N, c, hrel, hA, hN⟩ :=
    UniqueFactorizationMonoid.exists_reduced_factors _ (C_ne_zero.2 hM) F
  have hdeg : A.natDegree = 0 := by
    have hA0 : c * A ≠ 0 := by rw [hA]; exact C_ne_zero.2 hM
    have h1 := natDegree_mul (left_ne_zero_of_mul hA0) (right_ne_zero_of_mul hA0)
    rw [hA, natDegree_C] at h1; omega
  have hdegc : c.natDegree = 0 := by
    have hA0 : c * A ≠ 0 := by rw [hA]; exact C_ne_zero.2 hM
    have h1 := natDegree_mul (left_ne_zero_of_mul hA0) (right_ne_zero_of_mul hA0)
    rw [hA, natDegree_C] at h1; omega
  obtain ⟨D, rfl⟩ := natDegree_eq_zero.1 hdeg
  obtain ⟨c, rfl⟩ := natDegree_eq_zero.1 hdegc
  have hcD : c * D = factPoly m := C_injective (by rw [C_mul, hA])
  have hD : D ≠ 0 := right_ne_zero_of_mul (hcD ▸ hM)
  have hc : c ≠ 0 := left_ne_zero_of_mul (hcD ▸ hM)
  refine ⟨_, N, D, fun n => (hE n).trans (weight_relabel r σ n), hD, hrel, ?_⟩
  have h1 := map_ev hF
  have hev : ev (ratQ : RatFunc ℚ) c * ev (ratQ : RatFunc ℚ) D = qfact ratQ m := by
    rw [← map_mul, hcD, ev_factPoly]
  rw [← hN, Polynomial.map_mul, Polynomial.map_C] at h1
  rw [← h1, ← mul_assoc, ← mul_assoc, ← C_mul, ← C_mul, ← hev, mul_inv,
    show ev (ratQ : RatFunc ℚ) D * ((ev (ratQ : RatFunc ℚ) c)⁻¹ * (ev (ratQ : RatFunc ℚ) D)⁻¹) *
      ev (ratQ : RatFunc ℚ) c = 1 by
      have h2 := ev_ratQ_ne_zero hc
      have h3 := ev_ratQ_ne_zero hD
      rw [mul_comm (ev (ratQ : RatFunc ℚ) c)⁻¹, mul_inv_cancel_left₀ h3, inv_mul_cancel₀ h2],
    C_1, one_mul]

end MathlibExt.ChapotonNewtonConjecture
