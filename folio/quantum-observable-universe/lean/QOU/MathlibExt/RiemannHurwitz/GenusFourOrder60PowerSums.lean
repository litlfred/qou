import QOU.MathlibExt.RiemannHurwitz.GenusFourOrder60Differential
import QOU.MathlibExt.RiemannHurwitz.GenusFourOrder60Hurwitz
import QOU.MathlibExt.Plucker.Main

/-!
# Invariant functions with bounded poles vanish

`E / k(x)` is a Galois extension of function fields over an algebraically closed field of
characteristic zero, with group `G`. Fix a nonzero differential `ω₀` of `k(x)` with divisor `W₀`,
and let `δ = conorm W₀ + 𝔇` be the divisor of its cotrace to `E`.

* `ncard_le_deg`: an effective divisor has degree at least the number of points where it is
  positive.
* `dcoeff_cotraceDiv`: **`δ(P) = e_P (W₀(v) + 1) - 1`**, `v` the place under `P`.
* `smul_mem_L_cotraceDiv`: `L(δ)` is stable under `G`.
* `ncard_le_of_mem_L`: if `s ∈ k(x)`, `s ≠ 0`, lies in `L(j δ)`, then at most `j (2g - 2)` points
  have a stabiliser whose order does not divide `j`. At such a point
  `ord_P s + j δ(P) = e_P (ord_v s + j W₀(v) + j) - j` is positive.
* `eq_zero_of_mem_L`: in genus `4` with at least `24` points whose stabiliser has order `5`,
  `s ∈ L(j δ)` with `1 ≤ j ≤ 3` forces `s = 0`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction Ideal

namespace RiemannRoch

section degree

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- The degree of a divisor given as a function on places. -/
theorem deg_divEquiv (f : Place (chart₁ k F) (chart₂ k F) →₀ ℤ) :
    deg k (divEquiv k F f) = f.sum fun p n => n * placeDeg k (chart₁ k F) (chart₂ k F) p := by
  induction f using Finsupp.induction_linear with
  | zero => rw [map_zero, Finsupp.sum_zero_index]; simp [deg]
  | add f g hf hg =>
    rw [map_add, deg_add, hf, hg, Finsupp.sum_add_index' (fun _ => zero_mul _)
      (fun _ _ _ => add_mul _ _ _)]
  | single p n => rw [deg_divEquiv_single, Finsupp.sum_single_index (zero_mul _)]

theorem dcoeff_zero' (p : Place (chart₁ k F) (chart₂ k F)) :
    dcoeff (0 : Divisor (chart₁ k F) (chart₂ k F)) p = 0 := by
  rcases p with v | v <;> rfl

variable [IsAlgClosed k]

/-- **An effective divisor is at least as large as its support.** If `Q ≥ 0` and `Q(P) ≥ 1` on
`S`, then `|S| ≤ deg Q`. -/
theorem ncard_le_deg {Q : Divisor (chart₁ k F) (chart₂ k F)} (hQ : 0 ≤ Q)
    {S : Set (Place (chart₁ k F) (chart₂ k F))} (hS : ∀ P ∈ S, 1 ≤ dcoeff Q P) :
    (S.ncard : ℤ) ≤ deg k Q := by
  set f := (divEquiv k F).symm Q with hf
  have hQf : Q = divEquiv k F f := by rw [hf, AddEquiv.apply_symm_apply]
  have hfp : ∀ p, f p = dcoeff Q p := fun p => by rw [hQf, dcoeff_divEquiv]
  have h0 : ∀ p, 0 ≤ f p := fun p => by
    have := (dcoeff_le.1 hQ) p
    rw [dcoeff_zero'] at this
    rw [hfp]; exact this
  have hsub : S ⊆ (f.support : Set _) := fun P hP => by
    rw [Finset.mem_coe, Finsupp.mem_support_iff, hfp]
    have := hS P hP
    omega
  have h1 : S.ncard ≤ f.support.card := by
    rw [← Set.ncard_coe_finset]
    exact Set.ncard_le_ncard hsub (Finset.finite_toSet _)
  rw [hQf, deg_divEquiv, Finsupp.sum]
  calc (S.ncard : ℤ) ≤ f.support.card := by exact_mod_cast h1
    _ = ∑ p ∈ f.support, (1 : ℤ) := by simp
    _ ≤ ∑ p ∈ f.support, f p * placeDeg k (chart₁ k F) (chart₂ k F) p := by
      refine Finset.sum_le_sum fun p hp => ?_
      rw [placeDeg_eq_one, Nat.cast_one, mul_one]
      have h2 := Finsupp.mem_support_iff.1 hp
      have h3 := h0 p
      omega

end degree

section galois

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E]
  [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E]
  [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E] [IsGalois (RatFunc k) E]

