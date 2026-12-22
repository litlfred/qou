import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.Algebra.Hom

/-!
# Landau–Yang, ring-first (`T2LandauYang`)

Representation-theoretic core of the Landau–Yang theorem (L. D. Landau 1948,
C. N. Yang 1950): a massive particle of total angular momentum `J = 1` has no
two-photon decay amplitude.

Frame: rest frame of the decaying particle, photon 1 along `+z` with transverse
polarisation `ε₁`, photon 2 along `-z` with transverse polarisation `ε₂`.
A `J = 1` particle is a 3-vector `ψ`. A decay amplitude is a trilinear form
`T(ψ, ε₁, ε₂) = ∑ ψᵢ ε₁ₐ ε₂_b T i a b` (`i : Fin 3` = x,y,z; `a b : Fin 2` = x,y).

* **Rotation about the photon axis** (`so(2)`, infinitesimal generator `L`,
  `L eₓ = e_y`, `L e_y = -eₓ`, `L e_z = 0`) must leave `T` invariant.
* **Bose exchange**: swapping the two identical photons and rotating by `π`
  about the `x`-axis (`R = diag(1,-1,-1)`, a proper rotation) returns the
  configuration to itself, so `T(ψ, ε₁, ε₂) = T(Rψ, Rε₂, Rε₁)`.

No parity is used. Over any commutative ring in which `2` and `3` are
non-zero-divisors, these two conditions force `T = 0` (`landau_yang`).
The same conditions on a `J = 0` amplitude `S(ε₁, ε₂)` leave exactly the
two-dimensional space `α (ε₁·ε₂) + β (ε₁ × ε₂)·ẑ` (`spin_zero_amplitudes`),
the `P`-even (`0⁺`) and `P`-odd (`0⁻`) structures (`spin_zero_parity`).
So two-photon decay excludes `J = 1` only; it does not by itself force `J = 0`
nor fix CP.
-/

namespace QOU.PreTranscription.T2LandauYang

variable {R : Type*} [CommRing R]

/-- Components of a `J = 1 → γγ` amplitude. -/
abbrev Amp (R : Type*) := Fin 3 → Fin 2 → Fin 2 → R

/-- `L` acting in a transverse slot: `(Lt f) a = f(L e_a)`. -/
def Lt (f : Fin 2 → R) : Fin 2 → R := fun a => if a = 0 then f 1 else - f 0

/-- `L` acting in the vector slot: `L eₓ = e_y`, `L e_y = -eₓ`, `L e_z = 0`. -/
def L3 (f : Fin 3 → R) : Fin 3 → R := fun i => if i = 0 then f 1 else if i = 1 then - f 0 else 0

/-- Infinitesimal invariance under rotations about the photon axis. -/
def RotInvariant (T : Amp R) : Prop :=
  ∀ i a b, L3 (fun j => T j a b) i + Lt (fun c => T i c b) a + Lt (fun c => T i a c) b = 0

/-- Diagonal of `R = diag(1,-1,-1)` (rotation by `π` about `x`). -/
def r3 (i : Fin 3) : R := if i = 0 then 1 else -1
/-- Restriction of `R` to the transverse plane. -/
def r2 (a : Fin 2) : R := if a = 0 then 1 else -1

/-- Bose symmetry of the two identical photons, transported back by `R`. -/
def BoseExchange (T : Amp R) : Prop := ∀ i a b, T i a b = r3 i * r2 a * r2 b * T i b a

