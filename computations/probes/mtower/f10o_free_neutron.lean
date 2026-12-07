/-
Front F10o (epic qou-mfx2): finite facts behind the free-neutron probe (f10o_probe.py).

1. `diff_tail_bound`: if every tail term of two towers lies in [0, c_k], their tail difference is bounded by Σ c_k.
   This is the rigorous remainder used for Δ_D = D(n) − D(p).
2. `ratio_upper`: with D(e) ≥ D_K(e) > 0 and Δ ≤ Δ_K + r, the ratio Δ/D(e) ≤ (Δ_K + r)/D_K(e).
3. `termwise_sign`: a monotone slot f (so x ↦ f(1/x) is antitone) gives f(1) − f(1/Rn) ≥ f(1) − f(1/Rp) when 0 < Rp ≤ Rn (neutron heavier
   termwise, given R̂_k(n) ≥ R̂_k(p)).
-/
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

namespace QOU.MTowerF10o

open Finset

theorem diff_tail_bound {ι : Type*} (s : Finset ι) (a b c : ι → ℝ)
    (ha0 : ∀ i ∈ s, 0 ≤ a i) (hac : ∀ i ∈ s, a i ≤ c i)
    (hb0 : ∀ i ∈ s, 0 ≤ b i) (hbc : ∀ i ∈ s, b i ≤ c i) :
    |∑ i ∈ s, a i - ∑ i ∈ s, b i| ≤ ∑ i ∈ s, c i := by
  rw [abs_le]
  constructor
  · have h1 : ∑ i ∈ s, b i ≤ ∑ i ∈ s, c i := sum_le_sum hbc
    have h2 : 0 ≤ ∑ i ∈ s, a i := sum_nonneg ha0
    linarith
  · have h1 : ∑ i ∈ s, a i ≤ ∑ i ∈ s, c i := sum_le_sum hac
    have h2 : 0 ≤ ∑ i ∈ s, b i := sum_nonneg hb0
    linarith

theorem ratio_upper {Δ ΔK r De DKe : ℝ} (hK : 0 < DKe) (hDe : DKe ≤ De) (hΔ : Δ ≤ ΔK + r)
    (hnum : 0 ≤ ΔK + r) : Δ / De ≤ (ΔK + r) / DKe := by
  have hDe0 : 0 < De := lt_of_lt_of_le hK hDe
  calc Δ / De ≤ (ΔK + r) / De := div_le_div_of_nonneg_right hΔ hDe0.le
    _ ≤ (ΔK + r) / DKe := div_le_div_of_nonneg_left hnum hK hDe

theorem termwise_sign (f : ℝ → ℝ) (hf : MonotoneOn f (Set.Ioi 0)) {Rp Rn : ℝ}
    (hp : 0 < Rp) (hpn : Rp ≤ Rn) :
    f 1 - f (1 / Rp) ≤ f 1 - f (1 / Rn) := by
  have hn : 0 < Rn := lt_of_lt_of_le hp hpn
  have h : f (1 / Rn) ≤ f (1 / Rp) :=
    hf (by simp [hn]) (by simp [hp]) (one_div_le_one_div_of_le hp hpn)
  linarith

/-! ### The q = 1 degeneracy (formalised before the q → 1 numerics, owner rule #10604 "formalize first")

At q = 1 every Hecke letter σ_g − λh becomes the transposition s_g. NAMED PREMISE `P_q1` (not proved here): at q = 1
the def's unframed coloured trace of a word with permutation image π on n strands is J_k = (k+1)^{c(π)}, c = number of
cycles, and W†W (reversal) maps to π⁻¹π = 1. Granting it, R̂_k = (k+1)^{2(n − c)} depends only on c, so two words
with the same cycle count have equal R̂_k for every k, hence equal D, hence Δ_D = 0 at q = 1. The production words
W_p, W_n (11 letters) and the electron σ₀σ₁σ₀ (3 letters) all have odd length on 3 strands, so all three are
transpositions (c = 2) and R̂_k → (k+1)². -/

/-- An odd product of transpositions in S₃ is a transposition: sign −1 forces cycle type {2}. -/
theorem s3_odd_is_transposition : ∀ σ : Equiv.Perm (Fin 3),
    Equiv.Perm.sign σ = -1 → σ.cycleType = {2} := by
  decide

