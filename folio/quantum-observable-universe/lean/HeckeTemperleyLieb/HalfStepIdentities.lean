import BraidKnotOctonion.PhotonTLKernel
import BraidKnotOctonion.SplitTraceWeights
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Identities in `h = q - q⁻¹` and `[2] = q + q⁻¹`

The half step `h = (u - u⁻¹)(u + u⁻¹)` with `q = u²`, the off-diagonal coupling of the two-dimensional
representation of the three-strand Hecke algebra, and the Markov weight of the shape `(2,1)`. Everything is
over a commutative ring. Bean `qou-elyd`.
-/

namespace QOU.HalfStepIdentities

open QOU.SchurWeyl QOU.PhotonInaudibleTL
open scoped nonZeroDivisors

variable {R : Type*} [CommRing R]

/-- The matrices `diag(q, -q⁻¹)` and `(a, b; c, d)` satisfy the braid relation and the quadratic relation of the
Hecke algebra of three strands: the eight scalar equations. -/
def IsHeckePair (q qi a b c d : R) : Prop :=
  (q * a * q = a * q * a - b * qi * c ∧ -(q * b * qi) = a * q * b - b * qi * d ∧
    -(qi * c * q) = c * q * a - d * qi * c ∧ qi * d * qi = c * q * b - d * qi * d) ∧
  (a * a + b * c = (q - qi) * a + 1 ∧ a * b + b * d = (q - qi) * b ∧
    c * a + d * c = (q - qi) * c ∧ c * b + d * d = (q - qi) * d + 1)

theorem isHeckePair_of {q qi w b c : R} (hq : q * qi = 1) (hw : (q + qi) * w = 1) (h : b * c = 1 - w ^ 2) :
    IsHeckePair q qi (-(qi ^ 2 * w)) b c (q ^ 2 * w) := by
  have hs : q ^ 2 * w - qi ^ 2 * w = q - qi := by linear_combination (q - qi) * hw
  have hp : qi ^ 2 * w * (q ^ 2 * w) = w ^ 2 := by linear_combination w ^ 2 * (q * qi + 1) * hq
  have hc : c * b = 1 - w ^ 2 := by rw [mul_comm, h]
  have k1 : q * (qi ^ 2 * w) = qi * w := by linear_combination qi * w * hq
  have k2 : qi * (q ^ 2 * w) = q * w := by linear_combination q * w * hq
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · linear_combination qi * h + (-w * (q * qi + 1) - qi ^ 3 * w ^ 2 + qi * w ^ 2 + w) * hq + (-(qi ^ 2 * w) - qi) * hw
  · linear_combination -b * hq + b * k1 + b * k2 + b * hw
  · linear_combination -c * hq + c * k1 + c * k2 + c * hw
  · linear_combination -q * hc - (-w * (q * qi + 1) - q ^ 3 * w ^ 2 + q * w ^ 2 + w) * hq + (q ^ 2 * w + q) * hw
  · linear_combination h - qi ^ 2 * w * hs + hp
  · linear_combination b * hs
  · linear_combination c * hs
  · linear_combination hc + q ^ 2 * w * hs + hp

theorem isHeckePair_iff {q qi w a b c d : R} (hq : q * qi = 1) (hw : (q + qi) * w = 1) (hb : b ∈ R⁰) :
    IsHeckePair q qi a b c d ↔ a = -(qi ^ 2 * w) ∧ d = q ^ 2 * w ∧ b * c = 1 - w ^ 2 := by
  constructor
  · rintro ⟨⟨-, h2, -, -⟩, h5, h6, -, -⟩
    have e1 : a + d = q - qi := (mul_cancel_left_mem_nonZeroDivisors hb).1 (by linear_combination h6)
    have e2 : q * a - qi * d = -1 := (mul_cancel_left_mem_nonZeroDivisors hb).1 (by linear_combination -h2 - b * hq)
    have ea : a = -(qi ^ 2 * w) := by linear_combination w * (e2 + qi * e1 + hq) - a * hw
    have ed : d = q ^ 2 * w := by linear_combination w * (q * e1 - e2 - hq) - d * hw
    refine ⟨ea, ed, ?_⟩
    have e3 : a * d = -w ^ 2 := by rw [ea, ed]; linear_combination -w ^ 2 * (q * qi + 1) * hq
    linear_combination h5 - a * e1 + e3
  · rintro ⟨rfl, rfl, h⟩
    exact isHeckePair_of hq hw h

