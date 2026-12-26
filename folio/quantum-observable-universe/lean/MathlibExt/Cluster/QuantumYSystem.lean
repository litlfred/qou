import MathlibExt.Cluster.QuantumMutation
import Mathlib.Tactic.Group
import Mathlib.Tactic.LinearCombination

/-!
# Quantum Y-systems and the products of mutation factors

A quantum Y-system is a sequence of units `x t`, `t ∈ ℤ`, with

* `x (t-1) * x (t+1) = (1 + Q_t x_t)(1 + Q_t³ x_t) ⋯ (1 + Q_t^(2 r_t - 1) x_t)`,
* `x t * x (t+1) = κ² x (t+1) * x t`, where `κ = Q_t ^ r_t` for every `t`.

It is the sequence of the coordinates at which one mutates, when two vertices of a seed are mutated
in turn. A further coordinate `y` is multiplied at step `t` by `factor (a t)`, where the integers
`a t` satisfy the tropical recursion `a (t+1) + a (t-1) = r (t+1) * max (a t) 0`.

* `factor_add`: `factor` is a cocycle for integers of the same sign.
* `YSystem.twist`: for a tropical solution `a` with partial products `W`, the sequence
  `W_t Q_t^(-2 a_t) x_t W_t⁻¹` is a Y-system again. It is what conjugation by a coordinate `y` with
  exponents `a` would give, but `y` itself is not needed.
* `Closed.add`: so the property "the partial products of `factor (a t)` have period `T`, for every
  Y-system" passes from `a` and `b` to `a + b` when `a` and `b` have the same signs.

## References

* V. V. Fock, A. B. Goncharov, *Cluster ensembles, quantization and the dilogarithm*,
  Ann. Sci. ÉNS 42 (2009), Lemmas 3.4, 3.5, 3.9 and Proposition 3.8. [fock-goncharov2009]
-/

set_option autoImplicit false

namespace MathlibExt.Cluster.QuantumYSystem

open QuantumMutation

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

section Shift

variable {G : Type*} [Group G]

theorem shift_congr {t t' : ℤ → G} (h : ∀ i, t i = t' i) (k : ℤ) : shift t k = shift t' k := by
  rw [funext h]

/-- The cocycle rule of `shift`. -/
theorem shift_add (t : ℤ → G) (k l : ℤ) :
    shift t (k + l) = shift t k * shift (fun i => t (i + k)) l := by
  refine eq_of_recursion (f := fun l => shift t (k + l))
    (g := fun l => shift t k * shift (fun i => t (i + k)) l) (fun i => t (i + k)) (by simp)
    (fun l => ?_) (fun l => ?_) l
  · change shift t (k + (l + 1)) = shift t (k + l) * t (l + k)
    rw [← add_assoc, shift_add_one, add_comm l k]
  · change _ * _ = _ * _ * _
    rw [shift_add_one, mul_assoc]

theorem shift_conj (g : G) (t : ℤ → G) (k : ℤ) :
    shift (fun i => g * t i * g⁻¹) k = g * shift t k * g⁻¹ := by
  refine eq_of_recursion (fun i => g * t i * g⁻¹) (f := shift fun i => g * t i * g⁻¹)
    (g := fun k => g * shift t k * g⁻¹) (by simp) (shift_add_one _) (fun k => ?_) k
  change g * shift t (k + 1) * g⁻¹ = g * shift t k * g⁻¹ * (g * t k * g⁻¹)
  rw [shift_add_one]; group

