import BraidKnotOctonion.HeckeSemisimpleCriterion
import BraidKnotOctonion.HeckeSeparable

/-!
# The splitting of `H_n(q)` when `[2]_Q, …, [n]_Q` are invertible, with no condition on `Q - 1`

`R` is a commutative ring, `q` a unit, `Q = q²`, and `H = H_{m+1}(q)`.  For an integer `x` let `[x]_Q`
be the element with `(Q - 1) [x]_Q = Q^x - 1` defined without division (`qz`).  If `[k]_Q` is a unit
for `1 ≤ k ≤ m + 1`, then

  `H ≅ ∏_{λ ⊢ m+1} End_R(V_λ)`     (`splitting`),

`V_λ` free on the standard tableaux of shape `λ`.  Here `Q - 1` may be zero, a unit, or neither: at
`Q = 1` this is Young's seminormal form of `R[S_{m+1}]` with `(m+1)!` invertible.  With the necessity
in `HeckeSemisimpleCriterion` it gives the semisimplicity criterion with no side condition
(`isSemisimpleRing_hecke_iff_uniform`).

## Method

`HeckeSemisimpleCriterion` divides by `Q^x - 1`.  The diagonal entry
`a_x = (q - q⁻¹) Q^x / (Q^x - 1)` is `q⁻¹ Q^x / [x]_Q`, which needs only `[x]_Q`.  The Jucys–Murphy
elements `L_k` do not separate tableaux at `Q = 1`, so the elements `L̃_k` with
`L_k = 1 + (q - q⁻¹) L̃_k` are used: `L̃_k` acts on `v_T` by `q [c]_Q`, `c` the content
(`rep_jm`), and `[c]_Q - [c']_Q = Q^{c'} [c - c']_Q`.

Base ring: `[CommRing R]`, operators in `Module.End`, no division.

-- Ref: [hoefsmit1974] §2.3
-- Ref: [dipper-james1987] (the criterion over a field)
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.UniformSplitting

open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral QOU.Mathlib QOU.SchurWeyl.SemisimpleCriterion
  QOU.SchurWeyl.HeckeSeparable

universe u

/-! ## The integers `[x]_Q` -/

section QZ

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- `[x]_Q` for `x : ℤ`, `Q = q²`: `1 + Q + ⋯ + Q^{x-1}` for `x ≥ 0`, and `-Q^x [-x]_Q` for `x < 0`. -/
def qz (x : ℤ) : R :=
  if 0 ≤ x then ∑ i ∈ Finset.range x.toNat, ((q : R) ^ 2) ^ i
  else -(qpow2 q x * ∑ i ∈ Finset.range (-x).toNat, ((q : R) ^ 2) ^ i)

theorem qz_natCast (k : ℕ) : qz q (k : ℤ) = ∑ i ∈ Finset.range k, ((q : R) ^ 2) ^ i := by
  simp [qz]

@[simp] theorem qz_zero : qz q 0 = 0 := by simp [qz]

theorem qpow2_natCast (k : ℕ) : qpow2 q (k : ℤ) = ((q : R) ^ 2) ^ k := by
  rw [← pow_mul, qpow2]; exact_mod_cast rfl

theorem qpow2_zero : qpow2 q 0 = 1 := by simp [qpow2]

