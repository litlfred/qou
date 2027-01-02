import MathlibExt.QuantumCoordinate.FockWord
import MathlibExt.PBWCrystal.TypeG2PBW

/-!
# Lusztig's operators and the root vectors of type `G₂`

`T₁` belongs to the long root and `T₂` to the short one. On every integrable module (`TR T X Y` means `T X = Y T`)

* `T₁`:  `F₂ → F₁₂`,  `F₂₁ → F₂`,  `F₂₂₁ → F₁₂₂`,  `F₂₂₂₁ → F₁₁₂₂₂`,  `F₂₂₂₁₁ → F₁₂₂₂`;
* `T₂`:  `F₁ → F₂₂₂₁`,  `F₁₂ → F₂₂₁`,  `F₁₂₂ → F₂₁`,  `F₁₁₂₂₂ → F₂₂₂₁₁`,  `F₁₂₂₂ → F₁`.

These are `T0` and `T1`.

* `T_six`: the braid relation `T₁T₂T₁T₂T₁T₂ = T₂T₁T₂T₁T₂T₁`;

*Idea.* The rules for `F₁` and `F₂` are those for adjoint strings (`IntSl2.T_adF`). Each of the other root vectors is a `q`-commutator of two earlier ones,
and `E_i` lowers it by one step, which gives its image. For the braid relation: `S = T₁T₂T₁T₂T₁` maps `F₂` through `F₁₂, F₂₂₁, F₁₂₂, F₂₁` back to `F₂`, and commutes with
`K₂`. Then it commutes with `E₂` by `IntSl2.comm_zero`, so with `T₂`.

*Ring.* `K` is a commutative ring and `q` a unit of `K` such that `q − q⁻¹` and the quantum integers `[n]`, `n ≥ 1`, are units (`Gen q`). No
field and no analysis are used.

-- Ref: [lusztig1993] Lusztig, *Introduction to quantum groups*, 37.1, 39.2, 40.2; [kuniba-okado-yamada2013] §4.4
-/

set_option autoImplicit false

universe v

namespace MathlibExt.QuantumCoordinate.G2

open QuantumWeight QuantumWeight.PBWCrystal UqSl2Mod Finset
open MathlibExt.QuantumCoordinate.IntMod (pz_pow)
open QuantumWeight.PBWCrystal.G2 (rt1 rt2 sig_x12 sig_x122 sig_x1222 sig_x11222 qInt_two qInt_three cartan Uq x1 x2 x12 x122 x1222 x11222 x12' x122' x1222' x11222')

section Alg
variable {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A]

/-- `T X = Y T`. -/
def TR (T X Y : A) : Prop := T * X = Y * T

