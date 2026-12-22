import Mathlib.Algebra.Ring.GeomSum
import MathlibExt.UqSl2CompleteReducibility

/-!
# The intensity levels of a vortex, with the `q`-rotor as Hamiltonian

The vortex energy is modelled by the `q`-rotor: `H = c · C_q`, where `c` stands for
`ℏ_q / (2 I_q)` and `C_q = FE + (qK + q⁻¹K⁻¹ − (q + q⁻¹))/(q − q⁻¹)²` is the `q`-Casimir element.
With the denominator cleared, `(q − q⁻¹)² H = c (C − (q + q⁻¹))` for
`C = (q − q⁻¹)² FE + qK + q⁻¹K⁻¹` (`IsQRotor`). The choice of `H` is a modelling
choice; everything below is proved from it.

Let `s` be a unit with `s² = q`, so that `q^j = s^{2j}` makes sense at half-integer spin `j`, and
write `n = 2j`. A bracket `[j]_q` is an element `a` with `(q − q⁻¹) a = q^j − q^{−j}`
(`IsBracket s n a`).

* `IsQRotor.apply_string`: on the spin-`j` string `F^l w` of a highest-weight vector `w`,
  `H = c [j]_q [j+1]_q`, when `q − q⁻¹` is not a zero divisor on the module.
* `transition`: if moreover `q − q⁻¹` is not a zero divisor in the ring, the energy difference
  of the levels `j` and `j + 1` is `c [2j+2]_q`.
* `discrete_vortex_spectrum`: the two statements together.
* `exists_isQRotor`: a `q`-rotor exists on every module when `q − q⁻¹` is a unit.

The rule that a transition changes `j` by one is not derived here: `H` alone does not say which
transitions occur.

LaTeX labels: `def:vortex-q-rotor` (`IsQRotor`), `prop:discrete-vortex-spectrum`

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VI
-/

namespace QOU.FluidDynamics.VortexRotorSpectrum

open UqSl2Mod UqSl2Mod.QRep

variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M]

/-- `H` is the `q`-rotor with scale `c`: `(q − q⁻¹)² H = c (C − (q + q⁻¹))`. -/
def IsQRotor {q : Rˣ} (ρ : QRep q M) (c : R) (H : Module.End R M) : Prop :=
  ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2 • H = c • (ρ.cas - ((q : R) + ((q⁻¹ : Rˣ) : R)) • 1)

/-- `a` is the bracket `[n/2]_q`, `q = s²`: `(q − q⁻¹) a = sⁿ − s⁻ⁿ`. -/
def IsBracket (s : Rˣ) (n : ℕ) (a : R) : Prop :=
  ((s ^ 2 : Rˣ) - ((s ^ 2 : Rˣ)⁻¹ : Rˣ) : R) * a = (s : R) ^ n - ((s⁻¹ : Rˣ) : R) ^ n

/-- A `q`-rotor exists when `q − q⁻¹` is a unit. -/
theorem exists_isQRotor {q : Rˣ} (ρ : QRep q M) (c : R)
    (h : IsUnit ((q : R) - ((q⁻¹ : Rˣ) : R))) : ∃ H, IsQRotor ρ c H := by
  obtain ⟨u, hu⟩ := h
  refine ⟨((u⁻¹ : Rˣ) : R) ^ 2 • (c • (ρ.cas - ((q : R) + ((q⁻¹ : Rˣ) : R)) • 1)), ?_⟩
  rw [IsQRotor, ← hu, smul_smul, ← mul_pow, u.mul_inv, one_pow, one_smul]

