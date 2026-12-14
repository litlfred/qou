import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith

/-!
# The α step and the quartet labelling of the FCC lattice

Structural lemmas behind `docs/audits/2026-12-07-alpha-q-structure.md` and the
probe `computations/probes/alpha_q_labelling`. No measured value enters.

1. An α step `(Z, N) ↦ (Z - 2, N - 2)` keeps `N - Z`, so any term that depends on
   `N - Z` alone contributes nothing to the α-decay Q value.
2. On the FCC lattice (integer points with even coordinate sum), two nearest
   neighbours lie on different parity sublattices. Hence the four corners of a
   unit tetrahedron (pairwise nearest neighbours) meet all four sublattices, and
   the two-sublattice proton labelling puts exactly two protons on every unit
   tetrahedron: every tetrahedron is a 2p2n quartet and all four of its faces
   are mixed.
-/

namespace QOU.Nuclear.AlphaStepLabelling

/-! ## 1. Isovector terms drop out of the α step -/

/-- The parent–daughter part of an α step for a binding function `B : ℤ → ℤ → R`. -/
def alphaStep {R : Type*} [AddCommGroup R] (B : ℤ → ℤ → R) (Z N : ℤ) : R :=
  B (Z - 2) (N - 2) - B Z N

/-- A term depending on `N - Z` alone has zero α step. -/
theorem alphaStep_isovector {R : Type*} [AddCommGroup R] (f : ℤ → R) (Z N : ℤ) :
    alphaStep (fun z n => f (n - z)) Z N = 0 := by
  unfold alphaStep
  have : (N - 2) - (Z - 2) = N - Z := by ring
  simp [this]

/-- Adding an isovector term to a binding function leaves every α step unchanged. -/
theorem alphaStep_add_isovector {R : Type*} [AddCommGroup R] (B : ℤ → ℤ → R) (f : ℤ → R)
    (Z N : ℤ) :
    alphaStep (fun z n => B z n + f (n - z)) Z N = alphaStep B Z N := by
  unfold alphaStep
  have : (N - 2) - (Z - 2) = N - Z := by ring
  show B (Z - 2) (N - 2) + f ((N - 2) - (Z - 2)) - (B Z N + f (N - Z)) = B (Z - 2) (N - 2) - B Z N
  rw [this]; abel

/-! ## 2. Sublattices of the FCC lattice -/

/-- The parity class of a lattice point. -/
def cls (p : ℤ × ℤ × ℤ) : ZMod 2 × ZMod 2 × ZMod 2 :=
  ((p.1 : ZMod 2), (p.2.1 : ZMod 2), (p.2.2 : ZMod 2))

/-- `p` and `q` are nearest neighbours on the FCC lattice: their difference is a
permutation of `(±1, ±1, 0)`. -/
def NN (p q : ℤ × ℤ × ℤ) : Prop :=
  (p.1 - q.1) ^ 2 + (p.2.1 - q.2.1) ^ 2 + (p.2.2 - q.2.2) ^ 2 = 2

lemma sq_cast_zmod2 (a : ℤ) : ((a ^ 2 : ℤ) : ZMod 2) = (a : ZMod 2) := by
  have h : ∀ x : ZMod 2, x ^ 2 = x := by decide
  push_cast; exact h _

/-- Nearest neighbours lie on different parity sublattices. -/
theorem cls_ne_of_NN {p q : ℤ × ℤ × ℤ} (h : NN p q) : cls p ≠ cls q := by
  intro hc
  simp only [cls, Prod.mk.injEq] at hc
  obtain ⟨h1, h2, h3⟩ := hc
  -- every coordinate difference is even, so the squared distance is divisible by 4
  have e1 : (2 : ℤ) ∣ p.1 - q.1 :=
    (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).1 (by push_cast; rw [h1]; ring)
  have e2 : (2 : ℤ) ∣ p.2.1 - q.2.1 :=
    (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).1 (by push_cast; rw [h2]; ring)
  have e3 : (2 : ℤ) ∣ p.2.2 - q.2.2 :=
    (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).1 (by push_cast; rw [h3]; ring)
  obtain ⟨a, ha⟩ := e1
  obtain ⟨b, hb⟩ := e2
  obtain ⟨c, hc⟩ := e3
  unfold NN at h
  rw [ha, hb, hc] at h
  have : (4 : ℤ) ∣ 2 := ⟨a ^ 2 + b ^ 2 + c ^ 2, by linarith⟩
  omega