theorem commute_shift {g : G} {t : ℤ → G} (hg : ∀ i, Commute g (t i)) (k : ℤ) :
    Commute g (shift t k) := by
  have := shift_conj g t k
  rw [shift_congr (t' := t) fun i => mul_inv_eq_iff_eq_mul.2 (hg i)] at this
  exact (mul_inv_eq_iff_eq_mul.1 this.symm)

end Shift

/-- A unit scalar as a unit of the algebra. -/
abbrev sc (A : Type*) [Ring A] [Algebra R A] (s : Rˣ) : Aˣ := Units.map (algebraMap R A) s

theorem sc_commute (s : Rˣ) (x : Aˣ) : Commute (sc A s) x :=
  Units.ext (Algebra.commutes (s : R) (x : A))

theorem sc_val (s : Rˣ) (x : A) : (sc A s : A) * x = (s : R) • x := (Algebra.smul_def _ _).symm

/-- The quantum mutation factor of a coordinate with exponent `a`, formula (56) of the source:
`(1 + Q x)(1 + Q³ x) ⋯` with `-a` factors for `a ≤ 0`, and the inverse of
`(1 + Q x⁻¹)(1 + Q³ x⁻¹) ⋯` with `a` factors for `a ≥ 0` (see `factor_of_nonneg`). Here
`u i = 1 + Q ^ (2 i + 1) x`. -/
def factor (Q : Rˣ) (x : Aˣ) (u : ℤ → Aˣ) (a : ℤ) : Aˣ :=
  shift u (-a) * (sc A (Q ^ (-(max a 0 * max a 0))) * x ^ max a 0)

variable {Q : Rˣ} {x : Aˣ} {u : ℤ → Aˣ}

theorem _root_.MathlibExt.Cluster.QuantumMutation.Factors.self_commute (hu : Factors Q (x : A) u) (i : ℤ) : Commute x (u i) := by
  ext
  rw [Units.val_mul, Units.val_mul, hu i, mul_add, add_mul, mul_one, one_mul, mul_smul_comm,
    smul_mul_assoc]

theorem factor_of_nonpos {a : ℤ} (ha : a ≤ 0) : factor Q x u a = shift u (-a) := by
  simp [factor, max_eq_right ha]

theorem factor_of_nonneg_aux {a : ℤ} (ha : 0 ≤ a) :
    factor Q x u a = shift u (-a) * (sc A (Q ^ (-(a * a))) * x ^ a) := by
  simp [factor, max_eq_left ha]

@[simp] theorem factor_zero : factor Q x u 0 = 1 := by simp [factor]

theorem factor_commute (hu : Factors Q (x : A) u) (a : ℤ) : Commute x (factor Q x u a) :=
  (commute_shift (fun i => hu.self_commute i) _).mul_right
    ((sc_commute _ _).symm.mul_right ((Commute.refl x).zpow_right _))

/-- The factors of `Q ^ (2 k) x`. -/
theorem _root_.MathlibExt.Cluster.QuantumMutation.Factors.shifted (hu : Factors Q (x : A) u) (k : ℤ) :
    Factors Q ((sc A (Q ^ (2 * k)) * x : Aˣ) : A) fun i => u (i + k) := by
  intro i
  rw [hu, Units.val_mul, sc_val, smul_smul, ← Units.val_mul, ← zpow_add]
  congr 4; ring

theorem _root_.MathlibExt.Cluster.QuantumMutation.Factors.conj (hu : Factors Q (x : A) u) (g : Aˣ) :
    Factors Q ((g * x * g⁻¹ : Aˣ) : A) fun i => g * u i * g⁻¹ := by
  intro i
  simp only [Units.val_mul, hu i, mul_add, add_mul, mul_one, mul_smul_comm, smul_mul_assoc,
    Units.mul_inv]

theorem factor_conj (g : Aˣ) (a : ℤ) :
    factor Q (g * x * g⁻¹) (fun i => g * u i * g⁻¹) a = g * factor Q x u a * g⁻¹ := by
  rw [factor, factor, shift_conj, conj_zpow]
  have h := (sc_commute (A := A) (Q ^ (-(max a 0 * max a 0))) g).eq
  calc _ = g * shift u (-a) * g⁻¹ * (sc A (Q ^ (-(max a 0 * max a 0))) * g * x ^ max a 0 * g⁻¹) := by
        group
    _ = _ := by rw [h]; group

theorem _root_.MathlibExt.Cluster.QuantumMutation.Factors.shift_comm (hu : Factors Q (x : A) u) (k l : ℤ) :
    Commute (shift u k) (shift u l) := shift_commute u (fun i j => hu.commute i j) k l

/-- **The cocycle rule**, for exponents of the same sign. -/
theorem factor_add (hu : Factors Q (x : A) u) {a b : ℤ} (h : 0 ≤ a ∧ 0 ≤ b ∨ a ≤ 0 ∧ b ≤ 0) :
    factor Q x u (a + b)
      = factor Q (sc A (Q ^ (2 * -b)) * x) (fun i => u (i + -b)) a * factor Q x u b := by
  have hs : shift u (-(a + b)) = shift (fun i => u (i + -b)) (-a) * shift u (-b) := by
    have h1 := shift_add u (-b) (-a)
    have h2 : shift (fun i => u (i + -b)) (-a) = (shift u (-b))⁻¹ * shift u (-b + -a) := by
      rw [h1, inv_mul_cancel_left]
    rw [h2, neg_add_rev]
    have := (hu.shift_comm (-b) (-b + -a)).eq
    rw [mul_assoc, ← this, inv_mul_cancel_left]
  rcases h with ⟨ha, hb⟩ | ⟨ha, hb⟩
  · rw [factor_of_nonneg_aux (add_nonneg ha hb), factor_of_nonneg_aux ha, factor_of_nonneg_aux hb,
      hs, (sc_commute _ x).mul_zpow, zpow_add]
    have c1 : Commute (x ^ a) (shift u (-b)) :=
      (commute_shift (fun i => hu.self_commute i) (-b)).zpow_left a
    have e : sc A (Q ^ (-((a + b) * (a + b))))
        = sc A (Q ^ (-(a * a))) * sc A (Q ^ (2 * -b)) ^ a * sc A (Q ^ (-(b * b))) := by
      simp only [sc, ← map_zpow, ← map_mul, ← zpow_mul, ← zpow_add]
      congr 2; ring
    rw [e]
    generalize shift (fun i => u (i + -b)) (-a) = S
    have c2 := sc_commute (A := A) (Q ^ (-(b * b)))
    have c3 : ∀ y : Aˣ, Commute (sc A (Q ^ (-(a * a))) * sc A (Q ^ (2 * -b)) ^ a) y := fun y =>
      (sc_commute _ y).mul_left ((sc_commute _ y).zpow_left a)
    generalize hz : sc A (Q ^ (-(a * a))) * sc A (Q ^ (2 * -b)) ^ a = z at c3 ⊢
    rw [← mul_assoc (sc A (Q ^ (-(a * a)))), hz]
    generalize sc A (Q ^ (-(b * b))) = w at c2 ⊢
    generalize shift u (-b) = T at c1 ⊢
    calc S * T * (z * w * (x ^ a * x ^ b)) = S * (T * z) * (w * x ^ a) * x ^ b := by group
      _ = S * z * (T * x ^ a) * w * x ^ b := by rw [(c3 T).eq.symm, (c2 (x ^ a)).eq]; group
      _ = S * (z * x ^ a) * (T * (w * x ^ b)) := by rw [← c1.eq]; group
  · rw [factor_of_nonpos (add_nonpos ha hb), factor_of_nonpos ha, factor_of_nonpos hb, hs]

/-! ## Y-systems -/

/-- The scalars and the numbers of factors of a Y-system; they depend on the parity of the index. -/
structure Params (Q : ℤ → Rˣ) (r : ℤ → ℤ) (κ : Rˣ) : Prop where
  perQ : ∀ t, Q (t + 1) = Q (t - 1)
  perR : ∀ t, r (t + 1) = r (t - 1)
  pow : ∀ t, Q t ^ r t = κ

/-- A quantum Y-system: a sequence of units with the exchange relation and the commutation
relation of neighbours. `u t i` is the unit `1 + Q_t ^ (2 i + 1) x_t`. -/
structure YSystem (Q : ℤ → Rˣ) (r : ℤ → ℤ) (κ : Rˣ) (x : ℤ → Aˣ) (u : ℤ → ℤ → Aˣ) : Prop where
  factors : ∀ t, Factors (Q t) (x t : A) (u t)
  rel : ∀ t, x (t - 1) * x (t + 1) = shift (u t) (r t)
  comm : ∀ t, x t * x (t + 1) = sc A (κ ^ (2 : ℤ)) * (x (t + 1) * x t)

/-- The tropical recursion for the exponents of a further coordinate. -/
def Tropical (r : ℤ → ℤ) (a : ℤ → ℤ) : Prop :=
  ∀ t, a (t + 1) + a (t - 1) = r (t + 1) * max (a t) 0

/-- `W` is the sequence of partial products of the factors with exponents `a`. -/
def IsProd (Q : ℤ → Rˣ) (x : ℤ → Aˣ) (u : ℤ → ℤ → Aˣ) (a : ℤ → ℤ) (W : ℤ → Aˣ) : Prop :=
  ∀ t, W (t + 1) = W t * factor (Q t) (x t) (u t) (a t)

theorem exists_isProd (Q : ℤ → Rˣ) (x : ℤ → Aˣ) (u : ℤ → ℤ → Aˣ) (a : ℤ → ℤ) :
    ∃ W, IsProd Q x u a W :=
  ⟨shift fun t => factor (Q t) (x t) (u t) (a t), shift_add_one _⟩

/-- The Y-system conjugated by a virtual coordinate with exponents `a`. -/
def twistX (Q : ℤ → Rˣ) (x : ℤ → Aˣ) (a : ℤ → ℤ) (W : ℤ → Aˣ) (t : ℤ) : Aˣ :=
  W t * (sc A (Q t ^ (2 * -a t)) * x t) * (W t)⁻¹

/-- The factors of `twistX`. -/
def twistU (u : ℤ → ℤ → Aˣ) (a : ℤ → ℤ) (W : ℤ → Aˣ) (t i : ℤ) : Aˣ :=
  W t * u t (i + -a t) * (W t)⁻¹

variable {Q : ℤ → Rˣ} {r : ℤ → ℤ} {κ : Rˣ} {x : ℤ → Aˣ} {u : ℤ → ℤ → Aˣ} {a b : ℤ → ℤ}
  {W : ℤ → Aˣ}

/-- Moving the previous term past the factors shifts them by `r t`. -/
theorem YSystem.prev_mul_shift (hp : Params Q r κ) (h : YSystem Q r κ x u) (t k : ℤ) :
    x (t - 1) * shift (u t) k * (x (t - 1))⁻¹ = shift (fun i => u t (i + r t)) k := by
  rw [← shift_conj]
  refine shift_congr (fun i => ?_) k
  rw [mul_inv_eq_iff_eq_mul]
  have hc := h.comm (t - 1)
  rw [sub_add_cancel] at hc
  ext
  have hc' : (x (t - 1) : A) * x t = ((κ ^ (2 : ℤ) : Rˣ) : R) • ((x t : A) * x (t - 1)) := by
    have := congrArg Units.val hc
    rwa [Units.val_mul, Units.val_mul (sc A _), sc_val, Units.val_mul] at this
  rw [Units.val_mul, Units.val_mul, h.factors t, h.factors t, mul_add, add_mul, mul_one, one_mul,
    mul_smul_comm, hc', smul_mul_assoc, smul_smul, ← Units.val_mul, ← hp.pow t, ← zpow_mul,
    ← zpow_add]
  congr 4; ring

theorem YSystem.prev_mul_factor (hp : Params Q r κ) (h : YSystem Q r κ x u) (t k : ℤ) :
    x (t - 1) * factor (Q t) (x t) (u t) k * (x (t - 1))⁻¹
      = shift (fun i => u t (i + r t)) (-k)
        * (sc A (κ ^ (2 * max k 0)) * (sc A (Q t ^ (-(max k 0 * max k 0))) * x t ^ max k 0)) := by
  have hc := h.comm (t - 1)
  rw [sub_add_cancel] at hc
  have hx : x (t - 1) * x t * (x (t - 1))⁻¹ = sc A (κ ^ (2 : ℤ)) * x t := by
    rw [hc, ← mul_assoc, mul_inv_cancel_right]
  have hx' : x (t - 1) * x t ^ max k 0 * (x (t - 1))⁻¹ = sc A (κ ^ (2 * max k 0)) * x t ^ max k 0 := by
    rw [← conj_zpow, hx, (sc_commute _ _).mul_zpow, ← map_zpow, ← zpow_mul]
  rw [factor, ← h.prev_mul_shift hp t (-k)]
  generalize shift (u t) (-k) = S
  have c1 := sc_commute (A := A) (Q t ^ (-(max k 0 * max k 0)))
  have c2 := sc_commute (A := A) (κ ^ (2 * max k 0))
  generalize sc A (Q t ^ (-(max k 0 * max k 0))) = w at c1 ⊢
  generalize sc A (κ ^ (2 * max k 0)) = z at c2 hx' ⊢
  rw [mul_inv_eq_iff_eq_mul] at hx'
  calc _ = x (t - 1) * S * (w * x t ^ max k 0) * (x (t - 1))⁻¹ := by group
    _ = x (t - 1) * S * (x (t - 1))⁻¹ * (x (t - 1) * w * x t ^ max k 0) * (x (t - 1))⁻¹ := by group
    _ = x (t - 1) * S * (x (t - 1))⁻¹ * (w * (x (t - 1) * x t ^ max k 0)) * (x (t - 1))⁻¹ := by
        rw [(c1 (x (t - 1))).eq.symm]; group
    _ = x (t - 1) * S * (x (t - 1))⁻¹ * (w * z * x t ^ max k 0) := by rw [hx']; group
    _ = _ := by rw [(c1 z).eq]; group

/-- **The conjugated sequence is a Y-system again.** -/
theorem YSystem.twist (hp : Params Q r κ) (h : YSystem Q r κ x u) (ha : Tropical r a)
    (hW : IsProd Q x u a W) : YSystem Q r κ (twistX Q x a W) (twistU u a W) where
  factors t := ((h.factors t).shifted (-a t)).conj (W t)
  rel t := by
    have h1 : W t = W (t - 1) * factor (Q (t - 1)) (x (t - 1)) (u (t - 1)) (a (t - 1)) := by
      have := hW (t - 1); rwa [sub_add_cancel] at this
    have e1 : twistX Q x a W (t - 1)
        = W t * (sc A (Q (t - 1) ^ (2 * -a (t - 1))) * x (t - 1)) * (W t)⁻¹ := by
      have c := (sc_commute (Q (t - 1) ^ (2 * -a (t - 1)))
          (factor (Q (t - 1)) (x (t - 1)) (u (t - 1)) (a (t - 1)))).mul_left
        (factor_commute (h.factors (t - 1)) (a (t - 1)))
      rw [h1, mul_inv_rev, mul_assoc (W (t - 1)), ← c.eq, twistX]
      group
    have e2 : shift (twistU u a W t) (r t)
        = W t * shift (fun i => u t (i + -a t)) (r t) * (W t)⁻¹ :=
      shift_conj (W t) (fun i => u t (i + -a t)) (r t)
    rw [e1, e2, twistX, hW t]
    set f := factor (Q t) (x t) (u t) (a t) with hf
    have hpf : x (t - 1) * f = _ := mul_inv_eq_iff_eq_mul.1 (h.prev_mul_factor hp t (a t))
    -- the scalars cancel
    have hsc : sc A (Q (t - 1) ^ (2 * -a (t - 1))) * sc A (Q (t + 1) ^ (2 * -a (t + 1)))
        * sc A (κ ^ (2 * max (a t) 0)) = 1 := by
      rw [← map_mul, ← map_mul, ← hp.perQ t, ← zpow_add, ← hp.pow (t + 1), ← zpow_mul, ← zpow_add]
      have : 2 * -a (t - 1) + 2 * -a (t + 1) + r (t + 1) * (2 * max (a t) 0) = 0 := by
        have := ha t; linear_combination (-2) * this
      rw [this, zpow_zero, map_one]
    have hsh : shift (fun i => u t (i + r t)) (-a t) * shift (u t) (r t) * (shift (u t) (-a t))⁻¹
        = shift (fun i => u t (i + -a t)) (r t) := by
      have e3 := shift_add (u t) (r t) (-a t)
      have e4 := shift_add (u t) (-a t) (r t)
      have e5 : shift (fun i => u t (i + r t)) (-a t)
          = (shift (u t) (r t))⁻¹ * shift (u t) (r t + -a t) := by rw [e3, inv_mul_cancel_left]
      have e6 : shift (fun i => u t (i + -a t)) (r t)
          = (shift (u t) (-a t))⁻¹ * shift (u t) (-a t + r t) := by rw [e4, inv_mul_cancel_left]
      have c := (h.factors t).shift_comm
      rw [e5, e6, add_comm (-a t)]
      have k1 := (c (r t + -a t) (r t)).eq
      have k2 := (c (r t + -a t) (-a t)).inv_right.eq
      rw [mul_assoc (shift (u t) (r t))⁻¹, k1, inv_mul_cancel_left, k2]
    have hrel := h.rel t
    rw [← hsh, ← hrel]
    -- the factor `x ^ max (a t) 0` commutes with the product `x (t-1) x (t+1)`
    set s₁ := sc A (Q (t - 1) ^ (2 * -a (t - 1)))
    set s₂ := sc A (Q (t + 1) ^ (2 * -a (t + 1)))
    set z := sc A (κ ^ (2 * max (a t) 0))
    set S := shift (fun i => u t (i + r t)) (-a t)
    set T := shift (u t) (-a t)
    set M := sc A (Q t ^ (-(max (a t) 0 * max (a t) 0))) * x t ^ max (a t) 0 with hM
    have cM : Commute M (x (t - 1) * x (t + 1)) := by
      rw [hrel]
      exact (sc_commute _ _).mul_left
        ((commute_shift (fun i => (h.factors t).self_commute i) _).zpow_left _)
    have hfM : f = T * M := rfl
    have hs₂ : ∀ y : Aˣ, Commute s₂ y := sc_commute _
    have hz : ∀ y : Aˣ, Commute z y := sc_commute _
    calc W t * (s₁ * x (t - 1)) * (W t)⁻¹ * (W t * f * (s₂ * x (t + 1)) * (W t * f)⁻¹)
        = W t * (s₁ * (x (t - 1) * f * s₂) * x (t + 1) * f⁻¹) * (W t)⁻¹ := by group
      _ = W t * (s₁ * (s₂ * (x (t - 1) * f)) * x (t + 1) * f⁻¹) * (W t)⁻¹ := by
          rw [(hs₂ _).eq]
      _ = W t * (s₁ * s₂ * (S * (z * M) * x (t - 1)) * x (t + 1) * f⁻¹) * (W t)⁻¹ := by
          rw [hpf]; group
      _ = W t * (s₁ * s₂ * z * S * (M * (x (t - 1) * x (t + 1))) * f⁻¹) * (W t)⁻¹ := by
          rw [← mul_assoc S, ← (hz S).eq]; group
      _ = W t * (S * (x (t - 1) * x (t + 1)) * T⁻¹) * (W t)⁻¹ := by
          rw [hsc, cM.eq, hfM]; group
  comm t := by
    have e1 : twistX Q x a W t = W (t + 1) * (sc A (Q t ^ (2 * -a t)) * x t) * (W (t + 1))⁻¹ := by
      have c := (sc_commute (Q t ^ (2 * -a t)) (factor (Q t) (x t) (u t) (a t))).mul_left
        (factor_commute (h.factors t) (a t))
      rw [hW t, mul_inv_rev, mul_assoc (W t), ← c.eq, twistX]
      group
    rw [e1, twistX]
    have c1 := sc_commute (A := A) (Q t ^ (2 * -a t))
    have c2 := sc_commute (A := A) (Q (t + 1) ^ (2 * -a (t + 1)))
    have c3 := sc_commute (A := A) (κ ^ (2 : ℤ))
    have hc := h.comm t
    generalize sc A (Q t ^ (2 * -a t)) = s₁ at *
    generalize sc A (Q (t + 1) ^ (2 * -a (t + 1))) = s₂ at *
    generalize sc A (κ ^ (2 : ℤ)) = z at *
    calc W (t + 1) * (s₁ * x t) * (W (t + 1))⁻¹ * (W (t + 1) * (s₂ * x (t + 1)) * (W (t + 1))⁻¹)
        = W (t + 1) * (s₁ * (x t * s₂) * x (t + 1)) * (W (t + 1))⁻¹ := by group
      _ = W (t + 1) * (s₁ * s₂ * (x t * x (t + 1))) * (W (t + 1))⁻¹ := by rw [← (c2 _).eq]; group
      _ = W (t + 1) * (s₁ * s₂ * z * (x (t + 1) * x t)) * (W (t + 1))⁻¹ := by rw [hc]; group
      _ = W (t + 1) * z * (s₂ * (s₁ * x (t + 1)) * x t) * (W (t + 1))⁻¹ := by
          rw [← (c3 (s₁ * s₂)).eq, (c1 s₂).eq]; group
      _ = z * W (t + 1) * (s₂ * (x (t + 1) * s₁) * x t) * (W (t + 1))⁻¹ := by
          rw [(c1 (x (t + 1))).eq, (c3 (W (t + 1))).eq]
      _ = _ := by group

/-- "The partial products of the factors with exponents `a` have period `T`, in every Y-system
over `A` with these parameters." -/
def Closed (A : Type*) [Ring A] [Algebra R A] (Q : ℤ → Rˣ) (r : ℤ → ℤ) (κ : Rˣ) (T : ℤ)
    (a : ℤ → ℤ) : Prop :=
  ∀ (x : ℤ → Aˣ) (u : ℤ → ℤ → Aˣ), YSystem Q r κ x u →
    ∀ W, IsProd Q x u a W → ∀ t, W (t + T) = W t

/-- **The property is additive** on exponents of the same signs. -/
theorem Closed.add (hp : Params Q r κ) {T : ℤ} (ha : Closed A Q r κ T a) (hb : Closed A Q r κ T b)
    (hb' : Tropical r b) (hs : ∀ t, 0 ≤ a t ∧ 0 ≤ b t ∨ a t ≤ 0 ∧ b t ≤ 0) :
    Closed A Q r κ T (fun t => a t + b t) := by
  intro x u h U hU t
  obtain ⟨W, hW⟩ := exists_isProd Q x u b
  have hZ : IsProd Q (twistX Q x b W) (twistU u b W) a (fun t => U t * (W t)⁻¹) := by
    intro t
    have e : factor (Q t) (twistX Q x b W t) (twistU u b W t) (a t)
        = W t * factor (Q t) (sc A (Q t ^ (2 * -b t)) * x t) (fun i => u t (i + -b t)) (a t)
          * (W t)⁻¹ := factor_conj (W t) (a t)
    change U (t + 1) * (W (t + 1))⁻¹ = U t * (W t)⁻¹ * _
    rw [e, hU t, hW t, factor_add (h.factors t) (hs t)]
    group
  have h1 := ha _ _ (h.twist hp hb' hW) _ hZ t
  have h2 := hb x u h W hW t
  simp only [h2] at h1
  exact mul_right_cancel h1

theorem Closed.zero (T : ℤ) : Closed A Q r κ T (fun _ => 0) := by
  intro x u _ W hW t
  have hc : ∀ t, W (t + 1) = W t := fun t => by rw [hW t, factor_zero, mul_one]
  have : ∀ k : ℤ, W (t + k) = W t := fun k => by
    induction k using Int.induction_on with
    | zero => rw [add_zero]
    | succ i ih => rw [← add_assoc, hc, ih]
    | pred i ih => rw [← ih, ← hc (t + (-i - 1))]; congr 1; ring
  exact this T

/-- If the sequence and the exponents have period `T`, one index is enough. -/
theorem IsProd.periodic {T s : ℤ} (hW : IsProd Q x u a W) (hQ : ∀ t, Q (t + T) = Q t)
    (hx : ∀ t, x (t + T) = x t) (hu : ∀ t, u (t + T) = u t) (ha : ∀ t, a (t + T) = a t)
    (h : W (s + T) = W s) (t : ℤ) : W (t + T) = W t := by
  have key : ∀ k : ℤ, W (s + k + T) = W (s + k) := by
    refine eq_of_recursion (fun k => factor (Q (s + k)) (x (s + k)) (u (s + k)) (a (s + k)))
      (f := fun k => W (s + k + T)) (g := fun k => W (s + k)) (by simpa using h) (fun k => ?_)
      (fun k => ?_)
    · have := hW (s + k + T)
      rw [hQ, hx, hu, ha] at this
      change W (s + (k + 1) + T) = _
      rw [← this]; congr 1; ring
    · change W (s + (k + 1)) = _
      rw [← hW]; congr 1; ring
  have := key (t - s)
  rwa [add_sub_cancel] at this

end MathlibExt.Cluster.QuantumYSystem
