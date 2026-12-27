import QOU.MathlibExt.Plucker.Different

/-!
# The divisor of `dx`

Let `k` be algebraically closed of characteristic `0` and `F / k(x)` a function field of genus
`g`, with `D = d/dx`. For a uniformizer `π` at a place `P` with ramification index `e` over
`k(x)`:

* `ord_deriv_unif₁`: `ord_P (dπ/dx) = 1 - e` if `P` lies over a finite place,
* `ord_deriv_unif₂`: `ord_P (dπ/dx) = 1 + e` if `P` lies over `∞`,

since `x - a` (resp. `x`) has order `e` (resp. `-e`) at `P`. So `ord_P (dπ/dx) = -δ(P)` for
`δ = Diff(F / k(x)) - 2 (∞)^*` (`exists_divDx`), and **`deg δ = 2g - 2`** by Riemann–Hurwitz, since
`k(x)` has genus `0`.

On `k(x)` itself: `ord_∞ x = -1` at every place over `∞` (`ord_inftyPlace_X`), so there is exactly
one such place (`inftyPlace_unique`, `nonempty_inftyPlace`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain Ideal

namespace RiemannRoch

section ratFunc

variable {k : Type*} [Field k]

local notation "ι" => algebraMap k[X] (RatFunc k)

set_option synthInstance.maxHeartbeats 200000 in
theorem ord_inftyPlace_poly (w : HeightOneSpectrum (chart₂ k (RatFunc k))) {p : k[X]} (hp : p ≠ 0) :
    ord (RatFunc k) w (ι p) = p.natDegree * ord (RatFunc k) w (ι X) := by
  have h := isNormVal_ord (K := RatFunc k) w
  set d := p.natDegree
  have hX : ι X ≠ 0 := by rw [RatFunc.algebraMap_X]; exact RatFunc.X_ne_zero
  set u : RatFunc.inftyRing k := ⟨ι p / ι X ^ d, RatFunc.poly_div_X_pow_mem p le_rfl⟩
  have hu0 : (u : RatFunc k) ≠ 0 := div_ne_zero (by simpa using hp) (pow_ne_zero _ hX)
  have hudeg : (u : RatFunc k).intDegree = 0 := by
    change (ι p / ι X ^ d).intDegree = 0
    rw [← map_pow, RatFunc.intDegree_div_poly hp (pow_ne_zero _ X_ne_zero), natDegree_pow,
      natDegree_X, mul_one, sub_self]
  have hunit : IsUnit u := RatFunc.isUnit_of_intDegree_eq_zero hu0 hudeg
  have hu : ord (RatFunc k) w (u : RatFunc k) = 0 := by
    have e : (u : RatFunc k) = algebraMap (chart₂ k (RatFunc k)) (RatFunc k)
        (algebraMap (RatFunc.inftyRing k) (chart₂ k (RatFunc k)) u) := rfl
    rw [e]
    refine ord_eq_zero_of_not_mem w fun hm => ?_
    exact w.isPrime.ne_top (Ideal.eq_top_of_isUnit_mem _ hm (hunit.map _))
  have he : ι p = ι X ^ d * (u : RatFunc k) := by
    change ι p = ι X ^ d * (ι p / ι X ^ d)
    rw [mul_div_cancel₀ _ (pow_ne_zero _ hX)]
  rw [he, h.mul _ _ (pow_ne_zero _ hX) hu0, hu, add_zero, h.pow hX]

theorem ord_inftyPlace_eq (w : HeightOneSpectrum (chart₂ k (RatFunc k))) {y : RatFunc k}
    (hy : y ≠ 0) : ord (RatFunc k) w y = y.intDegree * ord (RatFunc k) w (ι X) := by
  have h := isNormVal_ord (K := RatFunc k) w
  have hn : y.num ≠ 0 := RatFunc.num_ne_zero hy
  have hd := y.denom_ne_zero
  rw [RatFunc.eq_div y, div_eq_mul_inv, h.mul _ _ (by simpa using hn) (inv_ne_zero (by simpa using hd)),
    h.inv (by simpa using hd), ord_inftyPlace_poly w hn, ord_inftyPlace_poly w hd,
    ← div_eq_mul_inv, ← RatFunc.eq_div y, RatFunc.intDegree]
  ring

/-- **`ord_∞ x = -1`.** -/
theorem ord_inftyPlace_X (w : HeightOneSpectrum (chart₂ k (RatFunc k))) :
    ord (RatFunc k) w (ι X) = -1 := by
  obtain ⟨y, hy, h1⟩ := (isNormVal_ord (K := RatFunc k) w).surj
  rw [ord_inftyPlace_eq w hy] at h1
  have hneg := pord_x_neg (k := k) (F := RatFunc k) w
  change ord (RatFunc k) w (ι X) < 0 at hneg
  rcases Int.eq_one_or_neg_one_of_mul_eq_one' h1 with ⟨-, h⟩ | ⟨-, h⟩
  · omega
  · exact h

theorem inftyPlace_unique (w w' : HeightOneSpectrum (chart₂ k (RatFunc k))) : w = w' :=
  ord_injective fun y hy => by
    rw [ord_inftyPlace_eq w hy, ord_inftyPlace_eq w' hy, ord_inftyPlace_X, ord_inftyPlace_X]

set_option synthInstance.maxHeartbeats 200000 in
theorem nonempty_inftyPlace : Nonempty (HeightOneSpectrum (chart₂ k (RatFunc k))) := by
  set t : chart₂ k (RatFunc k) :=
    algebraMap (RatFunc.inftyRing k) (chart₂ k (RatFunc k)) RatFunc.inftyUnif
  have htcoe : (t : RatFunc k) = (RatFunc.X : RatFunc k)⁻¹ := rfl
  have hX0 : (RatFunc.X : RatFunc k) ≠ 0 := RatFunc.X_ne_zero
  have ht0 : t ≠ 0 := by
    intro h0
    have : (t : RatFunc k) = 0 := by rw [h0]; rfl
    rw [htcoe] at this
    exact inv_ne_zero hX0 this
  have hnu : ¬ IsUnit t := by
    rintro ⟨u, hu⟩
    set s' : chart₂ k (RatFunc k) := ((u⁻¹ : (chart₂ k (RatFunc k))ˣ) : chart₂ k (RatFunc k))
    have hmul : t * s' = 1 := by rw [← hu, Units.mul_inv]
    have hmul' := congrArg (fun z : chart₂ k (RatFunc k) => (z : RatFunc k)) hmul
    simp only [MulMemClass.coe_mul, OneMemClass.coe_one] at hmul'
    rw [htcoe, inv_mul_eq_one₀ hX0] at hmul'
    have hs : IsIntegral (RatFunc.inftyRing k) (s' : RatFunc k) := s'.2
    obtain ⟨r, hr⟩ := IsIntegrallyClosed.isIntegral_iff.1 hs
    have hmem := r.2
    rw [RatFunc.mem_inftyRing] at hmem
    have : (r : RatFunc k) = RatFunc.X := by rw [hmul']; exact hr
    rw [this, RatFunc.intDegree_X] at hmem
    omega
  obtain ⟨M, hM, hle⟩ := Ideal.exists_le_maximal (Ideal.span {t})
    (by rwa [Ne, Ideal.span_singleton_eq_top])
  refine ⟨⟨M, hM.isPrime, fun h0 => ht0 ?_⟩⟩
  have := hle (Ideal.mem_span_singleton_self t)
  rwa [h0, Ideal.mem_bot] at this

end ratFunc

section ratFuncFinite

variable {k : Type*} [Field k] [IsAlgClosed k]

theorem isDx_derivation : IsDx (k := k) (F := RatFunc k) (RatFunc.derivation k) := fun f =>
  RatFunc.derivation_apply f

/-- At a finite place of `k(x)` there is a uniformizer `τ` with `ord (dτ/dx) = 0`. -/
theorem exists_unif_finite (v : HeightOneSpectrum (chart₁ k (RatFunc k))) :
    ∃ τ : RatFunc k, ord (RatFunc k) v τ = 1 ∧ RatFunc.formalDeriv τ ≠ 0 ∧
      ord (RatFunc k) v (RatFunc.formalDeriv τ) = 0 := by
  have h := isNormVal_ord (K := RatFunc k) v
  obtain ⟨y, hy0, hy1⟩ := h.surj
  obtain ⟨r, a, hr, hra⟩ := exists_frac v hy0 (by omega)
  have hr0 : algebraMap (chart₁ k (RatFunc k)) (RatFunc k) r ≠ 0 := by
    rw [ne_eq, map_eq_zero_iff _ (IsFractionRing.injective _ _)]
    rintro rfl; exact hr v.asIdeal.zero_mem
  set τ := algebraMap (chart₁ k (RatFunc k)) (RatFunc k) a
  have hτ : ord (RatFunc k) v τ = 1 := by
    rw [← hra, h.mul _ _ hr0 hy0, ord_eq_zero_of_not_mem v hr, hy1, zero_add]
  obtain ⟨p, hp⟩ := IsIntegrallyClosed.isIntegral_iff.1 a.2
  have hd : RatFunc.formalDeriv τ = algebraMap (chart₁ k (RatFunc k)) (RatFunc k)
      (algebraMap k[X] (chart₁ k (RatFunc k)) (derivative p)) := by
    change RatFunc.formalDeriv (a : RatFunc k) = _
    rw [← hp, RatFunc.deriv_poly]; rfl
  set pl : Place (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k)) := Sum.inl v
  have hD := isDx_derivation (k := k)
  have hτ' : pord pl τ = 1 := hτ
  have hne : RatFunc.formalDeriv τ ≠ 0 := by
    rw [← RatFunc.derivation_apply]; exact hD.deriv_unif_ne_zero pl hτ'
  refine ⟨τ, hτ, hne, le_antisymm ?_ ?_⟩
  · have hX : algebraMap k[X] (RatFunc k) X ∈ (isNormVal_pord pl).valRing :=
      (isNormVal_pord pl).mem_of_nonneg (Or.inr (pord_x_nonneg (k := k) (F := RatFunc k) v))
    have hm := (isNormVal_pord pl).div_deriv_unif_mem hτ' (unif_ne_zero hD pl hτ')
      (residueIs_pord pl) (hD.boundedBelow pl) hD.exists_ne_zero hX
    rw [hD.x] at hm
    rcases (isNormVal_pord pl).nonneg_of_mem hm with h0 | h0
    · exact absurd h0 (one_div_ne_zero (show RatFunc.derivation k τ ≠ 0 by rw [RatFunc.derivation_apply]; exact hne))
    · rw [RatFunc.derivation_apply] at h0
      change 0 ≤ pord pl (1 / RatFunc.formalDeriv τ) at h0
      rw [one_div, (isNormVal_pord pl).inv hne] at h0
      change 0 ≤ -ord (RatFunc k) v (RatFunc.formalDeriv τ) at h0
      omega
  · rw [hd]; exact ord_algebraMap_nonneg v _

end ratFuncFinite

section functionField

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k]
  {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]
  {D : Derivation k F F} (hD : IsDx D)

include hD

/-- **`ord_P (dπ/dx) = 1 - e` over a finite place.** -/
theorem ord_deriv_unif₁ (P : HeightOneSpectrum (chart₁ k F)) {π : F}
    (hπ : pord (Sum.inl P : Place (chart₁ k F) (chart₂ k F)) π = 1) :
    pord (Sum.inl P : Place (chart₁ k F) (chart₂ k F)) (D π) =
      1 - ramificationIdx (algebraMap (chart₁ k (RatFunc k)) (chart₁ k F))
        (below (chart₁ k (RatFunc k)) P).asIdeal P.asIdeal := by
  obtain ⟨τ, hτ, hne, hd0⟩ := exists_unif_finite (below (chart₁ k (RatFunc k)) P)
  have hτ0 : τ ≠ 0 := by rintro rfl; exact hne (by
    have := RatFunc.deriv_algebraMap (K := k) 0; simpa using this)
  have he0 : ramificationIdx (algebraMap (chart₁ k (RatFunc k)) (chart₁ k F)) (below (chart₁ k (RatFunc k)) P).asIdeal
      P.asIdeal ≠ 0 := Ideal.IsDedekindDomain.ramificationIdx_ne_zero_of_liesOver P.asIdeal (below (chart₁ k (RatFunc k)) P).ne_bot
  have h1 := Plucker.ord_algebraMap (A := chart₁ k (RatFunc k)) (B := chart₁ k F) (RatFunc k) F
    P hτ0
  have h2 := Plucker.ord_algebraMap (A := chart₁ k (RatFunc k)) (B := chart₁ k F) (RatFunc k) F
    P hne
  rw [hτ, mul_one] at h1
  rw [hd0, mul_zero] at h2
  have ht0 : algebraMap (RatFunc k) F τ ≠ 0 := (_root_.map_ne_zero _).2 hτ0
  have hord : pord (Sum.inl P : Place (chart₁ k F) (chart₂ k F)) (algebraMap (RatFunc k) F τ) ≠ 0 := by
    change ord F P _ ≠ 0; rw [h1]; exact_mod_cast he0
  obtain ⟨-, h3⟩ := hD.ord_deriv _ hπ ht0 hord
  have h1' : pord (Sum.inl P : Place (chart₁ k F) (chart₂ k F)) (algebraMap (RatFunc k) F τ) =
      _ := h1
  have h2' : pord (Sum.inl P : Place (chart₁ k F) (chart₂ k F))
      (algebraMap (RatFunc k) F (RatFunc.formalDeriv τ)) = _ := h2
  rw [hD, h2', h1'] at h3
  omega

/-- **`ord_P (dπ/dx) = 1 + e` over `∞`.** -/
theorem ord_deriv_unif₂ (P : HeightOneSpectrum (chart₂ k F)) {π : F}
    (hπ : pord (Sum.inr P : Place (chart₁ k F) (chart₂ k F)) π = 1) :
    pord (Sum.inr P : Place (chart₁ k F) (chart₂ k F)) (D π) =
      1 + ramificationIdx (algebraMap (chart₂ k (RatFunc k)) (chart₂ k F))
        (below (chart₂ k (RatFunc k)) P).asIdeal P.asIdeal := by
  have hX0 : algebraMap k[X] (RatFunc k) X ≠ 0 := by
    rw [RatFunc.algebraMap_X]; exact RatFunc.X_ne_zero
  have h1 := Plucker.ord_algebraMap (A := chart₂ k (RatFunc k)) (B := chart₂ k F) (RatFunc k) F
    P hX0
  rw [ord_inftyPlace_X] at h1
  have he0 : ramificationIdx (algebraMap (chart₂ k (RatFunc k)) (chart₂ k F)) (below (chart₂ k (RatFunc k)) P).asIdeal
      P.asIdeal ≠ 0 := Ideal.IsDedekindDomain.ramificationIdx_ne_zero_of_liesOver P.asIdeal (below (chart₂ k (RatFunc k)) P).ne_bot
  have hx : algebraMap (RatFunc k) F (algebraMap k[X] (RatFunc k) X) = algebraMap k[X] F X :=
    (IsScalarTower.algebraMap_apply k[X] (RatFunc k) F X).symm
  rw [hx] at h1
  have ht0 : algebraMap k[X] F X ≠ 0 := by rw [← hx]; exact (_root_.map_ne_zero _).2 hX0
  have hord : pord (Sum.inr P : Place (chart₁ k F) (chart₂ k F)) (algebraMap k[X] F X) ≠ 0 := by
    change ord F P _ ≠ 0; rw [h1]
    have : (0 : ℤ) < (ramificationIdx (algebraMap (chart₂ k (RatFunc k)) (chart₂ k F)) (below (chart₂ k (RatFunc k)) P).asIdeal
      P.asIdeal : ℤ) := Nat.cast_pos.2 (Nat.pos_of_ne_zero he0)
    omega
  obtain ⟨-, h3⟩ := hD.ord_deriv _ hπ ht0 hord
  have h1' : pord (Sum.inr P : Place (chart₁ k F) (chart₂ k F)) (algebraMap k[X] F X) = _ := h1
  have h0 : pord (Sum.inr P : Place (chart₁ k F) (chart₂ k F)) (1 : F) = 0 :=
    (isNormVal_pord _).one
  rw [hD.x, h1', h0] at h3
  omega

omit hD in
theorem dcoeff_add' (D₁ D₂ : Divisor (chart₁ k F) (chart₂ k F)) (q : Place (chart₁ k F) (chart₂ k F)) :
    dcoeff (D₁ + D₂) q = dcoeff D₁ q + dcoeff D₂ q := by
  rcases q with v | v <;> rfl

omit hD in
theorem dcoeff_neg' (D₁ : Divisor (chart₁ k F) (chart₂ k F)) (q : Place (chart₁ k F) (chart₂ k F)) :
    dcoeff (-D₁) q = -dcoeff D₁ q := by
  rcases q with v | v <;> rfl


omit hD in
set_option maxHeartbeats 2000000 in
set_option synthInstance.maxHeartbeats 400000 in
theorem deg_conorm_ratFunc (X0 : Divisor (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k))) :
    deg k (conormDiv (S₁ := chart₁ k F) (S₂ := chart₂ k F) X0) =
      Module.finrank (RatFunc k) F * deg k X0 :=
  deg_conormDiv (F := RatFunc k) (R₁ := chart₁ k (RatFunc k)) (R₂ := chart₂ k (RatFunc k))
    k F (chart₁ k F) (chart₂ k F) X0

set_option maxHeartbeats 1000000 in
set_option synthInstance.maxHeartbeats 400000 in
/-- **The divisor of `dx` has degree `2g - 2`.** There is a divisor `δ` of degree `2g - 2` with
`ord_p (dπ/dx) = -δ(p)` for every uniformizer `π` at every place `p`. -/
theorem exists_divDx : ∃ δ : Divisor (chart₁ k F) (chart₂ k F),
    deg k δ = 2 * genus k F - 2 ∧
      ∀ (p : Place (chart₁ k F) (chart₂ k F)) (π : F), pord p π = 1 → pord p (D π) = -dcoeff δ p := by
  obtain ⟨w₀⟩ := nonempty_inftyPlace (k := k)
  set X0 : Divisor (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k)) := (0, Finsupp.single w₀ 1)
  set C : Divisor (chart₁ k F) (chart₂ k F) :=
    conormDiv (S₁ := chart₁ k F) (S₂ := chart₂ k F) X0
  set Δ := diffDiv (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k)) (chart₁ k F) (chart₂ k F)
  refine ⟨Δ + -(C + C), ?_, ?_⟩
  · have hRH := riemannHurwitz_functionField k (RatFunc k) F
      (closed_of_isAlgClosed' (k := k) (F := RatFunc k)) (closed_of_isAlgClosed' (k := k) (F := F))
    have hg0 : genus k (RatFunc k) = 0 :=
      (genus_of_surjective (K := k) (F := RatFunc k) fun y => ⟨y, rfl⟩).1
    rw [hg0] at hRH
    have hC := deg_conorm_ratFunc (k := k) (F := F) X0
    have hX0 : deg k X0 = 1 := by
      simp only [X0, deg, Finsupp.sum_zero_index, zero_add, Finsupp.sum_single_index, zero_mul,
        one_mul, primeDeg, finrank_residue_eq_one w₀, Nat.cast_one]
    rw [deg_add, deg_neg, deg_add, hC, hX0]
    push_cast at hRH ⊢
    linarith
  · intro p π hπ
    rw [dcoeff_add', dcoeff_neg', dcoeff_add']
    rcases p with P | P
    · rw [ord_deriv_unif₁ hD P hπ]
      have h1 : dcoeff Δ (Sum.inl P) = _ := divOfIdeal_differentIdeal_charZero (k := k)
        (A := chart₁ k (RatFunc k)) (B := chart₁ k F) (RatFunc k) F P
      have h2 : dcoeff C (Sum.inl P) = 0 := by
        change conorm (B := chart₁ k F) (0 : HeightOneSpectrum (chart₁ k (RatFunc k)) →₀ ℤ) P = 0
        rw [conorm_zero, Finsupp.coe_zero, Pi.zero_apply]
      rw [h1, h2]
      ring
    · rw [ord_deriv_unif₂ hD P hπ]
      have h1 : dcoeff Δ (Sum.inr P) = _ := divOfIdeal_differentIdeal_charZero (k := k)
        (A := chart₂ k (RatFunc k)) (B := chart₂ k F) (RatFunc k) F P
      have h2 : dcoeff C (Sum.inr P) = ramificationIdx (algebraMap (chart₂ k (RatFunc k))
          (chart₂ k F)) (below (chart₂ k (RatFunc k)) P).asIdeal P.asIdeal := by
        change conorm (B := chart₂ k F) (Finsupp.single w₀ 1) P = _
        rw [Plucker.conorm_apply, inftyPlace_unique (below (chart₂ k (RatFunc k)) P) w₀,
          Finsupp.single_eq_same, one_mul]
      rw [h1, h2]
      ring

end functionField

end RiemannRoch
