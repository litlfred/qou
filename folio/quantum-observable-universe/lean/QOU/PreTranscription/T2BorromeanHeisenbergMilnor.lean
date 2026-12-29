import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.Tactic.Ring

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# N26 dual: zero-linking pure braids, the Heisenberg quotient and `μ̄(123)`

Structural (dual) form of the length-`≤ 6` Borromean census.

* Part A: the integer Heisenberg group `Heis` (unitriangular triples, explicit product), its
  commutator `(0,0,x h' - x' h)` and centre `{(0,0,z)}`.
* Part B: `F₂ → Heis` (Mathlib `FreeGroup.lift`); `[a,b] ↦ (0,0,1)`; the `x, y` coordinates are
  the exponent sums, so the kernel of abelianisation maps into the centre and `z` is additive there.
* Part C: a strand-tracking state machine on signed `B₃` words with values in
  `S₃ × ℤ³ × Heis`, proved invariant under free cancellation and the Artin relation
  (`run_braidEq`), multiplicative on pure words (`braidHeis_append`), with
  `σ₀² ↦ (2,0,0)`, `σ₁² ↦ (0,-2,0)`, `Δ² ↦ 1`. Zero pairwise linking lands in the centre;
  the central coordinate `milnorZ ∈ 4ℤ` on pure words (`pure_integrality`) and
  `milnorBar = milnorZ / 4` is a homomorphism on the zero-linking subgroup, invariant under pure
  conjugation, `= ∓1` on the four chiral cubes, `0` on the twelve relator rotations.
* Minimal length: pure words have even length; every word of length `≤ 5` (reduced or not) that
  is a zero-linking pure braid has `μ̄ = 0`; hence `|μ̄| = 1` forces `B₃` length `≥ 6`
  (`braid_length_ge_six`), attained by the cubes.

Integers only; no `Matrix`, no fields.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2BorromeanHeisenbergMilnor

/-! ## Part A: the integer Heisenberg group -/

/-- Unitriangular integer triple `[[1,x,z],[0,1,y],[0,0,1]]`, stored as three integers. -/
@[ext] structure Heis where
  x : ℤ
  y : ℤ
  z : ℤ
  deriving DecidableEq, Repr

namespace Heis

instance : Mul Heis := ⟨fun g h => ⟨g.x + h.x, g.y + h.y, g.z + h.z + g.x * h.y⟩⟩
instance : One Heis := ⟨⟨0, 0, 0⟩⟩
instance : Inv Heis := ⟨fun g => ⟨-g.x, -g.y, -g.z + g.x * g.y⟩⟩

@[simp] theorem mul_x (g h : Heis) : (g * h).x = g.x + h.x := rfl
@[simp] theorem mul_y (g h : Heis) : (g * h).y = g.y + h.y := rfl
@[simp] theorem mul_z (g h : Heis) : (g * h).z = g.z + h.z + g.x * h.y := rfl
@[simp] theorem one_x : (1 : Heis).x = 0 := rfl
@[simp] theorem one_y : (1 : Heis).y = 0 := rfl
@[simp] theorem one_z : (1 : Heis).z = 0 := rfl
@[simp] theorem inv_x (g : Heis) : g⁻¹.x = -g.x := rfl
@[simp] theorem inv_y (g : Heis) : g⁻¹.y = -g.y := rfl
@[simp] theorem inv_z (g : Heis) : g⁻¹.z = -g.z + g.x * g.y := rfl

instance : Group Heis where
  mul_assoc a b c := by ext <;> simp <;> ring
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  inv_mul_cancel a := by ext <;> simp [mul_comm]

/-- The group commutator `g h g⁻¹ h⁻¹` is central with value the symplectic pairing. -/
theorem commutator_eq (g h : Heis) :
    g * h * g⁻¹ * h⁻¹ = ⟨0, 0, g.x * h.y - h.x * g.y⟩ := by
  ext <;> simp; ring

/-- The centre of `Heis` is exactly the `z`-axis. -/
theorem central_iff (g : Heis) : (∀ h : Heis, g * h = h * g) ↔ g.x = 0 ∧ g.y = 0 := by
  constructor
  · intro hc
    have h1 := congrArg Heis.z (hc ⟨1, 0, 0⟩)
    have h2 := congrArg Heis.z (hc ⟨0, 1, 0⟩)
    simp at h1 h2
    exact ⟨h2, h1⟩
  · rintro ⟨hx, hy⟩ h
    ext <;> simp [hx, hy]; ring

end Heis

