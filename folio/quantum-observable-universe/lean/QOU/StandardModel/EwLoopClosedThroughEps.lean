import QOU.StandardModel.VevDoubletLoopClosure

/-!
# The named premise `EwLoopClosedThroughEps`: the vev loop is closed through ε

`VevDoubletLoopClosure` proves that one loop of the rank-two `V` has two closures: through the
axiom-5 volume form ε with straight snakes, value `-[2]` (`eps_loop`), and through the pivotal
evaluation ev, value `+[2]` (`pivotal_loop`). It also proves that the closure decides the sign
(`sigma_eq_closure_sign`). Which closure the electroweak vev loop uses is not derived: for the vev
loop both closures are `SU(2)`-invariant, and the ε closure needs a hypercharge-blind loop content
(`eps_closure_hypercharge_vanish`).

Owner choice 2026-12-19 (01:09Z), "Keep ε as a named premise": the vev loop sign `σ = -1` is stated
as the hypothesis class `EwLoopClosedThroughEps` (no instance). Under the interim owner ruling
2026-12-19 (12:16Z, "Switch to σ=+1", `docs/audits/2026-12-19-vev-loop-sign-plus.md`), the active
fixed-point sign was temporarily `ewLoopSign = +1`. Following the custodial `SU(2)_L × SU(2)_R`
bidoublet closure discharging Obstructions 1 & 2 (`QOU.StandardModel.ElectroweakVevCustodialClosure`,
PR #18917), owner ruling 2026-12-24 (22:35Z, "promote the σ = -1 custodial") restored the active
production sign to `ewLoopSign = -1`.

* `eps_closure_iff_sigma_neg_one`: with `[2] = q + qi` cancellable, a signed loop `σ [2]` is the ε
  loop exactly when `σ = -1`. So "closed through ε" and "σ = -1" are one statement.
* `ewLoopClosedThroughEps_signs`: under the premise, `σ_vev = -1` and `σ_em = +1`.

Over a commutative ring, inverses as explicit witnesses. No `sorry`, no measured value.
-/

set_option autoImplicit false

namespace QOU.StandardModel.VevDoubletLoopClosure

variable {R : Type*} [CommRing R]

/-- **ε closure ⟺ σ = -1.** With `[2] = q + qi` cancellable, `σ [2]` equals the ε loop exactly
when `σ = -1`. -/
theorem eps_closure_iff_sigma_neg_one (q qi σ : R)
    (h2 : ∀ x : R, x * (q + qi) = 0 → x = 0) :
    σ * (q + qi) = loopEps q qi ↔ σ = -1 := by
  rw [eps_loop]
  constructor
  · intro h
    exact sigma_eq_closure_sign σ (-1) (q + qi) h2 (by linear_combination h)
  · rintro rfl
    ring

/-- **`EwLoopClosedThroughEps` (named premise, §3b-cond, NO instance).** The electroweak vev
self-energy loop is a hypercharge-blind `V`-loop closed through the axiom-5 volume form ε with
straight snakes, so its signed value `σ_vev [2]` is the ε loop; the electromagnetic loop is closed
through ev, so its signed value `σ_em [2]` is the pivotal loop. For EM the ev closure is forced
when the loop content is `U(1)`-charged; for the vev loop both closures are `SU(2)`-invariant,
and choosing ε is the sign choice itself. -/
class EwLoopClosedThroughEps (q qi σvev σem : R) : Prop where
  /-- The vev loop is closed through ε. -/
  vev_closed_by_eps : σvev * (q + qi) = loopEps q qi
  /-- The electromagnetic loop is closed through ev (the pivotal trace of `K`). -/
  em_closed_by_ev : σem * (q + qi) = ∑ i, entry (Kpiv q qi) i i

/-- **Signs under the named premise.** With `[2]` cancellable, `EwLoopClosedThroughEps` gives
`σ_vev = -1` and `σ_em = +1`. -/
theorem ewLoopClosedThroughEps_signs (q qi σvev σem : R)
    [h : EwLoopClosedThroughEps q qi σvev σem]
    (h2 : ∀ x : R, x * (q + qi) = 0 → x = 0) :
    σvev = -1 ∧ σem = 1 := by
  refine ⟨(eps_closure_iff_sigma_neg_one q qi σvev h2).1 h.vev_closed_by_eps, ?_⟩
  have hem := h.em_closed_by_ev
  rw [pivotal_loop] at hem
  exact sigma_eq_closure_sign σem 1 (q + qi) h2 (by linear_combination hem)

end QOU.StandardModel.VevDoubletLoopClosure
