import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# The chiral relations leave the pion decay constant undetermined

The leading-order chiral relations are the only relations used to connect the pion decay constant
`f` to other quantities. Here every hadron mass, the axial coupling, the electroweak couplings and
the light-quark mass sum are held fixed (`Background`). Once `f` is given, the relations
determine every other unknown (`Unknowns`): the pion-nucleon coupling, the chiral condensate, the pure-glue
susceptibility, two decay widths, a scattering length, and the two vector-channel decay constants
with the rho coupling.

## Results

* `existsUnique_solution`: if the background denominators are units, then for every unit `f` the
  relations have exactly one solution with decay constant `f`. So the solutions with unit decay
  constant are parametrised by the unit group of `R`: exactly one number is missing.
* `not_function_of_background`: over an ordered commutative ring, no function of the background
  returns `f` on all positive solutions.
* `reading_iff_coupling`: a formula `f = c m_N` holds iff `c g = g_A`, where `g` is the pion-nucleon
  coupling. So such a formula restates the missing number.
* `susceptibility_ratio`: the susceptibility is `f²` times background data, at every solution.

The relations are external physics and enter as hypotheses. The letter `p` stands for `π`.
-/

namespace QOU.StandardModel.PionDecayConstantUndetermined

/-- The data held fixed: nucleon mass `mN`, axial coupling `gA`, pion mass `mpi`, sum of the light
quark masses `mq`, anomalous part `M0sq` of the squared singlet mass, weak factor `W` of the
leptonic pion width, factor `E` of the two-photon width (`α² m³`), squared rho mass `Mrho`, and `p`
for `π`. -/
structure Background (R : Type*) where
  mN : R
  gA : R
  mpi : R
  mq : R
  M0sq : R
  W : R
  E : R
  Mrho : R
  p : R

/-- The unknowns: pion decay constant `f`, pion-nucleon coupling `g`, condensate `Sig`, pure-glue
susceptibility `chi`, leptonic width `Glep`, two-photon width `Ggam`, isovector pion-nucleon
scattering length `a` in units of `1/mpi`, squared decay constants `V`, `A` of the rho and the a₁, squared rho
coupling `G`. -/
@[ext] structure Unknowns (R : Type*) where
  f : R
  g : R
  Sig : R
  chi : R
  Glep : R
  Ggam : R
  a : R
  V : R
  A : R
  G : R

/-- The leading-order chiral relations, denominators cleared. -/
structure Relations {R : Type*} [CommRing R] (b : Background R) (u : Unknowns R) : Prop where
  /-- Goldberger-Treiman. -/
  goldbergerTreiman : u.f * u.g = b.gA * b.mN
  /-- Gell-Mann-Oakes-Renner. -/
  gmor : b.mq * u.Sig = u.f ^ 2 * b.mpi ^ 2
  /-- Witten-Veneziano, three flavours. -/
  wittenVeneziano : 6 * u.chi = u.f ^ 2 * b.M0sq
  /-- Leptonic pion width. -/
  leptonicWidth : 8 * b.p * u.Glep = b.W * u.f ^ 2
  /-- Anomalous two-photon width, three colours. -/
  twoPhotonWidth : 64 * b.p ^ 3 * u.f ^ 2 * u.Ggam = b.E
  /-- Weinberg-Tomozawa scattering length, in units of `1/mpi`. -/
  weinbergTomozawa : 8 * b.p * u.f ^ 2 * (b.mN + b.mpi) * u.a = b.mN * b.mpi ^ 2
  /-- First Weinberg sum rule. -/
  wsr1 : u.V = u.A + u.f ^ 2
  /-- Second Weinberg sum rule with the axial splitting `m_a1² = 2 m_rho²`. -/
  wsr2 : b.Mrho * u.V = 2 * b.Mrho * u.A
  /-- Vector dominance, squared. -/
  vmd : u.G * u.V = b.Mrho
  /-- KSRF. -/
  ksrf : b.Mrho = 2 * u.G * u.f ^ 2

section CommRing

variable {R : Type*} [CommRing R]

