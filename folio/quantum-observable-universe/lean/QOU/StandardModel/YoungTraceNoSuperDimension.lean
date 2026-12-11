import Mathlib.Tactic

/-!
# The `(1, 0, −1)` trace is not a super-dimension trace

The α_em linchpin needs the functional on `H₃` with block weights
`(w_(3), w_(2,1), w_(1³)) = (1, 0, −1)`
(`QOU.AlphaEM.T35TenLinchpin.t35_weights_unique`). A Schur–Weyl (super)trace
on `V^{⊗3}` has block weights equal to the (super)dimensions of the Schur
functors `S_λ V`. Cleared by `6` at `q = 1`, these are polynomials in `d = sdim V`
over any characteristic-zero integral domain `K`:

* `6 · dim S_(3) V   = d(d+1)(d+2)`
* `6 · dim S_(2,1) V = 2d(d−1)(d+1)`
* `6 · dim S_(1³) V  = d(d−1)(d−2)`

`no_superdim_gives_young_trace`: no `d` makes these proportional to
`(1, 0, −1)` with a nonzero scale. So no single super vector space supplies
the weights through its supertrace. The `q`-deformed case and the
`U_q(gl(1|1))` weight-sector decomposition are checked exactly in
`computations/alpha_em/photon_gl11_supertrace_weights_probe.py`.
-/

namespace QOU.AlphaEM.YoungTrace

variable {K : Type*} [CommRing K] [IsDomain K] [CharZero K]

/-- Cleared Schur-functor dimensions `6 · dim S_λ V` at `q = 1`, as polynomials in `d = sdim V`. -/
def dimSym (d : K) : K := d * (d + 1) * (d + 2)
def dimHook (d : K) : K := 2 * d * (d - 1) * (d + 1)
def dimAlt (d : K) : K := d * (d - 1) * (d - 2)

/-- **No super-dimension gives weights `6c · (1, 0, −1)` with `c ≠ 0`.** -/
theorem no_superdim_gives_young_trace (d c : K) (hc : c ≠ 0) :
    ¬ (dimSym d = 6 * c ∧ dimHook d = 0 ∧ dimAlt d = -(6 * c)) := by
  rintro ⟨h3, h21, h111⟩
  unfold dimSym dimHook dimAlt at *
  have h2_ne : (2 : K) ≠ 0 := by norm_num
  have h6_ne : (6 : K) ≠ 0 := by norm_num
  have h6c_ne : 6 * c ≠ 0 := mul_ne_zero h6_ne hc
  have hz : d * (d - 1) * (d + 1) = 0 := by
    have hrew : (2 : K) * (d * (d - 1) * (d + 1)) = 0 := by linear_combination h21
    exact (mul_eq_zero.mp hrew).resolve_left h2_ne
  rcases mul_eq_zero.mp hz with h | h
  · rcases mul_eq_zero.mp h with h0 | h1
    · subst h0; apply h6c_ne; rw [← h3]; ring
    · have hd1 : d = 1 := by linear_combination h1
      subst hd1; apply h6c_ne; linear_combination h111
  · have hdm1 : d = -1 := by linear_combination h
    subst hdm1; apply h6c_ne; rw [← h3]; ring

end QOU.AlphaEM.YoungTrace
