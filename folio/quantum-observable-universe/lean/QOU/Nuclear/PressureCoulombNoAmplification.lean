import Mathlib.Tactic

/-!
# A Coulomb term does not amplify through the quantum pressure

Issue #11074, thread "Search literature on pion, EM falloff, Reeb flow".

Setting. `B` is a pre-fibre right-linear pairing on `M` over an ordered commutative ring `R`, `H₀`
and `U` are operators on `M`, and `E λ` is the ground energy of `H₀ + λ U`: a lower bound for the
Rayleigh value of every unit element, attained by some unit element. By the discrete quantum
pressure (`prop:discrete-quantum-pressure` (d)), `Q_A = E − U_A` on an eigenvector, so the pressure
absorbs exactly `ΔE − λ U_A`.

**Unconditional results (variational principle).**
- `no_amplification`: `E λ − E 0 ≤ λ ⟨U⟩₀`. A Coulomb term shifts the ground energy by at most its first-order
  expectation; the response of the amplitude can only reduce the shift.
- `energy_concave`: `E` is concave in the coupling.
- `feedback_negative`: the Coulomb expectation of the minimiser is non-increasing in the coupling: the amplitude
  moves off the charged sites (negative feedback).

No numerals from measurement. The ordered-ring typeclass is needed for the inequalities.
-/

namespace QOU.Nuclear.PressureCoulombNoAmplification

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable {M : Type*} [AddCommGroup M] [SMul R M]

/-- Pre-fibre right-linear pairing `M → M → R`, carrying only right additivity and `R`-homogeneity. -/
structure PreFibrePairing (R M : Type*) [CommRing R] [AddCommGroup M] [SMul R M] where
  eval : M → M → R
  eval_add_right : ∀ a x y, eval a (x + y) = eval a x + eval a y
  eval_smul_right : ∀ a (l : R) x, eval a (l • x) = l * eval a x

instance : CoeFun (PreFibrePairing R M) (fun _ => M → M → R) := ⟨PreFibrePairing.eval⟩

/-- Rayleigh value of `a` for `H₀ + λ U`. -/
def rayleigh (B : PreFibrePairing R M) (H₀ U : M → M) (l : R) (a : M) : R :=
  B a (H₀ a + l • U a)

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem rayleigh_affine (B : PreFibrePairing R M) (H₀ U : M → M) (l : R) (a : M) :
    rayleigh B H₀ U l a = B a (H₀ a) + l * B a (U a) := by
  simp [rayleigh, B.eval_add_right, B.eval_smul_right]

/-- `E` is the ground energy: a lower bound on unit Rayleigh values, attained at every coupling. -/
structure GroundEnergy (B : PreFibrePairing R M) (H₀ U : M → M) (E : R → R) : Prop where
  lower : ∀ l a, B a a = 1 → E l ≤ rayleigh B H₀ U l a
  attained : ∀ l, ∃ a, B a a = 1 ∧ E l = rayleigh B H₀ U l a

/-- No amplification: the energy shift is at most the first-order Coulomb expectation in any ground state of
the uncoupled problem. -/
theorem no_amplification {B : PreFibrePairing R M} {H₀ U : M → M} {E : R → R}
    (hE : GroundEnergy B H₀ U E) (a₀ : M) (h1 : B a₀ a₀ = 1) (h0 : E 0 = rayleigh B H₀ U 0 a₀)
    (l : R) : E l - E 0 ≤ l * B a₀ (U a₀) := by
  have h := hE.lower l a₀ h1
  rw [rayleigh_affine] at h h0
  linarith

/-- The ground energy is concave in the coupling. -/
theorem energy_concave {B : PreFibrePairing R M} {H₀ U : M → M} {E : R → R}
    (hE : GroundEnergy B H₀ U E) (l₁ l₂ t : R) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    t * E l₁ + (1 - t) * E l₂ ≤ E (t * l₁ + (1 - t) * l₂) := by
  obtain ⟨a, ha, hEa⟩ := hE.attained (t * l₁ + (1 - t) * l₂)
  have e1 := hE.lower l₁ a ha
  have e2 := hE.lower l₂ a ha
  rw [rayleigh_affine] at e1 e2 hEa
  have := mul_le_mul_of_nonneg_left e1 ht0
  have := mul_le_mul_of_nonneg_left e2 (sub_nonneg.mpr ht1)
  rw [hEa]
  nlinarith

/-- Negative feedback: if `a₁`, `a₂` are ground states at couplings `l₁ ≤ l₂`, the Coulomb expectation does not
increase from `a₁` to `a₂`. -/
theorem feedback_negative {B : PreFibrePairing R M} {H₀ U : M → M} {E : R → R}
    (hE : GroundEnergy B H₀ U E) {l₁ l₂ : R} (hl : l₁ < l₂) {a₁ a₂ : M}
    (h₁ : B a₁ a₁ = 1) (h₂ : B a₂ a₂ = 1)
    (g₁ : E l₁ = rayleigh B H₀ U l₁ a₁) (g₂ : E l₂ = rayleigh B H₀ U l₂ a₂) :
    B a₂ (U a₂) ≤ B a₁ (U a₁) := by
  have c1 := hE.lower l₁ a₂ h₂
  have c2 := hE.lower l₂ a₁ h₁
  rw [rayleigh_affine] at c1 c2 g₁ g₂
  have key : (l₂ - l₁) * (B a₂ (U a₂) - B a₁ (U a₁)) ≤ 0 := by nlinarith
  by_contra hc
  push_neg at hc
  have : 0 < (l₂ - l₁) * (B a₂ (U a₂) - B a₁ (U a₁)) :=
    mul_pos (sub_pos.mpr hl) (sub_pos.mpr hc)
  linarith

end QOU.Nuclear.PressureCoulombNoAmplification
