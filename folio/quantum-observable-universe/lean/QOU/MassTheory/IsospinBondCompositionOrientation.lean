import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic

/-!
# The order of an isospin projector and the γγ bond is a reading-orientation choice

Owner ask (2026-10-11, "explore all", item 1), follow-up to
`QOU/Mass/GammaGammaIsospinChannel.lean`.

* **The order is not vacuous** (`isospinProj_comm_bond`, `s2_bond_comm_ne_zero`).
* **The order is the same choice as the reading orientation** (`trace_PG_eq_reversed_GP`,
  `channel_ratio_C5_eq_reversed_C4`).

Base ring (§7c): `[CommRing R]` / `[CommRing K]` throughout, with `q : Kˣ` and a dedicated
rank-2 endomorphism carrier `End2 K` (free of `Matrix` and `[Field K]`).
-/

namespace QOU.Mass.IsospinBondCompositionOrientation

section Orientation

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- An anti-automorphism `ι` that fixes `σ` fixes every element `a·1 + b·σ` of the interface
span, in particular both isospin projectors. -/
theorem iota_fix_interface (ι : A →ₗ[R] A) (hι1 : ι 1 = 1) (σ : A) (hσ : ι σ = σ)
    (a b : R) : ι (a • (1 : A) + b • σ) = a • (1 : A) + b • σ := by
  rw [map_add, map_smul, map_smul, hι1, hσ]

/-- `P = a + b·σ` commutes with `G` iff `b·[σ, G] = 0`. -/
theorem isospinProj_comm_bond (σ G : A) (a b : R) :
    (a • (1 : A) + b • σ) * G - G * (a • (1 : A) + b • σ) = b • (σ * G - G * σ) := by
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_sub]
  abel

variable (tr : A →ₗ[R] R) (ι : A → A)
  (hι : ∀ x y, ι (x * y) = ι y * ι x) (htrι : ∀ x, tr (ι x) = tr x)
  (hcyc : ∀ x y, tr (x * y) = tr (y * x))
include hι htrι hcyc

/-- **C5 read forwards is C4 read backwards.** `tr(W·P·G) = tr(ιW·ιG·P)` for `ι P = P`. -/
theorem trace_PG_eq_reversed_GP (W P G : A) (hP : ι P = P) :
    tr (W * P * G) = tr (ι W * ι G * P) := by
  rw [← htrι (W * P * G), hι, hι, hP, ← mul_assoc, hcyc, mul_assoc]

/-- And symmetrically `tr(W·G·P) = tr(ιW·P·ιG)` (C1 forwards is C2 backwards). -/
theorem trace_GP_eq_reversed_PG (W P G : A) (hP : ι P = P) :
    tr (W * G * P) = tr (ι W * P * ι G) := by
  rw [← htrι (W * G * P), hι, hι, hP, hcyc, mul_assoc, hcyc]

/-- The channel-relative normalisation is orientation-blind: `tr(W·P) = tr(ιW·P)`. -/
theorem trace_WP_reversed (W P : A) (hP : ι P = P) : tr (W * P) = tr (ι W * P) := by
  rw [← htrι (W * P), hι, hP, hcyc]

/-- The bare bond functional is orientation-blind: `tr(ιW·ιG) = tr(W·G)`. -/
theorem trace_bare_orientation_blind (W G : A) : tr (ι W * ι G) = tr (W * G) := by
  rw [← hι, htrι, hcyc]

/-- The compression `P·G·P` is orientation-covariant: `tr(W·(P·G·P)) = tr(ιW·(P·ιG·P))`. -/
theorem trace_PGP_covariant (W P G : A) (hP : ι P = P) :
    tr (W * (P * G * P)) = tr (ι W * (P * ι G * P)) := by
  rw [← htrι (W * (P * G * P)), hι, hι, hι, hP, hcyc]
  simp only [mul_assoc]

end Orientation