/-- The Casimir acts on the string `F^l w` of a highest-weight vector of weight `qⁿ` by
`q^{n+1} + q^{−n−1}`. -/
theorem cas_string {q : Rˣ} (ρ : QRep q M) {n : ℕ} {w : M} (h : ρ.IsHW 1 n w) (l : ℕ) :
    ρ.cas ((ρ.f ^ l) w) =
      ((q : R) ^ (n + 1) + ((q⁻¹ : Rˣ) : R) ^ (n + 1)) • (ρ.f ^ l) w := by
  induction l with
  | zero =>
    have hk : ρ.kinv w = (((q⁻¹ : Rˣ) : R) ^ n) • w := by
      have h1 := congrArg ρ.kinv h.k
      rw [one_mul, map_smul] at h1
      have h2 : ρ.kinv (ρ.k w) = w := LinearMap.congr_fun ρ.kinv_k w
      rw [h2] at h1
      calc ρ.kinv w = (((q⁻¹ : Rˣ) : R) ^ n * (q : R) ^ n) • ρ.kinv w := by
            rw [← mul_pow, q.inv_mul, one_pow, one_smul]
        _ = _ := by rw [mul_smul, ← h1]
    rw [pow_zero, Module.End.one_apply, cas_apply, h.e, map_zero, smul_zero, zero_add, h.k, hk]
    module
  | succ l ih => rw [pow_succ', Module.End.mul_apply, cas_f, ih, map_smul]

/-- **The intensity levels.** On the spin-`n/2` string the `q`-rotor is the scalar
`c [j]_q [j+1]_q`, `j = n/2`. -/
theorem IsQRotor.apply_string {s : Rˣ} {ρ : QRep (s ^ 2) M} {c : R} {H : Module.End R M}
    (hH : IsQRotor ρ c H)
    (hreg : ∀ x : M, ((s ^ 2 : Rˣ) - ((s ^ 2 : Rˣ)⁻¹ : Rˣ) : R) • x = 0 → x = 0)
    {n : ℕ} {a b : R} (ha : IsBracket s n a) (hb : IsBracket s (n + 2) b)
    {w : M} (hw : ρ.IsHW 1 n w) (l : ℕ) :
    H ((ρ.f ^ l) w) = (c * (a * b)) • (ρ.f ^ l) w := by
  set d : R := ((s ^ 2 : Rˣ) - ((s ^ 2 : Rˣ)⁻¹ : Rˣ) : R) with hd
  have hs : (s : R) * ((s⁻¹ : Rˣ) : R) = 1 := s.mul_inv
  have hsn : (s : R) ^ n * ((s⁻¹ : Rˣ) : R) ^ n = 1 := by rw [← mul_pow, hs, one_pow]
  have hab : d ^ 2 * (a * b) = ((s : R) ^ 2) ^ (n + 1) + (((s⁻¹ : Rˣ) : R) ^ 2) ^ (n + 1)
      - ((s : R) ^ 2 + ((s⁻¹ : Rˣ) : R) ^ 2) := by
    have h1 : d ^ 2 * (a * b) = (d * a) * (d * b) := by ring
    rw [h1, ha, hb]
    linear_combination (-(s : R) ^ 2 - ((s⁻¹ : Rˣ) : R) ^ 2) * hsn
  have h2 := LinearMap.congr_fun hH ((ρ.f ^ l) w)
  rw [LinearMap.smul_apply, LinearMap.smul_apply, LinearMap.sub_apply, LinearMap.smul_apply,
    Module.End.one_apply, cas_string ρ hw l, ← sub_smul, smul_smul] at h2
  have h3 : d ^ 2 • (H ((ρ.f ^ l) w) - (c * (a * b)) • (ρ.f ^ l) w) = 0 := by
    rw [smul_sub, h2, smul_smul, ← sub_smul]
    have : c * (((s ^ 2 : Rˣ) : R) ^ (n + 1) + (((s ^ 2 : Rˣ)⁻¹ : Rˣ) : R) ^ (n + 1) -
        (((s ^ 2 : Rˣ) : R) + (((s ^ 2 : Rˣ)⁻¹ : Rˣ) : R))) - d ^ 2 * (c * (a * b)) = 0 := by
      rw [← inv_pow, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]
      linear_combination (-c) * hab
    rw [this, zero_smul]
  rw [pow_two, mul_smul] at h3
  exact sub_eq_zero.1 (hreg _ (hreg _ h3))

/-- **The transition energies.** With `a, b, e` the brackets `[j]_q, [j+1]_q, [j+2]_q` and `g`
the bracket `[2j+2]_q`, the difference of neighbouring levels is `c [2j+2]_q`. -/
theorem transition {s : Rˣ}
    (hreg : ∀ x : R, ((s ^ 2 : Rˣ) - ((s ^ 2 : Rˣ)⁻¹ : Rˣ) : R) * x = 0 → x = 0)
    {n : ℕ} {a b e g : R} (ha : IsBracket s n a) (hb : IsBracket s (n + 2) b)
    (he : IsBracket s (n + 4) e) (hg : IsBracket s (2 * (n + 2)) g) (c : R) :
    c * (b * e) - c * (a * b) = c * g := by
  have hs : (s : R) * ((s⁻¹ : Rˣ) : R) = 1 := s.mul_inv
  unfold IsBracket at ha hb he hg
  have hd : ((s ^ 2 : Rˣ) - ((s ^ 2 : Rˣ)⁻¹ : Rˣ) : R) =
      (s : R) ^ 2 - ((s⁻¹ : Rˣ) : R) ^ 2 := by
    rw [← inv_pow, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]
  rw [hd] at ha hb he hg hreg
  have h1 : e - a = (s : R) ^ (n + 2) + ((s⁻¹ : Rˣ) : R) ^ (n + 2) := by
    refine sub_eq_zero.1 (hreg _ ?_)
    linear_combination he - ha + ((s : R) * ((s⁻¹ : Rˣ) : R) + 1) *
      ((s : R) ^ n - ((s⁻¹ : Rˣ) : R) ^ n) * hs
  have h2 : b * (e - a) = g := by
    refine sub_eq_zero.1 (hreg _ ?_)
    rw [h1]
    linear_combination ((s : R) ^ (n + 2) + ((s⁻¹ : Rˣ) : R) ^ (n + 2)) * hb - hg
  linear_combination c * h2

/-- **The discrete vortex spectrum**: the levels of the `q`-rotor on every highest-weight string,
and the difference of neighbouring levels. -/
theorem discrete_vortex_spectrum {s : Rˣ} {ρ : QRep (s ^ 2) M} {c : R} {H : Module.End R M}
    (hH : IsQRotor ρ c H)
    (hM : ∀ x : M, ((s ^ 2 : Rˣ) - ((s ^ 2 : Rˣ)⁻¹ : Rˣ) : R) • x = 0 → x = 0)
    (hR : ∀ x : R, ((s ^ 2 : Rˣ) - ((s ^ 2 : Rˣ)⁻¹ : Rˣ) : R) * x = 0 → x = 0)
    {n : ℕ} {a b e g : R} (ha : IsBracket s n a) (hb : IsBracket s (n + 2) b)
    (he : IsBracket s (n + 4) e) (hg : IsBracket s (2 * (n + 2)) g) :
    (∀ w : M, ρ.IsHW 1 n w → ∀ l : ℕ, H ((ρ.f ^ l) w) = (c * (a * b)) • (ρ.f ^ l) w) ∧
      c * (b * e) - c * (a * b) = c * g :=
  ⟨fun _ hw l => hH.apply_string hM ha hb hw l, transition hR ha hb he hg c⟩

/-- Every bracket `[n/2]_q` exists when `s + s⁻¹` is a unit. -/
theorem exists_isBracket (s : Rˣ) (h : IsUnit ((s : R) + ((s⁻¹ : Rˣ) : R))) (n : ℕ) :
    ∃ a, IsBracket s n a := by
  obtain ⟨u, hu⟩ := h
  have hs : (s : R) * ((s⁻¹ : Rˣ) : R) = 1 := s.mul_inv
  obtain ⟨m, hm⟩ := sub_dvd_pow_sub_pow (s : R) ((s⁻¹ : Rˣ) : R) n
  refine ⟨((u⁻¹ : Rˣ) : R) * m, ?_⟩
  have hu1 : ((s : R) + ((s⁻¹ : Rˣ) : R)) * ((u⁻¹ : Rˣ) : R) = 1 := by rw [← hu, u.mul_inv]
  rw [IsBracket, hm, ← inv_pow, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]
  linear_combination ((s : R) - ((s⁻¹ : Rˣ) : R)) * m * hu1

end QOU.FluidDynamics.VortexRotorSpectrum