/-- `H₃(q) → R` with `σ₀, σ₁ ↦ t`, for a root `t` of the quadratic relation. -/
noncomputable def charT {q qi : R} (hq : q * qi = 1) (t : R) (ht : t * t = (q - qi) * t + 1) : Hecke R q qi 2 →ₐ[R] R :=
  Hecke.lift R q qi 2 (fun _ => t) (fun _ => by rw [ht, hq, smul_eq_mul, one_smul]) (fun _ _ => rfl) (fun _ _ _ => rfl)

theorem charT_σ {q qi : R} (hq : q * qi = 1) (t : R) (ht : t * t = (q - qi) * t + 1) (i : Fin 2) :
    charT hq t ht (Hecke.σ R q qi 2 i) = t := Hecke.lift_σ R _ _ 2 _ _ _ _ i

/-- The endomorphism of `R²` with the rows `(a, b)` and `(c, d)`. -/
def act (a b c d : R) : Module.End R (Fin 2 → R) where
  toFun v := ![a * v 0 + b * v 1, c * v 0 + d * v 1]
  map_add' u v := by ext i; fin_cases i <;> simp <;> ring
  map_smul' r v := by ext i; fin_cases i <;> simp <;> ring

theorem act_mul (a b c d a' b' c' d' : R) :
    act a b c d * act a' b' c' d' = act (a * a' + b * c') (a * b' + b * d') (c * a' + d * c') (c * b' + d * d') := by
  refine LinearMap.ext fun v => funext fun i => ?_
  fin_cases i <;> simp [act, Module.End.mul_apply] <;> ring

theorem act_inj {a b c d a' b' c' d' : R} (h : act a b c d = act a' b' c' d') : a = a' ∧ b = b' ∧ c = c' ∧ d = d' := by
  have h0 := LinearMap.congr_fun h (Pi.single 0 1)
  have h1 := LinearMap.congr_fun h (Pi.single 1 1)
  have k0 := congrFun h0 0
  have k1 := congrFun h0 1
  have k2 := congrFun h1 0
  have k3 := congrFun h1 1
  simp [act] at k0 k1 k2 k3
  exact ⟨k0, k2, k1, k3⟩

theorem act_quadratic (q qi a b c d : R) :
    (q - qi) • act a b c d + (1 : R) • (1 : Module.End R (Fin 2 → R)) =
      act ((q - qi) * a + 1) ((q - qi) * b) ((q - qi) * c) ((q - qi) * d + 1) := by
  refine LinearMap.ext fun v => funext fun i => ?_
  fin_cases i <;> simp [act] <;> ring

theorem trace_act (a b c d : R) : LinearMap.trace R (Fin 2 → R) (act a b c d) = a + d := by
  rw [QOU.SchurWeyl.SplitTraceWeights.trace_eq_sum_diag, Fin.sum_univ_two]
  simp [act]

/-- The two operators satisfy the relations of the Hecke algebra exactly if the eight scalar equations hold. -/
theorem isHeckePair_iff_act {q qi : R} (a b c d : R) :
    IsHeckePair q qi a b c d ↔
      act q 0 0 (-qi) * act a b c d * act q 0 0 (-qi) = act a b c d * act q 0 0 (-qi) * act a b c d ∧
        act a b c d * act a b c d = (q - qi) • act a b c d + (1 : R) • (1 : Module.End R (Fin 2 → R)) := by
  rw [act_quadratic, act_mul, act_mul, act_mul, act_mul, act_mul]
  constructor
  · rintro ⟨⟨h1, h2, h3, h4⟩, h5, h6, h7, h8⟩
    refine ⟨?_, by rw [h5, h6, h7, h8]⟩
    congr 1
    · linear_combination h1
    · linear_combination h2
    · linear_combination h3
    · linear_combination h4
  · rintro ⟨h, h'⟩
    obtain ⟨h1, h2, h3, h4⟩ := act_inj h
    exact ⟨⟨by linear_combination h1, by linear_combination h2, by linear_combination h3, by linear_combination h4⟩, act_inj h'⟩