/-- For every unit `f` there is exactly one solution with decay constant `f`. -/
theorem existsUnique_solution (b : Background R) (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R))
    (hp : IsUnit b.p) (hq : IsUnit b.mq) (hD : IsUnit (b.mN + b.mpi)) (hM : IsUnit b.Mrho)
    {f : R} (hf : IsUnit f) : ∃! u : Unknowns R, Relations b u ∧ u.f = f := by
  obtain ⟨i2, e2⟩ := h2.exists_right_inv
  obtain ⟨i3, e3⟩ := h3.exists_right_inv
  obtain ⟨ip, ep⟩ := hp.exists_right_inv
  obtain ⟨iq, eq⟩ := hq.exists_right_inv
  obtain ⟨iD, eD⟩ := hD.exists_right_inv
  obtain ⟨i, ei⟩ := hf.exists_right_inv
  have e8 : (8 : R) * i2 ^ 3 = 1 := by
    calc (8 : R) * i2 ^ 3 = (2 * i2) ^ 3 := by ring
      _ = 1 := by rw [e2, one_pow]
  have ep3 : b.p ^ 3 * ip ^ 3 = 1 := by rw [← mul_pow, ep, one_pow]
  have ei2 : f ^ 2 * i ^ 2 = 1 := by rw [← mul_pow, ei, one_pow]
  have u8 : IsUnit (8 : R) := by
    have : (8 : R) = 2 ^ 3 := by ring
    rw [this]; exact h2.pow 3
  have u6 : IsUnit (6 : R) := by
    have : (6 : R) = 2 * 3 := by ring
    rw [this]; exact h2.mul h3
  have u64 : IsUnit (64 : R) := by
    have : (64 : R) = 8 * 8 := by ring
    rw [this]; exact u8.mul u8
  have hf2 : IsUnit (f ^ 2) := hf.pow 2
  refine ⟨⟨f, i * (b.gA * b.mN), iq * (f ^ 2 * b.mpi ^ 2), i2 * i3 * (f ^ 2 * b.M0sq),
    i2 ^ 3 * ip * (b.W * f ^ 2), (i2 ^ 3) ^ 2 * ip ^ 3 * i ^ 2 * b.E,
    i2 ^ 3 * ip * i ^ 2 * iD * (b.mN * b.mpi ^ 2), 2 * f ^ 2, f ^ 2, i2 * i ^ 2 * b.Mrho⟩,
    ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, rfl⟩, ?_⟩
  · linear_combination (b.gA * b.mN) * ei
  · linear_combination (f ^ 2 * b.mpi ^ 2) * eq
  · linear_combination (f ^ 2 * b.M0sq) * (3 * i3 * e2 + e3)
  · linear_combination (b.W * f ^ 2) * (b.p * ip * e8 + ep)
  · linear_combination b.E * ((8 * i2 ^ 3 + 1) * (b.p ^ 3 * ip ^ 3) * (f ^ 2 * i ^ 2) * e8
      + (f ^ 2 * i ^ 2) * ep3 + ei2)
  · linear_combination (b.mN * b.mpi ^ 2) *
      ((b.p * ip) * (f ^ 2 * i ^ 2) * ((b.mN + b.mpi) * iD) * e8
      + (f ^ 2 * i ^ 2) * ((b.mN + b.mpi) * iD) * ep + ((b.mN + b.mpi) * iD) * ei2 + eD)
  · ring
  · ring
  · linear_combination b.Mrho * ((f ^ 2 * i ^ 2) * e2 + ei2)
  · linear_combination -b.Mrho * ((f ^ 2 * i ^ 2) * e2 + ei2)
  · rintro v ⟨h, rfl⟩
    have hVA : v.V = 2 * v.A := hM.mul_left_cancel (by linear_combination h.wsr2)
    have hA : v.A = v.f ^ 2 := by linear_combination h.wsr1 - hVA
    ext
    · rfl
    · exact hf.mul_left_cancel (by linear_combination h.goldbergerTreiman - (b.gA * b.mN) * ei)
    · exact hq.mul_left_cancel (by linear_combination h.gmor - (v.f ^ 2 * b.mpi ^ 2) * eq)
    · exact u6.mul_left_cancel (by
        linear_combination h.wittenVeneziano - (v.f ^ 2 * b.M0sq) * (3 * i3 * e2 + e3))
    · exact (u8.mul hp).mul_left_cancel (by
        linear_combination h.leptonicWidth - (b.W * v.f ^ 2) * (b.p * ip * e8 + ep))
    · exact ((u64.mul (hp.pow 3)).mul hf2).mul_left_cancel (by
        linear_combination h.twoPhotonWidth
          - b.E * ((8 * i2 ^ 3 + 1) * (b.p ^ 3 * ip ^ 3) * (v.f ^ 2 * i ^ 2) * e8
            + (v.f ^ 2 * i ^ 2) * ep3 + ei2))
    · exact (((u8.mul hp).mul hf2).mul hD).mul_left_cancel (by
        linear_combination h.weinbergTomozawa - (b.mN * b.mpi ^ 2) *
          ((b.p * ip) * (v.f ^ 2 * i ^ 2) * ((b.mN + b.mpi) * iD) * e8
          + (v.f ^ 2 * i ^ 2) * ((b.mN + b.mpi) * iD) * ep + ((b.mN + b.mpi) * iD) * ei2 + eD))
    · linear_combination hVA + 2 * hA
    · exact hA
    · exact (h2.mul hf2).mul_left_cancel (by
        linear_combination -h.ksrf - b.Mrho * ((v.f ^ 2 * i ^ 2) * e2 + ei2))

