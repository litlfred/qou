import MathlibExt.CrossingChainsTransfer
import QOU.Core.HyperbolicVolume.SL2
import Mathlib.NumberTheory.Zsqrtd.GaussianInt

/-!
# Vectors as parabolic colours, and the crossings of the Borromean braid

Over a commutative ring `R`, the vector `v = (a, b)` gives the element
`μ v = [[1 - ab, a²], [-b², 1 + ab]]` of `SL₂(R)`, which has trace 2 and fixes `v`, and
`μ (g v) = g (μ v) g⁻¹`. So vectors can colour the strands of a braid (`Colours`). A colouring closes in
`SL₂` when the vectors return up to sign.

For the braid `(σ₀ σ₁⁻¹)³`, whose closure is the Borromean rings, the vectors
`(1, 0)`, `(0, 1 + i)`, `(-i, 1 + i)` over the Gaussian integers give such a colouring
(`borromean_closed`). With both base points at the first vector, `cells` has 24 entries, and
`borromean_cells` sorts them: every entry has two proportional vectors, or a real shape, or the shape
`± i`, and the signed count of the last kind is 8.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open MathlibExt.CrossingChains Mat2 SLtwo

/-- A column vector. -/
@[ext] structure Vec (R : Type) where
  /-- first entry -/
  a : R
  /-- second entry -/
  b : R
deriving DecidableEq

variable {R : Type} [CommRing R]

instance : MulAction (SLtwo R) (Vec R) where
  smul g v := ⟨e00 (ent g) * v.a + e01 (ent g) * v.b, e10 (ent g) * v.a + e11 (ent g) * v.b⟩
  one_smul v := by
    ext
    · show e00 (ent 1) * v.a + e01 (ent 1) * v.b = v.a
      simp [ent_one]
    · show e10 (ent 1) * v.a + e11 (ent 1) * v.b = v.b
      simp [ent_one]
  mul_smul g h v := by
    ext
    · show e00 (ent (g * h)) * v.a + e01 (ent (g * h)) * v.b
        = e00 (ent g) * (e00 (ent h) * v.a + e01 (ent h) * v.b)
          + e01 (ent g) * (e10 (ent h) * v.a + e11 (ent h) * v.b)
      rw [ent_mul, e00_mul, e01_mul]; ring
    · show e10 (ent (g * h)) * v.a + e11 (ent (g * h)) * v.b
        = e10 (ent g) * (e00 (ent h) * v.a + e01 (ent h) * v.b)
          + e11 (ent g) * (e10 (ent h) * v.a + e11 (ent h) * v.b)
      rw [ent_mul, e10_mul, e11_mul]; ring

theorem smul_a (g : SLtwo R) (v : Vec R) :
    (g • v).a = e00 (ent g) * v.a + e01 (ent g) * v.b := rfl

theorem smul_b (g : SLtwo R) (v : Vec R) :
    (g • v).b = e10 (ent g) * v.a + e11 (ent g) * v.b := rfl

/-- The parabolic element that fixes `v`. -/
def par (v : Vec R) : SLtwo R :=
  mkSL (1 - v.a * v.b) (v.a * v.a) (-(v.b * v.b)) (1 + v.a * v.b) (by ring)

theorem par_smul (g : SLtwo R) (v : Vec R) : par (g • v) = g * par v * g⁻¹ := by
  have h := det_SL g
  refine SL_ext ?_ ?_ ?_ ?_ <;>
    simp only [ent_mul, ent_inv, e00_mul, e01_mul, e10_mul, e11_mul, par, ent_mkSL, e00_ofE,
      e01_ofE, e10_ofE, e11_ofE, smul_a, smul_b, adj]
  · linear_combination (-1 : R) * h
  · ring
  · ring
  · linear_combination (-1 : R) * h

instance : Colours (SLtwo R) (Vec R) where
  μ := par
  μ_smul := par_smul
  μ_fix v := by
    ext
    · simp only [smul_a, par, ent_mkSL, e00_ofE, e01_ofE]; ring
    · simp only [smul_b, par, ent_mkSL, e10_ofE, e11_ofE]; ring

theorem smul_ne_zero (g : SLtwo R) {v : Vec R} (hv : v ≠ ⟨0, 0⟩) : g • v ≠ ⟨0, 0⟩ := by
  intro h
  apply hv
  rw [← inv_smul_smul g v, h]
  ext
  · rw [smul_a]; ring
  · rw [smul_b]; ring