namespace TR
variable {T X Y X' Y' : A}
theorem one : TR T 1 1 := by simp [TR]
theorem mul (h : TR T X Y) (h' : TR T X' Y') : TR T (X * X') (Y * Y') := by
  unfold TR at *; rw [← mul_assoc, h, mul_assoc, h', mul_assoc]
theorem sub (h : TR T X Y) (h' : TR T X' Y') : TR T (X - X') (Y - Y') := by unfold TR at *; rw [mul_sub, h, h', sub_mul]
theorem smul (h : TR T X Y) (c : K) : TR T (c • X) (c • Y) := by unfold TR at *; rw [mul_smul_comm, h, smul_mul_assoc]
theorem pow (h : TR T X Y) (n : ℕ) : TR T (X ^ n) (Y ^ n) := by
  induction n with
  | zero => simpa using one
  | succ n ih => rw [pow_succ, pow_succ]; exact ih.mul h
theorem divPow (h : TR T X Y) (p : Kˣ) (n : ℕ) : TR T (dp p X n) (dp p Y n) := (h.pow n).smul _
theorem comp {S Z : A} (h : TR T X Y) (h' : TR S Y Z) : TR (S * T) X Z := by unfold TR at *; rw [mul_assoc, h, ← mul_assoc, h', mul_assoc]
theorem cancel {c : K} (hc : IsUnit c) {P R : A} (h : TR T X Y) (hX : c • P = X) (hY : c • R = Y) : TR T P R := by
  unfold TR at *; refine hc.smul_left_cancel.1 ?_; rw [← mul_smul_comm, hX, h, ← hY, smul_mul_assoc]
end TR

variable {q p r two three : K} {e x y z k l a b c : A}

/-- `E₂` lowers `F₂₁`, `F₂₂₁` and `F₂₂₂₁`. -/
theorem lower (hq : q * p = 1) (hr : r * (q - p) = 1) (h2 : two = q + p) (h3 : three = q ^ 2 + 1 + p ^ 2) (u2 : IsUnit two) (u3 : IsUnit three)
    (ey : e * y = y * e + r • (k - l)) (ex : e * x = x * e) (kx : k * x = q ^ 3 • (x * k)) (lx : l * x = p ^ 3 • (x * l))
    (ky : k * y = p ^ 2 • (y * k)) (ly : l * y = q ^ 2 • (y * l))
    (ha : a = x * y - q ^ 3 • (y * x)) (hb : two • b = a * y - q • (y * a)) (hc : three • c = b * y - p • (y * b)) :
    e * a = a * e - (q ^ 3 * three) • (x * k) ∧ e * b = b * e - (q * two) • (a * k) ∧ e * c = c * e - p • (b * k) ∧
      l * a = p • (a * l) ∧ l * b = q • (b * l) ∧ l * c = q ^ 3 • (c * l) := by
  have ey' : ∀ z, e * (y * z) = y * (e * z) + r • (k * z - l * z) := fun z => by rw [← mul_assoc, ey, add_mul, smul_mul_assoc, sub_mul, mul_assoc]
  have ex' : ∀ z, e * (x * z) = x * (e * z) := fun z => by rw [← mul_assoc, ex, mul_assoc]
  have kx' : ∀ z, k * (x * z) = q ^ 3 • (x * (k * z)) := fun z => by rw [← mul_assoc, kx, smul_mul_assoc, mul_assoc]
  have lx' : ∀ z, l * (x * z) = p ^ 3 • (x * (l * z)) := fun z => by rw [← mul_assoc, lx, smul_mul_assoc, mul_assoc]
  have ky' : ∀ z, k * (y * z) = p ^ 2 • (y * (k * z)) := fun z => by rw [← mul_assoc, ky, smul_mul_assoc, mul_assoc]
  have ly' : ∀ z, l * (y * z) = q ^ 2 • (y * (l * z)) := fun z => by rw [← mul_assoc, ly, smul_mul_assoc, mul_assoc]
  have c1 : r * (1 - q ^ 6) + q ^ 3 * three = 0 := by
    rw [h3]; linear_combination (-p ^ 4 * q - p ^ 3 * q ^ 2 + p ^ 3 - p ^ 2 * q ^ 3 - p * q ^ 4 + p - q ^ 5) * hr + (-p ^ 4 * r - p ^ 3 - p ^ 2 * q - p ^ 2 * r - p - q ^ 3 - r) * hq
  have c2 : r * (1 - q ^ 2) - q ^ 3 * p ^ 2 * three + q * two ^ 2 = 0 := by
    rw [h3, h2]; linear_combination (-q) * hr + (-p ^ 3 * q ^ 2 - p ^ 2 * q - p * q ^ 4 - p * q ^ 2 - q ^ 3 + q - r) * hq
  have c3 : r * (1 - p ^ 2) - q * p ^ 2 * two ^ 2 + p * three = 0 := by
    rw [h3, h2]; linear_combination (p) * hr + (-p ^ 3 - 2 * p ^ 2 * q - p * q ^ 2 - 2 * p - r) * hq
  have q3 : q ^ 3 * p ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  have ea : e * a = a * e - (q ^ 3 * three) • (x * k) := by
    rw [ha]
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc, ex, ey, ex', ey', kx, lx, mul_add]
    linear_combination (norm := module) c1 • (x * k) + r • (q3 • (x * l))
  have ka : k * a = q • (a * k) := by
    rw [ha]
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc, kx, ky, kx', ky']
    linear_combination (norm := module) (q * (q * p + 1)) • (hq • (x * (y * k))) - (q ^ 3 * q * (q * p + 1)) • (hq • (y * (x * k)))
  have la : l * a = p • (a * l) := by
    rw [ha]
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc, lx, ly, lx', ly']
    linear_combination (norm := module) (p * (q * p + 1)) • (hq • (x * (y * l))) - (q ^ 3 * p * (q * p + 1)) • (hq • (y * (x * l)))
  have ea' : ∀ z, e * (a * z) = a * (e * z) - (q ^ 3 * three) • (x * (k * z)) := fun z => by
    rw [← mul_assoc, ea, sub_mul, smul_mul_assoc, mul_assoc, mul_assoc]
  have ka' : ∀ z, k * (a * z) = q • (a * (k * z)) := fun z => by rw [← mul_assoc, ka, smul_mul_assoc, mul_assoc]
  have la' : ∀ z, l * (a * z) = p • (a * (l * z)) := fun z => by rw [← mul_assoc, la, smul_mul_assoc, mul_assoc]
  have eb : e * b = b * e - (q * two) • (a * k) := by
    refine u2.smul_left_cancel.1 ?_
    have hak := congrArg (· * k) ha
    simp only [sub_mul, smul_mul_assoc, mul_assoc] at hak
    rw [← mul_smul_comm, smul_sub, ← smul_mul_assoc, hb]
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc, ea, ey, ea', ey', ka, la, ky, mul_add]
    linear_combination (norm := module) c2 • (a * k) + r • (hq • (a * l)) + (q ^ 3 * p ^ 2 * three) • hak
      - (q ^ 4 * three * (q * p + 1)) • (hq • (y * (x * k)))
  have kb : k * b = p • (b * k) := by
    refine u2.smul_left_cancel.1 ?_
    rw [← mul_smul_comm, smul_comm two p, ← smul_mul_assoc, hb]
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc, ka, ky, ka', ky']
    linear_combination (norm := module) p • (hq • (a * (y * k))) - (q * p) • (hq • (y * (a * k)))
  have lb : l * b = q • (b * l) := by
    refine u2.smul_left_cancel.1 ?_
    rw [← mul_smul_comm, smul_comm two q, ← smul_mul_assoc, hb]
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc, la, ly, la', ly']
    linear_combination (norm := module) q • (hq • (a * (y * l))) - (q * q) • (hq • (y * (a * l)))
  have eb' : ∀ z, e * (b * z) = b * (e * z) - (q * two) • (a * (k * z)) := fun z => by
    rw [← mul_assoc, eb, sub_mul, smul_mul_assoc, mul_assoc, mul_assoc]
  have lb' : ∀ z, l * (b * z) = q • (b * (l * z)) := fun z => by rw [← mul_assoc, lb, smul_mul_assoc, mul_assoc]
  refine ⟨ea, eb, ?_, la, lb, ?_⟩
  · refine u3.smul_left_cancel.1 ?_
    have hbk := congrArg (· * k) hb
    simp only [sub_mul, smul_mul_assoc, mul_assoc] at hbk
    rw [← mul_smul_comm, smul_sub, ← smul_mul_assoc, hc]
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc, eb, ey, eb', ey', kb, lb, ky, mul_add]
    linear_combination (norm := module) c3 • (b * k) + r • (hq • (b * l)) + (q * p ^ 2 * two) • hbk
      - (q * p * two) • (hq • (y * (a * k)))
  · refine u3.smul_left_cancel.1 ?_
    rw [← mul_smul_comm, smul_comm three (q ^ 3), ← smul_mul_assoc, hc]
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc, lb, ly, lb', ly']
    module

