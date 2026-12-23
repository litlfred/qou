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

end RiemannRoch