/-- A ring homomorphism on the entries of a matrix. -/
def mapSL {S : Type} [CommRing S] (φ : R →+* S) : SLtwo R →* SLtwo S where
  toFun g := mkSL (φ (e00 (ent g))) (φ (e01 (ent g))) (φ (e10 (ent g))) (φ (e11 (ent g)))
    (by rw [← map_mul, ← map_mul, ← map_sub, det_SL, map_one])
  map_one' := by
    refine SL_ext ?_ ?_ ?_ ?_ <;>
      simp only [ent_mkSL, ent_one, e00_ofE, e01_ofE, e10_ofE, e11_ofE, e00_one, e01_one, e10_one,
        e11_one, map_one, map_zero]
  map_mul' g h := by
    refine SL_ext ?_ ?_ ?_ ?_ <;>
      simp only [ent_mkSL, ent_mul, e00_ofE, e01_ofE, e10_ofE, e11_ofE, e00_mul, e01_mul, e10_mul,
        e11_mul, map_add, map_mul]

/-! ### The Borromean braid -/

/-- The braid word `(σ₀ σ₁⁻¹)³`. -/
def borWord : Word := [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false)]

/-- The vectors of the three strands. -/
def borVec (k : ℕ) : Vec GaussianInt :=
  if k = 0 then ⟨1, 0⟩ else if k = 1 then ⟨0, ⟨1, 1⟩⟩ else ⟨⟨0, -1⟩, ⟨1, 1⟩⟩

theorem borVec_ne (k : ℕ) : borVec k ≠ ⟨0, 0⟩ := by
  rw [borVec]; split_ifs <;> decide

/-- The determinant of two vectors. -/
def dt (u v : Vec R) : R := u.a * v.b - u.b * v.a

/-- The numerator and the denominator of the shape of `(∞, u, v, w)`. -/
def shN (u v w : Vec R) : R := dt w u * v.b
/-- The denominator of the shape. -/
def shD (u v w : Vec R) : R := dt v u * w.b

/-- The number of times a simplex with first vertex at infinity counts: `± 1` for the shape `± i`. -/
def chi (u v w : Vec GaussianInt) : ℤ :=
  if shD u v w = 0 then 0 else if shN u v w = ⟨0, 1⟩ * shD u v w then 1
  else if shN u v w = ⟨0, -1⟩ * shD u v w then -1 else 0

/-- The simplices whose volume is `chi` times a constant: two proportional vectors, or first vertex at
infinity and shape `-1`, `i` or `-i`. -/
def Good (p u v w : Vec GaussianInt) : Prop :=
  p = ⟨1, 0⟩ ∧ ((chi u v w = 0 ∧ (dt p u = 0 ∨ dt p v = 0 ∨ dt p w = 0 ∨ dt u v = 0 ∨ dt u w = 0 ∨
    dt v w = 0)) ∨ (u.b ≠ 0 ∧ v.b ≠ 0 ∧ w.b ≠ 0 ∧ dt v u ≠ 0 ∧
      ((chi u v w ≠ 0 ∧ shN u v w = ⟨0, chi u v w⟩ * shD u v w) ∨ (chi u v w = 0 ∧ shN u v w = -shD u v w))))

instance (p u v w : Vec GaussianInt) : Decidable (Good p u v w) := by unfold Good; infer_instance

/-- **The colouring closes in `SL₂(ℤ[i])`.** -/
theorem borromean_closed : ∀ k ≤ 2,
    par (actW (SLtwo GaussianInt) borWord borVec k) = par (borVec k) := by
  have h : ∀ k ≤ 2, (par (actW (SLtwo GaussianInt) borWord borVec k)).1.e00 = (par (borVec k)).1.e00 ∧
      (par (actW (SLtwo GaussianInt) borWord borVec k)).1.e01 = (par (borVec k)).1.e01 ∧
      (par (actW (SLtwo GaussianInt) borWord borVec k)).1.e10 = (par (borVec k)).1.e10 ∧
      (par (actW (SLtwo GaussianInt) borWord borVec k)).1.e11 = (par (borVec k)).1.e11 := by
    decide +kernel
  intro k hk
  obtain ⟨h1, h2, h3, h4⟩ := h k hk
  exact SL_ext h1 h2 h3 h4

/-- **The simplices at the crossings of the Borromean braid.** -/
theorem borromean_cells :
    (∀ t ∈ cells (SLtwo GaussianInt) (borVec 0) (borVec 0) borVec borWord,
      Good t.2.1 t.2.2.1 t.2.2.2.1 t.2.2.2.2) ∧
    ((cells (SLtwo GaussianInt) (borVec 0) (borVec 0) borVec borWord).map
      fun t => t.1 * chi t.2.2.1 t.2.2.2.1 t.2.2.2.2).sum = 8 := by
  decide +kernel

end QOU.HyperbolicVolume
