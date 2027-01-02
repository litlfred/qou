import BraidKnotOctonion.YLambdaRecipeNormaliser
import HeckeTemperleyLieb.OcneanuWeightWenzl
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.RingTheory.Localization.FractionRing

/-!
# The hook–content telescope in two variables, over any commutative ring

For a Young diagram `ν` with cells `(i, j)` and hook lengths `h` put

`hookContent X Q ν = ∏_{(i,j) ∈ ν} (Q^i − X Q^j) / (1 − Q^h)`,

which is `Q^{n(ν)} ∏ (1 − X Q^{c}) / (1 − Q^h)` with the contents `c = j − i` cleared of negative
powers. The main theorem (`sum_dim_hookContent`) is

`(1 − Q)^n · ∑_{|ν| = n} f^ν · hookContent X Q ν = (1 − X)^n`

for all `X`, `Q` in any commutative ring where `1 − Q^h` is a unit for `1 ≤ h ≤ n`.

The proof has three steps. At `X = Q^r` with `r ≥ 1` and `Q` not a root of unity in a field, it is
the Wenzl-lattice identity `QOU.SchurWeyl.sum_dim_schurPrincipal`. Both sides are polynomials in
`X`, and the points `Q^r` are infinitely many, so the identity holds for all `X`. It then holds in
`ℤ[Q, X]` with the elements `1 − Q^h` inverted, and every case is a specialisation of that one.

-- Ref: [macdonald1995] Ch. I, §3, Ex. 1–3 (principal specialisation, hook–content formula)
-- Ref: [wenzl1988] (3.5), Lemma 3.4, Theorem 3.6 (the weights in two variables)
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HookContentTelescope

open QOU.QBeta.WenzlWeight QOU.Mathlib Polynomial Finset

section Ring

variable {R : Type*} [CommRing R]

/-- The hook–content product `∏_{(i,j)} (Q^i − X Q^j) / (1 − Q^h)` in two variables. -/
noncomputable def hookContent (X Q : R) (ν : YoungDiagram) : R :=
  ∏ x ∈ ν.cells, (Q ^ x.1 - X * Q ^ x.2) * Ring.inverse (1 - Q ^ hook ν x)

/-- A hook has at most as many cells as the diagram. -/
theorem hook_le_card {ν : YoungDiagram} {x : ℕ × ℕ} (hx : x ∈ ν.cells) :
    hook ν x ≤ ν.cells.card := by
  rw [← hookLength_eq_hook hx, hookLength, ← card_union_of_disjoint]
  · exact card_le_card (union_subset (filter_subset _ _) (filter_subset _ _))
  · rw [disjoint_left]
    intro d h1 h2
    have a := (mem_filter.1 h1).2.1
    have b := (mem_filter.1 h2).2.2
    omega

theorem map_hookContent {S : Type*} [CommRing S] (f : R →+* S) (X Q : R) (ν : YoungDiagram)
    (h : ∀ x ∈ ν.cells, IsUnit (1 - Q ^ hook ν x)) :
    f (hookContent X Q ν) = hookContent (f X) (f Q) ν := by
  unfold hookContent
  rw [map_prod]
  refine prod_congr rfl fun x hx => ?_
  obtain ⟨u, hu⟩ := h x hx
  have e : (1 : S) - f Q ^ hook ν x = (Units.map (f : R →* S) u : Sˣ) := by
    simp [hu]
  rw [e, ← hu, Ring.inverse_unit, Ring.inverse_unit]
  simp

end Ring

section Universal

/-- The field of fractions of `ℤ[Q, X]`, where the identity is first proved. -/
local notation "F" => FractionRing ℤ[X][X]