/-- The images of the root vectors under `T₂`, from those of `F₁` and `F₂`. -/
theorem images (hq : q * p = 1) (u2 : IsUnit two) (u3 : IsUnit three)
    {T b' c' d d' : A} (lk : l * k = 1) (ea : e * a = a * e - (q ^ 3 * three) • (x * k)) (eb : e * b = b * e - (q * two) • (a * k))
    (ec : e * c = c * e - p • (b * k)) (lx : l * x = p ^ 3 • (x * l)) (la : l * a = p • (a * l)) (lb : l * b = q • (b * l)) (lc : l * c = q ^ 3 • (c * l))
    (hb : two • b' = y * z - q • (z * y)) (hc : three • c' = y * b' - p • (b' * y)) (hz : z = y * x - q ^ 3 • (x * y))
    (hd : three • d = b' * z - p • (z * b')) (hd' : three • d' = a * b - p • (b * a)) (Ty : TR T y (-(l * e))) (Tx : TR T x c) :
    TR T z b ∧ TR T b' a ∧ TR T c' x ∧ TR T d d' := by
  have q3 : q ^ 3 * p ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  have mv : ∀ {u v : A} {s t : K}, e * u = u * e - s • (v * k) → l * u = t • (u * l) → -(l * e) * u - t • (u * -(l * e)) = s • (l * v * k) := by
    intro u v s t h h'
    have h1 : l * u * e = t • (u * (l * e)) := by rw [h', smul_mul_assoc, mul_assoc]
    rw [neg_mul, mul_assoc, h, mul_sub, ← mul_assoc, h1, mul_smul_comm, mul_neg, mul_assoc]; module
  have Tz : TR T z b := by
    rw [hz]
    convert (Ty.mul Tx).sub ((Tx.mul Ty).smul (q ^ 3)) using 1
    rw [mv ec lc, lb, smul_mul_assoc, mul_assoc, lk, mul_one, smul_smul, mul_comm p, hq, one_smul]
  have Tb : TR T b' a := by
    refine TR.cancel u2 ((Ty.mul Tz).sub ((Tz.mul Ty).smul q)) hb ?_
    rw [mv eb lb, la, smul_mul_assoc, mul_assoc, lk, mul_one]; linear_combination (norm := module) (-two) • (hq • a)
  refine ⟨Tz, Tb, TR.cancel u3 ((Ty.mul Tb).sub ((Tb.mul Ty).smul p)) hc ?_, TR.cancel u3 ((Tb.mul Tz).sub ((Tz.mul Tb).smul p)) hd hd'⟩
  rw [mv ea la, lx, smul_mul_assoc, mul_assoc, lk, mul_one]; linear_combination (norm := module) (-three) • (q3 • x)

/-- The images of the root vectors under `T₁`, from those of `F₁` and `F₂`. -/
theorem images' (hq : q * p = 1) (hr : r * (q ^ 3 - p ^ 3) = 1) (u2 : IsUnit two) (u3 : IsUnit three) {T b' c' d d' : A} (lk : l * k = 1)
    (ex : e * x = x * e + r • (k - l)) (ey : e * y = y * e) (ky : k * y = q ^ 3 • (y * k)) (ly : l * y = p ^ 3 • (y * l)) (lx : l * x = q ^ 6 • (x * l))
    (ha : a = x * y - q ^ 3 • (y * x)) (hz : z = y * x - q ^ 3 • (x * y)) (hb : two • b = a * y - q • (y * a)) (hb' : two • b' = y * z - q • (z * y))
    (hc : three • c = b * y - p • (y * b)) (hc' : three • c' = y * b' - p • (b' * y))
    (hd : three • d = b' * z - p • (z * b')) (hd' : three • d' = a * b - p • (b * a)) (Tx : TR T x (-(l * e))) (Ty : TR T y z) :
    TR T a y ∧ TR T b b' ∧ TR T c d ∧ TR T d' c' := by
  have q3 : q ^ 3 * p ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  have ez : e * z = z * e - q ^ 3 • (y * k) := by
    have e1 : e * (y * x) = y * (x * e) + r • (y * k - y * l) := by rw [← mul_assoc, ey, mul_assoc, ex, mul_add, mul_smul_comm, mul_sub]
    have e2 : e * (x * y) = x * (y * e) + r • ((q ^ 3) • (y * k) - (p ^ 3) • (y * l)) := by
      rw [← mul_assoc, ex, add_mul, mul_assoc, ey, smul_mul_assoc, sub_mul, ky, ly]
    rw [hz, mul_sub, mul_smul_comm, e1, e2, sub_mul, smul_mul_assoc, mul_assoc, mul_assoc]
    linear_combination (norm := module) (-q ^ 3) • (hr • (y * k)) + r • (q3 • (y * l)) - r • (q3 • (y * k))
  have lz : l * z = q ^ 3 • (z * l) := by
    have e1 : l * (y * x) = (p ^ 3 * q ^ 6) • (y * (x * l)) := by rw [← mul_assoc, ly, smul_mul_assoc, mul_assoc, lx, mul_smul_comm, smul_smul]
    have e2 : l * (x * y) = (p ^ 3 * q ^ 6) • (x * (y * l)) := by rw [← mul_assoc, lx, smul_mul_assoc, mul_assoc, ly, mul_smul_comm, smul_smul, mul_comm]
    rw [hz, mul_sub, mul_smul_comm, e1, e2, sub_mul, smul_mul_assoc, mul_assoc, mul_assoc]
    linear_combination (norm := module) (q ^ 3) • (q3 • (y * (x * l))) - (q ^ 6) • (q3 • (x * (y * l)))
  have Ta : TR T a y := by
    rw [ha]
    convert (Tx.mul Ty).sub ((Ty.mul Tx).smul (q ^ 3)) using 1
    have h1 : l * z * e = q ^ 3 • (z * (l * e)) := by rw [lz, smul_mul_assoc, mul_assoc]
    rw [neg_mul, mul_assoc, ez, mul_sub, ← mul_assoc, h1, mul_smul_comm, mul_neg, ← mul_assoc l y, ly, smul_mul_assoc, mul_assoc, lk, mul_one]
    linear_combination (norm := module) (-1 : K) • (q3 • y)
  have Tb : TR T b b' := TR.cancel u2 ((Ta.mul Ty).sub ((Ty.mul Ta).smul q)) hb hb'
  exact ⟨Ta, Tb, TR.cancel u3 ((Tb.mul Ty).sub ((Ty.mul Tb).smul p)) hc hd, TR.cancel u3 ((Ta.mul Tb).sub ((Tb.mul Ta).smul p)) hd' hc'⟩