/-- The two proton sublattices of the production labelling. -/
def pClasses : Finset (ZMod 2 × ZMod 2 × ZMod 2) := {(0, 0, 0), (1, 1, 0)}

/-- The four sublattices of the FCC lattice (even coordinate sum). -/
def fccClasses : Finset (ZMod 2 × ZMod 2 × ZMod 2) := {(0, 0, 0), (1, 1, 0), (1, 0, 1), (0, 1, 1)}

lemma cls_mem_fcc (p : ℤ × ℤ × ℤ) (hp : (2 : ℤ) ∣ p.1 + p.2.1 + p.2.2) :
    cls p ∈ fccClasses := by
  have hz : ((p.1 : ZMod 2) + (p.2.1 : ZMod 2) + (p.2.2 : ZMod 2)) = 0 := by
    have := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).2 hp
    push_cast at this; exact this
  unfold cls fccClasses
  generalize (p.1 : ZMod 2) = x at hz ⊢
  generalize (p.2.1 : ZMod 2) = y at hz ⊢
  generalize (p.2.2 : ZMod 2) = z at hz ⊢
  revert x y z; decide

/-- Four pairwise distinct sublattice classes of the FCC lattice contain exactly two
proton classes. -/
theorem two_p_of_four_distinct (a b c d : ZMod 2 × ZMod 2 × ZMod 2)
    (ha : a ∈ fccClasses) (hb : b ∈ fccClasses) (hc : c ∈ fccClasses) (hd : d ∈ fccClasses)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) :
    (if a ∈ pClasses then 1 else 0) + (if b ∈ pClasses then 1 else 0) +
      (if c ∈ pClasses then 1 else 0) + (if d ∈ pClasses then 1 else 0) = (2 : ℕ) := by
  simp only [fccClasses, Finset.mem_insert, Finset.mem_singleton] at ha hb hc hd
  rcases ha with rfl | rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl | rfl <;>
    rcases hc with rfl | rfl | rfl | rfl <;> rcases hd with rfl | rfl | rfl | rfl <;>
    first | exact absurd rfl ‹_› | decide

/-- **Quartet lemma.** Four pairwise nearest-neighbour FCC sites (a unit tetrahedron)
carry exactly two sites of the proton sublattices: under the two-sublattice labelling
every unit tetrahedron is a 2p2n quartet. -/
theorem tetrahedron_two_protons (p q r s : ℤ × ℤ × ℤ)
    (hp : (2 : ℤ) ∣ p.1 + p.2.1 + p.2.2) (hq : (2 : ℤ) ∣ q.1 + q.2.1 + q.2.2)
    (hr : (2 : ℤ) ∣ r.1 + r.2.1 + r.2.2) (hs : (2 : ℤ) ∣ s.1 + s.2.1 + s.2.2)
    (hpq : NN p q) (hpr : NN p r) (hps : NN p s) (hqr : NN q r) (hqs : NN q s) (hrs : NN r s) :
    (if cls p ∈ pClasses then 1 else 0) + (if cls q ∈ pClasses then 1 else 0) +
      (if cls r ∈ pClasses then 1 else 0) + (if cls s ∈ pClasses then 1 else 0) = (2 : ℕ) :=
  two_p_of_four_distinct _ _ _ _ (cls_mem_fcc p hp) (cls_mem_fcc q hq) (cls_mem_fcc r hr)
    (cls_mem_fcc s hs) (cls_ne_of_NN hpq) (cls_ne_of_NN hpr) (cls_ne_of_NN hps)
    (cls_ne_of_NN hqr) (cls_ne_of_NN hqs) (cls_ne_of_NN hrs)

/-- A face of a 2p2n quartet holds one or two protons: it is mixed. -/
theorem face_of_quartet_mixed (x y z w : ℕ) (hw : w ≤ 1)
    (h : x + y + z + w = 2) : 1 ≤ x + y + z ∧ x + y + z ≤ 2 := by
  omega

end QOU.Nuclear.AlphaStepLabelling