/-- **Landau–Yang.** No nonzero rotation-invariant, Bose-symmetric `J = 1 → γγ`
amplitude, over any commutative ring with no `2`- or `3`-torsion. -/
theorem landau_yang (h2 : ∀ x : R, 2 * x = 0 → x = 0) (h3 : ∀ x : R, 3 * x = 0 → x = 0)
    (T : Amp R) (hinv : RotInvariant T) (hex : BoseExchange T) : ∀ i a b, T i a b = 0 := by
  have e : ∀ i a b, _ := hinv
  have x : ∀ i a b, _ := hex
  simp only [L3, Lt, r3, r2] at e x
  have e000 := e 0 0 0; have e001 := e 0 0 1; have e010 := e 0 1 0; have e011 := e 0 1 1
  have e100 := e 1 0 0; have e101 := e 1 0 1; have e110 := e 1 1 0; have e111 := e 1 1 1
  have e200 := e 2 0 0; have e201 := e 2 0 1
  have x200 := x 2 0 0; have x201 := x 2 0 1
  simp at e000 e001 e010 e011 e100 e101 e110 e111 e200 e201 x200 x201
  have h9 : ∀ y : R, 9 * y = 0 → y = 0 := fun y hy => h3 y (h3 _ (by linear_combination hy))
  have t000 : T 0 0 0 = 0 := h9 _ (by linear_combination (-3) * e001 - 3 * e010 - 3 * e100 - 6 * e111)
  have t001 : T 0 0 1 = 0 := h9 _ (by linear_combination 3 * e000 - 3 * e011 - 3 * e101 + 6 * e110)
  have t010 : T 0 1 0 = 0 := h9 _ (by linear_combination 3 * e000 - 3 * e011 + 6 * e101 - 3 * e110)
  have t011 : T 0 1 1 = 0 := h9 _ (by linear_combination 3 * e001 + 3 * e010 - 6 * e100 - 3 * e111)
  have t100 : T 1 0 0 = 0 := h9 _ (by linear_combination 3 * e000 + 6 * e011 - 3 * e101 - 3 * e110)
  have t101 : T 1 0 1 = 0 := h9 _ (by linear_combination 3 * e001 - 6 * e010 + 3 * e100 - 3 * e111)
  have t110 : T 1 1 0 = 0 := h9 _ (by linear_combination (-6) * e001 + 3 * e010 + 3 * e100 - 3 * e111)
  have t111 : T 1 1 1 = 0 := h9 _ (by linear_combination 6 * e000 + 3 * e011 + 3 * e101 + 3 * e110)
  have t200 : T 2 0 0 = 0 := h2 _ (by linear_combination x200)
  have t201 : T 2 0 1 = 0 := h2 _ (by linear_combination x201 + e200)
  have t210 : T 2 1 0 = 0 := h2 _ (by linear_combination e200 - x201)
  have t211 : T 2 1 1 = 0 := h2 _ (by linear_combination x200 + 2 * e201)
  intro i a b
  fin_cases i <;> fin_cases a <;> fin_cases b <;>
    first | exact t000 | exact t001 | exact t010 | exact t011 | exact t100 | exact t101 | exact t110 | exact t111 | exact t200 | exact t201 | exact t210 | exact t211

/-! ## Spin 0: what two-photon decay leaves open -/

/-- Rotation invariance of a `J = 0 → γγ` amplitude `S(ε₁, ε₂)`. -/
def RotInvariant0 (S : Fin 2 → Fin 2 → R) : Prop :=
  ∀ a b, Lt (fun c => S c b) a + Lt (fun c => S a c) b = 0

/-- Bose exchange for a `J = 0` amplitude. -/
def BoseExchange0 (S : Fin 2 → Fin 2 → R) : Prop := ∀ a b, S a b = r2 a * r2 b * S b a

/-- The invariant `J = 0` amplitudes are exactly `α δ + β ε`
(`α = S 0 0`: `ε₁·ε₂`; `β = S 0 1`: `(ε₁ × ε₂)·ẑ`). -/
theorem spin_zero_amplitudes (S : Fin 2 → Fin 2 → R) :
    RotInvariant0 S ↔ (S 1 1 = S 0 0 ∧ S 1 0 = - S 0 1) := by
  constructor
  · intro h
    have h00 := h 0 0; have h01 := h 0 1
    simp [Lt] at h00 h01
    exact ⟨by linear_combination h01, by linear_combination h00⟩
  · rintro ⟨h1, h2⟩ a b
    fin_cases a <;> fin_cases b <;> simp [Lt] <;>
      first | linear_combination h1 | linear_combination h2 | linear_combination -h2

/-- Both `J = 0` structures pass Bose exchange: two-photon decay does not
select between them. -/
theorem spin_zero_bose (S : Fin 2 → Fin 2 → R) (h : RotInvariant0 S) : BoseExchange0 S := by
  obtain ⟨h1, h2⟩ := (spin_zero_amplitudes S).1 h
  intro a b
  fin_cases a <;> fin_cases b <;> simp [r2] <;>
    linear_combination h2

/-- Parity (mirror `y ↦ -y` in a plane containing the photon axis) acts on the
transverse slots by `r2`. The `ε₁·ε₂` structure is `P`-even (`0⁺`), the
`(ε₁ × ε₂)·ẑ` structure is `P`-odd (`0⁻`). -/
theorem spin_zero_parity (h2t : ∀ x : R, 2 * x = 0 → x = 0) (S : Fin 2 → Fin 2 → R)
    (h : RotInvariant0 S) :
    ((∀ a b, r2 a * r2 b * S a b = S a b) → S 0 1 = 0 ∧ S 1 0 = 0) ∧
    ((∀ a b, r2 a * r2 b * S a b = - S a b) → S 0 0 = 0 ∧ S 1 1 = 0) := by
  obtain ⟨h1, h2⟩ := (spin_zero_amplitudes S).1 h
  refine ⟨fun hp => ?_, fun hp => ?_⟩
  · have p := hp 0 1; simp [r2] at p
    have z : S 0 1 = 0 := h2t _ (by linear_combination -p)
    exact ⟨z, by rw [h2, z, neg_zero]⟩
  · have p := hp 0 0; simp [r2] at p
    have z : S 0 0 = 0 := h2t _ (by linear_combination p)
    exact ⟨z, by rw [h1, z]⟩

