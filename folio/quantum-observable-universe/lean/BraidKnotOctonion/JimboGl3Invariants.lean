import BraidKnotOctonion.JimboGl3Singlet

/-!
# The colour singlets of `V^{⊗3}` are the `U_q(𝔤𝔩₃)`-invariants, over a commutative ring

Serves `prop:colour-singlet-invariants` (bean `qou-o6n0`).

`JimboGl3Singlet` characterises the singlet line `K·ε_q ⊂ V^{⊗3}`, `V = K³`, as the joint
`−q⁻¹`-eigenspace of the braid generators, and shows that the three-fold coproducts of `E_i`, `F_i`
kill `ε_q`. This file proves the converse that makes "colour singlet" mean "invariant", ring-first:
over a commutative ring `R` with `q` a unit (`q * qi = 1`), the operators below are the three-fold
coproducts `Δ²E_i = E_i ⊗ K_i ⊗ K_i + 1 ⊗ E_i ⊗ K_i + 1 ⊗ 1 ⊗ E_i` and
`Δ²F_i = F_i ⊗ 1 ⊗ 1 + K_i⁻¹ ⊗ F_i ⊗ 1 + K_i⁻¹ ⊗ K_i⁻¹ ⊗ F_i` of `JimboGl3Singlet.DE3`, `DF3`, with
`q⁻¹` written `qi` and `K_i⁻¹` written out (`kdInvR`); at `qi = q⁻¹` over a field they are those
operators, and `epsR` is `JimboGl3Singlet.eps`.

* `invariant_unique` — every `w` killed by `Δ²E_i` and `Δ²F_i` (`i = 1, 2`) is `w(e₁₂₃)·ε_q`;
* `eps_invariant` — `ε_q` is killed by them;
* `invariants_eq_line` — the annihilated subspace is exactly `R·ε_q`.

No condition beyond `q` being a unit: the 26 coordinates other than `w(e₁₂₃)` are solved one at a
time, each from a single annihilation equation whose coefficient on the new coordinate is a signed
power of `q`.

The `n`-strand statement of `rem:colour-singlet-flavour-generator-scope` (the braiding on
`V^{⊗(n+1)}` commutes with the `n`-fold coproducts, so the Hecke action preserves the invariants)
is `JimboCoproductCommute.jimbo_braiding_commutes_with_coproducts`, for every `n` and `d`.

-- Ref: [jimbo1986] A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter equation
-- Ref: [leitner2026] bean qou-o6n0
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false

namespace QOU.Braiding.JimboGl3Invariants

open QOU.Braiding.JimboGl3Singlet (T3)

variable {R : Type*} [CommRing R]

/-- Diagonal of `K_i` on `V` (`i : Fin 2`), with `q⁻¹` carried as `qi`. -/
def kdR (q qi : R) (i : Fin 2) (x : Fin 3) : R :=
  if x = i.castSucc then q else if x = i.succ then qi else 1

/-- Diagonal of `K_i⁻¹` on `V`. -/
def kdInvR (q qi : R) (i : Fin 2) (x : Fin 3) : R :=
  if x = i.castSucc then qi else if x = i.succ then q else 1

/-- `Δ²E_i` on `V^{⊗3}`. -/
def DE3R (q qi : R) (i : Fin 2) (w : T3 R) : T3 R := fun a b c =>
  (if a = i.castSucc then kdR q qi i b * kdR q qi i c * w i.succ b c else 0)
  + (if b = i.castSucc then kdR q qi i c * w a i.succ c else 0)
  + (if c = i.castSucc then w a b i.succ else 0)

/-- `Δ²F_i` on `V^{⊗3}`. -/
def DF3R (q qi : R) (i : Fin 2) (w : T3 R) : T3 R := fun a b c =>
  (if a = i.succ then w i.castSucc b c else 0)
  + (if b = i.succ then kdInvR q qi i a * w a i.castSucc c else 0)
  + (if c = i.succ then kdInvR q qi i a * kdInvR q qi i b * w a b i.castSucc else 0)

/-- The `q`-antisymmetric colour vector `ε_q`. -/
def epsR (qi : R) : T3 R := fun a b c =>
  if a = 0 ∧ b = 1 ∧ c = 2 then 1
  else if a = 0 ∧ b = 2 ∧ c = 1 then -qi
  else if a = 1 ∧ b = 0 ∧ c = 2 then -qi
  else if a = 1 ∧ b = 2 ∧ c = 0 then qi ^ 2
  else if a = 2 ∧ b = 0 ∧ c = 1 then qi ^ 2
  else if a = 2 ∧ b = 1 ∧ c = 0 then -qi ^ 3
  else 0