/-- The third adjoint power, normalised. -/
theorem adj_three (hq : q * p = 1) {i : K} (hi : three * two * i = 1) {X₁ X₂ X₃ : A} (h₁ : X₁ = y * x - p ^ 3 • (x * y))
    (h₂ : X₂ = y * X₁ - p • (X₁ * y)) (h₃ : X₃ = y * X₂ - q • (X₂ * y)) (ha : a = x * y - q ^ 3 • (y * x))
    (hb : two • b = a * y - q • (y * a)) (hc : three • c = b * y - p • (y * b)) : ((-q) ^ 3 * i) • X₃ = c := by
  have q3 : q ^ 3 * p ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  have e1 : a = (-q ^ 3) • X₁ := by rw [ha, h₁]; linear_combination (norm := module) (-1 : K) • (q3 • (x * y))
  have e2 : two • b = q ^ 4 • X₂ := by
    rw [hb, h₂, e1, smul_mul_assoc, mul_smul_comm]; linear_combination (norm := module) (q ^ 3) • (hq • (X₁ * y))
  have e3 : two • three • c = (-q ^ 3) • X₃ := by
    rw [hc, h₃, smul_sub, smul_comm two p, ← smul_mul_assoc, ← mul_smul_comm, e2, smul_mul_assoc, mul_smul_comm]
    linear_combination (norm := module) (-q ^ 3) • (hq • (y * X₂))
  linear_combination (norm := module) (-i) • e3 + hi • c

end Alg

/-! ### On integrable modules -/

section Mod
variable {K : Type*} [CommRing K] {q : Kˣ} {V : Type*} [AddCommGroup V] [Module K V] (M : IntMod cartan q V) (G : Gen q)

