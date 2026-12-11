import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune.NzQLeOfVolLe

/-!
# One horn for the twist family: Neumann–Zagier deficits order and prune twist knots

Human statement. Write `V(n)` for the hyperbolic volume of the twist knot `K_n`
(the `(1, n)` filling of the Whitehead link `W`) and `V∞ = Vol(W) = 4G`. Neumann–Zagier
(1985) give `V∞ − V(n) = π²/Q(1, n) + O(1/Q²)`. We state the *effective* form of that
expansion as a named hypothesis `NZDeficit V V∞ C Q₀`:
for every `n ≠ 0` with `Q(1, n) ≥ Q₀`, `|V∞ − V(n) − π²/Q| ≤ C/Q²`.
It is **not** an axiom: it is the hypothesis this file is conditional on, and is the
target of the proof programme in the audit
`docs/audits/2026-12-04-twist-filling-horn-prune.md`.

Under it:

* `vol_lt_of_nzDeficit` : if `Q₀ ≤ Q(n) < Q(m)` and the leading deficit gap beats the
  error, `π²(1/Q(n) − 1/Q(m)) > C(1/Q(n)² + 1/Q(m)²)`, then `V(n) < V(m)`.
* `nzQ_le_of_vol_le` (**census pruning**) : if `V(n) ≤ V*` with `V* < V∞`, then
  `Q(1, n) ≤ (π² + C/Q₀)/(V∞ − V*)`. Combined with `Q = ((2c−3)²+1)/4`
  (`TwistFillingQuadratic.nzQ_twist`), a census search for knots of volume `≤ V*` meets
  only finitely many twist knots, with an explicit crossing-number cut-off.
* `deficit_pos_of_nzDeficit` : `V(n) < V∞` once `Q ≥ max Q₀ (C/π²)` (strict inequality
  when `Q > C/π²`).

Horn reading: the deficits `π²/Q ≍ π²/c²` are the summable "volume" of the horn whose
mouth is the Whitehead cusp; the crossing number is the divergent "length".

-- Ref: [neumann-zagier1985] Neumann, Zagier, Topology 24 (1985) 307–332.
-- Ref: [purcell2008] Purcell, Cusp shapes under cone deformation.

Archimedean step: T3 crossing_bound_of_vol_le

The earlier statements of this file are a chain of modules under
`TwistFillingHornPrune/`, one archimedean statement each (`qou-lean-rules` §7e).
-/

set_option autoImplicit false

namespace QOU.Transcendental.TwistFillingHornPrune

open Real QOU.Core.TwistFillingQuadratic

/-- Pruning in the crossing number: with `Q = ((2c−3)²+1)/4`, a twist knot of volume `≤ V*`
has `(2c − 3)² + 1 ≤ 4(π² + C/Q₀)/(V∞ − V*)`. -/
theorem crossing_bound_of_vol_le {V : ℤ → ℝ} {Vinf C Q₀ Vstar : ℝ}
    (h : NZDeficit V Vinf C Q₀) (hQ₀ : 0 < Q₀) (hC : 0 ≤ C) {n : ℤ} (hn : n ≠ 0)
    (hQ : Q₀ ≤ Qr n) (hV : V n ≤ Vstar) (hstar : Vstar < Vinf) :
    ((2 * crossing n - 3 : ℤ) : ℝ) ^ 2 + 1 ≤ 4 * ((π ^ 2 + C / Q₀) / (Vinf - Vstar)) := by
  have := nzQ_le_of_vol_le h hQ₀ hC hn hQ hV hstar
  unfold Qr at this
  rw [nzQ_twist n hn] at this
  unfold qOfCrossing at this
  push_cast at this ⊢
  linarith

end QOU.Transcendental.TwistFillingHornPrune