/-- Evaluate one component of a coproduct equation. -/
local macro "ev" " at " h:ident : tactic =>
  `(tactic| simp (config := {decide := true}) only [DE3R, DF3R, kdR, kdInvR, ite_true, ite_false,
    zero_add, add_zero, mul_one, one_mul, Fin.succ_zero_eq_one, Fin.castSucc_zero,
    Fin.succ_one_eq_two, Fin.castSucc_one] at $h:ident)

/-- **Invariants are singlets.** Every `w ∈ V^{⊗3}` killed by `Δ²E_i` and `Δ²F_i` is a multiple
of `ε_q`. -/
theorem invariant_unique {q qi : R} (hqi : q * qi = 1) (w : T3 R)
    (hE : ∀ i, DE3R q qi i w = 0) (hF : ∀ i, DF3R q qi i w = 0) :
    w = fun a b c => w 0 1 2 * epsR qi a b c := by
  have p000 : w 0 0 0 = (0) * w 0 1 2 := by
    have h : DF3R q qi 0 w 0 0 1 = 0 := by rw [hF 0]; rfl
    ev at h
    linear_combination (q ^2) * h + (-q*qi*(w 0 0 0) - (w 0 0 0)) * hqi
  have p102 : w 1 0 2 = (-qi) * w 0 1 2 := by
    have h : DE3R q qi 0 w 0 0 2 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (qi) * h + (-(w 1 0 2)) * hqi
  have p111 : w 1 1 1 = (0) * w 0 1 2 := by
    have h : DE3R q qi 0 w 0 1 1 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (q ^2) * h + (-q*qi*(w 1 1 1) - (w 1 1 1)) * hqi
  have p112 : w 1 1 2 = (0) * w 0 1 2 := by
    have h : DE3R q qi 0 w 0 1 2 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (q) * h + (-(w 1 1 2)) * hqi
  have p002 : w 0 0 2 = (0) * w 0 1 2 := by
    have h : DF3R q qi 0 w 0 1 2 = 0 := by rw [hF 0]; rfl
    ev at h
    linear_combination (q) * h + (-(w 0 0 2)) * hqi
  have p121 : w 1 2 1 = (0) * w 0 1 2 := by
    have h : DE3R q qi 0 w 0 2 1 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (q) * h + (-(w 1 2 1)) * hqi
  have p020 : w 0 2 0 = (0) * w 0 1 2 := by
    have h : DF3R q qi 0 w 0 2 1 = 0 := by rw [hF 0]; rfl
    ev at h
    linear_combination (q) * h + (-(w 0 2 0)) * hqi
  have p122 : w 1 2 2 = (0) * w 0 1 2 := by
    have h : DE3R q qi 0 w 0 2 2 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (1) * h
  have p022 : w 0 2 2 = (0) * w 0 1 2 := by
    have h : DF3R q qi 0 w 1 2 2 = 0 := by rw [hF 0]; rfl
    ev at h
    linear_combination (1) * h
  have p211 : w 2 1 1 = (0) * w 0 1 2 := by
    have h : DE3R q qi 0 w 2 0 1 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (q) * h + (-(w 2 1 1)) * hqi
  have p200 : w 2 0 0 = (0) * w 0 1 2 := by
    have h : DF3R q qi 0 w 2 0 1 = 0 := by rw [hF 0]; rfl
    ev at h
    linear_combination (q) * h + (-(w 2 0 0)) * hqi
  have p212 : w 2 1 2 = (0) * w 0 1 2 := by
    have h : DE3R q qi 0 w 2 0 2 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (1) * h
  have p202 : w 2 0 2 = (0) * w 0 1 2 := by
    have h : DF3R q qi 0 w 2 1 2 = 0 := by rw [hF 0]; rfl
    ev at h
    linear_combination (1) * h
  have p221 : w 2 2 1 = (0) * w 0 1 2 := by
    have h : DE3R q qi 0 w 2 2 0 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (1) * h
  have p220 : w 2 2 0 = (0) * w 0 1 2 := by
    have h : DF3R q qi 0 w 2 2 1 = 0 := by rw [hF 0]; rfl
    ev at h
    linear_combination (1) * h
  have p001 : w 0 0 1 = (0) * w 0 1 2 := by
    have h : DF3R q qi 1 w 0 0 2 = 0 := by rw [hF 1]; rfl
    ev at h
    linear_combination (1) * h
  have p021 : w 0 2 1 = (-qi) * w 0 1 2 := by
    have h : DE3R q qi 1 w 0 1 1 = 0 := by rw [hE 1]; rfl
    ev at h
    linear_combination (qi) * h + (-(w 0 2 1)) * hqi
  have p011 : w 0 1 1 = (0) * w 0 1 2 := by
    have h : DF3R q qi 1 w 0 1 2 = 0 := by rw [hF 1]; rfl
    ev at h
    linear_combination (q) * h + (-(w 0 1 1)) * hqi
  have p010 : w 0 1 0 = (0) * w 0 1 2 := by
    have h : DF3R q qi 1 w 0 2 0 = 0 := by rw [hF 1]; rfl
    ev at h
    linear_combination (1) * h
  have p201 : w 2 0 1 = (qi ^2) * w 0 1 2 := by
    have h : DE3R q qi 1 w 1 0 1 = 0 := by rw [hE 1]; rfl
    ev at h
    linear_combination (qi) * h + (-qi) * p102 + (-(w 2 0 1)) * hqi
  have p101 : w 1 0 1 = (0) * w 0 1 2 := by
    have h : DF3R q qi 1 w 1 0 2 = 0 := by rw [hF 1]; rfl
    ev at h
    linear_combination (q) * h + (-(w 1 0 1)) * hqi
  have p110 : w 1 1 0 = (0) * w 0 1 2 := by
    have h : DF3R q qi 1 w 1 2 0 = 0 := by rw [hF 1]; rfl
    ev at h
    linear_combination (q) * h + (-(w 1 1 0)) * hqi
  have p222 : w 2 2 2 = (0) * w 0 1 2 := by
    have h : DE3R q qi 1 w 1 2 2 = 0 := by rw [hE 1]; rfl
    ev at h
    linear_combination (q ^2) * h + (-q*qi*(w 2 2 2) - (w 2 2 2)) * hqi
  have p100 : w 1 0 0 = (0) * w 0 1 2 := by
    have h : DF3R q qi 1 w 2 0 0 = 0 := by rw [hF 1]; rfl
    ev at h
    linear_combination (1) * h
  have p120 : w 1 2 0 = (qi ^2) * w 0 1 2 := by
    have h : DE3R q qi 0 w 0 2 0 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (qi) * h + (-qi) * p021 + (-(w 1 2 0)) * hqi
  have p210 : w 2 1 0 = (-qi ^3) * w 0 1 2 := by
    have h : DE3R q qi 0 w 2 0 0 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (qi) * h + (-qi) * p201 + (-(w 2 1 0)) * hqi
  funext a b c
  fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp (config := {decide := true}) [epsR, p000, p001, p002, p010, p011, p020, p021, p022, p100, p101, p102, p110, p111, p112, p120, p121, p122, p200, p201, p202, p210, p211, p212, p220, p221, p222] <;> ring

/-- **`ε_q` is invariant**: `Δ²E_i ε_q = 0 = Δ²F_i ε_q`. -/
theorem eps_invariant {q qi : R} (hqi : q * qi = 1) (i : Fin 2) :
    DE3R q qi i (epsR qi) = 0 ∧ DF3R q qi i (epsR qi) = 0 := by
  constructor <;> funext a b c <;> fin_cases i <;> fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp (config := {decide := true}) [DE3R, DF3R, kdR, kdInvR, epsR] <;>
    first
    | ring1
    | linear_combination qi * hqi
    | linear_combination (-1 : R) * hqi
    | linear_combination (-qi ^ 2) * hqi

/-- **The invariant subspace of `V^{⊗3}` is the singlet line**, over any commutative ring in which
`q` is a unit. -/
theorem invariants_eq_line {q qi : R} (hqi : q * qi = 1) (w : T3 R) :
    ((∀ i, DE3R q qi i w = 0) ∧ (∀ i, DF3R q qi i w = 0))
      ↔ ∃ c : R, w = fun a b c' => c * epsR qi a b c' := by
  constructor
  · rintro ⟨hE, hF⟩
    exact ⟨w 0 1 2, invariant_unique hqi w hE hF⟩
  · rintro ⟨c, rfl⟩
    refine ⟨fun i => ?_, fun i => ?_⟩
    · funext a b c'
      have h := congrFun (congrFun (congrFun (eps_invariant hqi i).1 a) b) c'
      simp only [DE3R, Pi.zero_apply] at h ⊢
      split_ifs at h ⊢ <;> linear_combination c * h
    · funext a b c'
      have h := congrFun (congrFun (congrFun (eps_invariant hqi i).2 a) b) c'
      simp only [DF3R, Pi.zero_apply] at h ⊢
      split_ifs at h ⊢ <;> linear_combination c * h

/-- **Every item of the page.** For a unit `q`, a vector `w` of `V^{⊗3}` is killed by the coproducts
of `E₁`, `E₂`, `F₁`, `F₂` exactly when it is a multiple of `ε_q`, and then `w = w₁₂₃ ε_q`; here
`ε_q` has the coefficient `1` at `e₁ ⊗ e₂ ⊗ e₃`. -/
theorem singlet_every_item {q qi : R} (hqi : q * qi = 1) :
    epsR qi 0 1 2 = 1 ∧ ∀ w : T3 R,
      (((∀ i, DE3R q qi i w = 0) ∧ ∀ i, DF3R q qi i w = 0) ↔
        ∃ c : R, w = fun a b c' => c * epsR qi a b c') ∧
      (((∀ i, DE3R q qi i w = 0) ∧ ∀ i, DF3R q qi i w = 0) ↔
        w = fun a b c' => w 0 1 2 * epsR qi a b c') := by
  refine ⟨by simp [epsR], fun w => ⟨invariants_eq_line hqi w, fun h => invariant_unique hqi w h.1 h.2,
    fun h => (invariants_eq_line hqi w).2 ⟨_, h⟩⟩⟩

end QOU.Braiding.JimboGl3Invariants
