import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Ring.Defs

set_option autoImplicit false

/-!
# Two colourless particles read the bond between them

The colour states of six strands that are colourless together form a module of rank five, with one coordinate for each planar
matching of the six strands (`State`). On it a crossing `σ_i` acts by `e i - q⁻¹` and `σ_i⁻¹` by `e i - q`, where the five
maps `e i` satisfy the Temperley-Lieb relations (`relations`). Everything holds over a commutative ring with a unit `q`,
written `q * p = 1`.

* `singlets_e`, `core_acts_trivially`: the state `singlets`, in which strands `0, 1, 2` and strands `3, 4, 5` are each
  colourless, sees a crossing inside either particle only as a scalar, and a crossing with an opposite one not at all.
* `bond_reading`, `mirror_reading`: the bond `(σ₂ σ₃⁻¹)³` between them reads `[3] - q² h³ [4]` and its mirror reads
  `[3] + q⁻² h³ [4]`, where side by side reads `[3]` and `h = q - q⁻¹`.
* `nucleon_readings`: the cores of the two particles do not change these three readings.
* `nucleon_order`: over an ordered ring with `q > q⁻¹ > 0` the bond reads below side by side and the mirror above.
* `loop_reading`: one loop between the facing strands reads `q⁴ + 1 + q⁻²`, or `q² + 1 + q⁻⁴` in the other direction.
* `loop_ge`: in the normalisation in which a colourless particle is not seen, a loop never reads below side by side.
* `one_loop`: both statements for `q = u³`.
-/

namespace QOU.TwoParticleReading

/-- A state of six strands that are colourless together, by its coordinates on the five planar matchings
`(05)(14)(23)`, `(05)(12)(34)`, `(03)(12)(45)`, `(01)(25)(34)`, `(01)(23)(45)`. -/
@[ext] structure State (R : Type*) where
  (a b c d f : R)

variable {R : Type*} [CommRing R]

/-- Subtract a multiple. -/
def State.sub (u : State R) (r : R) (v : State R) : State R :=
  ⟨u.a - r * v.a, u.b - r * v.b, u.c - r * v.c, u.d - r * v.d, u.f - r * v.f⟩

/-- A multiple of a state. -/
def State.mul (r : R) (v : State R) : State R := ⟨r * v.a, r * v.b, r * v.c, r * v.d, r * v.f⟩

/-- The five Temperley-Lieb maps: `e d i` puts a cup and a cap on the strands `i` and `i + 1`; a closed loop is `d`. -/
def e (d : R) (i : Fin 5) (v : State R) : State R :=
  match i with
  | 0 => ⟨0, 0, 0, d * v.d + v.b, d * v.f + v.a + v.c⟩
  | 1 => ⟨0, d * v.b + v.a + v.d, d * v.c + v.f, 0, 0⟩
  | 2 => ⟨d * v.a + v.b, 0, 0, 0, d * v.f + v.c + v.d⟩
  | 3 => ⟨0, d * v.b + v.a + v.c, 0, d * v.d + v.f, 0⟩
  | 4 => ⟨0, 0, d * v.c + v.b, 0, d * v.f + v.a + v.d⟩