theorem qz_add_one (x : ℤ) : qz q (x + 1) = qz q x + qpow2 q x := by
  obtain ⟨k, rfl | rfl⟩ := Int.eq_nat_or_neg x
  · rw [show (k : ℤ) + 1 = ((k + 1 : ℕ) : ℤ) by push_cast; ring, qz_natCast, qz_natCast,
      Finset.sum_range_succ, qpow2_natCast]
  · rcases k with _ | k
    · simp [qz, qpow2]
    · have h1 : (-((k + 1 : ℕ) : ℤ)) + 1 = -(k : ℤ) := by push_cast; ring
      have h2 : qz q (-((k + 1 : ℕ) : ℤ))
          = -(qpow2 q (-((k + 1 : ℕ) : ℤ)) * ∑ i ∈ Finset.range (k + 1), ((q : R) ^ 2) ^ i) := by
        rw [qz, if_neg (by push_cast; omega), neg_neg, Int.toNat_natCast]
      have h3 : qz q (-(k : ℤ))
          = -(qpow2 q (-(k : ℤ)) * ∑ i ∈ Finset.range k, ((q : R) ^ 2) ^ i) := by
        rcases k with _ | k
        · simp [qz]
        · rw [qz, if_neg (by push_cast; omega), neg_neg, Int.toNat_natCast]
      have h4 : qpow2 q (-(k : ℤ)) = qpow2 q (-((k + 1 : ℕ) : ℤ)) * (q : R) ^ 2 := by
        rw [← h1, qpow2_add, qpow2_one, sq]
      rw [h1, h2, h3, h4, Finset.sum_range_succ', mul_add, Finset.mul_sum, Finset.mul_sum]
      have : ∀ i ∈ Finset.range k, qpow2 q (-((k + 1 : ℕ) : ℤ)) * (q : R) ^ 2 * ((q : R) ^ 2) ^ i
          = qpow2 q (-((k + 1 : ℕ) : ℤ)) * ((q : R) ^ 2) ^ (i + 1) := fun i _ => by ring
      rw [Finset.sum_congr rfl this]
      ring

theorem qz_add (x y : ℤ) : qz q (x + y) = qz q x + qpow2 q x * qz q y := by
  induction y using Int.induction_on with
  | zero => simp
  | succ y ih =>
    rw [← add_assoc, qz_add_one, ih, qz_add_one, qpow2_add]; ring
  | pred y ih =>
    have h1 := qz_add_one q (x + (-(y : ℤ) - 1))
    have h2 := qz_add_one q (-(y : ℤ) - 1)
    rw [show x + (-(y : ℤ) - 1) + 1 = x + -(y : ℤ) by ring, ih, qpow2_add] at h1
    rw [sub_add_cancel] at h2
    rw [h2] at h1
    linear_combination -h1

@[simp] theorem qz_one : qz q 1 = 1 := by simpa [qpow2] using qz_add_one q 0

theorem sq_sub_one_mul_qz (x : ℤ) : ((q : R) ^ 2 - 1) * qz q x = qpow2 q x - 1 := by
  have h1 := qz_add q x 1
  have h2 := qz_add q 1 x
  rw [add_comm 1 x, h1, qz_one, qpow2_one] at h2
  linear_combination -h2

theorem qz_neg (x : ℤ) : qz q (-x) = -(qpow2 q (-x) * qz q x) := by
  have h := qz_add q (-x) x
  rw [neg_add_cancel, qz_zero] at h
  linear_combination -h

/-- `[c]_Q - [c']_Q = Q^{c'} [c - c']_Q`. -/
theorem qz_sub (x y : ℤ) : qz q x - qz q y = qpow2 q y * qz q (x - y) := by
  have h := qz_add q y (x - y)
  rw [add_sub_cancel] at h
  rw [h]; ring

theorem isUnit_qpow2 (x : ℤ) : IsUnit (qpow2 q x : R) := Units.isUnit _

/-- `[k]_Q` is a unit for `1 ≤ k ≤ n`. -/
def QIntUnits (n : ℕ) : Prop :=
  ∀ k : ℕ, 1 ≤ k → k ≤ n → IsUnit (∑ i ∈ Finset.range k, ((q : R) ^ 2) ^ i)

variable {q}

theorem QIntUnits.isUnit {n : ℕ} (h : QIntUnits q n) {x : ℤ} (hx : x ≠ 0) (hb : x.natAbs ≤ n) :
    IsUnit (qz q x) := by
  have hk : IsUnit (qz q (x.natAbs : ℤ)) := by rw [qz_natCast]; exact h _ (by omega) hb
  rcases Int.natAbs_eq x with e | e
  · rwa [← e] at hk
  · rw [e, qz_neg]; exact ((isUnit_qpow2 q _).mul hk).neg

end QZ

/-! ## The scalars `a_x = q⁻¹ Q^x / [x]_Q` -/

section Scalars

variable {R : Type*} [CommRing R] (q : Rˣ) (d : ℤ → R)

/-- The diagonal entry `a_x = q⁻¹ Q^x / [x]_Q`. -/
def aU (x : ℤ) : R := ((q⁻¹ : Rˣ) : R) * qpow2 q x * d x

/-- The coupling `c_x = q⁻¹ + a_x`, set to `0` at `x = 1`. -/
def cU (x : ℤ) : R := if x = 1 then 0 else ((q⁻¹ : Rˣ) : R) + aU q d x

/-- The scalars of the seminormal form, needing only that `[x]_Q` is invertible. -/
def scalars : SeminormalScalars R where
  q := q
  qi := ((q⁻¹ : Rˣ) : R)
  a := aU q d
  c := cU q d
  e := qpow2 q

variable {q d}

theorem inv_mul_q : ((q⁻¹ : Rˣ) : R) * q = 1 := by
  rw [← Units.val_mul, inv_mul_cancel, Units.val_one]

theorem aU_mul {x : ℤ} (h : qz q x * d x = 1) :
    aU q d x * qz q x = ((q⁻¹ : Rˣ) : R) * qpow2 q x := by
  unfold aU; linear_combination ((q⁻¹ : Rˣ) : R) * qpow2 q x * h

theorem aU_add_neg {x : ℤ} (h1 : qz q x * d x = 1) (h2 : qz q (-x) * d (-x) = 1) :
    aU q d x + aU q d (-x) = (q : R) - ((q⁻¹ : Rˣ) : R) := by
  have e1 := aU_mul h1
  have e2 := aU_mul h2
  rw [qz_neg] at e2
  have e3 := qpow2_neg_mul q x
  have e4 := sq_sub_one_mul_qz q x
  have hq := inv_mul_q (q := q)
  have key : qz q x * (aU q d x + aU q d (-x) - ((q : R) - ((q⁻¹ : Rˣ) : R))) = 0 := by
    linear_combination e1 - qpow2 q x * e2 - ((q⁻¹ : Rˣ) : R) * e4
      - (aU q d (-x) * qz q x + ((q⁻¹ : Rˣ) : R)) * e3 + (q : R) * qz q x * hq
  linear_combination d x * key - (aU q d x + aU q d (-x) - ((q : R) - ((q⁻¹ : Rˣ) : R))) * h1

theorem aU_one (h1 : qz q 1 * d 1 = 1) : aU q d 1 = q := by
  rw [qz_one, one_mul] at h1
  rw [aU, h1, qpow2_one]
  linear_combination (q : R) * inv_mul_q (q := q)

theorem aU_neg_one (h1 : qz q 1 * d 1 = 1) (h2 : qz q (-1) * d (-1) = 1) :
    aU q d (-1) = -((q⁻¹ : Rˣ) : R) := by
  have := aU_add_neg h1 h2
  rw [aU_one h1] at this
  linear_combination this

theorem aU_yb {x y : ℤ} (h1 : qz q x * d x = 1) (h2 : qz q y * d y = 1)
    (h3 : qz q (x + y) * d (x + y) = 1) :
    aU q d x * aU q d y
      = aU q d (x + y) * (aU q d x + aU q d y - ((q : R) - ((q⁻¹ : Rˣ) : R))) := by
  have e4 := sq_sub_one_mul_qz q y
  have hq := inv_mul_q (q := q)
  rw [qz_add] at h3
  have hh : (q : R) - ((q⁻¹ : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) * ((q : R) ^ 2 - 1) := by
    linear_combination -(q : R) * hq
  rw [hh]
  unfold aU
  rw [qpow2_add]
  generalize ((q⁻¹ : Rˣ) : R) = r at *
  generalize d (x + y) = w at *
  generalize d x = u at *
  generalize d y = v at *
  generalize qz q x = s at *
  generalize qz q y = t at *
  generalize qpow2 q x = P at *
  generalize qpow2 q y = P' at *
  generalize (q : R) ^ 2 - 1 = c at *
  -- `(s + P t) u v = P u + P' v - c`, by `s u = t v = 1` and `P' - c t = 1`
  have key : (s + P * t) * (u * v) = P * u + P' * v - c := by
    linear_combination (v * P' - t * v * c) * h1 + (P * u - c) * h2 + v * s * u * e4
  linear_combination -(r ^ 2 * P * P' * u * v) * h3 + r ^ 2 * P * P' * w * key

theorem aU_e {x y : ℤ} (h : qz q (y - x) * d (y - x) = 1) :
    aU q d (y - x) * (qpow2 q y - qpow2 q x)
      = ((q : R) - ((q⁻¹ : Rˣ) : R)) * qpow2 q y := by
  have e1 := aU_mul h
  have e4 := sq_sub_one_mul_qz q (y - x)
  have hq := inv_mul_q (q := q)
  have eS : qpow2 q x * qpow2 q (y - x) = qpow2 q y := by rw [← qpow2_add]; congr 1; ring
  linear_combination qpow2 q x * ((q : R) ^ 2 - 1) * e1 - aU q d (y - x) * qpow2 q x * e4
    + (((q⁻¹ : Rˣ) : R) * ((q : R) ^ 2 - 1) - aU q d (y - x)) * eS + (q : R) * qpow2 q y * hq

/-- **The scalars satisfy the seminormal identities up to `N`** as soon as `[x]_Q` is invertible for
`0 < |x| ≤ N`. -/
theorem scalars_bounded {N : ℕ} (hN : 1 ≤ N)
    (hd : ∀ x : ℤ, x ≠ 0 → x.natAbs ≤ N → qz q x * d x = 1) : (scalars q d).Bounded N where
  q_mul_qi := by
    show (q : R) * ((q⁻¹ : Rˣ) : R) = 1
    rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  a_add_neg x hx hb := aU_add_neg (hd x hx hb) (hd (-x) (by omega) (by omega))
  c_one := by simp [scalars, cU]
  c_neg_one := by
    show cU q d (-1) = 0
    unfold cU
    rw [if_neg (by norm_num), aU_neg_one (hd 1 one_ne_zero (by omega)) (hd (-1) (by omega) (by omega))]
    ring
  c_mul x hx hb := by
    show cU q d x * cU q d (-x) = aU q d x * aU q d (-x) + 1
    have hsum := aU_add_neg (hd x hx hb) (hd (-x) (by omega) (by omega))
    have hq := inv_mul_q (q := q)
    have o1 := aU_one (hd 1 one_ne_zero (by omega))
    have o2 := aU_neg_one (hd 1 one_ne_zero (by omega)) (hd (-1) (by omega) (by omega))
    by_cases h1 : x = 1
    · subst h1
      simp only [cU, if_true, zero_mul, o1, o2]
      linear_combination hq
    by_cases h2 : x = -1
    · subst h2
      simp only [cU, neg_neg, if_true, mul_zero, o1, o2]
      linear_combination hq
    have h2' : -x ≠ 1 := by omega
    simp only [cU, if_neg h1, if_neg h2']
    linear_combination ((q⁻¹ : Rˣ) : R) * hsum + hq
  yb x y hx hy hxy bx by' bxy := aU_yb (hd x hx bx) (hd y hy by') (hd (x + y) hxy bxy)
  e_zero := qpow2_zero q
  a_e x y hxy hb := aU_e (hd (y - x) (by omega) hb)

end Scalars

/-! ## The seminormal representations and the elements `L̃_k` -/

section Splitting

variable {R : Type*} [CommRing R] {q : Rˣ} {m : ℕ}

/-- The scalars with `Ring.inverse` for the inverse of `[x]_Q`. -/
noncomputable abbrev scal (q : Rˣ) : SeminormalScalars R :=
  scalars q fun x => Ring.inverse (qz q x)

theorem QIntUnits.bounded (h : QIntUnits q (m + 1)) : (scal q).Bounded (m + 1) :=
  scalars_bounded (Nat.le_add_left 1 m) fun _ hx hb => Ring.mul_inverse_cancel _ (h.isUnit hx hb)

/-- The seminormal representation of shape `μ`. -/
noncomputable def rep (h : QIntUnits q (m + 1)) (μ : YoungDiagram) :
    Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m →ₐ[R] Module.End R (SeminormalGeneral.SYT μ (m + 1) → R) :=
  seminormalRepOfBounded μ m h.bounded (Nat.le_succ m)

theorem rep_σ (h : QIntUnits q (m + 1)) (μ : YoungDiagram) (i : Fin m) :
    rep h μ (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m i) = genLin (scal q) μ m i :=
  seminormalRepOfBounded_σ μ m h.bounded (Nat.le_succ m) i

/-- `σ_{ij} W_i σ_{ij} + σ_{ij} = W_j` for the weight `W_k v_T = q [c_T(k)]_Q v_T`, `j = i + 1`. -/
theorem gen_qz_gen {μ : YoungDiagram} {n N : ℕ} (hN : 1 ≤ N) (hn : n ≤ N + 1) {d : ℤ → R}
    (hd : ∀ x : ℤ, x ≠ 0 → x.natAbs ≤ N → qz q x * d x = 1) {i j : Fin n}
    (hij : (j : ℕ) = i + 1) (f : SeminormalGeneral.SYT μ n → R) (T : SeminormalGeneral.SYT μ n) :
    gen μ (scalars q d) i j
        (fun S => (q : R) * qz q (cont (S.1 i).1) * gen μ (scalars q d) i j f S) T
      + gen μ (scalars q d) i j f T
      = (q : R) * qz q (cont (T.1 j).1) * f T := by
  have L := scalars_bounded (q := q) (d := d) hN hd
  set D := scalars q d
  have hp : (fun S : SeminormalGeneral.SYT μ n =>
        (q : R) * qz q (cont (S.1 i).1) * gen μ D i j (pull (extend f)) S)
      = pull (fun p => (q : R) * qz q (cont (p i).1) * bigGen D i j (extend f) p) := by
    rw [gen_pull D L hij]; rfl
  rw [← pull_extend f, hp, gen_pull D L hij, gen_pull D L hij]
  simp only [pull]
  generalize extend f = F
  have h0 := T.2.rho_ne_zero hij
  have hb := T.2.natAbs_rho_le hn i j
  generalize T.1 = p at *
  have hr : rho (p ∘ Equiv.swap i j) i j = -rho p i j := by
    rw [rho_comp, Equiv.swap_apply_left, Equiv.swap_apply_right]; unfold rho; ring
  simp only [bigGen_apply, hr, neg_neg, comp_swap_swap, Function.comp_apply,
    Equiv.swap_apply_left]
  have hA : D.a (rho p i j) + D.a (-rho p i j) = (q : R) - ((q⁻¹ : Rˣ) : R) := L.a_add_neg _ h0 hb
  have hC := L.c_mul _ h0 hb
  have hrr : cont (p i).1 + rho p i j = cont (p j).1 := by unfold rho; ring
  have hq := inv_mul_q (q := q)
  -- `a_ρ (w_j - w_i) = 1 + (q - q⁻¹) w_j`
  have hE : D.a (rho p i j) * ((q : R) * qz q (cont (p j).1) - (q : R) * qz q (cont (p i).1))
      = 1 + ((q : R) - ((q⁻¹ : Rˣ) : R)) * ((q : R) * qz q (cont (p j).1)) := by
    have e1 : D.a (rho p i j) * qz q (rho p i j) = ((q⁻¹ : Rˣ) : R) * qpow2 q (rho p i j) :=
      aU_mul (hd _ h0 hb)
    have e2 := qz_add q (cont (p i).1) (rho p i j)
    have e3 := qpow2_add q (cont (p i).1) (rho p i j)
    have e4 := sq_sub_one_mul_qz q (cont (p j).1)
    rw [hrr] at e2 e3
    linear_combination D.a (rho p i j) * (q : R) * e2 + (q : R) * qpow2 q (cont (p i).1) * e1
      - e3 - e4 + (qpow2 q (cont (p i).1) * qpow2 q (rho p i j) + qz q (cont (p j).1)) * hq
  linear_combination
    (F p * D.a (rho p i j) + D.c (-rho p i j) * F (p ∘ Equiv.swap i j))
        * ((q : R) * qz q (cont (p j).1)) * hA
    - (F p * D.a (rho p i j) + D.c (-rho p i j) * F (p ∘ Equiv.swap i j)) * hE
    + F p * ((q : R) * qz q (cont (p j).1)) * hC

/-- **`L̃_k` acts diagonally**, by `q [c]_Q` with `c` the content. -/
theorem rep_jm (h : QIntUnits q (m + 1)) (μ : YoungDiagram) :
    ∀ (k : ℕ) (hk : k < m + 1) (f : SeminormalGeneral.SYT μ (m + 1) → R)
      (T : SeminormalGeneral.SYT μ (m + 1)),
      rep h μ (jm (q : R) ((q⁻¹ : Rˣ) : R) m k) f T = (q : R) * qz q (cont (T.1 ⟨k, hk⟩).1) * f T
  | 0, hk, f, T => by
      rw [jm, map_zero, T.2.cont_zero _ rfl]
      simp
  | k + 1, hk, f, T => by
      have hkm : k < m := by omega
      have ih : ∀ g : SeminormalGeneral.SYT μ (m + 1) → R,
          rep h μ (jm (q : R) ((q⁻¹ : Rˣ) : R) m k) g
            = fun S => (q : R) * qz q (cont (S.1 ⟨k, by omega⟩).1) * g S :=
        fun g => funext fun S => rep_jm h μ k (by omega) g S
      have e : jm (q : R) ((q⁻¹ : Rˣ) : R) m (k + 1)
          = Hecke.σ R _ _ m ⟨k, hkm⟩
            + Hecke.σ R _ _ m ⟨k, hkm⟩ * jm (q : R) ((q⁻¹ : Rˣ) : R) m k * Hecke.σ R _ _ m ⟨k, hkm⟩ := by
        rw [jm, dif_pos hkm]
      rw [e, map_add, map_mul, map_mul, rep_σ, LinearMap.add_apply, Module.End.mul_apply,
        Module.End.mul_apply, ih, Pi.add_apply, add_comm]
      exact gen_qz_gen (Nat.le_add_left 1 m) (Nat.le_succ _)
        (fun x hx hb => Ring.mul_inverse_cancel _ (h.isUnit hx hb))
        (i := (⟨k, hkm⟩ : Fin m).castSucc) (j := (⟨k, hkm⟩ : Fin m).succ) (by simp) f T

/-- The product of the seminormal representations. -/
noncomputable def repAll (h : QIntUnits q (m + 1)) :
    Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m →ₐ[R] Blocks R m :=
  Pi.algHom _ _ fun lam => rep h (partitionShape lam)

theorem repAll_apply (h : QIntUnits q (m + 1)) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m)
    (lam : Nat.Partition (m + 1)) : repAll h x lam = rep h (partitionShape lam) x := rfl

/-- The functions by which elements of `H` acting diagonally on all tableaux act. -/
def diagAlg (h : QIntUnits q (m + 1)) :
    Subalgebra R ((Σ lam : Nat.Partition (m + 1),
      SeminormalGeneral.SYT (partitionShape lam) (m + 1)) → R) where
  carrier := {d | ∃ x, ∀ lam f T, repAll h x lam f T = d ⟨lam, T⟩ * f T}
  mul_mem' := by
    rintro d e ⟨x, hx⟩ ⟨y, hy⟩
    refine ⟨x * y, fun lam f T => ?_⟩
    rw [map_mul, Pi.mul_apply, Module.End.mul_apply, hx, hy, Pi.mul_apply, mul_assoc]
  add_mem' := by
    rintro d e ⟨x, hx⟩ ⟨y, hy⟩
    refine ⟨x + y, fun lam f T => ?_⟩
    rw [map_add, Pi.add_apply, LinearMap.add_apply, Pi.add_apply, hx, hy, Pi.add_apply, add_mul]
  algebraMap_mem' := fun r => ⟨algebraMap R _ r, fun lam f T => by
    rw [AlgHom.commutes, Pi.algebraMap_apply, Module.algebraMap_end_apply, Pi.smul_apply]
    simp⟩

/-- Two standard tableaux, of any shapes of size `m + 1`, are told apart by an entry `k` whose
contents differ by a unit `[c]_Q - [c']_Q`. -/
theorem exists_isUnit_qz_sub (h : QIntUnits q (m + 1))
    {U V : Σ lam : Nat.Partition (m + 1), SeminormalGeneral.SYT (partitionShape lam) (m + 1)}
    (hUV : U ≠ V) :
    ∃ k, IsUnit (qz q (cont (U.2.1 k).1) - qz q (cont (V.2.1 k).1)) := by
  obtain ⟨k, hk0, hkn⟩ := exists_cont_ne U.2.2 V.2.2 (exists_cell_ne partitionShape_injective hUV)
  refine ⟨k, ?_⟩
  rw [qz_sub]
  exact (isUnit_qpow2 q _).mul (h.isUnit hk0 hkn)

/-- **The projection to each `v_T` is in the image of `H`.** -/
theorem single_elem_self_mem (h : QIntUnits q (m + 1)) (lam : Nat.Partition (m + 1))
    (T : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) :
    (Pi.single lam (elem T T) : Blocks R m) ∈ (repAll h).range := by
  have hmem := single_mem_of_separating (diagAlg h) (fun U V hUV => ?_) ⟨lam, T⟩
  · obtain ⟨x, hx⟩ := hmem
    refine ⟨x, funext fun nu => LinearMap.ext fun f => funext fun S => ?_⟩
    refine (hx nu f S).trans ?_
    by_cases hn : nu = lam
    · subst hn
      rw [Pi.single_eq_same, elem_apply]
      by_cases hS : S = T
      · subst hS; simp
      · rw [Pi.single_eq_of_ne hS, Pi.single_eq_of_ne (fun he => hS (by simpa using he)), zero_mul]
    · rw [Pi.single_eq_of_ne hn, Pi.single_eq_of_ne (fun he => hn (congrArg Sigma.fst he)), zero_mul]
      rfl
  · obtain ⟨k, hk⟩ := exists_isUnit_qz_sub h hUV
    refine ⟨fun W => (q : R) * qz q (cont (W.2.1 k).1),
      ⟨jm _ _ m k, fun lam f T => rep_jm h _ k k.isLt f T⟩, ?_⟩
    show IsUnit ((q : R) * qz q (cont (U.2.1 k).1) - (q : R) * qz q (cont (V.2.1 k).1))
    rw [← mul_sub]
    exact q.isUnit.mul hk

/-- The coupling `c_x = q⁻¹ [x + 1]_Q / [x]_Q` is a unit for `x ≠ ±1` in the range. -/
theorem isUnit_coupling (h : QIntUnits q (m + 1)) {x : ℤ} (hx0 : x ≠ 0) (hx1 : x ≠ 1)
    (hx2 : x ≠ -1) (hb : x.natAbs ≤ m) : IsUnit ((scal q).c x) := by
  have hu := h.isUnit hx0 (by omega)
  have hv := h.isUnit (x := x + 1) (by omega) (by omega)
  have key : (scal q).c x * qz q x = ((q⁻¹ : Rˣ) : R) * qz q (x + 1) := by
    show cU q (fun x => Ring.inverse (qz q x)) x * qz q x = _
    have ha := aU_mul (d := fun x => Ring.inverse (qz q x)) (Ring.mul_inverse_cancel _ hu)
    rw [cU, if_neg hx1, add_mul, ha, qz_add_one]; ring
  exact isUnit_of_mul_isUnit_left (key ▸ (Units.isUnit _).mul hv)

/-- **Every elementary operator of every block is in the image of `H`.** -/
theorem single_elem_mem (h : QIntUnits q (m + 1)) (lam : Nat.Partition (m + 1))
    (T T' : QOU.Mathlib.StandardYoungTableau (partitionShape lam)) :
    (Pi.single lam (elem (SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam) T')
      (SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam) T)) : Blocks R m)
      ∈ (repAll h).range := by
  have hN := partitionShape_card_succ lam
  induction syt_swapStep_connected T T' with
  | refl => exact single_elem_self_mem h lam _
  | @tail b c _ hbc ih =>
    obtain ⟨k, hk, hkn, hadm, rfl⟩ := hbc
    obtain ⟨i, rfl⟩ : ∃ i : Fin m, k = (i : ℕ) + 1 := ⟨⟨k - 1, by omega⟩, by simp; omega⟩
    set B := SeminormalBridge.sytEquivFilling hN b with hB
    set C := SeminormalBridge.sytEquivFilling hN
      (TableauCells.swapTableau b ((i : ℕ) + 1) hk hkn hadm) with hC
    set t := SeminormalBridge.sytEquivFilling hN T
    have hCB : C.1 = B.1 ∘ Equiv.swap i.castSucc i.succ :=
      SeminormalBridge.sytEquivFilling_swapTableau hN b i hadm
    have hBC : C.1 ∘ Equiv.swap i.castSucc i.succ = B.1 := by rw [hCB, comp_swap_swap]
    have hij : ((i.succ : Fin (m + 1)) : ℕ) = (i.castSucc : Fin (m + 1)) + 1 := by simp
    have hstd : IsStd (partitionShape lam) (m + 1) (B.1 ∘ Equiv.swap i.castSucc i.succ) :=
      hCB ▸ C.2
    obtain ⟨-, -, hr1, hr2⟩ := SeminormalBridge.rho_ne_of_isStd_swap B.2 hij hstd
    have hne : C ≠ B := by
      intro he
      have h1 := congrFun hCB i.castSucc
      rw [he, Function.comp_apply, Equiv.swap_apply_left] at h1
      have := congrArg Fin.val (B.2.injective h1)
      omega
    have hrho : -rho C.1 i.castSucc i.succ = rho B.1 i.castSucc i.succ := by
      rw [hCB, rho_comp, Equiv.swap_apply_left, Equiv.swap_apply_right]; unfold rho; ring
    set M := repAll h (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m i) with hM
    have hentry : M lam (Pi.single B 1) C = (scal q).c (rho B.1 i.castSucc i.succ) := by
      rw [hM, repAll_apply, rep_σ, genLin_apply]
      have hs : IsStd (partitionShape lam) (m + 1) (C.1 ∘ Equiv.swap i.castSucc i.succ) :=
        hBC.symm ▸ B.2
      have hB' : (⟨_, hs⟩ : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) = B :=
        Subtype.ext hBC
      simp only [gen]
      rw [dif_pos hs, hB', Pi.single_eq_of_ne hne, Pi.single_eq_same, mul_zero, zero_add, mul_one,
        hrho]
    have hunit : IsUnit (M lam (Pi.single B 1) C) := by
      rw [hentry]
      exact isUnit_coupling h (B.2.rho_ne_zero hij) hr1 hr2 (B.2.natAbs_rho_le le_rfl _ _)
    have hstep : (Pi.single lam (elem C C) : Blocks R m) * M * Pi.single lam (elem B t)
        = M lam (Pi.single B 1) C • Pi.single lam (elem C t) := by
      funext nu
      by_cases hn : nu = lam
      · subst hn
        simp only [Pi.mul_apply, Pi.smul_apply, Pi.single_eq_same]
        exact elem_mul_mul_elem _ _ _ _
      · simp only [Pi.mul_apply, Pi.smul_apply, Pi.single_eq_of_ne hn, zero_mul, smul_zero]
    have hmem := mul_mem (mul_mem (single_elem_self_mem h lam C) ⟨_, hM.symm⟩) ih
    rw [hstep] at hmem
    have := Subalgebra.smul_mem _ hmem (Ring.inverse (M lam (Pi.single B 1) C))
    rwa [smul_smul, Ring.inverse_mul_cancel _ hunit, one_smul] at this

/-- **`H → ∏_λ End(V_λ)` is onto.** -/
theorem repAll_surjective (h : QIntUnits q (m + 1)) : Function.Surjective (repAll h) := by
  intro M
  have hM : M ∈ (repAll h).range := by
    rw [← Finset.univ_sum_single M]
    refine sum_mem fun lam _ => ?_
    have e : ∀ φ, (Pi.single lam φ : Blocks R m) = LinearMap.single R _ lam φ := fun _ => rfl
    rw [e, eq_sum_elem (M lam), map_sum]
    refine sum_mem fun c _ => ?_
    rw [map_sum]
    refine sum_mem fun t _ => ?_
    rw [map_smul]
    refine Subalgebra.smul_mem _ ?_ _
    have := single_elem_mem h lam
      ((SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam)).symm t)
      ((SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam)).symm c)
    rwa [Equiv.apply_symm_apply, Equiv.apply_symm_apply] at this
  obtain ⟨x, hx⟩ := hM
  exact ⟨x, hx⟩

theorem repAll_bijective (h : QIntUnits q (m + 1)) : Function.Bijective (repAll h) := by
  have hsurj := repAll_surjective h
  refine ⟨?_, hsurj⟩
  rcases subsingleton_or_nontrivial R with hR | hR
  · haveI := Module.subsingleton R (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m)
    exact fun x y _ => Subsingleton.elim x y
  set φ := Fintype.linearCombination R
    (HeckeCoset.cosetFam (K := R) (q := (q : R)) (qi := ((q⁻¹ : Rˣ) : R)) m) with hφ
  have hφs : Function.Surjective φ := by
    rw [← LinearMap.range_eq_top, hφ, Fintype.range_linearCombination,
      HeckeCoset.span_cosetFam_eq_top]
  have hrank : Module.finrank R (Blocks R m)
      = Module.finrank R (HeckeCoset.cosetIndex m → R) := by
    rw [SemisimpleCriterion.finrank_blocks, Module.finrank_fintype_fun_eq_card, HeckeCoset.card_cosetIndex]
  set e := LinearEquiv.ofFinrankEq _ _ hrank
  set g := e.toLinearMap ∘ₗ (repAll h).toLinearMap ∘ₗ φ with hg
  have hgs : Function.Surjective g := by
    rw [hg, LinearMap.coe_comp, LinearMap.coe_comp]
    exact e.surjective.comp (hsurj.comp hφs)
  have hgi := OrzechProperty.injective_of_surjective_endomorphism g hgs
  intro x y hxy
  obtain ⟨a, rfl⟩ := hφs x
  obtain ⟨b, rfl⟩ := hφs y
  have : g a = g b := by
    simp only [hg, LinearMap.coe_comp, Function.comp_apply, AlgHom.toLinearMap_apply, hxy]
  rw [hgi this]

/-- **The splitting `H_{m+1}(q) ≅ ∏_{λ ⊢ m+1} End_R(V_λ)`** by the seminormal representations, over
any commutative ring in which `[k]_Q` is invertible for `1 ≤ k ≤ m + 1`. -/
noncomputable def splitting (h : QIntUnits q (m + 1)) :
    Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m ≃ₐ[R] Blocks R m :=
  AlgEquiv.ofBijective (repAll h) (repAll_bijective h)

theorem splitting_apply (h : QIntUnits q (m + 1)) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m)
    (lam : Nat.Partition (m + 1)) : splitting h x lam = rep h (partitionShape lam) x := rfl

