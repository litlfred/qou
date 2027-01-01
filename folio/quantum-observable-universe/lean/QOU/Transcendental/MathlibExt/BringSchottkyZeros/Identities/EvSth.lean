import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Identities.IsFamE5

/-!
# Identities between forms: `ev_sth`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `ev_sth`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries Asymptotics Equiv BringSchottkyRelation
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
  MathlibExt.BringSchottkyPolynomial MathlibExt.BringSchottkyCoefficients
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {k : ℕ} {c d e : ℂ} {G : Fin 3 → ℂ → ℂ}

/-- The convergent series of the nullvalues at `5τ` and `τ`. -/
def sth (ε δ : ℤ) : convS := thS ε δ 1 one_pos
/-- The convergent series of the nullvalues at `5τ`. -/
def sth5 (ε δ : ℤ) : convS := thS ε δ 5 (by norm_num)

/-- Evaluation at a point of the half-plane. -/
def ev' (τ : ℂ) (h : 0 < τ.im) : convS →+* ℂ := evl (par 4 τ) (norm_par_lt (by norm_num) h)

theorem ev_sth {τ : ℂ} (h : 0 < τ.im) : ev' τ h (sth 0 0) = th3 τ ∧ ev' τ h (sth 0 1) = th4 τ ∧
    ev' τ h (sth 1 0) = th2 τ ∧ ev' τ h (sth5 0 0) = th3 (5 * τ) ∧
    ev' τ h (sth5 0 1) = th4 (5 * τ) ∧ ev' τ h (sth5 1 0) = th2 (5 * τ) := by
  have h1 : ∀ ε δ, ev' τ h (sth ε δ) = theta ε δ τ := fun ε δ => by
    rw [ev', sth, evl_thS _ _ _ h, Int.cast_one, one_mul]
  have h5 : ∀ ε δ, ev' τ h (sth5 ε δ) = theta ε δ (5 * τ) := fun ε δ => by
    rw [ev', sth5, evl_thS _ _ _ h, Int.cast_ofNat]
  simp only [h1, h5, (th_eq_theta _).1, (th_eq_theta _).2.1, (th_eq_theta _).2.2, and_self]

end

end MathlibExt.BringSchottkyZeros