/-- The Temperley-Lieb relations. -/
theorem relations (d : R) (v : State R) :
    (∀ i, e d i (e d i v) = (e d i v).mul d) ∧
    (∀ i j : Fin 5, i.val + 1 = j.val →
      e d i (e d j (e d i v)) = e d i v ∧ e d j (e d i (e d j v)) = e d j v) ∧
    (∀ i j : Fin 5, i.val + 2 ≤ j.val → e d i (e d j v) = e d j (e d i v)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro i
    fin_cases i <;> ext <;> simp only [e, State.mul] <;> ring
  · intro i j h
    fin_cases i <;> fin_cases j <;> first
      | (exact absurd h (by decide))
      | (constructor <;> ext <;> simp only [e] <;> ring)
  · intro i j h
    fin_cases i <;> fin_cases j <;> first
      | (exact absurd h (by decide))
      | (ext <;> simp only [e] <;> ring)

/-- The crossing `σ_i`. -/
def pos (q p : R) (i : Fin 5) (v : State R) : State R := (e (q + p) i v).sub p v

/-- The crossing `σ_i⁻¹`. -/
def neg (q p : R) (i : Fin 5) (v : State R) : State R := (e (q + p) i v).sub q v

theorem pos_neg {q p : R} (h : q * p = 1) (i : Fin 5) (v : State R) : pos q p i (neg q p i v) = v := by
  fin_cases i <;> ext <;> simp only [pos, neg, e, State.sub] <;> first
    | linear_combination v.a * h
    | linear_combination v.b * h
    | linear_combination v.c * h
    | linear_combination v.d * h
    | linear_combination v.f * h

/-- Both particles colourless. -/
def singlets (d : R) : State R := ⟨d ^ 2 - 1, -d, 1, 1, -d⟩

/-- **Crossings inside a colourless particle** are seen only as a scalar. Place `2` is the one between the two. -/
theorem singlets_e (d : R) (i : Fin 5) (h : i ≠ 2) : e d i (singlets d) = ⟨0, 0, 0, 0, 0⟩ := by
  fin_cases i <;> first
    | (exact absurd rfl h)
    | (ext <;> simp only [e, singlets] <;> ring)

/-- A crossing and an opposite crossing inside the particles are not seen at all, wherever they are. A neutral core has as
many crossings of one sign as of the other, so it is not seen. -/
theorem core_acts_trivially {q p : R} (h : q * p = 1) (i j : Fin 5) (hi : i ≠ 2) (hj : j ≠ 2) :
    pos q p i (neg q p j (singlets (q + p))) = singlets (q + p) := by
  have h1 : neg q p j (singlets (q + p)) = (singlets (q + p)).mul (-q) := by
    rw [neg, singlets_e _ _ hj]; ext <;> simp only [State.sub, State.mul] <;> ring
  have h2 : e (q + p) i ((singlets (q + p)).mul (-q)) = (e (q + p) i (singlets (q + p))).mul (-q) := by
    fin_cases i <;> ext <;> simp only [e, State.mul] <;> ring
  rw [h1, pos, h2, singlets_e _ _ hi]
  ext <;> simp only [State.sub, State.mul]
  · linear_combination (singlets (q + p)).a * h
  · linear_combination (singlets (q + p)).b * h
  · linear_combination (singlets (q + p)).c * h
  · linear_combination (singlets (q + p)).d * h
  · linear_combination (singlets (q + p)).f * h

/-- The amplitude to find both particles colourless, in the multiple in which side by side reads `[3]`. -/
def read (v : State R) : R := v.a

/-- The reading does not see `e i` inside a particle either. -/
theorem read_e (d : R) (i : Fin 5) (h : i ≠ 2) (v : State R) : read (e d i v) = 0 := by
  fin_cases i <;> first
    | (exact absurd rfl h)
    | rfl

/-- Side by side reads the quantum integer `[3]`. -/
theorem side_reading {q p : R} (h : q * p = 1) : read (singlets (q + p)) = q ^ 2 + 1 + p ^ 2 := by
  simp only [read, singlets]; linear_combination 2 * h

/-- The state after `σ₂ σ₃⁻¹`. -/
def step (q p : R) (v : State R) : State R := pos q p 2 (neg q p 3 v)

/-- The state after `σ₂⁻¹ σ₃`. -/
def step' (q p : R) (v : State R) : State R := neg q p 2 (pos q p 3 v)

/-- **The bond of the paper between two colourless particles** reads `[3] - q² h³ [4]`. -/
theorem bond_reading {q p : R} (h : q * p = 1) :
    read (step q p (step q p (step q p (singlets (q + p))))) =
      (q ^ 2 + 1 + p ^ 2) - q ^ 2 * (q - p) ^ 3 * (q ^ 3 + q + p + p ^ 3) := by
  simp only [read, step, pos, neg, State.sub, e, singlets]
  linear_combination (-p^5*q + 3*p^4*q^2 - 3*p^3*q^3 + 4*p^3*q + 2*p^2*q^2 + p^2 + 2*p*q^5 + 4*p*q^3 - p*q - 5*q^6 + 5*q^4 - q^2 + 1) * h

/-- **The mirror bond** reads `[3] + q⁻² h³ [4]`. -/
theorem mirror_reading {q p : R} (h : q * p = 1) :
    read (step' q p (step' q p (step' q p (singlets (q + p))))) =
      (q ^ 2 + 1 + p ^ 2) + p ^ 2 * (q - p) ^ 3 * (q ^ 3 + q + p + p ^ 3) := by
  simp only [read, step', pos, neg, State.sub, e, singlets]
  linear_combination (-5*p^6 + 2*p^5*q + 5*p^4 - 3*p^3*q^3 + 4*p^3*q + 3*p^2*q^4 + 2*p^2*q^2 - p^2 - p*q^5 + 4*p*q^3 - p*q + q^2 + 1) * h

/-- A crossing and an opposite one inside the particles do not change the reading of any state. -/
theorem read_core {q p : R} (h : q * p = 1) (i j : Fin 5) (hi : i ≠ 2) (hj : j ≠ 2) (v : State R) :
    read (pos q p i (neg q p j v)) = read v := by
  have h1 : read (pos q p i (neg q p j v)) = -p * read (neg q p j v) := by
    have := read_e (q + p) i hi (neg q p j v)
    simp only [read, pos, State.sub] at this ⊢; rw [this]; ring
  have h2 : read (neg q p j v) = -q * read v := by
    have := read_e (q + p) j hj v
    simp only [read, neg, State.sub] at this ⊢; rw [this]; ring
  rw [h1, h2]; linear_combination read v * h

/-- The core `(σ₀ σ₁⁻¹)³` of the first particle. -/
def coreA (q p : R) (v : State R) : State R := (fun u => pos q p 0 (neg q p 1 u))^[3] v

/-- The core `(σ₃ σ₄⁻¹)³` of the second particle. -/
def coreB (q p : R) (v : State R) : State R := (fun u => pos q p 3 (neg q p 4 u))^[3] v

/-- **The readings of two nucleons**: with both cores and nothing, the bond, or the mirror bond between them. -/
theorem nucleon_readings {q p : R} (h : q * p = 1) :
    read (coreA q p (coreB q p (singlets (q + p)))) = q ^ 2 + 1 + p ^ 2 ∧
    read (coreA q p (step q p (step q p (step q p (coreB q p (singlets (q + p))))))) =
      (q ^ 2 + 1 + p ^ 2) - q ^ 2 * (q - p) ^ 3 * (q ^ 3 + q + p + p ^ 3) ∧
    read (coreA q p (step' q p (step' q p (step' q p (coreB q p (singlets (q + p))))))) =
      (q ^ 2 + 1 + p ^ 2) + p ^ 2 * (q - p) ^ 3 * (q ^ 3 + q + p + p ^ 3) := by
  have hB : coreB q p (singlets (q + p)) = singlets (q + p) := by
    simp only [coreB, Function.iterate_succ, Function.iterate_zero, Function.comp, id,
      core_acts_trivially h 3 4 (by decide) (by decide)]
  have hA : ∀ v : State R, read (coreA q p v) = read v := fun v => by
    simp only [coreA, Function.iterate_succ, Function.iterate_zero, Function.comp, id,
      read_core h 0 1 (by decide) (by decide)]
  rw [hB, hA, hA, hA]
  exact ⟨side_reading h, bond_reading h, mirror_reading h⟩

/-- For real `q > 1` the bond reads below side by side and its mirror reads above. -/
theorem bond_lt_side_lt_mirror {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {q p : K}
    (h : q * p = 1) (hp : 0 < p) (hq : p < q) :
    read (step q p (step q p (step q p (singlets (q + p))))) < read (singlets (q + p)) ∧
      read (singlets (q + p)) < read (step' q p (step' q p (step' q p (singlets (q + p))))) := by
  have h0 : 0 < q := hp.trans hq
  have h1 : 0 < q - p := sub_pos.2 hq
  have h2 : 0 < q ^ 2 * (q - p) ^ 3 * (q ^ 3 + q + p + p ^ 3) := by positivity
  have h3 : 0 < p ^ 2 * (q - p) ^ 3 * (q ^ 3 + q + p + p ^ 3) := by positivity
  rw [bond_reading h, mirror_reading h, side_reading h]
  constructor <;> linarith

/-- One loop between the facing strands, in either direction. -/
theorem loop_reading {q p : R} (h : q * p = 1) :
    read (pos q p 2 (pos q p 2 (singlets (q + p)))) = q ^ 4 + 1 + p ^ 2 ∧
    read (neg q p 2 (neg q p 2 (singlets (q + p)))) = q ^ 2 + 1 + p ^ 4 := by
  simp only [read, pos, neg, State.sub, e, singlets]
  constructor
  · linear_combination (p*q + 2*q^2 + 1) * h
  · linear_combination (2*p^2 + p*q + 1) * h

/-- **A loop does not read below side by side.** Write `q² = y³`. In the normalisation of the colour group a crossing is
divided by the cube root of `q`, up to the sign of the exponent, so the two loops read `(q⁴ + 1 + q⁻²) / y` and
`(q² + 1 + q⁻⁴) y`. After multiplication by a power of `y` both are compared with `[3]` here. -/
theorem loop_ge {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {y : K} (hy : 0 < y) :
    y * (y ^ 6 + y ^ 3 + 1) ≤ y ^ 9 + y ^ 3 + 1 ∧ y ^ 2 * (y ^ 6 + y ^ 3 + 1) ≤ y ^ 9 + y ^ 6 + 1 := by
  have h1 : 0 ≤ (y - 1) ^ 2 * ((y + 1) * (y ^ 2 + 1) * (y ^ 4 + y ^ 3 + 1)) := by positivity
  have h2 : 0 ≤ (y - 1) ^ 2 * ((y + 1) * (y ^ 2 + 1) * (y ^ 4 + y + 1)) := by positivity
  constructor
  · linarith [show (y - 1) ^ 2 * ((y + 1) * (y ^ 2 + 1) * (y ^ 4 + y ^ 3 + 1)) =
      y ^ 9 + y ^ 3 + 1 - y * (y ^ 6 + y ^ 3 + 1) by ring]
  · linarith [show (y - 1) ^ 2 * ((y + 1) * (y ^ 2 + 1) * (y ^ 4 + y + 1)) =
      y ^ 9 + y ^ 6 + 1 - y ^ 2 * (y ^ 6 + y ^ 3 + 1) by ring]

/-- **Order of the three readings**, with both cores: the bond, side by side, the mirror bond. -/
theorem nucleon_order {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {q p : K}
    (h : q * p = 1) (hp : 0 < p) (hq : p < q) :
    read (coreA q p (step q p (step q p (step q p (coreB q p (singlets (q + p))))))) <
        read (coreA q p (coreB q p (singlets (q + p)))) ∧
      read (coreA q p (coreB q p (singlets (q + p)))) <
        read (coreA q p (step' q p (step' q p (step' q p (coreB q p (singlets (q + p))))))) := by
  have := bond_lt_side_lt_mirror h hp hq
  obtain ⟨h1, h2, h3⟩ := nucleon_readings h
  rw [h1, h2, h3]; rwa [bond_reading h, mirror_reading h, side_reading h] at this

/-- **One loop between the facing strands.** With `q = u³` the two loops read `q⁴ + 1 + q⁻²` and `q² + 1 + q⁻⁴`. In the
normalisation in which a colourless particle is not seen, a crossing carries `u⁻¹` and its inverse `u`, and for `u > 0`
neither loop reads below side by side. -/
theorem one_loop {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {u v : K}
    (h : u * v = 1) (hu : 0 < u) :
    let q := u ^ 3
    let p := v ^ 3
    read (pos q p 2 (pos q p 2 (singlets (q + p)))) = q ^ 4 + 1 + p ^ 2 ∧
    read (neg q p 2 (neg q p 2 (singlets (q + p)))) = q ^ 2 + 1 + p ^ 4 ∧
    read (singlets (q + p)) ≤ v ^ 2 * read (pos q p 2 (pos q p 2 (singlets (q + p)))) ∧
    read (singlets (q + p)) ≤ u ^ 2 * read (neg q p 2 (neg q p 2 (singlets (q + p)))) := by
  intro q p
  have hqp : q * p = 1 := by simp only [q, p]; rw [← mul_pow, h, one_pow]
  have hv : 0 < v := by
    by_contra hn
    have := mul_nonpos_of_nonneg_of_nonpos hu.le (not_lt.1 hn)
    rw [h] at this; exact absurd this (not_le.2 one_pos)
  obtain ⟨r1, r2⟩ := loop_reading hqp
  have k : ∀ n, u ^ n * v ^ n = 1 := fun n => by rw [← mul_pow, h, one_pow]
  obtain ⟨l1, l2⟩ := loop_ge (pow_pos hu 2)
  have m1 := mul_le_mul_of_nonneg_left l1 (pow_pos hv 8).le
  have m2 := mul_le_mul_of_nonneg_left l2 (pow_pos hv 10).le
  refine ⟨r1, r2, ?_, ?_⟩
  · rw [r1, side_reading hqp]
    calc (u ^ 3) ^ 2 + 1 + (v ^ 3) ^ 2 = v ^ 8 * (u ^ 2 * ((u ^ 2) ^ 6 + (u ^ 2) ^ 3 + 1)) := by
          linear_combination (-u ^ 6 - 1) * k 8 - v ^ 6 * k 2
      _ ≤ v ^ 8 * ((u ^ 2) ^ 9 + (u ^ 2) ^ 3 + 1) := m1
      _ = v ^ 2 * ((u ^ 3) ^ 4 + 1 + (v ^ 3) ^ 2) := by
          linear_combination u ^ 10 * k 8 + v ^ 2 * k 6 - u ^ 10 * k 2
  · rw [r2, side_reading hqp]
    calc (u ^ 3) ^ 2 + 1 + (v ^ 3) ^ 2 = v ^ 10 * ((u ^ 2) ^ 2 * ((u ^ 2) ^ 6 + (u ^ 2) ^ 3 + 1)) := by
          linear_combination (-u ^ 6 - 1) * k 10 - v ^ 6 * k 4
      _ ≤ v ^ 10 * ((u ^ 2) ^ 9 + (u ^ 2) ^ 6 + 1) := m2
      _ = u ^ 2 * ((u ^ 3) ^ 2 + 1 + (v ^ 3) ^ 4) := by
          linear_combination (u ^ 8 + u ^ 2) * k 10 - v ^ 10 * k 2

end QOU.TwoParticleReading