set_option maxHeartbeats 1000000 in
/-- **The divisor of the cotrace.** `δ(P) = e_P (W₀(v) + 1) - 1`, `v` the place under `P` and
`e_P` its ramification index. -/
theorem dcoeff_cotraceDiv (W₀ : Divisor (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k)))
    (P : Place (chart₁ k E) (chart₂ k E)) :
    dcoeff (cotraceDiv k E W₀) P = placeIdx k (RatFunc k) E (under k (RatFunc k) P) *
      (dcoeff W₀ (under k (RatFunc k) P) + 1) - 1 := by
  rcases P with P | P
  · have h1 : dcoeff (cotraceDiv k E W₀) (Sum.inl P) = conorm (B := chart₁ k E) W₀.1 P +
        divOfIdeal (differentIdeal (chart₁ k (RatFunc k)) (chart₁ k E)) P := rfl
    have h2 : placeIdx k (RatFunc k) E (under k (RatFunc k) (Sum.inl P)) =
        ramificationIdx (algebraMap (chart₁ k (RatFunc k)) (chart₁ k E))
          (below (chart₁ k (RatFunc k)) P).asIdeal P.asIdeal :=
      ramificationIdxIn_eq_ramificationIdx (below (chart₁ k (RatFunc k)) P).asIdeal P.asIdeal
        (RatFunc k) E
    rw [h1, h2, Plucker.conorm_apply, divOfIdeal_differentIdeal_charZero (k := k)
      (A := chart₁ k (RatFunc k)) (B := chart₁ k E) (RatFunc k) E P]
    change _ = _ * (W₀.1 (below (chart₁ k (RatFunc k)) P) + 1) - 1
    ring
  · have h1 : dcoeff (cotraceDiv k E W₀) (Sum.inr P) = conorm (B := chart₂ k E) W₀.2 P +
        divOfIdeal (differentIdeal (chart₂ k (RatFunc k)) (chart₂ k E)) P := rfl
    have h2 : placeIdx k (RatFunc k) E (under k (RatFunc k) (Sum.inr P)) =
        ramificationIdx (algebraMap (chart₂ k (RatFunc k)) (chart₂ k E))
          (below (chart₂ k (RatFunc k)) P).asIdeal P.asIdeal :=
      ramificationIdxIn_eq_ramificationIdx (below (chart₂ k (RatFunc k)) P).asIdeal P.asIdeal
        (RatFunc k) E
    rw [h1, h2, Plucker.conorm_apply, divOfIdeal_differentIdeal_charZero (k := k)
      (A := chart₂ k (RatFunc k)) (B := chart₂ k E) (RatFunc k) E P]
    change _ = _ * (W₀.2 (below (chart₂ k (RatFunc k)) P) + 1) - 1
    ring

variable {G : Subgroup (E ≃ₐ[k] E)}
  (hH : ∀ σ : E ≃ₐ[k] E, σ ∈ G ↔
    ∀ x : RatFunc k, σ (algebraMap (RatFunc k) E x) = algebraMap (RatFunc k) E x)
include hH

/-- `σ f` has at `P` the order of `f` at the point `σ⁻¹ P`. -/
theorem pord_smul (σ : E ≃ₐ[k] E) (f : E) (P Q : Place (chart₁ k E) (chart₂ k E))
    (hQ : toPoint Q = σ⁻¹ • toPoint P) : pord P (σ f) = pord Q f := by
  change (toPoint P).1 (σ f) = (toPoint Q).1 f
  rw [hQ, smul_apply]
  rfl

/-- **`L(δ)` is stable under `G`.** -/
theorem smul_mem_L_cotraceDiv (W₀ : Divisor (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k)))
    {f : E} (hf : f ∈ L k E (cotraceDiv k E W₀)) {σ : E ≃ₐ[k] E} (hσ : σ ∈ G) :
    σ f ∈ L k E (cotraceDiv k E W₀) := by
  rcases eq_or_ne f 0 with h0 | h0
  · rw [h0, map_zero]; exact Submodule.zero_mem _
  have hσ0 : σ f ≠ 0 := (map_ne_zero_iff _ σ.injective).2 h0
  rw [mem_L_iff_pord h0] at hf
  rw [mem_L_iff_pord hσ0]
  intro P
  obtain ⟨Q, hQ⟩ := (toPoint_bijective (k := k) (E := E)).2 (σ⁻¹ • toPoint P)
  have hu : under k (RatFunc k) Q = under k (RatFunc k) P :=
    (mem_orbit_iff_under hH P Q).1 ⟨⟨σ⁻¹, G.inv_mem hσ⟩, hQ.symm⟩
  rw [pord_smul hH σ f P Q hQ, dcoeff_cotraceDiv, ← hu, ← dcoeff_cotraceDiv]
  exact hf Q