theorem exists_rep {q qi w b c : R} (hq : q * qi = 1) (hw : (q + qi) * w = 1) (h : b * c = 1 - w ^ 2) :
    ∃ ρ : Hecke R q qi 2 →ₐ[R] Module.End R (Fin 2 → R),
      ρ (Hecke.σ R q qi 2 0) = act q 0 0 (-qi) ∧ ρ (Hecke.σ R q qi 2 1) = act (-(qi ^ 2 * w)) b c (q ^ 2 * w) := by
  have hp : IsHeckePair q qi (-(qi ^ 2 * w)) b c (q ^ 2 * w) := isHeckePair_of hq hw h
  obtain ⟨k1, k2⟩ := (isHeckePair_iff_act _ _ _ _).1 hp
  have k0 : act q 0 0 (-qi) * act q 0 0 (-qi) = (q - qi) • act q 0 0 (-qi) + (1 : R) • (1 : Module.End R (Fin 2 → R)) := by
    rw [act_quadratic, act_mul]
    congr 1
    · linear_combination hq
    · ring
    · ring
    · linear_combination hq
  let s : Fin 2 → Module.End R (Fin 2 → R) := ![act q 0 0 (-qi), act (-(qi ^ 2 * w)) b c (q ^ 2 * w)]
  refine ⟨Hecke.lift R q qi 2 s (fun i => ?_) (fun i h => ?_) (fun i j h => by omega), Hecke.lift_σ R _ _ 2 _ _ _ _ 0,
    Hecke.lift_σ R _ _ 2 _ _ _ _ 1⟩
  · rw [hq]; fin_cases i <;> [exact k0; exact k2]
  · obtain rfl : i = 0 := by omega
    exact k1

