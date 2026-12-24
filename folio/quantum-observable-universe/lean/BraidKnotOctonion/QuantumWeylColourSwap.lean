import BraidKnotOctonion.JimboGl3Singlet
import BraidKnotOctonion.ColourRelabel

/-!
# Lusztig's quantum Weyl colour swap keeps the colour singlet

`Tw q` is the action on `V^{⊗3}` (`V = K³`) of Lusztig's quantum Weyl element `T` for the
simple root `α₀` of `U_q(gl₃)` (colours `0 ↔ 1`), written out entry by entry. On `V` it is the
corrected swap `e₀ ↦ −q e₁, e₁ ↦ e₀, e₂ ↦ e₂`. The table below was produced by the exact probe
`computations/braiding/quantum_weyl_colour_swap_probe.py` from Lusztig's formula
`T v = Σ_{a−b+c=−n} (−1)^b q^{b−ac} E^{(a)} F^{(b)} E^{(c)} v` (\cite{lusztig1993}, 5.2.1)
with the coproduct of `JimboGl3Singlet`. That identification is proved in
`QuantumWeylColourSwapLusztig.Tw_eq_lusztig`; this file proves, about `Tw` as defined here:

* `Tw` commutes with both Jimbo braidings (`Tw_R12`, `Tw_R23`);
* `Tw` fixes the colour singlet exactly (`Tw_eps`), for every `q`;
* `Tw` is not a scalar multiple of the bare relabelling unless `q² = 1` (`Tw_not_swap`).

Contrast: the bare relabelling keeps `ε_q` only at `q² = 1`
(`QOU.Braiding.ColourRelabel.swap01_eps_proportional_iff`). Bean `qou-et5f`.
-/

namespace QOU.Braiding.QuantumWeylColourSwap

open QOU.Braiding.JimboGl3Singlet QOU.Braiding.ColourRelabel

variable {K : Type*} [CommRing K]

/-- Lusztig's quantum Weyl element for the colour swap `0 ↔ 1`, acting on `V^{⊗3}`. -/
def Tw (q : K) (w : T3 K) : T3 K := fun a b c =>
  if a = 0 ∧ b = 0 ∧ c = 0 then w 1 1 1
  else if a = 0 ∧ b = 0 ∧ c = 1 then (-q) * w 1 1 0
  else if a = 0 ∧ b = 0 ∧ c = 2 then w 1 1 2
  else if a = 0 ∧ b = 1 ∧ c = 0 then (-q) * w 1 0 1 + (1 - q^2) * w 1 1 0
  else if a = 0 ∧ b = 1 ∧ c = 1 then (q^2) * w 1 0 0
  else if a = 0 ∧ b = 1 ∧ c = 2 then (-q) * w 1 0 2
  else if a = 0 ∧ b = 2 ∧ c = 0 then w 1 2 1
  else if a = 0 ∧ b = 2 ∧ c = 1 then (-q) * w 1 2 0
  else if a = 0 ∧ b = 2 ∧ c = 2 then w 1 2 2
  else if a = 1 ∧ b = 0 ∧ c = 0 then (-q) * w 0 1 1 + (1 - q^2) * w 1 0 1 + (-q^3 + q) * w 1 1 0
  else if a = 1 ∧ b = 0 ∧ c = 1 then (q^2) * w 0 1 0 + (q^3 - q) * w 1 0 0
  else if a = 1 ∧ b = 0 ∧ c = 2 then (-q) * w 0 1 2 + (1 - q^2) * w 1 0 2
  else if a = 1 ∧ b = 1 ∧ c = 0 then (q^2) * w 0 0 1 + (q^3 - q) * w 0 1 0 + (q^4 - q^2) * w 1 0 0
  else if a = 1 ∧ b = 1 ∧ c = 1 then (-q^3) * w 0 0 0
  else if a = 1 ∧ b = 1 ∧ c = 2 then (q^2) * w 0 0 2
  else if a = 1 ∧ b = 2 ∧ c = 0 then (-q) * w 0 2 1 + (1 - q^2) * w 1 2 0
  else if a = 1 ∧ b = 2 ∧ c = 1 then (q^2) * w 0 2 0
  else if a = 1 ∧ b = 2 ∧ c = 2 then (-q) * w 0 2 2
  else if a = 2 ∧ b = 0 ∧ c = 0 then w 2 1 1
  else if a = 2 ∧ b = 0 ∧ c = 1 then (-q) * w 2 1 0
  else if a = 2 ∧ b = 0 ∧ c = 2 then w 2 1 2
  else if a = 2 ∧ b = 1 ∧ c = 0 then (-q) * w 2 0 1 + (1 - q^2) * w 2 1 0
  else if a = 2 ∧ b = 1 ∧ c = 1 then (q^2) * w 2 0 0
  else if a = 2 ∧ b = 1 ∧ c = 2 then (-q) * w 2 0 2
  else if a = 2 ∧ b = 2 ∧ c = 0 then w 2 2 1
  else if a = 2 ∧ b = 2 ∧ c = 1 then (-q) * w 2 2 0
  else if a = 2 ∧ b = 2 ∧ c = 2 then w 2 2 2
  else 0

/-- The quantum Weyl swap fixes the colour singlet, for every unit `q`. -/
theorem Tw_eps (q : K) (hq : IsUnit q) : Tw q (eps q) = eps q := by
  funext a b c
  have hi := Ring.mul_inverse_cancel q hq
  fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [Tw, eps] <;> grind

/-- The quantum Weyl swap commutes with the braiding on the first two factors. -/
theorem Tw_R12 (q : K) (hq : IsUnit q) (w : T3 K) : R12 q (Tw q w) = Tw q (R12 q w) := by
  funext a b c
  have hi := Ring.mul_inverse_cancel q hq
  fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [Tw, R12, R] <;> grind

/-- The quantum Weyl swap commutes with the braiding on the last two factors. -/
theorem Tw_R23 (q : K) (hq : IsUnit q) (w : T3 K) : R23 q (Tw q w) = Tw q (R23 q w) := by
  funext a b c
  have hi := Ring.mul_inverse_cancel q hq
  fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [Tw, R23, R] <;> grind

/-- `Tw` is not a scalar multiple of the bare colour relabelling unless `q² = 1`. -/
theorem Tw_not_swap (q : K) (c : K) (H : ∀ w, Tw q w = fun a b d => c * swapT w a b d) :
    q ^ 2 = 1 := by
  -- test on the basis tensor e₁₁₀ and read the (0,1,0) entry
  let e : T3 K := fun a b d => if a = 1 ∧ b = 1 ∧ d = 0 then 1 else 0
  have h := congrFun (congrFun (congrFun (H e) 0) 1) 0
  simp [Tw, swapT, sw, e] at h
  linear_combination -h

/-- The three claims of `prop:quantum-weyl-colour-swap` together: for a unit `q`, `Tw q`
commutes with both Jimbo braidings, fixes the colour singlet, and is a scalar multiple of
the bare colour relabelling only if `q² = 1`. -/
theorem quantum_weyl_colour_swap (q : K) (hq : IsUnit q) :
    (∀ w : T3 K, R12 q (Tw q w) = Tw q (R12 q w) ∧ R23 q (Tw q w) = Tw q (R23 q w)) ∧
    Tw q (eps q) = eps q ∧
    (∀ c : K, (∀ w, Tw q w = fun a b d => c * swapT w a b d) → q ^ 2 = 1) :=
  ⟨fun w => ⟨Tw_R12 q hq w, Tw_R23 q hq w⟩, Tw_eps q hq, fun c H => Tw_not_swap q c H⟩

end QOU.Braiding.QuantumWeylColourSwap