/-! ## Spin 2 is also allowed (two-photon decay does not force `J = 0`) -/

/-- Embedding of the transverse indices into the 3-vector indices. -/
def emb (a : Fin 2) : Fin 3 := if a = 0 then 0 else 1

/-- The `J = 2 → γγ` amplitude `ψ_{ab} ε₁ᵃ ε₂ᵇ` (symmetrised), as a component tensor. -/
def spinTwoAmp (i j : Fin 3) (a b : Fin 2) : R :=
  (if i = emb a ∧ j = emb b then 1 else 0) + (if i = emb b ∧ j = emb a then 1 else 0)

/-- It is rotation-invariant, Bose-symmetric and nonzero. -/
theorem spin_two_allowed :
    (∀ i j a b, L3 (fun k => (spinTwoAmp k j a b : R)) i + L3 (fun k => (spinTwoAmp i k a b : R)) j
        + Lt (fun c => (spinTwoAmp i j c b : R)) a + Lt (fun c => (spinTwoAmp i j a c : R)) b = 0) ∧
    (∀ i j a b, (spinTwoAmp i j a b : R) = r3 i * r3 j * r2 a * r2 b * spinTwoAmp i j b a) ∧
    (spinTwoAmp 0 0 0 0 : R) = 2 := by
  refine ⟨?_, ?_, ?_⟩
  · intro i j a b
    fin_cases i <;> fin_cases j <;> fin_cases a <;> fin_cases b <;> simp [L3, Lt, spinTwoAmp, emb] <;> ring
  · intro i j a b
    fin_cases i <;> fin_cases j <;> fin_cases a <;> fin_cases b <;> simp [r3, r2, spinTwoAmp, emb]
  · simp [spinTwoAmp, emb]; norm_num

/-! ## Helicity form -/

/-- Back-to-back photons with helicities `λ₁, λ₂ ∈ {±1}` have `J_z = λ₁ - λ₂ ∈ {0, ±2}`.
If `|J_z| ≤ 1` (as for `J = 1`) then `λ₁ = λ₂`; Bose exchange then gives the
factor `(-1)^J = -1` on the `λ₁ = λ₂` states, so the `J = 1` amplitude vanishes. -/
theorem helicity_jz (l1 l2 : ℤ) (h1 : l1 = 1 ∨ l1 = -1) (h2 : l2 = 1 ∨ l2 = -1) :
    (l1 - l2 = 0 ∨ l1 - l2 = 2 ∨ l1 - l2 = -2) ∧ (|l1 - l2| ≤ 1 → l1 = l2) := by
  rcases h1 with rfl | rfl <;> rcases h2 with rfl | rfl <;> norm_num

/-- The Jacob–Wick exchange sign: `x = (-1)^J x` with `J` odd forces `2x = 0`. -/
theorem odd_J_exchange_kills (x : R) (J : ℕ) (hJ : J % 2 = 1) (hx : x = (-1) ^ J * x) :
    2 * x = 0 := by
  have : (-1 : R) ^ J = -1 := by
    rw [← Nat.div_add_mod J 2, hJ, pow_add, pow_mul]; simp
  rw [this] at hx; linear_combination hx

/-! ## Corpus hook: a scalar along the unit is invariant under every automorphism -/

/-- If the boson is a fluctuation along the algebra unit, `h = r • 1`, every
algebra automorphism (rotation, little group, charge conjugation realised as an
algebra map) fixes it: it is a spin-0, C-even direction. -/
theorem unit_direction_invariant {A : Type*} [Ring A] [Algebra R A] (g : A →ₐ[R] A) (r : R) :
    g (algebraMap R A r) = algebraMap R A r := g.commutes r

end QOU.PreTranscription.T2LandauYang

#print axioms QOU.PreTranscription.T2LandauYang.landau_yang
#print axioms QOU.PreTranscription.T2LandauYang.spin_zero_parity
#print axioms QOU.PreTranscription.T2LandauYang.spin_two_allowed
#print axioms QOU.PreTranscription.T2LandauYang.odd_J_exchange_kills
#print axioms QOU.PreTranscription.T2LandauYang.helicity_jz