section Ratio

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]
  (tr : A →ₗ[K] K) (ι : A → A)
  (hι : ∀ x y, ι (x * y) = ι y * ι x) (htrι : ∀ x, tr (ι x) = tr x)
  (hcyc : ∀ x y, tr (x * y) = tr (y * x))
include hι htrι hcyc

/-- **The C5 channel ratio of `(W, G)` equals the C4 channel ratio of `(ιW, ιG)`**
over any `[CommRing K]` when `tr (W * P)` and `tr (ι W * P)` are units `u, v`. -/
theorem channel_ratio_C5_eq_reversed_C4 (W P G : A) (u v : Kˣ)
    (hu : (u : K) = tr (W * P)) (hv : (v : K) = tr (ι W * P)) (hP : ι P = P) :
    tr (W * P * G) * (↑u⁻¹ : K) = tr (ι W * ι G * P) * (↑v⁻¹ : K) := by
  have huv : u = v := Units.ext (by rw [hu, hv]; exact trace_WP_reversed tr ι hι htrι hcyc W P hP)
  rw [trace_PG_eq_reversed_GP tr ι hι htrι hcyc W P G hP, huv]

end Ratio

section Representation

variable {K : Type*} [CommRing K]

/-- Rank-2 operator carrier `(a, b; c, d)` over `K`. -/
@[ext]
structure End2 (K : Type*) where
  a : K
  b : K
  c : K
  d : K

instance : Zero (End2 K) where zero := ⟨0, 0, 0, 0⟩
instance : One (End2 K) where one := ⟨1, 0, 0, 1⟩
instance : Add (End2 K) where add x y := ⟨x.a + y.a, x.b + y.b, x.c + y.c, x.d + y.d⟩
instance : Sub (End2 K) where sub x y := ⟨x.a - y.a, x.b - y.b, x.c - y.c, x.d - y.d⟩
instance : Neg (End2 K) where neg x := ⟨-x.a, -x.b, -x.c, -x.d⟩
instance : SMul K (End2 K) where smul r x := ⟨r * x.a, r * x.b, r * x.c, r * x.d⟩
instance : Mul (End2 K) where
  mul x y := ⟨x.a * y.a + x.b * y.c, x.a * y.b + x.b * y.d,
              x.c * y.a + x.d * y.c, x.c * y.b + x.d * y.d⟩

@[simp] theorem zero_a : (0 : End2 K).a = 0 := rfl
@[simp] theorem zero_b : (0 : End2 K).b = 0 := rfl
@[simp] theorem zero_c : (0 : End2 K).c = 0 := rfl
@[simp] theorem zero_d : (0 : End2 K).d = 0 := rfl

@[simp] theorem one_a : (1 : End2 K).a = 1 := rfl
@[simp] theorem one_b : (1 : End2 K).b = 0 := rfl
@[simp] theorem one_c : (1 : End2 K).c = 0 := rfl
@[simp] theorem one_d : (1 : End2 K).d = 1 := rfl

@[simp] theorem add_a (x y : End2 K) : (x + y).a = x.a + y.a := rfl
@[simp] theorem add_b (x y : End2 K) : (x + y).b = x.b + y.b := rfl
@[simp] theorem add_c (x y : End2 K) : (x + y).c = x.c + y.c := rfl
@[simp] theorem add_d (x y : End2 K) : (x + y).d = x.d + y.d := rfl

@[simp] theorem sub_a (x y : End2 K) : (x - y).a = x.a - y.a := rfl
@[simp] theorem sub_b (x y : End2 K) : (x - y).b = x.b - y.b := rfl
@[simp] theorem sub_c (x y : End2 K) : (x - y).c = x.c - y.c := rfl
@[simp] theorem sub_d (x y : End2 K) : (x - y).d = x.d - y.d := rfl

@[simp] theorem smul_a (r : K) (x : End2 K) : (r • x).a = r * x.a := rfl
@[simp] theorem smul_b (r : K) (x : End2 K) : (r • x).b = r * x.b := rfl
@[simp] theorem smul_c (r : K) (x : End2 K) : (r • x).c = r * x.c := rfl
@[simp] theorem smul_d (r : K) (x : End2 K) : (r • x).d = r * x.d := rfl