/-- The q = 1 images of the three words (letters g ∈ {0, 1} ↦ swap g (g+1)). -/
def s : Fin 2 → Equiv.Perm (Fin 3)
  | 0 => Equiv.swap 0 1
  | 1 => Equiv.swap 1 2

def wordPerm (l : List (Fin 2)) : Equiv.Perm (Fin 3) := (l.map s).prod

/-- Letter generators of W_p, W_n (production, 11 letters each; same generator sequence, different λ) and the
    electron σ₀σ₁σ₀. -/
def gP : List (Fin 2) := [0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 0]
def gN : List (Fin 2) := [0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 0]
def gE : List (Fin 2) := [0, 1, 0]

theorem q1_images_transpositions :
    (wordPerm gP).cycleType = {2} ∧ (wordPerm gN).cycleType = {2} ∧ (wordPerm gE).cycleType = {2} := by
  decide

/-- Granting `P_q1` (J(W) = d^c, J(W†W) = d^n): R̂ = d^n · d^n / (d^c)^2 = d^(2(n−c)), a function of c alone. -/
theorem rhat_q1 (d : ℝ) (hd : d ≠ 0) (n c : ℕ) (hc : c ≤ n) :
    d ^ n * d ^ n / (d ^ c) ^ 2 = d ^ (2 * (n - c)) := by
  have hdc : (d ^ c) ^ 2 ≠ 0 := pow_ne_zero _ (pow_ne_zero _ hd)
  rw [div_eq_iff hdc, ← pow_mul, ← pow_add, ← pow_add]
  congr 1
  omega

/-! ### P3 (KMS free energy), obligations of docs/audits/2026-12-01-qbeta-calibration-or-prediction.md §4,
formalised BEFORE any comparison (owner rule #10604).

Premise names (not proved here; each is a definition/choice the memo lists):
* `P3_i`  the decay energy is the KMS free-energy difference F = −Λ ln Z of the nucleon words (a definition);
* `P3_ii` the energy unit Λ for decay is α_bind = 8G·m_e (`WedderburnMassFormula.alpha_bind`, defined in the
  binding chain, not derived for decay: using it here is a transfer, i.e. a choice);
* `RestEnergy` F(W) is the model's rest energy of the particle W (what "a mass" of a nucleon word means).
What IS proved: the difference is normalisation-free and equals 2Λ ln q (given Z_n = q⁻² Z_p, already proved in
`kms_spectator_cancellation_and_free_energy_sign`); and, by kinematics, under `RestEnergy` a nucleon-only
difference is m_n − m_p, which exceeds Q_β by m_e + m_ν > 0, so it can never be Q_β. -/

theorem kms_free_energy_diff {Λ q Zp : ℝ} (hq : 0 < q) (hZ : 0 < Zp) :
    (-Λ * Real.log (q⁻¹ ^ 2 * Zp)) - (-Λ * Real.log Zp) = 2 * Λ * Real.log q := by
  have h1 : (q⁻¹ ^ 2 : ℝ) ≠ 0 := by positivity
  rw [Real.log_mul h1 hZ.ne', Real.log_pow, Real.log_inv]
  push_cast
  ring

theorem kms_normalisation_free {Λ c Zp Zn : ℝ} (hc : 0 < c) (hp : 0 < Zp) (hn : 0 < Zn) :
    (-Λ * Real.log (c * Zn)) - (-Λ * Real.log (c * Zp)) = (-Λ * Real.log Zn) - (-Λ * Real.log Zp) := by
  rw [Real.log_mul hc.ne' hn.ne', Real.log_mul hc.ne' hp.ne']
  ring

/-- Kinematics of n → p e⁻ ν̄: m_n = m_p + m_e + m_ν + Q (Q the kinetic release). A rest-energy difference of the two
nucleon words is m_n − m_p = Q + m_e + m_ν, strictly larger than Q whenever m_e > 0 ≤ m_ν. -/
theorem nucleon_difference_is_not_qbeta {mn mp me mν Q ΔF : ℝ}
    (hkin : mn = mp + me + mν + Q) (hrest : ΔF = mn - mp) (he : 0 < me) (hν : 0 ≤ mν) :
    ΔF = Q + me + mν ∧ Q < ΔF := by
  constructor <;> [linarith; linarith]

end QOU.MTowerF10o