/-- The action of `U_q^-`. -/
noncomputable def ac : Uq q →ₐ[K] Module.End K V := M.ρ.comp (Lusztig.ι cartan q (rr cartan q))

theorem ac_x1 : ac M (x1 q) = M.g.f 0 := by rw [ac, AlgHom.comp_apply]; exact (congrArg M.ρ (Lusztig.ι_F _ 0)).trans (M.ρ_f 0)
theorem ac_x2 : ac M (x2 q) = M.g.f 1 := by rw [ac, AlgHom.comp_apply]; exact (congrArg M.ρ (Lusztig.ι_F _ 1)).trans (M.ρ_f 1)

/-- `T_i F_j = ((−q_i)^a/[a]!) (ad F_i)^a(F_j) T_i`, `a = −a_{ij}`. -/
theorem T_adF {C : SymmCartan (Fin 2)} (M : IntMod C q V) {i j : Fin 2} (hij : i ≠ j) {a : ℕ} (h : C.A i j = -a) :
    TR (M.T G i) (M.g.f j) (((-((q ^ C.d i : Kˣ) : K)) ^ a * Ring.inverse (qFac (q ^ C.d i) a)) • (M.sl G i).adF a (M.g.f j) a) := by
  have hE : (M.sl G i).E * M.g.f j = M.g.f j * (M.sl G i).E := by
    have := M.rel.ef i j; rwa [if_neg hij, sub_eq_zero] at this
  have hk : (M.sl G i).k * M.g.f j = pz (q ^ C.d i) a • (M.g.f j * (M.sl G i).k) := by
    have := M.k_f i j; rwa [h, neg_neg] at this
  exact LinearMap.ext fun v => (M.sl G i).T_adF (G.i i) hk hE ((M.sl G i).swap.serre_of_comm (G.i i) ((M.sl G i).adE_l hk) hE) v

include G in
theorem hu (n : ℕ) : IsUnit (qInt q (n + 1)) := G.int n
theorem qp1 (q : Kˣ) : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := Units.mul_inv q
theorem d0 : (q ^ cartan.d 0 : Kˣ) = q ^ 3 := rfl
theorem d1 : (q ^ cartan.d 1 : Kˣ) = q := pow_one q
theorem z_nat (n : ℕ) : pz q n = (q : K) ^ n := pz_nat q n
theorem z_neg (n : ℕ) : pz q (-n) = ((q⁻¹ : Kˣ) : K) ^ n := pz_neg_nat q n

