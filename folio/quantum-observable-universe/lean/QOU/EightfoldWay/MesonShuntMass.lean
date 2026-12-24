import QOU.EightfoldWay.PionKaonMassLaws
import QOU.FluidDynamics.TwistedQuantumPressure

/-!
# The meson mass as a shunt: why the squared mass is linear in the strand weights

Beans qou-hu7x (`conj:chiral-light-quark-mass-laws`) and qou-mkem (the electromagnetic addend).
No measured value appears here. `K` is a commutative ring.

`PionKaonMassLaws` left two assumptions: that the meson mass is even under `q ↦ q⁻¹`, and that
the mass law is about the *square* of the mass. Here one premise replaces both. It is not
proved here: a strand weight is
a **shunt** (the mass term `m²` of the aether operator `-Δ + m²`), and a meson at rest is a mode
that is constant in space and falls by a fixed factor `s⁻²` per step.

**1. The word.** `word_insertion`: on `σ²`, a weight carried through the crossings by naturality
has the same trace on either strand, so the traced mass is `B (m_a + m_b)` at `q` itself.

**2. The shunt.**
* `rest_mode_iff`: the mode solves the operator exactly when `(s - s⁻¹)² = w + defect`.
* `mass_sq_even`, `mass_odd`: `s - s⁻¹` is odd and its square is even under `s ↦ s⁻¹`.
* `shunt_shift`, `constant_absorbed`: a flavour-blind interaction adds one constant to every
  meson, which is a common shift of the strand weights.
* `weight_expansion`: a weight `(μ + m)² - μ²` is `2 μ m` up to `m²`.

**3. The photon.** The twist `U^Q` of the paper's twisted Laplacian, `Q` the total charge.
* `defect_neutral`: a neutral pair is not shifted.
* `defect_conj`: a pair and its antiparticle are shifted equally.
* `twist_pow`, `shift_quadratic`: averaged over the photon, the shift is `-Q² E(γ)`, with `γ` the
  divided square of the phase on an edge. `E(γ)` is not derived.
* `resonance_factor`, `axial_twice_vector`: two sum rules, taken as hypotheses, cut the average off
  at the resonance masses.
* `shunts_realised`: the hypotheses of `laws_of_shunts` hold in an example.
* `laws_of_shunts`: the four mesons satisfy the mass laws with kaon share `ε = 1`.

**4. The strange weight.**
* `strange_relation`, `strange_iff`: with `m_s = S m_d` the laws at `ε = 1` say exactly
  `(S - 1) k0 = (S + 1) (kp - pp)`.
* `strange_free`: the shunt mesons realise every triple of weights, so `S` is not determined.
* `locks_ratio`: the Georgi–Jarlskog locks give `g² y_s y_e = y_μ y_d`.
* `core_and_locks`: the kaon–pion core together with `S` fixes `m_u` against `m_d`.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.MesonShuntMass

open QOU.FluidDynamics.TwistedQuantumPressure QOU.EightfoldWay.PionKaonMassLaws

/-! ## 1. The word -/

section Word

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **The form at `q` itself.** `x`, `y` insert a weight on strand 1 and strand 2; naturality of
the braiding is `σ x = y σ`. For a functional with `τ (a b) = τ (b a)` the insertions on `σ²`
agree, so strand weights `a`, `b` enter through `a + b` only. -/
theorem word_insertion (τ : A → R) (hadd : ∀ x y, τ (x + y) = τ x + τ y)
    (hsmul : ∀ (r : R) x, τ (r • x) = r * τ x) (hcyc : ∀ x y, τ (x * y) = τ (y * x))
    (σ x y : A) (hn : σ * x = y * σ) (a b : R) :
    τ ((a • x + b • y) * (σ * σ)) = τ (x * (σ * σ)) * (a + b) := by
  have h : τ (y * (σ * σ)) = τ (x * (σ * σ)) := by
    rw [← mul_assoc, ← hn, mul_assoc, hcyc, mul_assoc]
  rw [add_mul, hadd, smul_mul_assoc, smul_mul_assoc, hsmul, hsmul, h]
  ring

end Word

/-! ## 2. The shunt -/

section Shunt

variable {K V : Type*} [CommRing K] [Fintype V]