@[simp] theorem mul_a (x y : End2 K) : (x * y).a = x.a * y.a + x.b * y.c := rfl
@[simp] theorem mul_b (x y : End2 K) : (x * y).b = x.a * y.b + x.b * y.d := rfl
@[simp] theorem mul_c (x y : End2 K) : (x * y).c = x.c * y.a + x.d * y.c := rfl
@[simp] theorem mul_d (x y : End2 K) : (x * y).d = x.c * y.b + x.d * y.d := rfl

instance : Monoid (End2 K) where
  mul_assoc x y z := by ext <;> simp <;> ring
  one_mul x := by ext <;> simp
  mul_one x := by ext <;> simp

/-- `σ₂` in the generic `(2,1)` representation of the Hecke algebra on `σ₂, σ₃`. -/
def s2m (q : Kˣ) : End2 K := ⟨(q : K), 1, 0, -(↑q⁻¹ : K)⟩
/-- `σ₃` in the same representation. -/
def s3m (q : Kˣ) : End2 K := ⟨-(↑q⁻¹ : K), 0, 1, (q : K)⟩
/-- `σ₃⁻¹ = σ₃ − (q − q⁻¹)`. -/
def s3inv (q : Kˣ) : End2 K := ⟨-(q : K), 0, 1, (↑q⁻¹ : K)⟩

theorem s3m_mul_s3inv (q : Kˣ) : s3m q * s3inv q = 1 := by
  have hqi : (q : K) * (↑q⁻¹ : K) = 1 := q.mul_inv
  ext <;> (simp [s3m, s3inv]; try linear_combination hqi)

/-- Hecke quadratic `(σ₂ − q)(σ₂ + q⁻¹) = 0`. -/
theorem s2m_quadratic (q : Kˣ) :
    (s2m q - (q : K) • (1 : End2 K)) * (s2m q + (↑q⁻¹ : K) • (1 : End2 K)) = 0 := by
  ext <;> simp [s2m]

/-- Hecke quadratic for `σ₃`. -/
theorem s3m_quadratic (q : Kˣ) :
    (s3m q - (q : K) • (1 : End2 K)) * (s3m q + (↑q⁻¹ : K) • (1 : End2 K)) = 0 := by
  ext <;> simp [s3m]

/-- Braid relation `σ₂σ₃σ₂ = σ₃σ₂σ₃`. -/
theorem braid_rel (q : Kˣ) :
    s2m q * s3m q * s2m q = s3m q * s2m q * s3m q := by
  have hqi : (q : K) * (↑q⁻¹ : K) = 1 := q.mul_inv
  have h23 : s2m q * s3m q = ⟨0, (q : K), -(↑q⁻¹ : K), -1⟩ := by
    ext <;> (simp [s2m, s3m]; try linear_combination -hqi)
  have h32 : s3m q * s2m q = ⟨-1, -(↑q⁻¹ : K), (q : K), 0⟩ := by
    ext <;> (simp [s2m, s3m]; try linear_combination -hqi)
  rw [h23, h32]
  ext <;> (simp [s2m, s3m]; try ring)

/-- The γγ vertex `V = σ₂σ₃⁻¹`, explicitly. -/
theorem vertex_eq (q : Kˣ) :
    s2m q * s3inv q = ⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ := by
  ext <;> simp [s2m, s3inv] <;> ring

private theorem cancel_q6 (q : Kˣ) {x y : K} (h : (q : K) ^ 6 * x = (q : K) ^ 6 * y) : x = y := by
  have h1 : (↑q⁻¹ : K) ^ 6 * (q : K) ^ 6 = 1 := by
    calc (↑q⁻¹ : K) ^ 6 * (q : K) ^ 6 = ((↑q⁻¹ : K) * (q : K)) ^ 6 := by ring
      _ = 1 := by rw [q.inv_mul, one_pow]
  calc x = ((↑q⁻¹ : K) ^ 6 * (q : K) ^ 6) * x := by rw [h1, one_mul]
    _ = (↑q⁻¹ : K) ^ 6 * ((q : K) ^ 6 * x) := by ring
    _ = (↑q⁻¹ : K) ^ 6 * ((q : K) ^ 6 * y) := by rw [h]
    _ = ((↑q⁻¹ : K) ^ 6 * (q : K) ^ 6) * y := by ring
    _ = y := by rw [h1, one_mul]