/-! ## Part B: the free group on two generators maps onto `Heis` -/

/-- Images of the two free generators: `a ↦ (1,0,0)`, `b ↦ (0,1,0)`. -/
def genHeis (i : Fin 2) : Heis := if i = 0 then ⟨1, 0, 0⟩ else ⟨0, 1, 0⟩

/-- The homomorphism `F₂ → Heis(ℤ)` (universal property of the free group). -/
def f2ToHeis : FreeGroup (Fin 2) →* Heis := FreeGroup.lift genHeis

/-- Exponent sum of generator `i` (the abelianisation `F₂ → ℤ²`, one coordinate). -/
def expSum (i : Fin 2) : FreeGroup (Fin 2) →* Multiplicative ℤ :=
  FreeGroup.lift (fun j => if j = i then Multiplicative.ofAdd 1 else 1)

/-- The `x` and `y` coordinates of the image are the two exponent sums. -/
theorem f2ToHeis_xy (w : FreeGroup (Fin 2)) :
    (f2ToHeis w).x = Multiplicative.toAdd (expSum 0 w) ∧
    (f2ToHeis w).y = Multiplicative.toAdd (expSum 1 w) := by
  induction w using FreeGroup.induction_on with
  | one => simp
  | of i =>
    match i with
    | 0 => simp [f2ToHeis, expSum, genHeis]
    | 1 => simp [f2ToHeis, expSum, genHeis]
  | inv_of i _ =>
    match i with
    | 0 => simp [f2ToHeis, expSum, genHeis]
    | 1 => simp [f2ToHeis, expSum, genHeis]
  | mul u v hu hv =>
    simp only [map_mul, Heis.mul_x, Heis.mul_y, toAdd_mul, hu.1, hu.2, hv.1, hv.2]
    trivial

/-- The commutator `[a,b] = a b a⁻¹ b⁻¹` maps to the generator `(0,0,1)` of the centre. -/
theorem f2ToHeis_commutator :
    f2ToHeis (FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹) =
      ⟨0, 0, 1⟩ := by
  simp only [map_mul, map_inv, f2ToHeis, FreeGroup.lift_apply_of]
  rw [Heis.commutator_eq]
  simp [genHeis]

/-- Every element of the kernel of abelianisation (both exponent sums zero) maps into the
centre `{(0,0,z)}` of `Heis`, so `w ↦ (f2ToHeis w).z` is the second-order invariant there. -/
theorem f2ToHeis_central_of_expSum_zero (w : FreeGroup (Fin 2))
    (h0 : expSum 0 w = 1) (h1 : expSum 1 w = 1) :
    ∀ g : Heis, f2ToHeis w * g = g * f2ToHeis w := by
  rw [Heis.central_iff]
  obtain ⟨hx, hy⟩ := f2ToHeis_xy w
  rw [hx, hy, h0, h1]
  exact ⟨rfl, rfl⟩

/-- On the kernel of abelianisation, `z` is additive (a homomorphism to `ℤ`). -/
theorem f2ToHeis_z_mul_of_expSum_zero (u v : FreeGroup (Fin 2))
    (hu0 : expSum 0 u = 1) :
    (f2ToHeis (u * v)).z = (f2ToHeis u).z + (f2ToHeis v).z := by
  have hx := (f2ToHeis_xy u).1
  rw [hu0] at hx
  simp only [map_mul, Heis.mul_z]
  rw [hx]
  simp

/-! ## Part C: a strand-tracking Heisenberg state machine on `B₃` words -/

/-- Signed Artin letters `σ₀, σ₀⁻¹, σ₁, σ₁⁻¹` of `B₃`. -/
inductive B3Letter : Type
  | s0 | s0Inv | s1 | s1Inv
  deriving DecidableEq, Repr

/-- Formal inverse letter. -/
def B3Letter.inv : B3Letter → B3Letter
  | .s0 => .s0Inv | .s0Inv => .s0 | .s1 => .s1Inv | .s1Inv => .s1

/-- Which slot pair the letter swaps (`false`: slots `0,1`; `true`: slots `1,2`). -/
def B3Letter.gen : B3Letter → Bool
  | .s0 => false | .s0Inv => false | .s1 => true | .s1Inv => true

/-- Crossing sign of the letter. -/
def B3Letter.sgn : B3Letter → ℤ
  | .s0 => 1 | .s0Inv => -1 | .s1 => 1 | .s1Inv => -1

/-- Strand labels occupying slots `0,1,2` (an element of `S₃`). -/
inductive Perm3 : Type
  | p012 | p102 | p021 | p120 | p201 | p210
  deriving DecidableEq, Repr