/-- At `X = Q^r` the two-variable product is the level-`r` principal specialisation. -/
theorem hookContent_pow {Q : F} (hQ : Q ≠ 0) (r : ℕ) (ν : YoungDiagram) :
    hookContent (Q ^ r) Q ν = schurPrincipal r Q ν := by
  rw [schurPrincipal_def (fun a b => by rw [Ring.inverse_eq_inv', div_eq_mul_inv]), nPart,
    ← prod_pow_eq_pow_sum, ← prod_mul_distrib, hookContent]
  refine prod_congr rfl fun x _ => ?_
  rw [QOU.QInteger.ringZpow_eq_zpow, Ring.inverse_eq_inv', ← div_eq_mul_inv, ← mul_div_assoc]
  congr 1
  rw [mul_sub, mul_one, QOU.QBeta.WenzlWeight.content, ← zpow_natCast Q x.1, ← zpow_add₀ hQ,
    ← pow_add, ← zpow_natCast Q (r + x.2)]
  congr 2
  push_cast
  ring

/-- The telescope in the fraction field, for `Q` not a root of unity and every `X`. -/
theorem sum_dim_hookContent_of_generic {Q : F} (hQ0 : Q ≠ 0)
    (hgen : ∀ k : ℤ, k ≠ 0 → Q ^ k ≠ 1) (X : F) (n : ℕ) :
    (1 - Q) ^ n * ∑ ν : {ν : YoungDiagram // ν.cells.card = n},
        (numStandardYoungTableaux ν.1 : F) * hookContent X Q ν.1 = (1 - X) ^ n := by
  have hQ1 : Q ≠ 1 := by simpa using hgen 1 one_ne_zero
  let P : F[X] := C ((1 - Q) ^ n) * ∑ ν : {ν : YoungDiagram // ν.cells.card = n},
      C (numStandardYoungTableaux ν.1 : F) * ∏ x ∈ ν.1.cells,
        ((C (Q ^ x.1) - Polynomial.X * C (Q ^ x.2)) * C (Ring.inverse (1 - Q ^ hook ν.1 x)))
      - (1 - Polynomial.X) ^ n
  have heval : ∀ t : F, P.eval t = (1 - Q) ^ n * ∑ ν : {ν : YoungDiagram // ν.cells.card = n},
        (numStandardYoungTableaux ν.1 : F) * hookContent t Q ν.1 - (1 - t) ^ n := by
    intro t
    simp [P, hookContent, eval_finset_sum, eval_prod]
  have hinj : Function.Injective fun r : ℕ => Q ^ (r + 1) := by
    intro a b hab
    by_contra hne
    refine hgen (((a + 1 : ℕ) : ℤ) - ((b + 1 : ℕ) : ℤ)) (by omega) ?_
    rw [zpow_sub₀ hQ0, zpow_natCast, zpow_natCast]
    exact (div_eq_one_iff_eq (pow_ne_zero _ hQ0)).2 hab
  have hP : P = 0 := by
    refine eq_zero_of_infinite_isRoot P ((Set.infinite_range_of_injective hinj).mono ?_)
    rintro _ ⟨r, rfl⟩
    show P.eval _ = 0
    have hs := one_sub_pow_eq_mul_levelBracket (r + 1) Q
    have hbr : levelBracket (r + 1) Q ≠ 0 := by
      intro h0
      rw [h0, mul_zero, sub_eq_zero] at hs
      exact hgen ((r + 1 : ℕ) : ℤ) (by omega) (by rw [zpow_natCast]; exact hs.symm)
    have hgenU : ∀ m : ℕ, 0 < m → IsUnit (1 - Q ^ m) := fun m hm =>
      (sub_ne_zero.mpr (Ne.symm (by simpa [zpow_natCast] using hgen (m : ℤ) (by exact_mod_cast hm.ne')))).isUnit
    rw [heval]
    simp only [hookContent_pow hQ0]
    rw [sum_dim_schurPrincipal Q hQ0.isUnit hgenU hbr.isUnit n, ← mul_pow, ← hs, sub_self]
  have := heval X
  rw [hP, eval_zero] at this
  exact (sub_eq_zero.1 this.symm)

end Universal

/-! ## The universal case and its specialisations -/

/-- The products of elements `1 − Q^h` of `ℤ[Q][X]`, for `1 ≤ h ≤ n`. -/
noncomputable def hookDenoms (n : ℕ) : Submonoid ℤ[X][X] :=
  Submonoid.closure {d | ∃ h : ℕ, 1 ≤ h ∧ h ≤ n ∧ d = 1 - C X ^ h}

theorem X_pow_ne_one {h : ℕ} (hh : h ≠ 0) : (C X : ℤ[X][X]) ^ h ≠ 1 := by
  rw [← C_pow, ← C_1]
  intro e
  have := congrArg natDegree (C_injective e)
  simp at this
  exact hh this

theorem hookDenoms_le (n : ℕ) : hookDenoms n ≤ nonZeroDivisors ℤ[X][X] := by
  refine (Submonoid.closure_le).2 ?_
  rintro d ⟨h, hh, -, rfl⟩
  exact mem_nonZeroDivisors_of_ne_zero
    (sub_ne_zero.2 (X_pow_ne_one (by omega : h ≠ 0)).symm)

theorem hookDenoms_isUnit {n : ℕ} {L : Type*} [CommRing L] [Algebra ℤ[X][X] L]
    [IsLocalization (hookDenoms n) L] (ν : {ν : YoungDiagram // ν.cells.card = n}) :
    ∀ x ∈ ν.1.cells, IsUnit (1 - algebraMap ℤ[X][X] L (C X) ^ hook ν.1 x) := by
  intro x hx
  have := IsLocalization.map_units L
    (⟨1 - C X ^ hook ν.1 x, Submonoid.subset_closure
      ⟨_, one_le_hook hx, (hook_le_card hx).trans_eq ν.2, rfl⟩⟩ : hookDenoms n)
  simpa using this

/-- The telescope in `ℤ[Q, X]` with the elements `1 − Q^h` inverted. -/
theorem sum_dim_hookContent_universal (n : ℕ) {L : Type*} [CommRing L] [Algebra ℤ[X][X] L]
    [IsLocalization (hookDenoms n) L] :
    (1 - algebraMap ℤ[X][X] L (C X)) ^ n *
      ∑ ν : {ν : YoungDiagram // ν.cells.card = n},
        (numStandardYoungTableaux ν.1 : L) *
          hookContent (algebraMap ℤ[X][X] _ X) (algebraMap ℤ[X][X] _ (C X)) ν.1 =
      (1 - algebraMap ℤ[X][X] L X) ^ n := by
  let K := FractionRing ℤ[X][X]
  have hu : ∀ y : hookDenoms n, IsUnit (algebraMap ℤ[X][X] K y) := fun y =>
    IsUnit.mk0 _ (IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors (hookDenoms_le n y.2))
  let ι : L →+* K :=
    IsLocalization.lift (M := hookDenoms n) (S := L) hu
  have hι : ∀ d, ι (algebraMap _ _ d) = algebraMap ℤ[X][X] K d := IsLocalization.lift_eq hu
  have hinjK : Function.Injective (algebraMap ℤ[X][X] K) := IsFractionRing.injective _ _
  have hinj : Function.Injective ι := by
    refine (IsLocalization.lift_injective_iff hu).2 fun x y => ?_
    rw [hinjK.eq_iff, (IsLocalization.injective L (hookDenoms_le n)).eq_iff]
  have hQ0 : algebraMap ℤ[X][X] K (C X) ≠ 0 := by
    rw [Ne, map_eq_zero_iff _ hinjK, C_eq_zero]
    exact X_ne_zero
  have hnat : ∀ h : ℕ, h ≠ 0 → algebraMap ℤ[X][X] K (C X) ^ h ≠ 1 := by
    intro h hh e
    rw [← map_pow, ← map_one (algebraMap ℤ[X][X] K)] at e
    exact X_pow_ne_one hh (hinjK e)
  have hgen : ∀ k : ℤ, k ≠ 0 → algebraMap ℤ[X][X] K (C X) ^ k ≠ 1 := by
    intro k hk e
    rcases Int.natAbs_eq k with h | h
    · rw [h, zpow_natCast] at e
      exact hnat _ (by omega) e
    · rw [h, zpow_neg, zpow_natCast, inv_eq_one] at e
      exact hnat _ (by omega) e
  apply hinj
  rw [map_mul, map_pow, map_pow, map_sub, map_sub, map_one, map_sum, hι, hι]
  have e : ∀ ν : {ν : YoungDiagram // ν.cells.card = n},
      ι (hookContent (algebraMap ℤ[X][X] _ X) (algebraMap ℤ[X][X] _ (C X)) ν.1) =
        hookContent (algebraMap ℤ[X][X] K X) (algebraMap ℤ[X][X] K (C X)) ν.1 := fun ν => by
    rw [map_hookContent ι _ _ _ (hookDenoms_isUnit ν), hι, hι]
  simp only [map_mul, map_natCast, e]
  exact sum_dim_hookContent_of_generic hQ0 hgen _ n

/-- Every homomorphism from `ℤ[Q, X]` under which the `1 − Q^h` become units carries the
universal telescope to its target. -/
theorem sum_dim_hookContent_map (n : ℕ) (L : Type*) [CommRing L] [Algebra ℤ[X][X] L]
    [IsLocalization (hookDenoms n) L] {R : Type*} [CommRing R] (g : ℤ[X][X] →+* R)
    (hu : ∀ y : hookDenoms n, IsUnit (g y)) :
    (1 - g (C X)) ^ n * ∑ ν : {ν : YoungDiagram // ν.cells.card = n},
        (numStandardYoungTableaux ν.1 : R) * hookContent (g X) (g (C X)) ν.1 = (1 - g X) ^ n := by
  let f : L →+* R := IsLocalization.lift (M := hookDenoms n) (S := L) hu
  have hf : ∀ d, f (algebraMap _ _ d) = g d := IsLocalization.lift_eq hu
  have h := congrArg f (sum_dim_hookContent_universal n (L := L))
  rw [map_mul, map_pow, map_pow, map_sub, map_sub, map_one, map_sum, hf, hf] at h
  have e : ∀ ν : {ν : YoungDiagram // ν.cells.card = n},
      f (hookContent (algebraMap ℤ[X][X] _ X) (algebraMap ℤ[X][X] _ (C X)) ν.1) =
        hookContent (g X) (g (C X)) ν.1 := fun ν => by
    rw [map_hookContent f _ _ _ (hookDenoms_isUnit ν), hf, hf]
  simp only [map_mul, map_natCast, e] at h
  exact h

/-- **The hook–content telescope** (`prop:macdonald-hook-telescope`). In any commutative ring in
which `1 − Q^h` is a unit for `1 ≤ h ≤ n`, and for every `X`,
`(1 − Q)^n · ∑_{|ν| = n} f^ν · hookContent X Q ν = (1 − X)^n`. -/
theorem sum_dim_hookContent {R : Type*} [CommRing R] (X' Q : R) (n : ℕ)
    (hQ : ∀ h : ℕ, 1 ≤ h → h ≤ n → IsUnit (1 - Q ^ h)) :
    (1 - Q) ^ n * ∑ ν : {ν : YoungDiagram // ν.cells.card = n},
        (numStandardYoungTableaux ν.1 : R) * hookContent X' Q ν.1 = (1 - X') ^ n := by
  let g : ℤ[X][X] →+* R := eval₂RingHom (eval₂RingHom (Int.castRingHom R) Q) X'
  have gQ : g (C X) = Q := by simp [g]
  have gX : g X = X' := by simp [g]
  have hle : hookDenoms n ≤ (IsUnit.submonoid R).comap g := by
    refine (Submonoid.closure_le).2 ?_
    rintro _ ⟨h, h1, h2, rfl⟩
    show IsUnit (g _)
    rw [map_sub, map_one, map_pow, gQ]
    exact hQ h h1 h2
  have h := sum_dim_hookContent_map n (Localization (hookDenoms n)) g fun y => hle y.2
  rwa [gQ, gX] at h

/-! ## The weights in the Markov parameter -/

section Weight

variable {R : Type*} [CommRing R]

theorem mul_inverse_neg {d : R} (hd : IsUnit d) (x : R) :
    -x * Ring.inverse (-d) = x * Ring.inverse d := by
  obtain ⟨u, rfl⟩ := hd
  rw [← Units.val_neg, Ring.inverse_unit, Ring.inverse_unit, inv_neg, Units.val_neg, neg_mul_neg]

theorem inverse_prod {α : Type*} (s : Finset α) (g : α → R) :
    Ring.inverse (∏ x ∈ s, g x) = ∏ x ∈ s, Ring.inverse (g x) := by
  induction s using Finset.cons_induction with
  | empty => simp
  | cons a s ha ih => rw [prod_cons, prod_cons, Ring.mul_inverse_rev, ih, mul_comm]

/-- **One product for every Markov weight.** Put `Q = q²`, `w = 1 − Q + q z`, and let `X` satisfy
`X w = q z`, so that `w = (1 − Q)/(1 − X)` when `1 − X` is a unit. The Ocneanu weight of `ν` at
the Markov parameter `z` is `w^{|ν|} · hookContent X Q ν`. -/
theorem ocneanuWeight_eq_hookContent {q z X' : R} (hX : X' * (1 - q ^ 2 + q * z) = q * z)
    (ν : YoungDiagram) (hh : ∀ x ∈ ν.cells, IsUnit (1 - (q ^ 2) ^ hook ν x)) :
    ocneanuWeight q z ν =
      (1 - q ^ 2 + q * z) ^ ν.cells.card * hookContent X' (q ^ 2) ν := by
  rw [ocneanuWeight, inverse_prod, ← prod_mul_distrib, hookContent, ← prod_const,
    ← prod_mul_distrib]
  refine prod_congr rfl fun x hx => ?_
  rw [hookLength_eq_hook hx, pow_mul q 2 (hook ν x), ← neg_sub 1 ((q ^ 2) ^ hook ν x),
    ← mul_assoc, ← mul_inverse_neg (hh x hx)]
  congr 1
  linear_combination (-(q ^ 2) ^ x.2) * hX

/-- **The Markov weights are normalised at every Markov parameter.**
`∑_{|ν| = n} f^ν · w_ν(q, z) = 1`, for every `z` with `1 − q² + q z` a unit. -/
theorem sum_dim_ocneanuWeight (q z : R) (n : ℕ) (hz : IsUnit (1 - q ^ 2 + q * z))
    (hh : ∀ h : ℕ, 1 ≤ h → h ≤ n → IsUnit (1 - (q ^ 2) ^ h)) :
    ∑ ν : {ν : YoungDiagram // ν.cells.card = n},
      (numStandardYoungTableaux ν.1 : R) * ocneanuWeight q z ν.1 = 1 := by
  obtain ⟨u, hu⟩ := hz
  have hX : (q * z * (u⁻¹ : Rˣ)) * (1 - q ^ 2 + q * z) = q * z := by
    rw [← hu, mul_assoc, Units.inv_mul, mul_one]
  have h := sum_dim_hookContent (q * z * (u⁻¹ : Rˣ)) (q ^ 2) n hh
  have e : ∀ ν : {ν : YoungDiagram // ν.cells.card = n},
      (numStandardYoungTableaux ν.1 : R) * ocneanuWeight q z ν.1 =
        (1 - q ^ 2 + q * z) ^ n * ((numStandardYoungTableaux ν.1 : R) *
          hookContent (q * z * (u⁻¹ : Rˣ)) (q ^ 2) ν.1) := fun ν => by
    rw [ocneanuWeight_eq_hookContent hX ν.1 fun x hx =>
      hh _ (one_le_hook hx) ((hook_le_card hx).trans_eq ν.2), ν.2]
    ring
  have h1 : IsUnit ((1 - q ^ 2) ^ n) := by
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · rw [pow_zero]
      exact isUnit_one
    · have := hh 1 le_rfl hn
      rw [pow_one] at this
      exact this.pow n
  simp only [e]
  rw [← mul_sum]
  refine h1.mul_left_cancel ?_
  rw [mul_left_comm, h, ← mul_pow, mul_one]
  congr 1
  linear_combination -hX

end Weight

end QOU.SchurWeyl.HookContentTelescope