end Splitting

/-! ## The criterion -/

section Criterion

variable {R : Type u} [CommRing R] (m : ℕ)

theorem qIntUnits_iff (q : Rˣ) : QIntUnits q (m + 1) ↔
    ∀ k : ℕ, 2 ≤ k → k ≤ m + 1 → IsUnit (∑ i ∈ Finset.range k, ((q : R) ^ 2) ^ i) := by
  refine ⟨fun h k h2 hk => h k (by omega) hk, fun h k h1 hk => ?_⟩
  rcases Nat.lt_or_ge k 2 with hlt | hge
  · obtain rfl : k = 1 := by omega
    simp
  · exact h k hge hk

/-- **The semisimplicity criterion**, for every commutative ring `R` and every unit `q`:
`H_{m+1}(q)` is semisimple exactly when `R` is semisimple and `1 + q² + ⋯ + q^{2(k-1)}` is a unit for
every `2 ≤ k ≤ m + 1`. -/
theorem isSemisimpleRing_hecke_iff_uniform (q : Rˣ) :
    IsSemisimpleRing (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) ↔
      IsSemisimpleRing R ∧
        ∀ k : ℕ, 2 ≤ k → k ≤ m + 1 → IsUnit (∑ i ∈ Finset.range k, ((q : R) ^ 2) ^ i) := by
  constructor
  · intro hs
    haveI : IsSemisimpleRing R := RingHom.isSemisimpleRing_of_surjective
      (trivialRep m q).toRingHom fun r => ⟨algebraMap R _ r, (trivialRep m q).commutes r⟩
    haveI : IsSemisimpleRing (QOU.Hecke.IwahoriHecke R ((q : R) ^ 2) m) :=
      (toIwahoriEquiv m q).toRingEquiv.isSemisimpleRing
    refine ⟨inferInstance, ?_⟩
    rw [← isUnit_qFactGeo_iff, ← poincare_eq_qFactGeo]
    exact isUnit_poincare m _
  · rintro ⟨hR, h⟩
    haveI : ∀ lam : Nat.Partition (m + 1), IsSemisimpleRing
        (Module.End R (SeminormalGeneral.SYT (partitionShape lam) (m + 1) → R)) :=
      fun _ => inferInstance
    haveI : IsSemisimpleRing (Blocks R m) := inferInstance
    exact (splitting ((qIntUnits_iff m q).2 h)).symm.toRingEquiv.isSemisimpleRing

/-- **Semisimplicity criterion and splitting**, with no condition on `q² - 1`. -/
theorem hecke_semisimple_criterion (q : Rˣ) :
    (IsSemisimpleRing (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) ↔
      IsSemisimpleRing R ∧
        ∀ k : ℕ, 2 ≤ k → k ≤ m + 1 → IsUnit (∑ i ∈ Finset.range k, ((q : R) ^ 2) ^ i)) ∧
    ∀ h : ∀ k : ℕ, 2 ≤ k → k ≤ m + 1 → IsUnit (∑ i ∈ Finset.range k, ((q : R) ^ 2) ^ i),
      ∃ e : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m ≃ₐ[R] Blocks R m,
        ∀ x lam, e x lam = rep ((qIntUnits_iff m q).2 h) (partitionShape lam) x :=
  ⟨isSemisimpleRing_hecke_iff_uniform m q,
    fun h => ⟨splitting ((qIntUnits_iff m q).2 h), fun _ _ => rfl⟩⟩

end Criterion

end QOU.SchurWeyl.UniformSplitting