/-- The three unordered pairs of strands. -/
inductive Pair3 : Type
  | p01 | p02 | p12
  deriving DecidableEq, Repr

/-- Slot swap `false ↦ (0 1)`, `true ↦ (1 2)`. -/
def Perm3.swap : Perm3 → Bool → Perm3
  | .p012, false => .p102 | .p102, false => .p012 | .p021, false => .p201
  | .p201, false => .p021 | .p120, false => .p210 | .p210, false => .p120
  | .p012, true => .p021 | .p021, true => .p012 | .p102, true => .p120
  | .p120, true => .p102 | .p201, true => .p210 | .p210, true => .p201

/-- The pair of original strands occupying the swapped slots. -/
def Perm3.pair : Perm3 → Bool → Pair3
  | .p012, false => .p01 | .p102, false => .p01 | .p021, false => .p02
  | .p201, false => .p02 | .p120, false => .p12 | .p210, false => .p12
  | .p012, true => .p12 | .p021, true => .p12 | .p102, true => .p02
  | .p120, true => .p02 | .p201, true => .p01 | .p210, true => .p01

/-- Coboundary correction `β(π, generator)` making the machine respect the braid relation. -/
def Perm3.beta : Perm3 → Bool → ℤ
  | .p012, true => 1 | .p021, false => -1 | .p021, true => -1 | .p102, true => -1
  | _, _ => 0

/-- `X` and `Y` linear forms on crossing vectors: `X = c₀₁ - c₀₂`, `Y = c₀₂ - c₁₂`. -/
def Pair3.X : Pair3 → ℤ | .p01 => 1 | .p02 => -1 | .p12 => 0
def Pair3.Y : Pair3 → ℤ | .p01 => 0 | .p02 => 1 | .p12 => -1

/-- Machine state: permutation, signed crossing counts per pair (`= 2·lk`), central coordinate. -/
@[ext] structure BState where
  perm : Perm3
  c01 : ℤ
  c02 : ℤ
  c12 : ℤ
  z : ℤ
  deriving DecidableEq, Repr

/-- The Heisenberg element carried by a state. -/
def BState.heis (s : BState) : Heis := ⟨s.c01 - s.c02, s.c02 - s.c12, s.z⟩

/-- The Heisenberg increment of a letter read at permutation `π`. -/
def letterHeis (π : Perm3) (a : B3Letter) : Heis :=
  ⟨a.sgn * (π.pair a.gen).X, a.sgn * (π.pair a.gen).Y, π.beta a.gen⟩

/-- One crossing. -/
def BState.step (s : BState) (a : B3Letter) : BState :=
  let p := s.perm.pair a.gen
  let e := a.sgn
  { perm := s.perm.swap a.gen
    c01 := s.c01 + (if p = .p01 then e else 0)
    c02 := s.c02 + (if p = .p02 then e else 0)
    c12 := s.c12 + (if p = .p12 then e else 0)
    z := s.z + (s.c01 - s.c02) * (e * p.Y) + s.perm.beta a.gen }

/-- Base state at permutation `π`. -/
def base (π : Perm3) : BState := ⟨π, 0, 0, 0, 0⟩

/-- Identity state. -/
def init : BState := base .p012

/-- Run a word. -/
def run (s : BState) (w : List B3Letter) : BState := w.foldl BState.step s

theorem run_cons (s : BState) (a : B3Letter) (w : List B3Letter) :
    run s (a :: w) = run (s.step a) w := rfl

theorem run_append (s : BState) (u v : List B3Letter) :
    run s (u ++ v) = run (run s u) v := by
  simp [run, List.foldl_append]

theorem heis_step (s : BState) (a : B3Letter) :
    (s.step a).heis = s.heis * letterHeis s.perm a := by
  rcases s with ⟨π, c01, c02, c12, z⟩
  cases π <;> cases a <;>
    (ext <;> simp [BState.step, BState.heis, letterHeis, Perm3.pair, Perm3.beta,
      B3Letter.gen, B3Letter.sgn, Pair3.X, Pair3.Y] <;> ring)

theorem heis_base (π : Perm3) : (base π).heis = 1 := rfl

/-- Free cancellation: `a` followed by `a⁻¹` acts trivially on every state. -/
theorem step_cancel (s : BState) (a : B3Letter) : (s.step a).step a.inv = s := by
  rcases s with ⟨π, c01, c02, c12, z⟩
  cases π <;> cases a <;>
    (ext <;> simp [BState.step, B3Letter.inv, Perm3.pair, Perm3.swap, Perm3.beta,
      B3Letter.gen, B3Letter.sgn, Pair3.Y] <;> ring)

