import MathlibExt.DualQuasiBialgebra.BraidedIntegral
import Mathlib.RingTheory.Bialgebra.GroupLike
import MathlibExt.TileIntegral.Basic

/-!
# The integral of a Hopf algebra on its charge lines

Let `H` be a Hopf algebra over a commutative ring and `h` an invariant integral on it with `h 1 = 1`. A charge line is
a group-like element. If a group `E` of charges gives lines that are linearly independent over the scalars, then `h` is
`1` on the trivial line and `0` on every other one (`integral_line`). So on sums of lines the integral is the constant
term, and the results of `MathlibExt.TileIntegral` hold for it (`hopf_nahm_exact`).

Two things are assumed and not proved here: that the integral exists with `h 1 = 1`, and that the lines are independent.
-/

set_option autoImplicit false

open HopfTransmutation TensorProduct

namespace MathlibExt.TileIntegral

universe u
variable {R H : Type u} [CommRing R] [Ring H] [HopfAlgebra R H] {h : H →ₗ[R] R}

/-- An invariant integral of a group-like element is a multiple of `1` and of the element. -/
theorem integral_smul_groupLike (hh : Integral h) {g : H} (hg : IsGroupLikeElem R g) : h g • g = h g • (1 : H) := by
  have := hh.left g
  rwa [hg.comul_eq_tmul_self, TensorProduct.map_tmul, TensorProduct.rid_tmul, LinearMap.id_apply] at this

variable {E : Type*} [AddCommGroup E] [DecidableEq E] {line : E → H}

/-- **The integral is the constant term on charge lines.** -/
theorem integral_line (hh : Integral h) (h1 : h 1 = 1) (hg : ∀ e, IsGroupLikeElem R (line e)) (h0 : line 0 = 1)
    (hi : LinearIndependent R line) (e : E) : h (line e) = if e = 0 then 1 else 0 := by
  split_ifs with he
  · rw [he, h0, h1]
  · have e1 := integral_smul_groupLike hh (hg e)
    rw [← h0] at e1
    have hp : LinearIndependent R ![line e, line 0] := by
      have := hi.comp ![e, 0] (by
        intro i j hij; fin_cases i <;> fin_cases j <;> simp_all [eq_comm])
      convert this using 1
      ext i; fin_cases i <;> rfl
    exact (LinearIndependent.pair_iff.1 hp (h (line e)) (-h (line e)) (by rw [e1, neg_smul, add_neg_cancel])).1

variable {ι : Type*} [Fintype ι]

/-- **Nahm's equation for the integral of a Hopf algebra**, exact in the parameters of the tiles. -/
theorem hopf_nahm_exact (hh : Integral h) (h1 : h 1 = 1) (hg : ∀ e, IsGroupLikeElem R (line e)) (h0 : line 0 = 1)
    (hi : LinearIndependent R line) (ℓ : (ι → ℤ) →+ E) {q : ι → Rˣ} {f : ι → ℤ → R} (hf : ∀ a, IsTile (q a) (f a))
    {b : ι → ι → Rˣ} {g : (ι → ℤ) → Rˣ} (hb' : IsTwist b g) {A : ι → ι → ℤ} (hb : ∀ i j, b i j = q j ^ A i j)
    {m : ι → ℤ} (hm : ℓ m = 0) (n : ι → ℤ) :
    lhs q m (fun a => q a ^ n a) * integral h line ℓ f g n =
      rhs q (g m) A m (fun a => q a ^ n a) * integral h line ℓ f g (n - m) :=
  nahm_exact (integral_line hh h1 hg h0 hi) ℓ hf hb' hb hm n

end MathlibExt.TileIntegral