/-- `-Δ + w` on a field of steps `n : ℤ` and sites `A`, with the twisted Laplacian in space. -/
def op (κ U : V → V → K) (w : K) (ψ : ℤ → V → K) (n : ℤ) (A : V) : K :=
  (2 * ψ n A - ψ (n + 1) A - ψ (n - 1) A) - tlap κ U (ψ n) A + w * ψ n A

/-- What the twist does to the mode that is constant in space. -/
def defect (κ U : V → V → K) (A : V) : K := ∑ B, κ A B * (1 - U A B)

/-- The mode at rest: constant in space, falling by `s⁻²` per step. -/
def rest (s : Kˣ) (n : ℤ) (_ : V) : K := ((s⁻¹ ^ (2 * n) : Kˣ) : K)

/-- The mass read from the fall per step. -/
def mass (s : Kˣ) : K := (s : K) - ((s⁻¹ : Kˣ) : K)

theorem op_rest (κ U : V → V → K) (w : K) (s : Kˣ) (n : ℤ) (A : V) :
    op κ U w (rest s) n A = (w + defect κ U A - mass s ^ 2) * rest (V := V) s n A := by
  have e1 : rest (V := V) s (n + 1) A = rest (V := V) s n A * ((s⁻¹ : Kˣ) : K) ^ 2 := by
    simp only [rest]
    rw [mul_add, zpow_add, Units.val_mul]
    norm_cast
  have e2 : rest (V := V) s (n - 1) A = rest (V := V) s n A * (s : K) ^ 2 := by
    simp only [rest]
    rw [mul_sub, zpow_sub, Units.val_mul]
    simp only [mul_one, inv_zpow', zpow_neg, inv_inv]
    norm_cast
  have e3 : tlap κ U (rest s n) A = -(defect κ U A * rest (V := V) s n A) := by
    simp only [tlap, defect, Finset.sum_mul, ← Finset.sum_neg_distrib, rest]
    exact Finset.sum_congr rfl fun B _ => by ring
  have hs : (s : K) * ((s⁻¹ : Kˣ) : K) = 1 := s.mul_inv
  rw [op, e1, e2, e3, mass]
  linear_combination (-2 * rest (V := V) s n A) * hs

/-- **Why the mass is squared.** The mode at rest solves the operator exactly when the *square* of
its mass is the shunt plus the defect of the twist. -/
theorem rest_mode_iff (κ U : V → V → K) (w : K) (s : Kˣ) :
    (∀ n A, op κ U w (rest s) n A = 0) ↔ ∀ A, mass s ^ 2 = w + defect κ U A := by
  constructor
  · intro h A
    have h0 := h 0 A
    rw [op_rest] at h0
    simp only [rest, mul_zero, zpow_zero, Units.val_one, mul_one] at h0
    linear_combination -h0
  · intro h n A
    rw [op_rest, h A, sub_self, zero_mul]

theorem mass_odd (s : Kˣ) : mass s⁻¹ = -mass s := by
  simp [mass]

/-- **Why the squared mass is bar-even.** -/
theorem mass_sq_even (s : Kˣ) : mass s⁻¹ ^ 2 = mass s ^ 2 := by
  rw [mass_odd]; ring

/-- A shunt moves every eigenvalue by itself, whatever the interaction `T`. -/
theorem shunt_shift {X : Type*} (T : (X → K) → X → K) (l w : K) (ψ : X → K)
    (h : ∀ x, T ψ x = l * ψ x) (x : X) : T ψ x + w * ψ x = (l + w) * ψ x := by
  rw [h x]; ring

/-- A constant common to all mesons is a common shift of the weights. -/
theorem constant_absorbed (l B c a b : K) (hc : 2 * (B * c) = l) :
    l + B * (a + b) = B * ((a + c) + (b + c)) := by
  linear_combination -hc

/-- Linearity in the quark mass is a first-order statement. -/
theorem weight_expansion (μ m : K) : (μ + m) ^ 2 - μ ^ 2 = 2 * μ * m + m ^ 2 := by ring

end Shunt

/-! ## 3. The photon -/

section Photon

variable {K V : Type*} [CommRing K] [Fintype V]

/-- The twist seen by charge `Q`, from the photon link `u` of unit charge. -/
def link (u : V → V → Kˣ) (Q : ℤ) (A B : V) : K := ((u A B ^ Q : Kˣ) : K)

omit [Fintype V] in
/-- Two strands that move together see the product of their twists. -/
theorem link_add (u : V → V → Kˣ) (Q Q' : ℤ) (A B : V) :
    link u (Q + Q') A B = link u Q A B * link u Q' A B := by
  simp [link, zpow_add]

/-- A neutral pair is not shifted. -/
theorem defect_neutral (κ : V → V → K) (u : V → V → Kˣ) (A : V) :
    defect κ (link u 0) A = 0 := by
  simp [defect, link]

/-- A pair and its antiparticle are shifted equally at a vertex whose edges can be reversed. -/
theorem defect_conj (κ : V → V → K) (u : V → V → Kˣ) (Q : ℤ) (A : V) (r : Equiv.Perm V)
    (hκ : ∀ B, κ A (r B) = κ A B) (hu : ∀ B, u A (r B) = (u A B)⁻¹) :
    defect κ (link u (-Q)) A = defect κ (link u Q) A := by
  rw [defect, defect, ← Equiv.sum_comp r]
  refine Finset.sum_congr rfl fun B _ => ?_
  simp [link, hκ, hu]

/-- A meson at rest: weights `a`, `b` in parallel to ground, strand charges `Qa`, `Qb`. -/
def IsMeson (κ : V → V → K) (u : V → V → Kˣ) (a b : K) (Qa Qb : ℤ) (s : Kˣ) : Prop :=
  ∀ n A, op κ (fun X Y => link u Qa X Y * link u Qb X Y) (a + b) (rest s) n A = 0

theorem isMeson_iff (κ : V → V → K) (u : V → V → Kˣ) (a b : K) (Qa Qb : ℤ) (s : Kˣ) :
    IsMeson κ u a b Qa Qb s ↔ ∀ A, mass s ^ 2 = a + b + defect κ (link u (Qa + Qb)) A := by
  have h : (fun X Y => link u Qa X Y * link u Qb X Y) = link u (Qa + Qb) := by
    funext X Y; rw [link_add]
  rw [IsMeson, h, rest_mode_iff]

/-- **The mass laws with `ε = 1`.** Charges in thirds: `u` has `2`, `d̄` and `s̄` have `1`, `d` has
`-1`. The neutral pion enters through its `u ū` and `d d̄` parts, whose mean is `u + d`. -/
theorem laws_of_shunts [Nonempty V] (κ : V → V → K) (u : V → V → Kˣ) (a b c i : K)
    (hi : 2 * i = 1) (s1 s2 sp sk s0 : Kˣ)
    (h1 : IsMeson κ u a a 2 (-2) s1) (h2 : IsMeson κ u b b (-1) 1 s2)
    (hp : IsMeson κ u a b 2 1 sp) (hk : IsMeson κ u a c 2 1 sk) (h0 : IsMeson κ u b c (-1) 1 s0)
    (ρ : K) (hρ : 2 * c = ρ * (a + b)) (A : V) :
    Laws ρ 1 1 a b c (defect κ (link u 3) A)
      (i * (mass s1 ^ 2 + mass s2 ^ 2)) (mass sp ^ 2) (mass sk ^ 2) (mass s0 ^ 2) := by
  have e1 := (isMeson_iff _ _ _ _ _ _ _).1 h1 A
  have e2 := (isMeson_iff _ _ _ _ _ _ _).1 h2 A
  have ep := (isMeson_iff _ _ _ _ _ _ _).1 hp A
  have ek := (isMeson_iff _ _ _ _ _ _ _).1 hk A
  have e0 := (isMeson_iff _ _ _ _ _ _ _).1 h0 A
  norm_num [defect_neutral] at e1 e2 ep ek e0
  refine ⟨?_, ?_, ?_, ?_, hρ⟩
  · rw [e1, e2]; linear_combination (a + b) * hi
  · rw [ep]; ring
  · rw [ek]; ring
  · rw [e0]; ring

/-- **Satisfiable with a strange weight different from the light ones and a non-zero shift**: one
site with one loop, photon link `-1`, over `ℚ`. -/
theorem shunts_realised : ∃ (κ : ℚ) (a c : ℚ) (s1 sp sk s0 : ℚˣ), a ≠ c ∧
    defect (V := Unit) (fun _ _ => κ) (link (fun _ _ => -1) 3) () ≠ 0 ∧
    IsMeson (V := Unit) (fun _ _ => κ) (fun _ _ => -1) a a 2 (-2) s1 ∧
    IsMeson (V := Unit) (fun _ _ => κ) (fun _ _ => -1) a a (-1) 1 s1 ∧
    IsMeson (V := Unit) (fun _ _ => κ) (fun _ _ => -1) a a 2 1 sp ∧
    IsMeson (V := Unit) (fun _ _ => κ) (fun _ _ => -1) a c 2 1 sk ∧
    IsMeson (V := Unit) (fun _ _ => κ) (fun _ _ => -1) a c (-1) 1 s0 := by
  have h3 : ((-1 : ℚˣ) ^ (3 : ℤ)) = -1 := by decide +kernel
  refine ⟨((21 / 10) ^ 2 - (32 / 63) ^ 2) / 2, (32 / 63) ^ 2 / 2,
    (2369 / 2520) ^ 2 - (32 / 63) ^ 2 / 2, Units.mk0 (9 / 7) (by norm_num),
    Units.mk0 (5 / 2) (by norm_num), Units.mk0 (21 / 8) (by norm_num),
    Units.mk0 (63 / 40) (by norm_num), by norm_num, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [defect, link, h3]; norm_num
  all_goals
    rw [isMeson_iff]; intro A
    simp only [defect, link, mass, Int.reduceAdd, Int.reduceNeg, h3, zpow_zero]
    norm_num

/-- **The shift is second order and goes with the square of the charge.** `θ` is the photon phase
on an edge and `γ` its divided square (`θ² = 2γ`, higher terms dropped). -/
theorem twist_pow {A : Type*} [CommRing A] (θ γ : A) (h1 : θ * θ = 2 * γ) (h2 : θ * γ = 0)
    (h3 : γ * γ = 0) (n : ℕ) : (1 + θ + γ) ^ n = 1 + n * θ + (n : A) ^ 2 * γ := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ih]; push_cast
    linear_combination (n : A) * h1 + ((n : A) + (n : A) ^ 2) * h2 + (n : A) ^ 2 * h3

/-- Averaged over the photon (`E` additive, `E` kills the odd term), an edge gives
`-Q² E(γ)`. The number `E(γ)` is all that the shift of the charged mesons needs. -/
theorem shift_quadratic {A R : Type*} [CommRing A] [CommRing R] (E : A →+ R) (θ γ : A)
    (h1 : θ * θ = 2 * γ) (h2 : θ * γ = 0) (h3 : γ * γ = 0) (hE : E θ = 0) (n : ℕ) :
    E (1 - (1 + θ + γ) ^ n) = -((n : R) ^ 2 * E γ) := by
  have e : 1 - (1 + θ + γ) ^ n = -(n • θ + (n ^ 2) • γ) := by
    rw [twist_pow θ γ h1 h2 h3]; simp only [nsmul_eq_mul]; push_cast; ring
  rw [e, map_neg, map_add, map_nsmul, map_nsmul, hE, smul_zero, zero_add, nsmul_eq_mul]
  push_cast; ring

/-- **What makes the photon average finite.** `fV`, `fA` are the squared couplings and `V`, `A` the
squared masses of one vector and one axial resonance, `F` the squared pion constant, `Q` the squared
photon momentum. The two sum rules `fV - fA = F` and `fV V = fA A` leave only the factor
`F V A / ((Q + V)(Q + A))`, stated with the denominators cleared. Hypotheses, not derived. -/
theorem resonance_factor {R : Type*} [CommRing R] (F fV fA V A Q : R) (h1 : fV - fA = F)
    (h2 : fV * V = fA * A) :
    F * ((Q + V) * (Q + A)) - fV * (Q * (Q + A)) + fA * (Q * (Q + V)) = F * (V * A) := by
  linear_combination (-(Q * (Q + V + A))) * h1 + Q * h2

/-- With `fV = 2 F` in addition, the axial resonance has twice the squared mass of the vector one. -/
theorem axial_twice_vector {R : Type*} [CommRing R] (F fV fA V A : R) (h1 : fV - fA = F)
    (h2 : fV * V = fA * A) (h3 : fV = 2 * F) : F * A = F * (2 * V) := by
  have h4 : fA = F := by linear_combination h3 - h1
  rw [h4, h3] at h2
  linear_combination -h2

end Photon

/-! ## 4. The strange weight -/

section Strange

variable {K : Type*} [CommRing K]

/-- With `m_s = S m_d` and `ε = 1`, one relation among three masses, free of the photon shift. -/
theorem strange_relation {ρ B u d s D p0 pp kp k0 S : K} (h : Laws ρ 1 B u d s D p0 pp kp k0)
    (hS : s = S * d) : (S - 1) * k0 = (S + 1) * (kp - pp) := by
  rw [h.kze, h.kpl, h.pip, hS]; ring

/-- **And nothing else**, when `S + 1` is a unit. -/
theorem strange_iff (S i p0 pp kp k0 : K) (hi : (S + 1) * i = 1) :
    (∃ B u d D : K, p0 = B * (u + d) ∧ pp = B * (u + d) + D ∧ kp = B * (u + S * d) + D ∧
      k0 = B * (d + S * d)) ↔ (S - 1) * k0 = (S + 1) * (kp - pp) := by
  constructor
  · rintro ⟨B, u, d, D, -, h2, h3, h4⟩
    rw [h2, h3, h4]; ring
  · intro h
    refine ⟨1, p0 - i * k0, i * k0, pp - p0, by ring, by ring, ?_, ?_⟩
    · linear_combination -i * h - (kp - pp) * hi
    · linear_combination -k0 * hi

/-- **The strange weight is not determined by the operator.** On one site with no edges, every
choice of masses for `K⁰` and for the `d d̄` pair is realised by weights. -/
theorem strange_free (i : K) (hi : 2 * i = 1) (s2 s0 : Kˣ) :
    ∃ b c : K, IsMeson (V := Unit) (fun _ _ => 0) (fun _ _ => 1) b b (-1) 1 s2 ∧
      IsMeson (V := Unit) (fun _ _ => 0) (fun _ _ => 1) b c (-1) 1 s0 := by
  refine ⟨i * mass s2 ^ 2, mass s0 ^ 2 - i * mass s2 ^ 2, ?_, ?_⟩
  · rw [isMeson_iff]; intro A
    simp only [defect, zero_mul, Finset.sum_const_zero]
    linear_combination -mass s2 ^ 2 * hi
  · rw [isMeson_iff]; intro A
    simp only [defect, zero_mul, Finset.sum_const_zero]
    ring

/-- The locks `y_μ = -g y_s`, `y_d = -g y_e` give the strange-to-down ratio from the leptons. -/
theorem locks_ratio (g ys yd ymu ye : K) (h1 : ymu = -g * ys) (h2 : yd = -g * ye) :
    g ^ 2 * (ys * ye) = ymu * yd := by
  rw [h1, h2]; ring

/-- In norm form, `y y'` the norm and `N = g g'`: the squares of the masses obey the same ratio
with `N²`. -/
theorem locks_ratio_norm (g g' ys ys' yd yd' ym ym' ye ye' : K) (h1 : ym = -g * ys)
    (h1' : ym' = -g' * ys') (h2 : yd = -g * ye) (h2' : yd' = -g' * ye') :
    (g * g') ^ 2 * ((ys * ys') * (ye * ye')) = (ym * ym') * (yd * yd') := by
  rw [h1, h1', h2, h2']; ring

/-- The kaon–pion core `2 m_s = ρ (m_u + m_d)` with `m_s = S m_d` fixes `m_u` against `m_d`. -/
theorem core_and_locks (ρ S u d s : K) (h1 : 2 * s = ρ * (u + d)) (h2 : s = S * d) :
    ρ * u = (2 * S - ρ) * d := by
  rw [h2] at h1; linear_combination -h1

end Strange

end QOU.EightfoldWay.MesonShuntMass