/-- A formula `f = c m_N` for the decay constant is the statement `c g = g_A` about the
pion-nucleon coupling. -/
theorem reading_iff_coupling {b : Background R} {u : Unknowns R} (h : Relations b u)
    (hN : IsUnit b.mN) (hg : IsUnit u.g) (c : R) : u.f = c * b.mN ↔ c * u.g = b.gA := by
  constructor
  · intro hc
    exact hN.mul_left_cancel (by linear_combination h.goldbergerTreiman - u.g * hc)
  · intro hc
    exact hg.mul_left_cancel (by linear_combination h.goldbergerTreiman - b.mN * hc)

/-- The susceptibilities of two solutions over one background are in the ratio of the squared decay
constants. -/
theorem susceptibility_ratio {b : Background R} {u v : Unknowns R} (hu : Relations b u)
    (hv : Relations b v) (h6 : IsUnit (6 : R)) : u.chi * v.f ^ 2 = v.chi * u.f ^ 2 :=
  h6.mul_left_cancel (by
    linear_combination v.f ^ 2 * hu.wittenVeneziano - u.f ^ 2 * hv.wittenVeneziano)

end CommRing

section Ordered

variable {R : Type*} [CommRing R] [PartialOrder R] [IsStrictOrderedRing R]

/-- A background with positive entries, for any positive `p`. -/
def witnessBackground (p : R) : Background R :=
  ⟨64 * p, 2, 64 * p, 1, 6, 8 * p, 256 * p ^ 3, 8, p⟩

/-- Its solution at decay constant `1`. -/
def witnessOne (p : R) : Unknowns R :=
  ⟨1, 128 * p, 4096 * p ^ 2, 1, 1, 4, 256 * p, 2, 1, 4⟩

/-- Its solution at decay constant `2`. -/
def witnessTwo (p : R) : Unknowns R :=
  ⟨2, 64 * p, 16384 * p ^ 2, 4, 4, 1, 64 * p, 8, 4, 1⟩

omit [PartialOrder R] [IsStrictOrderedRing R] in
theorem witnessOne_relations (p : R) : Relations (witnessBackground p) (witnessOne p) := by
  constructor <;> simp only [witnessBackground, witnessOne] <;> ring

omit [PartialOrder R] [IsStrictOrderedRing R] in
theorem witnessTwo_relations (p : R) : Relations (witnessBackground p) (witnessTwo p) := by
  constructor <;> simp only [witnessBackground, witnessTwo] <;> ring

/-- No function of the background returns the decay constant on all solutions with `f > 0`, even
when `p` is a prescribed positive element. -/
theorem not_function_of_background {p : R} (_hp : 0 < p) :
    ¬ ∃ φ : Background R → R, ∀ (b : Background R) (u : Unknowns R), b.p = p → 0 < u.f →
      Relations b u → u.f = φ b := by
  rintro ⟨φ, hφ⟩
  have h1 := hφ _ _ rfl one_pos (witnessOne_relations p)
  have h2 := hφ _ _ rfl two_pos (witnessTwo_relations p)
  have h3 : (1 : R) = 0 := by
    have h4 : (1 : R) = 2 := h1.trans h2.symm
    linear_combination -h4
  exact one_pos.ne' h3

end Ordered

end QOU.StandardModel.PionDecayConstantUndetermined