/-- The bond `G = V³`, explicitly over `[CommRing K]`. -/
theorem bond_eq (q : Kˣ) :
    (s2m q * s3inv q) ^ 3 =
      ⟨-(((q : K) ^ 5 - (q : K) ^ 4 - (q : K) ^ 3 + (q : K) ^ 2 - 1) *
          ((q : K) ^ 5 + (q : K) ^ 4 - (q : K) ^ 3 - (q : K) ^ 2 + 1)) * (↑q⁻¹ : K) ^ 4,
        ((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 * ((q : K) ^ 4 + 1) * (↑q⁻¹ : K) ^ 5,
       -(((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 * ((q : K) ^ 4 + 1)) * (↑q⁻¹ : K) ^ 5,
        ((q : K) ^ 3 - (q : K) ^ 2 + 1) * ((q : K) ^ 3 + (q : K) ^ 2 - 1) * (↑q⁻¹ : K) ^ 6⟩ := by
  have hqi : (q : K) * (↑q⁻¹ : K) = 1 := q.mul_inv
  have h3 : (s2m q * s3inv q) ^ 3 =
      (s2m q * s3inv q) * (s2m q * s3inv q) * (s2m q * s3inv q) := by
    simp [pow_succ, pow_zero, mul_assoc]
  rw [h3, vertex_eq q]
  have hqV : (q : K) ^ 2 • (⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ : End2 K)
      = ⟨(q : K) ^ 2 - (q : K) ^ 4, (q : K), -(q : K), -1⟩ := by
    ext <;> simp
    · ring
    · linear_combination (q : K) * hqi
    · linear_combination (q : K) * hqi
    · linear_combination ((q : K) * (↑q⁻¹ : K) + 1) * hqi
  ext <;> apply cancel_q6 q
  · have lhs : (q : K) ^ 6 * (⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ *
        ⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ *
        ⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ : End2 K).a
        = ((q : K) ^ 2 • (⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ : End2 K) *
           (q : K) ^ 2 • ⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ *
           (q : K) ^ 2 • ⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩).a := by
      simp; ring
    rw [lhs, hqV]
    simp
    linear_combination
      (((q : K) ^ 5 - (q : K) ^ 4 - (q : K) ^ 3 + (q : K) ^ 2 - 1) *
       ((q : K) ^ 5 + (q : K) ^ 4 - (q : K) ^ 3 - (q : K) ^ 2 + 1) * (q : K) ^ 2 *
       (((q : K) * (↑q⁻¹ : K)) ^ 3 + ((q : K) * (↑q⁻¹ : K)) ^ 2 + (q : K) * (↑q⁻¹ : K) + 1)) * hqi
  · have lhs : (q : K) ^ 6 * (⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ *
        ⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ *
        ⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ : End2 K).b
        = ((q : K) ^ 2 • (⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ : End2 K) *
           (q : K) ^ 2 • ⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ *
           (q : K) ^ 2 • ⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩).b := by
      simp; ring
    rw [lhs, hqV]
    simp
    linear_combination
      (-(((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 * ((q : K) ^ 4 + 1) * (q : K) *
         (((q : K) * (↑q⁻¹ : K)) ^ 4 + ((q : K) * (↑q⁻¹ : K)) ^ 3 +
          ((q : K) * (↑q⁻¹ : K)) ^ 2 + (q : K) * (↑q⁻¹ : K) + 1))) * hqi
  · have lhs : (q : K) ^ 6 * (⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ *
        ⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ *
        ⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ : End2 K).c
        = ((q : K) ^ 2 • (⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ : End2 K) *
           (q : K) ^ 2 • ⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ *
           (q : K) ^ 2 • ⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩).c := by
      simp; ring
    rw [lhs, hqV]
    simp
    linear_combination
      (((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 * ((q : K) ^ 4 + 1) * (q : K) *
       (((q : K) * (↑q⁻¹ : K)) ^ 4 + ((q : K) * (↑q⁻¹ : K)) ^ 3 +
        ((q : K) * (↑q⁻¹ : K)) ^ 2 + (q : K) * (↑q⁻¹ : K) + 1)) * hqi
  · have lhs : (q : K) ^ 6 * (⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ *
        ⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ *
        ⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ : End2 K).d
        = ((q : K) ^ 2 • (⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ : End2 K) *
           (q : K) ^ 2 • ⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩ *
           (q : K) ^ 2 • ⟨1 - (q : K) ^ 2, (↑q⁻¹ : K), -(↑q⁻¹ : K), -(↑q⁻¹ : K) ^ 2⟩).d := by
      simp; ring
    rw [lhs, hqV]
    simp
    linear_combination
      (-(((q : K) ^ 3 - (q : K) ^ 2 + 1) * ((q : K) ^ 3 + (q : K) ^ 2 - 1) *
         (((q : K) * (↑q⁻¹ : K)) ^ 5 + ((q : K) * (↑q⁻¹ : K)) ^ 4 +
          ((q : K) * (↑q⁻¹ : K)) ^ 3 + ((q : K) * (↑q⁻¹ : K)) ^ 2 +
          (q : K) * (↑q⁻¹ : K) + 1))) * hqi

/-- **`σ₂` does not commute with the γγ bond.** The `(0,0)` component `.a` of `[σ₂, G]`. -/
theorem s2_bond_comm_entry (q : Kˣ) :
    (s2m q * (s2m q * s3inv q) ^ 3 - (s2m q * s3inv q) ^ 3 * s2m q).a =
      -(((q : K) ^ 2 - 1) ^ 2 * ((q : K) ^ 4 + 1)) * (↑q⁻¹ : K) ^ 5 := by
  rw [bond_eq q]
  simp [s2m]
  ring

theorem s2_bond_comm_ne_zero [IsDomain K] (q : Kˣ)
    (h2 : (q : K) ^ 2 ≠ 1) (h4 : (q : K) ^ 4 + 1 ≠ 0) :
    s2m q * (s2m q * s3inv q) ^ 3 - (s2m q * s3inv q) ^ 3 * s2m q ≠ 0 := by
  intro h
  have ha := s2_bond_comm_entry q
  rw [h, zero_a] at ha
  have hprod : ((q : K) ^ 2 - 1) ^ 2 * ((q : K) ^ 4 + 1) = 0 := by
    have hq5 : (q : K) ^ 5 * (↑q⁻¹ : K) ^ 5 = 1 := by
      calc (q : K) ^ 5 * (↑q⁻¹ : K) ^ 5 = ((q : K) * (↑q⁻¹ : K)) ^ 5 := by ring
        _ = 1 := by rw [q.mul_inv, one_pow]
    calc ((q : K) ^ 2 - 1) ^ 2 * ((q : K) ^ 4 + 1)
        = (((q : K) ^ 2 - 1) ^ 2 * ((q : K) ^ 4 + 1)) * ((q : K) ^ 5 * (↑q⁻¹ : K) ^ 5) := by
            rw [hq5, mul_one]
      _ = -(q : K) ^ 5 * (-(((q : K) ^ 2 - 1) ^ 2 * ((q : K) ^ 4 + 1)) * (↑q⁻¹ : K) ^ 5) := by ring
      _ = 0 := by rw [← ha, mul_zero]
  have hsub : (q : K) ^ 2 - 1 ≠ 0 := sub_ne_zero.mpr h2
  rcases mul_eq_zero.mp hprod with h' | h'
  · exact hsub (eq_zero_of_pow_eq_zero h')
  · exact h4 h'

end Representation

end QOU.Mass.IsospinBondCompositionOrientation