theorem weights_iff {q qi w z : R} (hq : q * qi = 1) (hw : (q + qi) * w = 1) (hz' : z = q ^ 2 * w)
    (ρ : Hecke R q qi 2 →ₐ[R] Module.End R (Fin 2 → R)) {a b c d : R} (hb : b ∈ R⁰)
    (h0 : ρ (Hecke.σ R q qi 2 0) = act q 0 0 (-qi)) (h1 : ρ (Hecke.σ R q qi 2 1) = act a b c d)
    {t : Hecke R q qi 2 →ₗ[R] R} (ht : IsTwoRow q qi z t) (χ χ' : Hecke R q qi 2 →ₐ[R] R)
    (hχ : ∀ i, χ (Hecke.σ R q qi 2 i) = q) (hχ' : ∀ i, χ' (Hecke.σ R q qi 2 i) = -qi) {y₃ y₂₁ y₁₁₁ : R}
    (h3 : q ^ 2 + 1 + qi ^ 2 ∈ R⁰) :
    t = y₃ • χ.toLinearMap + y₂₁ • (LinearMap.trace R (Fin 2 → R) ∘ₗ ρ.toLinearMap) + y₁₁₁ • χ'.toLinearMap ↔
      y₃ = 1 - 2 * w ^ 2 ∧ y₂₁ = w ^ 2 ∧ y₁₁₁ = 0 := by
  have hp : IsHeckePair q qi a b c d := (isHeckePair_iff_act a b c d).2 ⟨by
    rw [← h0, ← h1]; simp only [← map_mul]; exact congrArg ρ (Hecke.σ_braid R q qi 2 0 (by decide)), by
    rw [← h1, ← map_mul, Hecke.σ_quadratic, map_add, map_smul, map_smul, map_one, hq]⟩
  obtain ⟨ea, ed, -⟩ := (isHeckePair_iff hq hw hb).1 hp
  have hs : a + d = q - qi := by rw [ea, ed]; linear_combination (q - qi) * hw
  have hm : q * a - qi * d = -1 := by rw [ea, ed]; linear_combination -hw - (q * w + qi * w) * hq
  have hl : q * a * q + qi * d * qi = 0 := by rw [ea, ed]; ring
  set F := y₃ • χ.toLinearMap + y₂₁ • (LinearMap.trace R (Fin 2 → R) ∘ₗ ρ.toLinearMap) + y₁₁₁ • χ'.toLinearMap with hF
  have F1 : F 1 = y₃ + 2 * y₂₁ + y₁₁₁ := by
    have h2 : LinearMap.trace R (Fin 2 → R) 1 = 2 := by
      rw [QOU.SchurWeyl.SplitTraceWeights.trace_eq_sum_diag, Fin.sum_univ_two]
      simp [one_add_one_eq_two]
    simp only [hF, LinearMap.add_apply, LinearMap.smul_apply, AlgHom.toLinearMap_apply, LinearMap.comp_apply, map_one, h2, smul_eq_mul]
    ring
  have Fa : F (Hecke.σ R q qi 2 0) = q * y₃ + (q - qi) * y₂₁ - qi * y₁₁₁ := by
    simp only [hF, LinearMap.add_apply, LinearMap.smul_apply, AlgHom.toLinearMap_apply, LinearMap.comp_apply, hχ, hχ', h0,
      trace_act, smul_eq_mul]
    ring
  have Fb : F (Hecke.σ R q qi 2 1) = q * y₃ + (q - qi) * y₂₁ - qi * y₁₁₁ := by
    simp only [hF, LinearMap.add_apply, LinearMap.smul_apply, AlgHom.toLinearMap_apply, LinearMap.comp_apply, hχ, hχ', h1,
      trace_act, smul_eq_mul]
    linear_combination y₂₁ * hs
  have Fab : F (Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1) = q ^ 2 * y₃ - y₂₁ + qi ^ 2 * y₁₁₁ := by
    simp only [hF, LinearMap.add_apply, LinearMap.smul_apply, AlgHom.toLinearMap_apply, LinearMap.comp_apply, map_mul, hχ, hχ',
      h0, h1, act_mul, trace_act, smul_eq_mul]
    linear_combination y₂₁ * hm
  have Fba : F (Hecke.σ R q qi 2 1 * Hecke.σ R q qi 2 0) = q ^ 2 * y₃ - y₂₁ + qi ^ 2 * y₁₁₁ := by
    simp only [hF, LinearMap.add_apply, LinearMap.smul_apply, AlgHom.toLinearMap_apply, LinearMap.comp_apply, map_mul, hχ, hχ',
      h0, h1, act_mul, trace_act, smul_eq_mul]
    linear_combination y₂₁ * hm
  have Faba : F (Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1 * Hecke.σ R q qi 2 0) = q ^ 3 * y₃ - qi ^ 3 * y₁₁₁ := by
    simp only [hF, LinearMap.add_apply, LinearMap.smul_apply, AlgHom.toLinearMap_apply, LinearMap.comp_apply, map_mul, hχ, hχ',
      h0, h1, act_mul, trace_act, smul_eq_mul]
    linear_combination y₂₁ * hl
  have hg : (q ^ 2 + 1) * w - q = 0 := by linear_combination q * hw - w * hq
  constructor
  · intro h
    have h1 := F1.symm.trans (LinearMap.congr_fun h 1).symm
    have h2 := Fa.symm.trans (LinearMap.congr_fun h _).symm
    have h4 := Fab.symm.trans (LinearMap.congr_fun h _).symm
    rw [ht.one] at h1
    rw [ht.σ0, hz'] at h2
    rw [ht.σ01, hz'] at h4
    set g : R := (q ^ 2 + 1) * w - q with hgd
    have s : y₂₁ + y₁₁₁ = w ^ 2 := by linear_combination w * (q * h1 - h2) - (y₂₁ + y₁₁₁) * hw - w * q * hw + w ^ 2 * hq
    have y0 : y₁₁₁ = 0 := (mul_cancel_left_mem_nonZeroDivisors h3).1
      (by linear_combination h4 - q ^ 2 * h1 + (2 * q ^ 2 + 1) * s + (2 * q + g) * hg)
    exact ⟨by linear_combination h1 - 2 * s + y0, by linear_combination s - y0, y0⟩
  · rintro ⟨rfl, rfl, rfl⟩
    refine LinearMap.ext_on hecke_span ?_
    set g : R := (q ^ 2 + 1) * w - q with hgd
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
    · rw [ht.one, F1]; ring
    · rw [ht.σ0, Fa, hz']; linear_combination hg + w * hw
    · rw [ht.σ1, Fb, hz']; linear_combination hg + w * hw
    · rw [ht.σ01, Fab, hz']; linear_combination (2 * q + g) * hg
    · rw [ht.σ10, Fba, hz']; linear_combination (2 * q + g) * hg
    · rw [ht.σ010, Faba, hz']; linear_combination (q ^ 3 * w + q ^ 2) * hg - q ^ 3 * w ^ 2 * hq

/-- **Identities in `h` and `[2]`, every item.** -/
theorem half_step_identities_every_item :
    -- HALF STEP: `h = (u - u⁻¹)(u + u⁻¹)` for `q = u²`; the inversion `u ↦ u⁻¹` changes the sign of the first factor and fixes the second
    (∀ {R : Type*} [CommRing R] (u : Rˣ), ((u ^ 2 : Rˣ) : R) - ↑(u ^ 2)⁻¹ = ((u : R) - ↑u⁻¹) * ((u : R) + ↑u⁻¹) ∧
      ((u⁻¹ : Rˣ) : R) - ↑(u⁻¹)⁻¹ = -((u : R) - ↑u⁻¹) ∧ ((u⁻¹ : Rˣ) : R) + ↑(u⁻¹)⁻¹ = (u : R) + ↑u⁻¹) ∧
    -- for real `u > 0` the second factor is the reciprocal `[2]/q²` of the Markov parameter only at `u = 1`
    (∀ {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (u : Kˣ), 0 < (u : K) →
      ((u : K) + ↑u⁻¹ = (((u ^ 2 : Kˣ) : K) + ↑(u ^ 2)⁻¹) * ↑((u ^ 2) ^ 2)⁻¹ ↔ u = 1)) ∧
    ∀ {R : Type*} [CommRing R] {q qi w z : R}, q * qi = 1 → (q + qi) * w = 1 → z * (q + qi) = q ^ 2 →
      -- `[2]² = h² + 4`, and `z⁻¹ = [2]/q²`
      (q + qi) ^ 2 = (q - qi) ^ 2 + 4 ∧ z * ((q + qi) * qi ^ 2) = 1 ∧
      -- THE COUPLING: the two-dimensional representation has off-diagonal product `b² = 1 - 1/[2]²`, and diagonal
      -- entries `-q⁻²/[2]`, `q²/[2]`
      (∀ {a b c d : R}, b ∈ R⁰ → (IsHeckePair q qi a b c d ↔ a = -(qi ^ 2 * w) ∧ d = q ^ 2 * w ∧ b * c = 1 - w ^ 2)) ∧
      -- `-b² - 1/2 = -3/2 + 1/[2]² = -3/2 + 1/(h² + 4)`, and `[2]` and `h²` are fixed by `q ↦ q⁻¹`
      (∀ half : R, 2 * half = 1 → -(1 - w ^ 2) - half = -(3 * half) + w ^ 2 ∧ w ^ 2 * ((q - qi) ^ 2 + 4) = 1) ∧
      (qi + q) * w = 1 ∧ (qi - q) ^ 2 = (q - qi) ^ 2 ∧
      -- at `q = 1` the value is `-5/4`
      (q = 1 → 4 * (-(1 - w ^ 2) * 2 - 1) = -(5 * 2)) ∧
      -- THE WEIGHTS of the two-row Markov trace. `ρ` is a two-dimensional representation in which `σ₀` is diagonal and the upper right
      -- entry of `σ₁` is not a zero divisor; there is one for every factorisation `b c = 1 - 1/[2]²`
      (∀ b c : R, b * c = 1 - w ^ 2 → ∃ ρ : Hecke R q qi 2 →ₐ[R] Module.End R (Fin 2 → R),
        ρ (Hecke.σ R q qi 2 0) = act q 0 0 (-qi) ∧ ρ (Hecke.σ R q qi 2 1) = act (-(qi ^ 2 * w)) b c (q ^ 2 * w)) ∧
      -- `χ₃` and `χ₁₁₁` are the characters `σᵢ ↦ q` and `σᵢ ↦ -q⁻¹`. As functionals on `H₃(q)` the trace is
      -- `y₃ χ₃ + y₂₁ tr ρ + y₁₁₁ χ₁₁₁` exactly for the weights `1 - 2/[2]²`, `1/[2]²`, `0`
      (∃ χ₃ χ₁₁₁ : Hecke R q qi 2 →ₐ[R] R, (∀ i, χ₃ (Hecke.σ R q qi 2 i) = q) ∧ (∀ i, χ₁₁₁ (Hecke.σ R q qi 2 i) = -qi) ∧
        ∀ (ρ : Hecke R q qi 2 →ₐ[R] Module.End R (Fin 2 → R)) (a b c d : R), b ∈ R⁰ →
          ρ (Hecke.σ R q qi 2 0) = act q 0 0 (-qi) → ρ (Hecke.σ R q qi 2 1) = act a b c d →
          ∀ t : Hecke R q qi 2 →ₗ[R] R, IsTwoRow q qi z t → ∀ y₃ y₂₁ y₁₁₁ : R, q ^ 2 + 1 + qi ^ 2 ∈ R⁰ →
            (t = y₃ • χ₃.toLinearMap + y₂₁ • (LinearMap.trace R (Fin 2 → R) ∘ₗ ρ.toLinearMap) + y₁₁₁ • χ₁₁₁.toLinearMap ↔
              y₃ = 1 - 2 * w ^ 2 ∧ y₂₁ = w ^ 2 ∧ y₁₁₁ = 0)) := by
  refine ⟨fun u => ⟨?_, by simp, by simp [add_comm]⟩, fun {K} _ _ _ u hu => ?_, fun {R} _ {q qi w z} hq hw hz => ?_⟩
  · have h := Units.mul_inv u
    push_cast [← inv_pow]; ring
  · set v : K := ((u⁻¹ : Kˣ) : K) with hv
    have h : (u : K) * v = 1 := Units.mul_inv u
    have e1 : (((u ^ 2)⁻¹ : Kˣ) : K) = v ^ 2 := by rw [← inv_pow, Units.val_pow_eq_pow_val]
    have e2 : ((((u ^ 2) ^ 2)⁻¹ : Kˣ) : K) = v ^ 4 := by rw [← pow_mul, ← inv_pow, Units.val_pow_eq_pow_val]
    rw [e1, e2, Units.val_pow_eq_pow_val]
    constructor
    · intro H
      have k : ((u : K) - 1) * ((u : K) ^ 6 + u ^ 5 + 2 * u ^ 4 + u ^ 3 + u ^ 2 + u + 1) = 0 := by
        linear_combination u ^ 6 * H + (-u ^ 5 + u ^ 4 * ((u * v) ^ 3 + (u * v) ^ 2 + u * v + 1) +
          ((u * v) ^ 5 + (u * v) ^ 4 + (u * v) ^ 3 + (u * v) ^ 2 + u * v + 1)) * h
      have p : 0 < (u : K) ^ 6 + u ^ 5 + 2 * u ^ 4 + u ^ 3 + u ^ 2 + u + 1 := by positivity
      rcases mul_eq_zero.1 k with k | k
      · exact Units.ext (by rw [Units.val_one]; exact sub_eq_zero.1 k)
      · exact absurd k p.ne'
    · rintro rfl
      simp [hv]
  · have hz' : z = q ^ 2 * w := by linear_combination w * hz - z * hw
    refine ⟨by linear_combination 4 * hq, by linear_combination qi ^ 2 * hz + (q * qi + 1) * hq, fun hb => isHeckePair_iff hq hw hb,
      fun half hh => ⟨by linear_combination hh, ?_⟩, by rw [add_comm]; exact hw, by ring, fun h1 => ?_, fun b c h => ?_, ?_⟩
    · linear_combination ((q + qi) * w + 1) * hw - 4 * w ^ 2 * hq
    · subst h1
      rw [one_mul] at hq
      subst hq
      linear_combination 2 * (2 * w + 1) * hw
    · exact exists_rep hq hw h
    · exact ⟨charT hq q (by linear_combination hq), charT hq (-qi) (by linear_combination hq), charT_σ hq _ _, charT_σ hq _ _,
        fun ρ a b c d hb h0 h1 t ht y₃ y₂₁ y₁₁₁ h3 => weights_iff hq hw hz' ρ hb h0 h1 ht _ _ (charT_σ hq _ _) (charT_σ hq _ _) h3⟩

end QOU.HalfStepIdentities