/-- **Counting points against a pole bound.** If `s ∈ k(x)`, `s ≠ 0`, lies in `L(j δ)`, then at
most `j (2g - 2)` points have a stabiliser whose order does not divide `j`. -/
theorem ncard_le_of_mem_L {ω₀ : Module.Dual k (RatFunc k)}
    {W₀ : Divisor (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k))} (hω₀ : ω₀ ≠ 0)
    (hW₀ : ∀ D, ω₀ ∈ Ω k (RatFunc k) D ↔ D ≤ W₀) {s : RatFunc k} (hs : s ≠ 0) {j : ℕ}
    (hj : algebraMap (RatFunc k) E s ∈ L k E (j • cotraceDiv k E W₀))
    {S : Set (curvePoints k E)} (hS : ∀ ν ∈ S, ¬ Nat.card (stabilizer G ν) ∣ j) :
    (S.ncard : ℤ) ≤ j * (2 * genus k E - 2) := by
  have hk := closed_of_isAlgClosed' (k := k) (F := E)
  obtain ⟨P₀⟩ := nonempty_place₁ k E
  set δ := cotraceDiv k E W₀ with hδ
  have hs' : algebraMap (RatFunc k) E s ≠ 0 :=
    (map_ne_zero_iff _ (algebraMap (RatFunc k) E).injective).2 hs
  -- the degree of `δ`
  have hdeg : deg k δ = 2 * genus k E - 2 := by
    have := deg_canonical _ (eulerChar_genus k E hk) (L_zero_eq k E hk) P₀
      (cotrace_ne_zero (E := E) hω₀) (cotrace_canonical hW₀)
    rw [this]; ring
  -- the effective divisor `j δ + div s`
  set Q := j • δ + -pdiv (chart₁ k E) (chart₂ k E) (algebraMap (RatFunc k) E s) with hQ
  have hQP : ∀ P, dcoeff Q P = j * dcoeff δ P + pord P (algebraMap (RatFunc k) E s) := fun P => by
    rw [hQ, dcoeff_add', dcoeff_neg', dcoeff_nsmul, Plucker.dcoeff_pdiv, neg_neg]
  have hQ0 : 0 ≤ Q := by
    rw [dcoeff_le]
    intro P
    rw [dcoeff_zero', hQP]
    have := (mem_L_iff_pord hs').1 hj P
    rw [dcoeff_nsmul] at this
    linarith
  have hT : ∀ P ∈ toPoint ⁻¹' S, 1 ≤ dcoeff Q P := fun P hP => by
    have hnd := hS _ hP
    rw [card_stabilizer hH P] at hnd
    set e := placeIdx k (RatFunc k) E (under k (RatFunc k) P)
    have h1 : dcoeff Q P = e * (j * (dcoeff W₀ (under k (RatFunc k) P) + 1) +
        pord (under k (RatFunc k) P) s) - j := by
      rw [hQP, hδ, dcoeff_cotraceDiv, pord_algebraMap P hs]
      ring
    have h2 : 0 ≤ dcoeff Q P := by
      have := (dcoeff_le.1 hQ0) P
      rwa [dcoeff_zero'] at this
    by_contra h3
    have h4 : (j : ℤ) = e * (j * (dcoeff W₀ (under k (RatFunc k) P) + 1) +
        pord (under k (RatFunc k) P) s) := by linarith
    exact hnd (Int.natCast_dvd_natCast.1 ⟨_, h4⟩)
  have h1 := ncard_le_deg hQ0 hT
  have h2 : (toPoint ⁻¹' S).ncard = S.ncard :=
    Set.ncard_preimage_of_injective_subset_range (toPoint_bijective (k := k) (E := E)).1
      (fun ν _ => (toPoint_bijective (k := k) (E := E)).2 ν)
  rw [h2, hQ, deg_add, deg_neg, deg_nsmul', deg_pdiv k E hs', hdeg] at h1
  linarith

/-- **The power sums vanish.** In genus `4`, with at least `24` points whose stabiliser has order
`5`, a function `s ∈ k(x)` in `L(j δ)` with `1 ≤ j ≤ 3` is zero: there are more such points
than `j (2g - 2) = 6 j`. -/
theorem eq_zero_of_mem_L {ω₀ : Module.Dual k (RatFunc k)}
    {W₀ : Divisor (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k))} (hω₀ : ω₀ ≠ 0)
    (hW₀ : ∀ D, ω₀ ∈ Ω k (RatFunc k) D ↔ D ≤ W₀) (hg : genus k E = 4)
    (h5 : 24 ≤ {ν : curvePoints k E | Nat.card (stabilizer G ν) = 5}.ncard)
    {s : RatFunc k} {j : ℕ} (hj1 : 1 ≤ j) (hj3 : j ≤ 3)
    (hj : algebraMap (RatFunc k) E s ∈ L k E (j • cotraceDiv k E W₀)) : s = 0 := by
  by_contra hs
  have h := ncard_le_of_mem_L hH hω₀ hW₀ hs hj
    (S := {ν : curvePoints k E | Nat.card (stabilizer G ν) = 5}) fun ν hν => by
      have h5' : Nat.card (stabilizer G ν) = 5 := hν
      rw [h5']; omega
  rw [hg] at h
  have h' : (24 : ℤ) ≤ ({ν : curvePoints k E | Nat.card (stabilizer G ν) = 5}.ncard : ℤ) := by
    exact_mod_cast h5
  have hj' : (j : ℤ) ≤ 3 := by exact_mod_cast hj3
  push_cast at h
  linarith

end galois

end RiemannRoch