/-- Artin relation `σ₀σ₁σ₀ = σ₁σ₀σ₁` acts identically on every state. -/
theorem step_braid (s : BState) :
    run s [.s0, .s1, .s0] = run s [.s1, .s0, .s1] := by
  rcases s with ⟨π, c01, c02, c12, z⟩
  cases π <;>
    (ext <;> simp [run, BState.step, Perm3.pair, Perm3.swap, Perm3.beta,
      B3Letter.gen, B3Letter.sgn, Pair3.Y]; ring)

/-- The congruence on words generated by free cancellation and the Artin relation; its
quotient is `B₃` (standard presentation). -/
inductive BraidEq : List B3Letter → List B3Letter → Prop
  | refl (w) : BraidEq w w
  | symm {w w'} : BraidEq w w' → BraidEq w' w
  | trans {u v w} : BraidEq u v → BraidEq v w → BraidEq u w
  | cancel (u v : List B3Letter) (a : B3Letter) : BraidEq (u ++ a :: a.inv :: v) (u ++ v)
  | braid (u v : List B3Letter) :
      BraidEq (u ++ .s0 :: .s1 :: .s0 :: v) (u ++ .s1 :: .s0 :: .s1 :: v)

/-- The machine is well defined on `B₃`: equivalent words act identically on every state. -/
theorem run_braidEq {w w' : List B3Letter} (h : BraidEq w w') (s : BState) :
    run s w = run s w' := by
  induction h generalizing s with
  | refl => rfl
  | symm _ ih => exact (ih s).symm
  | trans _ _ ih1 ih2 => exact (ih1 s).trans (ih2 s)
  | cancel u v a =>
    rw [run_append, run_append, run_cons, run_cons, step_cancel]
  | braid u v =>
    rw [run_append, run_append]
    have := step_braid (run s u)
    simp only [run, List.foldl_cons, List.foldl_nil] at this ⊢
    rw [this]

theorem step_perm (s : BState) (a : B3Letter) : (s.step a).perm = s.perm.swap a.gen := rfl

/-- Equivariance: running from any state is translation of the run from the base state. -/
theorem run_translate (w : List B3Letter) (s : BState) :
    (run s w).perm = (run (base s.perm) w).perm ∧
    (run s w).c01 = s.c01 + (run (base s.perm) w).c01 ∧
    (run s w).c02 = s.c02 + (run (base s.perm) w).c02 ∧
    (run s w).c12 = s.c12 + (run (base s.perm) w).c12 ∧
    (run s w).heis = s.heis * (run (base s.perm) w).heis := by
  induction w generalizing s with
  | nil => exact ⟨rfl, by simp [run, base], by simp [run, base], by simp [run, base],
      by simp only [run, List.foldl_nil]; exact (mul_one _).symm⟩
  | cons a w ih =>
    rw [run_cons, run_cons]
    obtain ⟨h1, h2, h3, h4, h5⟩ := ih (s.step a)
    obtain ⟨k1, k2, k3, k4, k5⟩ := ih ((base s.perm).step a)
    have hp : (s.step a).perm = ((base s.perm).step a).perm := rfl
    rw [hp] at h1 h2 h3 h4 h5
    refine ⟨h1.trans k1.symm, ?_, ?_, ?_, ?_⟩
    · rw [h2, k2]; simp [BState.step, base]; ring
    · rw [h3, k3]; simp [BState.step, base]; ring
    · rw [h4, k4]; simp [BState.step, base]; ring
    · rw [h5, k5, heis_step, heis_step, heis_base]
      simp only [one_mul, mul_assoc]
      rfl

/-- Purity: the word returns every strand to its slot (`w ∈ P₃`). -/
def IsPure (w : List B3Letter) : Prop := (run init w).perm = .p012

/-- All three pairwise crossing sums (`= 2·lk`) vanish. -/
def ZeroLinking (w : List B3Letter) : Prop :=
  (run init w).c01 = 0 ∧ (run init w).c02 = 0 ∧ (run init w).c12 = 0

/-- The map `P₃ → Heis` attached to the machine. -/
def braidHeis (w : List B3Letter) : Heis := (run init w).heis

/-- The machine restricted to pure words is multiplicative: a homomorphism `P₃ → Heis(ℤ)`. -/
theorem braidHeis_append {u : List B3Letter} (hu : IsPure u) (v : List B3Letter) :
    braidHeis (u ++ v) = braidHeis u * braidHeis v ∧
    (run init (u ++ v)).perm = (run init v).perm := by
  unfold braidHeis
  rw [run_append]
  obtain ⟨h1, -, -, -, h5⟩ := run_translate v (run init u)
  rw [hu] at h1 h5
  exact ⟨h5, h1⟩

/-- Crossing sums are additive along pure prefixes. -/
theorem crossings_append {u : List B3Letter} (hu : IsPure u) (v : List B3Letter) :
    (run init (u ++ v)).c01 = (run init u).c01 + (run init v).c01 ∧
    (run init (u ++ v)).c02 = (run init u).c02 + (run init v).c02 ∧
    (run init (u ++ v)).c12 = (run init u).c12 + (run init v).c12 := by
  rw [run_append]
  obtain ⟨-, h2, h3, h4, -⟩ := run_translate v (run init u)
  rw [hu] at h2 h3 h4
  exact ⟨h2, h3, h4⟩

/-- Zero pairwise linking forces the image into the centre `{(0,0,z)}` of `Heis`. -/
theorem braidHeis_central_of_zeroLinking {w : List B3Letter} (hw : ZeroLinking w) :
    ∀ g : Heis, braidHeis w * g = g * braidHeis w := by
  rw [Heis.central_iff]
  obtain ⟨h1, h2, h3⟩ := hw
  simp [braidHeis, BState.heis, h1, h2, h3]

/-- The central coordinate (`= 4 μ̄(123)` on zero-linking pure braids, see below). -/
def milnorZ (w : List B3Letter) : ℤ := (braidHeis w).z

/-- `milnorZ` is additive on zero-linking pure words: a group homomorphism to `ℤ`. -/
theorem milnorZ_append {u v : List B3Letter} (hu : IsPure u) (hu0 : ZeroLinking u) :
    milnorZ (u ++ v) = milnorZ u + milnorZ v := by
  unfold milnorZ
  rw [(braidHeis_append hu v).1]
  obtain ⟨h1, h2, -⟩ := hu0
  simp [braidHeis, BState.heis, h1, h2]

/-- Formal inverse word. -/
def invWord (w : List B3Letter) : List B3Letter := (w.map B3Letter.inv).reverse

theorem run_self_inv (w : List B3Letter) (s : BState) : run s (w ++ invWord w) = s := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih =>
    have : a :: w ++ invWord (a :: w) = a :: (w ++ invWord w) ++ [a.inv] := by
      simp [invWord]
    rw [this, run_append, run_cons s a (w ++ invWord w), ih]
    exact step_cancel s a

/-- Conjugation by any pure braid fixes `milnorZ` of a zero-linking pure word. -/
theorem milnorZ_conj {u w : List B3Letter} (hu : IsPure u) (hw : IsPure w)
    (hw0 : ZeroLinking w) : milnorZ (u ++ w ++ invWord u) = milnorZ w := by
  have hhu := braidHeis_append hu (w ++ invWord u)
  have huw : IsPure (u ++ w) := by
    unfold IsPure; rw [(braidHeis_append hu w).2]; exact hw
  have hw' := braidHeis_append hw (invWord u)
  have hid : braidHeis u * braidHeis (invWord u) = 1 := by
    rw [← (braidHeis_append hu (invWord u)).1]
    unfold braidHeis; rw [run_self_inv]; rfl
  unfold milnorZ
  rw [List.append_assoc, hhu.1, hw'.1, ← mul_assoc, ← braidHeis_central_of_zeroLinking hw0,
    mul_assoc, hid, mul_one]

/-! ### Integrality: on pure words the image lies in `2ℤ × 2ℤ × 4ℤ` -/

/-- Parity of the crossing sums is the inversion pattern of the permutation, and `z` mod `4`
is an explicit affine function of the crossing sums on each coset. -/
def Inv4 (s : BState) : Prop :=
  match s.perm with
  | .p012 => s.c01 % 2 = 0 ∧ s.c02 % 2 = 0 ∧ s.c12 % 2 = 0 ∧ s.z % 4 = 0
  | .p102 => s.c01 % 2 = 1 ∧ s.c02 % 2 = 0 ∧ s.c12 % 2 = 0 ∧ s.z % 4 = 0
  | .p021 => s.c01 % 2 = 0 ∧ s.c02 % 2 = 0 ∧ s.c12 % 2 = 1 ∧ (s.z - s.c01 - s.c02 - 1) % 4 = 0
  | .p120 => s.c01 % 2 = 1 ∧ s.c02 % 2 = 1 ∧ s.c12 % 2 = 0 ∧ (s.z - s.c01 - s.c02 - 2) % 4 = 0
  | .p201 => s.c01 % 2 = 0 ∧ s.c02 % 2 = 1 ∧ s.c12 % 2 = 1 ∧ s.z % 4 = 0
  | .p210 => s.c01 % 2 = 1 ∧ s.c02 % 2 = 1 ∧ s.c12 % 2 = 1 ∧ s.z % 4 = 0

theorem inv4_step (s : BState) (a : B3Letter) (h : Inv4 s) : Inv4 (s.step a) := by
  rcases s with ⟨π, c01, c02, c12, z⟩
  cases π <;> cases a <;>
    (simp [Inv4, BState.step, Perm3.pair, Perm3.swap, Perm3.beta,
      B3Letter.gen, B3Letter.sgn, Pair3.Y] at h ⊢; omega)

theorem inv4_run (w : List B3Letter) (s : BState) (h : Inv4 s) : Inv4 (run s w) := by
  induction w generalizing s with
  | nil => exact h
  | cons a w ih => exact ih _ (inv4_step s a h)

/-- On pure words: `X, Y` are even and `z ≡ 0 (mod 4)`. Hence `(X/2, Y/2, z/4)` is again a
homomorphism `P₃ → Heis(ℤ)` (halving is an injective homomorphism on `2ℤ × 2ℤ × 4ℤ`). -/
theorem pure_integrality {w : List B3Letter} (hw : IsPure w) :
    (braidHeis w).x % 2 = 0 ∧ (braidHeis w).y % 2 = 0 ∧ (braidHeis w).z % 4 = 0 := by
  have h := inv4_run w init (by simp [Inv4, init, base])
  unfold IsPure at hw
  unfold braidHeis BState.heis
  revert h
  simp only [Inv4, hw]
  intro h
  omega

/-- The normalised Milnor triple invariant `μ̄(123) := milnorZ / 4` (exact on pure words). -/
def milnorBar (w : List B3Letter) : ℤ := milnorZ w / 4

theorem milnorZ_eq_four_mul {w : List B3Letter} (hw : IsPure w) :
    milnorZ w = 4 * milnorBar w := by
  have := (pure_integrality hw).2.2
  unfold milnorBar milnorZ at *
  omega

/-! ### Values on the census words -/

/-- `(σ₀σ₁⁻¹)³`, `(σ₀⁻¹σ₁)³`, `(σ₁σ₀⁻¹)³`, `(σ₁⁻¹σ₀)³`. -/
def cubeA : List B3Letter := [.s0, .s1Inv, .s0, .s1Inv, .s0, .s1Inv]
def cubeB : List B3Letter := [.s0Inv, .s1, .s0Inv, .s1, .s0Inv, .s1]
def cubeC : List B3Letter := [.s1, .s0Inv, .s1, .s0Inv, .s1, .s0Inv]
def cubeD : List B3Letter := [.s1Inv, .s0, .s1Inv, .s0, .s1Inv, .s0]

/-- The twelve length-6 rotations of the Artin relator (same list as the census). -/
def relatorRotations : List (List B3Letter) :=
  [ [.s0, .s1, .s0, .s1Inv, .s0Inv, .s1Inv], [.s1, .s0, .s1Inv, .s0Inv, .s1Inv, .s0]
  , [.s0, .s1Inv, .s0Inv, .s1Inv, .s0, .s1], [.s1Inv, .s0Inv, .s1Inv, .s0, .s1, .s0]
  , [.s0Inv, .s1Inv, .s0, .s1, .s0, .s1Inv], [.s1Inv, .s0, .s1, .s0, .s1Inv, .s0Inv]
  , [.s1, .s0, .s1, .s0Inv, .s1Inv, .s0Inv], [.s0, .s1, .s0Inv, .s1Inv, .s0Inv, .s1]
  , [.s1, .s0Inv, .s1Inv, .s0Inv, .s1, .s0], [.s0Inv, .s1Inv, .s0Inv, .s1, .s0, .s1]
  , [.s1Inv, .s0Inv, .s1, .s0, .s1, .s0Inv], [.s0Inv, .s1, .s0, .s1, .s0Inv, .s1Inv] ]

/-- The four chiral cubes are zero-linking pure braids with `μ̄(123) = -1, -1, +1, +1`. -/
theorem cubes_values :
    run init cubeA = ⟨.p012, 0, 0, 0, -4⟩ ∧ run init cubeB = ⟨.p012, 0, 0, 0, -4⟩ ∧
    run init cubeC = ⟨.p012, 0, 0, 0, 4⟩ ∧ run init cubeD = ⟨.p012, 0, 0, 0, 4⟩ := by
  decide

theorem cubes_milnorBar :
    milnorBar cubeA = -1 ∧ milnorBar cubeB = -1 ∧ milnorBar cubeC = 1 ∧ milnorBar cubeD = 1 := by
  decide

/-- Every relator rotation acts trivially on the identity state (`μ̄ = 0`). -/
theorem relatorRotations_trivial : ∀ w ∈ relatorRotations, run init w = init := by
  decide

/-- Generators: `A₁₂ = σ₀² ↦ (2,0,0)`, `A₂₃ = σ₁² ↦ (0,-2,0)`, full twist `Δ² ↦ 1`
(crossings `(2,2,2)`), and the pure commutator `[A₁₂, A₂₃]` (length 8) ↦ `(0,0,-4)`. -/
theorem generator_values :
    braidHeis [.s0, .s0] = ⟨2, 0, 0⟩ ∧ braidHeis [.s1, .s1] = ⟨0, -2, 0⟩ ∧
    run init [.s0, .s1, .s0, .s0, .s1, .s0] = ⟨.p012, 2, 2, 2, 0⟩ ∧
    run init [.s0, .s0, .s1, .s1, .s0Inv, .s0Inv, .s1Inv, .s1Inv] = ⟨.p012, 0, 0, 0, -4⟩ := by
  decide

/-- Conjugating the cube by the non-pure letter `σ₀` gives `cubeD` (after free cancellation) and
flips the sign: `μ̄(123)` is alternating under the strand relabelling. -/
theorem cube_conj_s0 :
    BraidEq ([.s0Inv] ++ cubeA ++ [.s0]) cubeD ∧ milnorBar cubeA = -milnorBar cubeD := by
  refine ⟨?_, by decide⟩
  have : [B3Letter.s0Inv] ++ cubeA ++ [.s0] =
      [] ++ B3Letter.s0Inv :: B3Letter.s0Inv.inv :: cubeD := by decide
  rw [this]
  exact BraidEq.cancel [] cubeD .s0Inv

/-- Bridge to `F₂`: the doubled free-group map `a ↦ (2,0,0)`, `b ↦ (0,-2,0)` sends `[a,b]`
to the same central value as the braid commutator `[A₁₂, A₂₃]`. -/
def f2ToHeisDoubled : FreeGroup (Fin 2) →* Heis :=
  FreeGroup.lift (fun i => if i = 0 then ⟨2, 0, 0⟩ else ⟨0, -2, 0⟩)

theorem f2_braid_commutator_agree :
    f2ToHeisDoubled (FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹)
      = braidHeis [.s0, .s0, .s1, .s1, .s0Inv, .s0Inv, .s1Inv, .s1Inv] := by
  simp only [map_mul, map_inv, f2ToHeisDoubled, FreeGroup.lift_apply_of]
  rw [Heis.commutator_eq]
  decide

/-! ### Minimal length -/

/-- Each letter changes exactly one crossing sum by `±1`, so the total parity is the length. -/
theorem crossing_parity (w : List B3Letter) (s : BState) :
    ((run s w).c01 + (run s w).c02 + (run s w).c12 - (s.c01 + s.c02 + s.c12) - w.length) % 2
      = 0 := by
  induction w generalizing s with
  | nil => simp [run]
  | cons a w ih =>
    have h := ih (s.step a)
    rw [run_cons]
    rcases s with ⟨π, c01, c02, c12, z⟩
    cases π <;> cases a <;>
      (simp [BState.step, Perm3.pair, B3Letter.gen, B3Letter.sgn] at h ⊢; omega)

/-- Pure words have even length (all crossing sums are even). -/
theorem pure_length_even {w : List B3Letter} (hw : IsPure w) : w.length % 2 = 0 := by
  have h := crossing_parity w init
  have hi := inv4_run w init (by simp [Inv4, init, base])
  have h0 : init.c01 + init.c02 + init.c12 = 0 := rfl
  rw [h0] at h
  unfold IsPure at hw
  revert hi
  simp only [Inv4, hw]
  intro hi
  omega

/-- All words of length `n` over the four letters. -/
def allWords : ℕ → List (List B3Letter)
  | 0 => [[]]
  | n + 1 => (allWords n).flatMap (fun w => [B3Letter.s0, .s0Inv, .s1, .s1Inv].map (· :: w))

theorem mem_allWords (w : List B3Letter) : w ∈ allWords w.length := by
  induction w with
  | nil => simp [allWords]
  | cons a w ih =>
    simp only [allWords, List.length_cons, List.mem_flatMap, List.mem_map]
    exact ⟨w, ih, by cases a <;> simp⟩

/-- Boolean form of "pure, zero-linking, and `milnorZ ≠ 0`". -/
def badB (w : List B3Letter) : Bool :=
  let s := run init w
  s.perm == .p012 && s.c01 == 0 && s.c02 == 0 && s.c12 == 0 && s.z != 0

theorem no_bad_short : ∀ n ∈ [0, 1, 2, 3, 4, 5], (allWords n).all (fun w => !badB w) = true := by
  decide +kernel

/-- **Length lower bound.** Every word of length `≤ 5` (freely reduced or not) that is a
zero-linking pure braid has `μ̄(123) = 0`. Since `milnorZ` is constant on `BraidEq` classes,
any element of `P₃` with zero linking and `μ̄(123) = ±1` has `B₃` word length `≥ 6`, attained
by the cubes (`cubes_milnorBar`). -/
theorem milnorZ_eq_zero_of_length_le_five (w : List B3Letter) (hlen : w.length ≤ 5)
    (hw : IsPure w) (hw0 : ZeroLinking w) : milnorZ w = 0 := by
  have hmem : w.length ∈ [0, 1, 2, 3, 4, 5] := by
    simp only [List.mem_cons, List.not_mem_nil]; omega
  have h := List.all_eq_true.mp (no_bad_short _ hmem) w (mem_allWords w)
  unfold IsPure at hw
  obtain ⟨h1, h2, h3⟩ := hw0
  simp [badB, hw, h1, h2, h3] at h
  exact h

theorem word_length_ge_six_of_milnorBar_ne_zero (w : List B3Letter)
    (hw : IsPure w) (hw0 : ZeroLinking w) (hμ : milnorBar w ≠ 0) : 6 ≤ w.length := by
  by_contra hlt
  have := milnorZ_eq_zero_of_length_le_five w (by omega) hw hw0
  rw [milnorZ_eq_four_mul hw] at this
  omega

/-- Element-level form: the bound holds for every word representing the same braid. -/
theorem braid_length_ge_six {w w' : List B3Letter} (h : BraidEq w w')
    (hw : IsPure w) (hw0 : ZeroLinking w) (hμ : milnorBar w ≠ 0) : 6 ≤ w'.length := by
  have hr : run init w = run init w' := run_braidEq h init
  apply word_length_ge_six_of_milnorBar_ne_zero w'
  · unfold IsPure; rw [← hr]; exact hw
  · unfold ZeroLinking; rw [← hr]; exact hw0
  · unfold milnorBar milnorZ braidHeis; rw [← hr]; exact hμ

end QOU.PreTranscription.T2BorromeanHeisenbergMilnor

open QOU.PreTranscription.T2BorromeanHeisenbergMilnor in
#print axioms braid_length_ge_six
open QOU.PreTranscription.T2BorromeanHeisenbergMilnor in
#print axioms milnorZ_conj
open QOU.PreTranscription.T2BorromeanHeisenbergMilnor in
#print axioms f2_braid_commutator_agree
open QOU.PreTranscription.T2BorromeanHeisenbergMilnor in
#print axioms f2ToHeis_central_of_expSum_zero
open QOU.PreTranscription.T2BorromeanHeisenbergMilnor in
#print axioms cube_conj_s0
open QOU.PreTranscription.T2BorromeanHeisenbergMilnor in
#print axioms relatorRotations_trivial
open QOU.PreTranscription.T2BorromeanHeisenbergMilnor in
#print axioms pure_length_even
open QOU.PreTranscription.T2BorromeanHeisenbergMilnor in
#print axioms milnorZ_append
open QOU.PreTranscription.T2BorromeanHeisenbergMilnor in
#print axioms cubes_milnorBar
open QOU.PreTranscription.T2BorromeanHeisenbergMilnor in
#print axioms pure_integrality
open QOU.PreTranscription.T2BorromeanHeisenbergMilnor in
#print axioms f2ToHeis_commutator
open QOU.PreTranscription.T2BorromeanHeisenbergMilnor in
#print axioms run_braidEq
open QOU.PreTranscription.T2BorromeanHeisenbergMilnor in
#print axioms braidHeis_central_of_zeroLinking