include G in
/-- The defining relations of the root vectors. -/
theorem defs_alg : qInt q 2 • x122 q = x2 q * x12 q - (q : K) • (x12 q * x2 q) ∧ qInt q 2 • x122' q = x12' q * x2 q - (q : K) • (x2 q * x12' q) ∧
    qInt q 3 • x1222 q = x2 q * x122 q - ((q⁻¹ : Kˣ) : K) • (x122 q * x2 q) ∧
    qInt q 3 • x1222' q = x122' q * x2 q - ((q⁻¹ : Kˣ) : K) • (x2 q * x122' q) ∧
    qInt q 3 • x11222 q = x122 q * x12 q - ((q⁻¹ : Kˣ) : K) • (x12 q * x122 q) ∧
    qInt q 3 • x11222' q = x12' q * x122' q - ((q⁻¹ : Kˣ) : K) • (x122' q * x12' q) := by
  have h2 : qInt q 2 • x122 q = x2 q * x12 q - (q : K) • (x12 q * x2 q) := G2.two_smul_x122 (hu G)
  have h3 := G2.three_smul_x1222 (hu G)
  have h4 := G2.three_smul_x11222 (hu G)
  have s2 : sig cartan q (x2 q) = x2 q := sig_F _ _ _
  refine ⟨h2, ?_, h3, ?_, h4, ?_⟩
  · simpa only [map_smul, map_sub, sig_mul, sig_x12, sig_x122, s2] using congrArg (sig cartan q) h2
  · simpa only [map_smul, map_sub, sig_mul, sig_x122, sig_x1222, s2] using congrArg (sig cartan q) h3
  · simpa only [map_smul, map_sub, sig_mul, sig_x12, sig_x122, sig_x11222] using congrArg (sig cartan q) h4

include G in
/-- The defining relations of the root vectors, on a module. -/
theorem defs : ac M (x12 q) = M.g.f 1 * M.g.f 0 - (q : K) ^ 3 • (M.g.f 0 * M.g.f 1) ∧
    ac M (x12' q) = M.g.f 0 * M.g.f 1 - (q : K) ^ 3 • (M.g.f 1 * M.g.f 0) ∧
    qInt q 2 • ac M (x122 q) = M.g.f 1 * ac M (x12 q) - (q : K) • (ac M (x12 q) * M.g.f 1) ∧
    qInt q 2 • ac M (x122' q) = ac M (x12' q) * M.g.f 1 - (q : K) • (M.g.f 1 * ac M (x12' q)) ∧
    qInt q 3 • ac M (x1222 q) = M.g.f 1 * ac M (x122 q) - ((q⁻¹ : Kˣ) : K) • (ac M (x122 q) * M.g.f 1) ∧
    qInt q 3 • ac M (x1222' q) = ac M (x122' q) * M.g.f 1 - ((q⁻¹ : Kˣ) : K) • (M.g.f 1 * ac M (x122' q)) ∧
    qInt q 3 • ac M (x11222 q) = ac M (x122 q) * ac M (x12 q) - ((q⁻¹ : Kˣ) : K) • (ac M (x12 q) * ac M (x122 q)) ∧
    qInt q 3 • ac M (x11222' q) = ac M (x12' q) * ac M (x122' q) - ((q⁻¹ : Kˣ) : K) • (ac M (x122' q) * ac M (x12' q)) := by
  obtain ⟨h2, h2', h3, h3', h4, h4'⟩ := defs_alg G
  simp only [← ac_x1 M, ← ac_x2 M, ← map_mul, ← map_smul, ← map_sub, h2, h2', h3, h3', h4, h4']
  exact ⟨rfl, rfl, trivial, trivial, trivial, trivial, trivial, trivial⟩

/-- The images of the root vectors under `T₂`. -/
theorem T1 : TR (M.T G 1) (ac M (x1 q)) (ac M (x1222' q)) ∧ TR (M.T G 1) (ac M (x12 q)) (ac M (x122' q)) ∧
    TR (M.T G 1) (ac M (x122 q)) (ac M (x12' q)) ∧ TR (M.T G 1) (ac M (x1222 q)) (ac M (x1 q)) ∧
    TR (M.T G 1) (ac M (x11222 q)) (ac M (x11222' q)) := by
  obtain ⟨h12, h12', h2, h2', h3, h3', h4, h4'⟩ := defs M G
  have hq := qp1 q
  have hr : rr cartan q 1 * ((q : K) - ((q⁻¹ : Kˣ) : K)) = 1 := by
    have := Ring.inverse_mul_cancel _ (G.i (C := cartan) 1).sub
    rw [d1] at this; rw [rr, d1]; exact this
  have ey := M.rel.ef 1 1
  have ex := M.rel.ef 1 0
  have kx := M.rel.kf 1 0
  have ky := M.rel.kf 1 1
  rw [if_pos rfl, sub_eq_iff_eq_add'] at ey
  rw [if_neg (by decide), sub_eq_zero] at ex
  have kx' : (M.g.k 1 : Module.End K V) * M.g.f 0 = (q : K) ^ 3 • (M.g.f 0 * (M.g.k 1 : Module.End K V)) := by
    rw [kx, ← z_nat]; rfl
  have ky' : (M.g.k 1 : Module.End K V) * M.g.f 1 = ((q⁻¹ : Kˣ) : K) ^ 2 • (M.g.f 1 * (M.g.k 1 : Module.End K V)) := by
    rw [ky, ← z_neg]; rfl
  have lx' := (M.sl G 1).adE_l (c := 3) (X := M.g.f 0) (by rw [pz_pow]; exact kx)
  have ly' := (M.sl G 1).adE_l (c := -2) (X := M.g.f 1) (by rw [pz_pow]; exact ky)
  have lx : ((M.g.k 1)⁻¹ : (Module.End K V)ˣ).1 * M.g.f 0 = ((q⁻¹ : Kˣ) : K) ^ 3 • (M.g.f 0 * ((M.g.k 1)⁻¹ : (Module.End K V)ˣ).1) := by
    rw [← z_neg]; exact lx'.trans (by rw [pz_pow]; rfl)
  have ly : ((M.g.k 1)⁻¹ : (Module.End K V)ˣ).1 * M.g.f 1 = (q : K) ^ 2 • (M.g.f 1 * ((M.g.k 1)⁻¹ : (Module.End K V)ˣ).1) := by
    rw [← z_nat]; exact ly'.trans (by rw [pz_pow]; rfl)
  have L := lower (e := M.g.e 1) (k := (M.g.k 1 : Module.End K V)) (l := ((M.g.k 1)⁻¹ : (Module.End K V)ˣ).1) hq hr (qInt_two q) (qInt_three q)
    (hu G 1) (hu G 2) ey ex kx' lx ky' ly h12' h2' h3'
  obtain ⟨ea, eb, ec, la, lb, lc⟩ := L
  have Ty : TR (M.T G 1) (M.g.f 1) (-(((M.g.k 1)⁻¹ : (Module.End K V)ˣ).1 * M.g.e 1)) := LinearMap.ext fun v => (M.sl G 1).T_F (G.i 1) v
  have Tx : TR (M.T G 1) (M.g.f 0) (ac M (x1222' q)) := by
    have h := T_adF G M (i := 1) (j := 0) (by decide) (a := 3) rfl
    have e4 : ((q ^ cartan.d 1 : Kˣ) : K) = q := by rw [d1]
    have hi : qInt q 3 * qInt q 2 * Ring.inverse (qFac (q ^ cartan.d 1) 3) = 1 := by
      have e : qInt q 3 * qInt q 2 = qFac (q ^ cartan.d 1) 3 := by rw [d1]; simp [qFac]
      rw [e]; refine Ring.mul_inverse_cancel _ ?_
      rw [← e]; exact (hu G 2).mul (hu G 1)
    have e : ∀ k, (M.sl G 1).adF 3 (M.g.f 0) (k + 1) = M.g.f 1 * (M.sl G 1).adF 3 (M.g.f 0) k
        - pz (q ^ cartan.d 1) (2 * k - (3 : ℕ)) • ((M.sl G 1).adF 3 (M.g.f 0) k * M.g.f 1) := fun k => rfl
    have e1 := e 0
    have e2 := e 1
    have e3 := e 2
    rw [show pz (q ^ cartan.d 1) (2 * (0 : ℕ) - (3 : ℕ)) = ((q⁻¹ : Kˣ) : K) ^ 3 by rw [← z_neg, d1]; rfl] at e1
    rw [show pz (q ^ cartan.d 1) (2 * (1 : ℕ) - (3 : ℕ)) = ((q⁻¹ : Kˣ) : K) by rw [d1]; exact (z_neg 1).trans (pow_one _)] at e2
    rw [show pz (q ^ cartan.d 1) (2 * (2 : ℕ) - (3 : ℕ)) = (q : K) by rw [d1]; exact (z_nat 1).trans (pow_one _)] at e3
    rw [← adj_three hq hi e1 e2 e3 h12' h2' h3']
    rwa [e4] at h
  obtain ⟨t1, t2, t3, t4⟩ := images hq (hu G 1) (hu G 2) (Units.inv_mul _) ea eb ec lx la lb lc h2 h3 h12 h4 h4' Ty Tx
  rw [ac_x1]; exact ⟨Tx, t1, t2, t3, t4⟩

/-- The images of the root vectors under `T₁`. -/
theorem T0 : TR (M.T G 0) (ac M (x2 q)) (ac M (x12 q)) ∧ TR (M.T G 0) (ac M (x12' q)) (ac M (x2 q)) ∧
    TR (M.T G 0) (ac M (x122' q)) (ac M (x122 q)) ∧ TR (M.T G 0) (ac M (x1222' q)) (ac M (x11222 q)) ∧
    TR (M.T G 0) (ac M (x11222' q)) (ac M (x1222 q)) := by
  obtain ⟨h12, h12', h2, h2', h3, h3', h4, h4'⟩ := defs M G
  have hq := qp1 q
  have hr : rr cartan q 0 * ((q : K) ^ 3 - ((q⁻¹ : Kˣ) : K) ^ 3) = 1 := by
    have := Ring.inverse_mul_cancel _ (G.i (C := cartan) 0).sub
    rw [d0] at this; rw [rr, d0]; simpa using this
  have ex := M.rel.ef 0 0
  have ey := M.rel.ef 0 1
  rw [if_pos rfl, sub_eq_iff_eq_add'] at ex
  rw [if_neg (by decide), sub_eq_zero] at ey
  have Tx : TR (M.T G 0) (M.g.f 0) (-(((M.g.k 0)⁻¹ : (Module.End K V)ˣ).1 * M.g.e 0)) := LinearMap.ext fun v => (M.sl G 0).T_F (G.i 0) v
  have ky : (M.g.k 0 : Module.End K V) * M.g.f 1 = (q : K) ^ 3 • (M.g.f 1 * (M.g.k 0 : Module.End K V)) := by
    rw [M.rel.kf 0 1, ← z_nat]; rfl
  have ly : ((M.g.k 0)⁻¹ : (Module.End K V)ˣ).1 * M.g.f 1 = ((q⁻¹ : Kˣ) : K) ^ 3 • (M.g.f 1 * ((M.g.k 0)⁻¹ : (Module.End K V)ˣ).1) := by
    refine ((M.sl G 0).adE_l (c := 1) (X := M.g.f 1) (by rw [pz_pow]; exact M.rel.kf 0 1)).trans ?_
    rw [pz_pow, ← z_neg]; rfl
  have lx : ((M.g.k 0)⁻¹ : (Module.End K V)ˣ).1 * M.g.f 0 = (q : K) ^ 6 • (M.g.f 0 * ((M.g.k 0)⁻¹ : (Module.End K V)ˣ).1) := by
    refine ((M.sl G 0).adE_l (c := -2) (X := M.g.f 0) (by rw [pz_pow]; exact M.rel.kf 0 0)).trans ?_
    rw [pz_pow, ← z_nat]; rfl
  have Ty : TR (M.T G 0) (M.g.f 1) (ac M (x12 q)) := by
    have h := T_adF G M (i := 0) (j := 1) (by decide) (a := 1) rfl
    convert h using 1
    have h1 : Ring.inverse (qFac (q ^ cartan.d 0) 1) = 1 := by simp [qFac]
    have h2 : (M.sl G 0).adF 1 (M.g.f 1) 1 = M.g.f 0 * M.g.f 1 - pz (q ^ cartan.d 0) (-1) • (M.g.f 1 * M.g.f 0) := by
      simp only [IntSl2.adF, IntSl2.adE]; rfl
    have h3 : (q : K) ^ 3 * pz (q ^ cartan.d 0) (-1) = 1 := by
      rw [pz_pow, ← z_nat, ← pz_add]; exact pz_zero q
    have h4 : ((q ^ cartan.d 0 : Kˣ) : K) = (q : K) ^ 3 := by rw [d0, Units.val_pow_eq_pow_val]
    rw [h1, h2, h4, h12]; linear_combination (norm := module) (-1 : K) • (h3 • (M.g.f 1 * M.g.f 0))
  obtain ⟨t1, t2, t3, t4⟩ := images' (k := (M.g.k 0 : Module.End K V)) hq hr (hu G 1) (hu G 2) (Units.inv_mul _) ex ey ky ly lx h12' h12 h2' h2 h3' h3 h4 h4' Tx Ty
  rw [ac_x2]; exact ⟨Ty, t1, t2, t3, t4⟩

/-- **The braid relation of length six.** -/
theorem T_six : M.TT G [0, 1, 0, 1, 0, 1] = M.TT G [1, 0, 1, 0, 1, 0] := by
  obtain ⟨a1, a2, a3, a4, a5⟩ := T1 M G
  obtain ⟨b1, b2, b3, b4, b5⟩ := T0 M G
  set S := M.TT G [0, 1, 0, 1, 0] with hS
  have hf : S * M.g.f 1 = M.g.f 1 * S := by
    have h : TR S (ac M (x2 q)) (ac M (x2 q)) := by
      have := (((b1.comp a2).comp b3).comp a3).comp b2
      rw [hS]; simpa only [IntMod.TT, mul_one, mul_assoc] using this
    rwa [ac_x2] at h
  have hk : S * (M.g.k 1 : Module.End K V) = M.g.k 1 * S := by
    have h : ∀ v, S ((M.KM (Weyl.e 1) : Module.End K V) v) = (M.KM (Weyl.e 1) : Module.End K V) (S v) := fun v => by
      have e : Weyl.s cartan 0 (Weyl.s cartan 1 (Weyl.s cartan 0 (Weyl.s cartan 1 (Weyl.s cartan 0 (Weyl.e 1))))) = Weyl.e 1 := by decide
      rw [hS]; simp only [IntMod.TT, mul_one, Module.End.mul_apply, M.T_KM G]; rw [e]
    rw [IntMod.KM, Kt_e] at h; exact LinearMap.ext h
  have hl : S * ((M.g.k 1)⁻¹ : (Module.End K V)ˣ).1 = ((M.g.k 1)⁻¹ : (Module.End K V)ˣ).1 * S :=
    ((show Commute S (M.g.k 1 : Module.End K V) from hk).units_inv_right).eq
  have hef := M.rel.ef 1 1
  rw [if_pos rfl] at hef
  have he : S * M.g.e 1 = M.g.e 1 * S := by
    rw [← sub_eq_zero]
    refine (M.sl G 1).comm_zero (G.i 1) (b := 2) (by omega) ?_ ?_
    · change M.g.f 1 * (S * M.g.e 1 - M.g.e 1 * S) = (S * M.g.e 1 - M.g.e 1 * S) * M.g.f 1
      have h1 : S * (M.g.e 1 * M.g.f 1 - M.g.f 1 * M.g.e 1) = (M.g.e 1 * M.g.f 1 - M.g.f 1 * M.g.e 1) * S := by
        rw [hef, mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, hk, hl]
      simp only [mul_sub, sub_mul, ← mul_assoc] at h1 ⊢
      rw [← hf, mul_assoc (M.g.e 1) S, hf, ← mul_assoc, ← sub_eq_zero]
      rw [← sub_eq_zero] at h1
      rw [← neg_eq_zero, ← h1, hf]; abel
    · have h2 := M.k_e 1 1
      rw [cartan.diag] at h2
      change (M.g.k 1 : Module.End K V) * (S * M.g.e 1 - M.g.e 1 * S) = _ • ((S * M.g.e 1 - M.g.e 1 * S) * (M.g.k 1 : Module.End K V))
      rw [mul_sub, sub_mul, ← mul_assoc, ← hk, mul_assoc S, h2, ← mul_assoc, h2, mul_smul_comm, smul_mul_assoc, ← smul_sub,
        mul_assoc (M.g.e 1), ← hk, mul_assoc, mul_assoc]
  have h : S * M.T G 1 = M.T G 1 * S := LinearMap.ext fun x => (M.sl G 1).T_natural (G.i 1) (M.sl G 1) S (LinearMap.congr_fun he) (LinearMap.congr_fun hf)
    (LinearMap.congr_fun hk) x
  have h3 : M.TT G [0, 1, 0, 1, 0, 1] = S * M.T G 1 := by rw [hS]; simp only [IntMod.TT, mul_one, mul_assoc]
  rw [h3, h]; rfl

end Mod

end MathlibExt.QuantumCoordinate.G2
