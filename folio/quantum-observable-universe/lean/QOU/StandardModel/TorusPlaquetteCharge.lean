import MathlibExt.ProductWeightVariance
import MathlibExt.UnitaryDesign
import Mathlib.Data.ZMod.Basic

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The plaquette charge on a periodic lattice, link by link (S6, `qou-f2xg`)

Sites are `Fin 4 → ZMod L` with `L` even and `L > 2`; links are pairs of a site and a direction, with values in a
group `G` that maps to unitaries of a star algebra `A` with trace `t`. The charge is

  `∑ y, tr F₀₁F₂₃ - tr F₀₂F₁₃ + tr F₀₃F₁₂`,

with `F` the traceless part of `(P - P*) / 2i` for the plaquette `P` at `y` (`charge`; the usual
factor `1 / 4π²` is left out). The weight of a configuration is the product of `f P` over all
plaquettes, for a positive function `f` that varies by at most a factor `r`.

Call a site even if the sum of its last three coordinates is even. No plaquette contains two links
in direction `0` at even sites. So multiplying those links by elements `g (k x)` makes the charge
a sum `∑ x, Re τ (g (k x) N x)` of independent terms (`charge_move`) and the weight a product
(`weight_move`). The two pointwise bounds are

* `sum_charge_sq_ge`: averaged over these moves, `(charge + c)²` is at least `(r⁶ / 6) ∑ ‖N x‖²`;
* `sum_hs_coeff_ge`: averaged over moves of the one link `(x + e₂, 3)`, `‖N x‖²` is at least
  `(4 / 3) r⁶`.
-/

namespace QOU.StandardModel.TorusPlaquetteCharge

open Finset UnitaryDesign

/-- Sites of the periodic lattice. -/
abbrev Site (L : ℕ) := Fin 4 → ZMod L
/-- Links: a site and a direction. -/
abbrev Link (L : ℕ) := Site L × Fin 4

variable {L : ℕ}

/-- The unit step in direction `i`. -/
def e (L : ℕ) (i : Fin 4) : Site L := Pi.single i 1

variable {G : Type*} [Group G]

/-- The holonomy of the plaquette at `y` in the plane `(i, j)`. -/
def plaq (U : Link L → G) (y : Site L) (i j : Fin 4) : G :=
  U (y, i) * U (y + e L i, j) * (U (y + e L j, i))⁻¹ * (U (y, j))⁻¹

/-- The plane `(0, n + 1)` for `true`, the complementary plane for `false`. -/
def pl (U : Link L → G) (p : Site L × Fin 3 × Bool) : G :=
  if p.2.2 then plaq U p.1 0 p.2.1.succ else plaq U p.1 (![2, 1, 1] p.2.1) (![3, 3, 2] p.2.1)

/-- The sign of the `n`-th term of the charge. -/
def sgn (n : Fin 3) : ℝ := ![1, -1, 1] n

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A] [StarModule ℂ A] (t : Trace A)
  (ρ : G →* A)

/-- The charge density term `± tr F F'`. -/
noncomputable def term (P P' : G) (n : Fin 3) : ℝ :=
  sgn n * (-(1 / 4) * (t.τ (t.skew (ρ P) * t.skew (ρ P'))).re)

/-- The plaquette charge, without the factor `1 / 4π²`. -/
noncomputable def charge [NeZero L] (U : Link L → G) : ℝ :=
  ∑ y : Site L, ∑ n : Fin 3, term t ρ (pl U (y, n, true)) (pl U (y, n, false)) n

/-- The weight: a product over all plaquettes. -/
def weight [NeZero L] (f : G → ℝ) (U : Link L → G) : ℝ := ∏ p : Site L × Fin 3 × Bool, f (pl U p)

/-- The parity of the last three coordinates. -/
def par (h : 2 ∣ L) (y : Site L) : ZMod 2 := ZMod.castHom h (ZMod 2) (y 1 + y 2 + y 3)

/-- Even sites. -/
abbrev Even' (h : 2 ∣ L) := {y : Site L // par h y = 0}

theorem par_add (h : 2 ∣ L) (y z : Site L) : par h (y + z) = par h y + par h z := by
  simp only [par, Pi.add_apply, ← map_add]; congr 1; ring

theorem par_e (h : 2 ∣ L) (n : Fin 3) : par h (e L n.succ) = 1 := by
  have h1 : ZMod.castHom h (ZMod 2) (1 : ZMod L) = 1 := map_one _
  rw [← h1, par]; congr 1
  fin_cases n <;> simp [e]

/-- Multiply the links in direction `0` at even sites. -/
def move (h : 2 ∣ L) {ι : Type*} (g : ι → G) (k : Even' h → ι) (U : Link L → G) : Link L → G :=
  fun l => (if hl : par h l.1 = 0 ∧ l.2 = 0 then g (k ⟨l.1, hl.1⟩) else 1) * U l

variable (h : 2 ∣ L) {ι : Type*} (g : ι → G) (k : Even' h → ι) (U : Link L → G)

theorem move_of_ne (y : Site L) {j : Fin 4} (hj : j ≠ 0) : move h g k U (y, j) = U (y, j) := by
  simp [move, hj]

theorem move_odd {y : Site L} (hy : par h y ≠ 0) (j : Fin 4) : move h g k U (y, j) = U (y, j) := by
  simp [move, hy]

theorem move_even (x : Even' h) : move h g k U (x.1, 0) = g (k x) * U (x.1, 0) := by
  simp [move, x.2]

/-- The complementary planes do not see the move. -/
theorem pl_false (y : Site L) (n : Fin 3) : pl (move h g k U) (y, n, false) = pl U (y, n, false) := by
  fin_cases n <;> simp [pl, plaq, move_of_ne]

theorem pl_even (x : Even' h) (n : Fin 3) :
    pl (move h g k U) (x.1, n, true) = g (k x) * pl U (x.1, n, true) := by
  have h1 : par h (x.1 + e L n.succ) ≠ 0 := by rw [par_add, x.2, par_e]; decide
  simp only [pl, if_true, plaq, move_even, move_odd h g k U h1,
    move_of_ne h g k U _ (Fin.succ_ne_zero n), mul_assoc]

/-- The part of the plaquette at `x - e` before the link at `x`. -/
def pre (x : Site L) (n : Fin 3) : G :=
  U (x - e L n.succ, 0) * U (x - e L n.succ + e L 0, n.succ)

theorem pl_odd_eq (x : Site L) (n : Fin 3) : pl U (x - e L n.succ, n, true) =
    pre U x n * (U (x, 0))⁻¹ * (U (x - e L n.succ, n.succ))⁻¹ := by
  simp only [pl, if_true, plaq, pre, sub_add_cancel]

theorem pl_odd (x : Even' h) (n : Fin 3) : pl (move h g k U) (x.1 - e L n.succ, n, true) =
    pre U x.1 n * (g (k x) * U (x.1, 0))⁻¹ * (U (x.1 - e L n.succ, n.succ))⁻¹ := by
  have h1 : par h (x.1 - e L n.succ) ≠ 0 := by
    have := par_add h (x.1 - e L n.succ) (e L n.succ)
    rw [sub_add_cancel, x.2, par_e] at this
    intro h0; rw [h0] at this; revert this; decide
  rw [pl_odd_eq, pre, pre, move_even, move_odd h g k U h1,
    move_of_ne h g k U _ (Fin.succ_ne_zero n), move_of_ne h g k U _ (Fin.succ_ne_zero n)]

/-- A product over all sites, collected at the even ones. -/
@[to_additive]
theorem prod_sites [NeZero L] {M : Type*} [CommMonoid M] (F : Site L → M) (n : Fin 3) :
    ∏ y, F y = ∏ x : Even' h, F x.1 * F (x.1 - e L n.succ) := by
  rw [prod_mul_distrib, ← Fintype.prod_subtype_mul_prod_subtype (fun y => par h y = 0) F]
  congr 1
  have ho : ∀ y : {y : Site L // ¬par h y = 0}, par h (y.1 + e L n.succ) = 0 := fun y => by
    have : ∀ a : ZMod 2, ¬a = 0 → a + 1 = 0 := by decide
    rw [par_add, par_e]; exact this _ y.2
  have he : ∀ x : Even' h, ¬par h (x.1 - e L n.succ) = 0 := fun x h0 => by
    have h2 := par_add h (x.1 - e L n.succ) (e L n.succ)
    rw [sub_add_cancel, x.2, par_e, h0] at h2
    revert h2; decide
  let φ : {y : Site L // ¬par h y = 0} ≃ Even' h :=
    { toFun := fun y => ⟨y.1 + e L n.succ, ho y⟩
      invFun := fun x => ⟨x.1 - e L n.succ, he x⟩
      left_inv := fun y => Subtype.ext (add_sub_cancel_right _ _)
      right_inv := fun x => Subtype.ext (sub_add_cancel _ _) }
  exact Fintype.prod_equiv φ _ _ fun y => by
    change F y.1 = F (y.1 + e L n.succ - e L n.succ)
    rw [add_sub_cancel_right]

/-- The coefficient of the link `(x, 0)` in the charge. -/
noncomputable def coeff (x : Site L) : A := ∑ n : Fin 3,
  (((-(1 / 2) * sgn n : ℝ) : ℂ) • (ρ (pl U (x, n, true)) * t.skew (ρ (pl U (x, n, false)))) +
    ((1 / 2 * sgn n : ℝ) : ℂ) • (ρ (U (x, 0) * (pre U x n)⁻¹) *
      t.skew (ρ (pl U (x - e L n.succ, n, false))) * ρ (U (x - e L n.succ, n.succ))))

variable (hρ : ∀ a : G, star (ρ a) = ρ a⁻¹)

include hρ in
/-- **The charge is a sum of independent terms, one per even site.** -/
theorem charge_move [NeZero L] : charge t ρ (move h g k U) =
    ∑ x : Even' h, (t.τ (ρ (g (k x)) * coeff t ρ U x.1)).re := by
  have h1 : ∀ (P P' : G) (n : Fin 3), term t ρ P P' n =
      -(1 / 2) * sgn n * (t.τ (ρ P * t.skew (ρ P'))).re := fun P P' n => by
    rw [term, t.re_skew_mul _ _ (t.star_skew _) (t.τ_skew _)]; ring
  rw [charge, sum_comm, sum_congr rfl fun n _ => sum_sites h _ n, sum_comm]
  refine sum_congr rfl fun x _ => ?_
  rw [coeff, mul_sum, map_sum, Complex.re_sum]
  refine sum_congr rfl fun n _ => ?_
  rw [h1, h1, pl_even, pl_odd, pl_false, pl_false, mul_add, map_add, Complex.add_re, mul_smul_comm,
    mul_smul_comm, map_smul, map_smul, smul_eq_mul, smul_eq_mul, Complex.re_ofReal_mul,
    Complex.re_ofReal_mul]
  congr 1
  · rw [map_mul ρ (g (k x)), mul_assoc (ρ (g (k x)))]
  · set B := t.skew (ρ (pl U (x.1 - e L n.succ, n, false))) with hB
    have h2 : (t.τ (ρ (pre U x.1 n * (g (k x) * U (x.1, 0))⁻¹ *
        (U (x.1 - e L n.succ, n.succ))⁻¹) * B)).re =
        -(t.τ (ρ (g (k x)) * (ρ (U (x.1, 0) * (pre U x.1 n)⁻¹) * B *
          ρ (U (x.1 - e L n.succ, n.succ))))).re := by
      rw [← Complex.conj_re, ← t.star', star_mul, hB, t.star_skew, ← hB, hρ, neg_mul, map_neg,
        Complex.neg_re]
      congr 2
      rw [show (pre U x.1 n * (g (k x) * U (x.1, 0))⁻¹ * (U (x.1 - e L n.succ, n.succ))⁻¹)⁻¹ =
        U (x.1 - e L n.succ, n.succ) * (g (k x) * (U (x.1, 0) * (pre U x.1 n)⁻¹)) by
          simp only [mul_inv_rev, inv_inv, mul_assoc], map_mul ρ (U (x.1 - e L n.succ, n.succ)),
        map_mul ρ (g (k x)), ← mul_assoc, t.comm]
      simp only [mul_assoc]
    rw [h2]; ring

/-- The coefficient of a moved link is multiplied by the same element. -/
theorem coeff_move (x : Even' h) :
    coeff t ρ (move h g k U) x.1 = ρ (g (k x)) * coeff t ρ U x.1 := by
  rw [coeff, coeff, mul_sum]
  refine sum_congr rfl fun n _ => ?_
  have h1 : par h (x.1 - e L n.succ) ≠ 0 := by
    have := par_add h (x.1 - e L n.succ) (e L n.succ)
    rw [sub_add_cancel, x.2, par_e] at this
    intro h0; rw [h0] at this; revert this; decide
  have hpre : pre (move h g k U) x.1 n = pre U x.1 n := by
    rw [pre, pre, move_odd h g k U h1, move_of_ne h g k U _ (Fin.succ_ne_zero n)]
  rw [pl_even, pl_false, pl_false, hpre, move_even, move_of_ne h g k U _ (Fin.succ_ne_zero n),
    mul_add, mul_smul_comm, mul_smul_comm]
  simp only [map_mul, mul_assoc]

/-! ### The weight -/

variable (f : G → ℝ)

/-- The part of the weight that contains the link at the even site `x`, after moving it by `i`. -/
def local' (x : Even' h) (i : ι) : ℝ := ∏ n : Fin 3, (f (g i * pl U (x.1, n, true)) *
  f (pre U x.1 n * (g i * U (x.1, 0))⁻¹ * (U (x.1 - e L n.succ, n.succ))⁻¹))

theorem weight_move [NeZero L] : weight f (move h g k U) =
    (∏ y : Site L, ∏ n : Fin 3, f (pl U (y, n, false))) * ∏ x, local' h g U f x (k x) := by
  have : weight f (move h g k U) = ∏ y : Site L, ∏ n : Fin 3,
      (f (pl (move h g k U) (y, n, true)) * f (pl (move h g k U) (y, n, false))) := by
    rw [weight, Fintype.prod_prod_type]
    refine prod_congr rfl fun y _ => ?_
    rw [Fintype.prod_prod_type]
    exact prod_congr rfl fun n _ => by rw [Fintype.prod_bool]
  rw [this, prod_congr rfl fun y _ => prod_mul_distrib, prod_mul_distrib, mul_comm]
  congr 1
  · exact prod_congr rfl fun y _ => prod_congr rfl fun n _ => by rw [pl_false]
  · rw [prod_comm, prod_congr rfl fun n _ => prod_sites h _ n, prod_comm]
    refine prod_congr rfl fun x _ => prod_congr rfl fun n _ => ?_
    rw [pl_even, pl_odd]

variable {f} {r : ℝ} (hf : ∀ a, 0 < f a) (hr0 : 0 ≤ r) (hr1 : r ≤ 1) (hr : ∀ a b, r * f a ≤ f b)

include hf in
theorem local'_pos (x : Even' h) (i : ι) : 0 < local' h g U f x i :=
  prod_pos fun _ _ => mul_pos (hf _) (hf _)

include hf in
theorem weight_pos [NeZero L] : 0 < weight f U := prod_pos fun _ _ => hf _

include hf hr0 hr in
theorem local'_ratio (x : Even' h) (i j : ι) :
    r ^ 6 * local' h g U f x i ≤ local' h g U f x j := by
  have : r ^ 6 * local' h g U f x i = ∏ n : Fin 3, ((r * f (g i * pl U (x.1, n, true))) *
      (r * f (pre U x.1 n * (g i * U (x.1, 0))⁻¹ * (U (x.1 - e L n.succ, n.succ))⁻¹))) := by
    rw [local', Fin.prod_univ_three, Fin.prod_univ_three]; ring
  rw [this]
  exact prod_le_prod₀ (fun n _ => mul_nonneg (mul_nonneg hr0 (hf _).le) (mul_nonneg hr0 (hf _).le))
    fun n _ => mul_le_mul (hr _ _) (hr _ _) (mul_nonneg hr0 (hf _).le) (hf _).le

/-! ### The two averages -/

variable {t} [Fintype ι] [Nonempty ι] (d : Design t ι) (hg : ∀ i, ρ (g i) = d.h i)

include hρ hf hr0 hr hg in
/-- **Averaging over the moves of the even links.** -/
theorem sum_charge_sq_ge [NeZero L] (c : ℝ) :
    ∑ k : Even' h → ι, weight f (move h g k U) *
        ∑ x : Even' h, r ^ 6 / 6 * t.hs (coeff t ρ (move h g k U) x.1) ≤
      ∑ k : Even' h → ι, weight f (move h g k U) * (charge t ρ (move h g k U) + c) ^ 2 := by
  have hhs : ∀ (k : Even' h → ι) (x : Even' h), t.hs (coeff t ρ (move h g k U) x.1) = t.hs (coeff t ρ U x.1) := by
    intro k x
    rw [coeff_move, hg, t.hs_unitary_mul (d.left _)]
  have hn : (0 : ℝ) < Fintype.card ι := Nat.cast_pos.2 Fintype.card_pos
  have key := ProductWeightVariance.sum_sq_lower_bound' (local' h g U f)
    (fun (x : Even' h) i => (t.τ (ρ (g i) * coeff t ρ U x.1)).re)
    (fun (x : Even' h) => r ^ 6 / 6 * t.hs (coeff t ρ U x.1)) (fun x i => (local'_pos h g U hf x i).le)
    (fun x => sum_pos (fun i _ => local'_pos h g U hf x i) univ_nonempty) (by
      intro x s c
      -- the smallest weight
      obtain ⟨i₀, -, hi₀⟩ := exists_min_image univ (local' h g U f x) univ_nonempty
      have hm := local'_pos h g U hf x i₀
      have hH : 0 ≤ t.hs (coeff t ρ U x.1) := t.nonneg _
      have h1 : r ^ 6 * ∑ i, local' h g U f x i ≤ Fintype.card ι * local' h g U f x i₀ := by
        rw [mul_sum]
        refine (sum_le_sum fun i _ => local'_ratio h g U hf hr0 hr x i i₀).trans ?_
        rw [sum_const, card_univ, nsmul_eq_mul]
      calc r ^ 6 / 6 * t.hs (coeff t ρ U x.1) * s ^ 2 * ∑ i, local' h g U f x i
          = t.hs (coeff t ρ U x.1) / 6 * s ^ 2 * (r ^ 6 * ∑ i, local' h g U f x i) := by ring
        _ ≤ t.hs (coeff t ρ U x.1) / 6 * s ^ 2 * (Fintype.card ι * local' h g U f x i₀) :=
          mul_le_mul_of_nonneg_left h1 (by positivity)
        _ ≤ local' h g U f x i₀ * (Fintype.card ι *
              (t.hs (coeff t ρ U x.1) / 6 * s ^ 2 + c ^ 2)) := by
          nlinarith [mul_nonneg (mul_nonneg hm.le hn.le) (sq_nonneg c)]
        _ = ∑ i, local' h g U f x i₀ *
              (s * (t.τ (ρ (g i) * coeff t ρ U x.1)).re + c) ^ 2 := by
          rw [← d.sum_sq, mul_sum]; exact sum_congr rfl fun i _ => by rw [hg]
        _ ≤ _ := sum_le_sum fun i _ => mul_le_mul_of_nonneg_right (hi₀ i (mem_univ i)) (sq_nonneg _))
    1 c
  set C := ∏ y : Site L, ∏ n : Fin 3, f (pl U (y, n, false)) with hC
  have hC0 : 0 ≤ C := prod_nonneg fun y _ => prod_nonneg fun n _ => (hf _).le
  have key' := mul_le_mul_of_nonneg_left key hC0
  simp only [one_pow, mul_one, one_mul] at key'
  refine le_trans (le_of_eq ?_) (key'.trans (le_of_eq ?_))
  · simp only [hhs]
    rw [mul_left_comm, mul_sum, mul_sum]
    exact sum_congr rfl fun k _ => by rw [weight_move, mul_comm]
  · rw [mul_sum]
    exact sum_congr rfl fun k _ => by
      rw [weight_move, charge_move t ρ h g k U hρ, mul_assoc]

/-! ### Moving one link of the magnetic plaquette -/

/-- Multiply one link. -/
def moveOne (l : Link L) (a : G) (U : Link L → G) : Link L → G :=
  fun l' => (if l' = l then a else 1) * U l'

theorem moveOne_self (l : Link L) (a : G) : moveOne l a U l = a * U l := by simp [moveOne]

theorem moveOne_ne {l l' : Link L} (a : G) (hl : l' ≠ l) : moveOne l a U l' = U l' := by
  simp [moveOne, hl]

theorem moveOne_dir {z y : Site L} {i : Fin 4} (a : G) (hi : i ≠ 3) :
    moveOne (z, 3) a U (y, i) = U (y, i) := moveOne_ne U a fun h => hi (congrArg Prod.snd h)

theorem moveOne_site {z y : Site L} (a : G) (hy : y ≠ z) :
    moveOne (z, 3) a U (y, 3) = U (y, 3) := moveOne_ne U a fun h => hy (congrArg Prod.fst h)

/-- The six plaquettes at the link `(z, 3)`. -/
def around (z : Site L) : List (Site L × Fin 3 × Bool) :=
  [(z, 2, true), (z - e L 0, 2, true), (z, 0, false), (z - e L 2, 0, false), (z, 1, false),
    (z - e L 1, 1, false)]

theorem pl_moveOne (z : Site L) (a : G) (p : Site L × Fin 3 × Bool) (hp : p ∉ around z) :
    pl (moveOne (z, 3) a U) p = pl U p := by
  obtain ⟨y, n, b⟩ := p
  have hs : ∀ i, y ≠ z - e L i → y + e L i ≠ z := fun i h1 h2 => h1 (eq_sub_of_add_eq h2)
  have t1 : (1 : Fin 4) ≠ 3 := by decide
  have t2 : (2 : Fin 4) ≠ 3 := by decide
  have t0 : (0 : Fin 4) ≠ 3 := by decide
  cases b
  · match n with
    | 0 =>
      have h1 : y ≠ z := fun h => hp (by simp [around, h])
      have h2 : y ≠ z - e L 2 := fun h => hp (by simp [around, h])
      change plaq _ y 2 3 = plaq _ y 2 3
      rw [plaq, plaq, moveOne_dir U a t2, moveOne_dir U a t2, moveOne_site U a (hs 2 h2),
        moveOne_site U a h1]
    | 1 =>
      have h1 : y ≠ z := fun h => hp (by simp [around, h])
      have h2 : y ≠ z - e L 1 := fun h => hp (by simp [around, h])
      change plaq _ y 1 3 = plaq _ y 1 3
      rw [plaq, plaq, moveOne_dir U a t1, moveOne_dir U a t1, moveOne_site U a (hs 1 h2),
        moveOne_site U a h1]
    | 2 =>
      change plaq _ y 1 2 = plaq _ y 1 2
      rw [plaq, plaq, moveOne_dir U a t1, moveOne_dir U a t1, moveOne_dir U a t2,
        moveOne_dir U a t2]
  · match n with
    | 0 =>
      change plaq _ y 0 1 = plaq _ y 0 1
      rw [plaq, plaq, moveOne_dir U a t0, moveOne_dir U a t0, moveOne_dir U a t1,
        moveOne_dir U a t1]
    | 1 =>
      change plaq _ y 0 2 = plaq _ y 0 2
      rw [plaq, plaq, moveOne_dir U a t0, moveOne_dir U a t0, moveOne_dir U a t2,
        moveOne_dir U a t2]
    | 2 =>
      have h1 : y ≠ z := fun h => hp (by simp [around, h])
      have h2 : y ≠ z - e L 0 := fun h => hp (by simp [around, h])
      change plaq _ y 0 3 = plaq _ y 0 3
      rw [plaq, plaq, moveOne_dir U a t0, moveOne_dir U a t0, moveOne_site U a (hs 0 h2),
        moveOne_site U a h1]

include hf hr0 hr1 hr in
theorem weight_moveOne [NeZero L] (z : Site L) (a : G) :
    r ^ 6 * weight f U ≤ weight f (moveOne (z, 3) a U) := by
  have hc : (around z).toFinset.card ≤ 6 := (List.toFinset_card_le _).trans (le_of_eq rfl)
  have h1 : r ^ (around z).toFinset.card * weight f U =
      ∏ p : Site L × Fin 3 × Bool, (if p ∈ (around z).toFinset then r else 1) * f (pl U p) := by
    rw [prod_mul_distrib, prod_ite_mem, univ_inter, prod_const, weight]
  refine (mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one hr0 hr1 hc)
    (weight_pos U hf).le).trans ?_
  rw [h1]
  refine prod_le_prod₀ (fun p _ => mul_nonneg (by split_ifs <;> [exact hr0; exact zero_le_one])
    (hf _).le) fun p _ => ?_
  split_ifs with hp
  · exact hr _ _
  · rw [one_mul, pl_moveOne U z a p fun h => hp (List.mem_toFinset.2 h)]

/-- In the coefficient of `(x, 0)`, the link `(x + e₂, 3)` enters only through the plaquette
`(2, 3)` at `x`. -/
theorem coeff_moveOne (hL : 2 < L) (x : Site L) : ∃ R : A, ∀ a : G,
    coeff t ρ (moveOne (x + e L 2, 3) a U) x = R + ((-(1 / 2) : ℝ) : ℂ) •
      (ρ (pl U (x, 0, true)) * t.skew (ρ (U (x, 2)) * ρ a *
        ρ (U (x + e L 2, 3) * (U (x + e L 3, 2))⁻¹ * (U (x, 3))⁻¹)) * 1) := by
  haveI : Fact (1 < L) := ⟨by omega⟩
  have h10 : (1 : ZMod L) ≠ 0 := one_ne_zero
  have h20 : (1 : ZMod L) + 1 ≠ 0 := by
    intro h
    have h2 : ((2 : ℕ) : ZMod L) = 0 := by push_cast; rw [← h]; norm_num
    exact absurd (Nat.le_of_dvd (by norm_num) ((ZMod.natCast_eq_zero_iff 2 L).1 h2)) (by omega)
  have key : ∀ (v : Site L) (i : Fin 4), v i ≠ (e L 2 : Site L) i → x + v ≠ x + e L 2 :=
    fun v i hv h => hv (congrFun (add_left_cancel h) i)
  have s0 : x ≠ x + e L 2 := by simpa using key 0 2 (by simp [e, h10.symm])
  have s1 : x + e L 0 ≠ x + e L 2 := key _ 2 (by simp [e, h10.symm])
  have s2 : x + e L 1 ≠ x + e L 2 := key _ 2 (by simp [e, h10.symm])
  have s3 : x - e L 1 ≠ x + e L 2 := by
    rw [sub_eq_add_neg]; exact key _ 2 (by simp [e, h10.symm])
  have s4 : x - e L 1 + e L 2 ≠ x + e L 2 := fun h => s0 (by
    have := add_right_cancel h
    have h2 := congrFun this 1
    simp [e] at h2)
  have s5 : x - e L 2 ≠ x + e L 2 := by
    rw [sub_eq_add_neg]
    refine key _ 2 ?_
    simp only [e, Pi.neg_apply, Pi.single_eq_same]
    intro h; exact h20 (by rw [← sub_neg_eq_add, h, sub_self])
  have s6 : x - e L 2 + e L 1 ≠ x + e L 2 := by
    rw [sub_eq_add_neg, add_assoc]; exact key _ 1 (by simp [e, h10])
  have s7 : x - e L 3 ≠ x + e L 2 := by
    rw [sub_eq_add_neg]; exact key _ 2 (by simp [e, h10.symm])
  have s8 : x - e L 3 + e L 0 ≠ x + e L 2 := by
    rw [sub_eq_add_neg, add_assoc]; exact key _ 2 (by simp [e, h10.symm])
  have t0 : (0 : Fin 4) ≠ 3 := by decide
  have t1 : (1 : Fin 4) ≠ 3 := by decide
  have t2 : (2 : Fin 4) ≠ 3 := by decide
  have hn : ∀ p, p ∉ around (x + e L 2) → ∀ a, pl (moveOne (x + e L 2, 3) a U) p = pl U p :=
    fun p hp a => pl_moveOne U _ a p hp
  refine ⟨((1 / 2 * sgn 0 : ℝ) : ℂ) • (ρ (U (x, 0) * (pre U x 0)⁻¹) *
      t.skew (ρ (pl U (x - e L 1, 0, false))) * ρ (U (x - e L 1, 1))) +
    ((((-(1 / 2) * sgn 1 : ℝ) : ℂ) • (ρ (pl U (x, 1, true)) * t.skew (ρ (pl U (x, 1, false)))) +
      ((1 / 2 * sgn 1 : ℝ) : ℂ) • (ρ (U (x, 0) * (pre U x 1)⁻¹) *
        t.skew (ρ (pl U (x - e L 2, 1, false))) * ρ (U (x - e L 2, 2)))) +
    (((-(1 / 2) * sgn 2 : ℝ) : ℂ) • (ρ (pl U (x, 2, true)) * t.skew (ρ (pl U (x, 2, false)))) +
      ((1 / 2 * sgn 2 : ℝ) : ℂ) • (ρ (U (x, 0) * (pre U x 2)⁻¹) *
        t.skew (ρ (pl U (x - e L 3, 2, false))) * ρ (U (x - e L 3, 3))))), fun a => ?_⟩
  have m0 : pl (moveOne (x + e L 2, 3) a U) (x, 0, false) = U (x, 2) * a *
      (U (x + e L 2, 3) * (U (x + e L 3, 2))⁻¹ * (U (x, 3))⁻¹) := by
    change plaq _ x 2 3 = _
    rw [plaq, moveOne_self, moveOne_dir U a t2, moveOne_dir U a t2, moveOne_site U a s0]
    simp only [mul_assoc]
  have p0 : ∀ y, pl (moveOne (x + e L 2, 3) a U) (y, 0, true) = pl U (y, 0, true) := fun y =>
    hn _ (by simp [around]) a
  have p1 : ∀ y, pl (moveOne (x + e L 2, 3) a U) (y, 1, true) = pl U (y, 1, true) := fun y =>
    hn _ (by simp [around]) a
  have p2 : pl (moveOne (x + e L 2, 3) a U) (x, 2, true) = pl U (x, 2, true) := by
    change plaq _ x 0 3 = plaq _ x 0 3
    rw [plaq, plaq, moveOne_dir U a t0, moveOne_dir U a t0, moveOne_site U a s1, moveOne_site U a s0]
  have q0 : pl (moveOne (x + e L 2, 3) a U) (x - e L 1, 0, false) = pl U (x - e L 1, 0, false) := by
    change plaq _ _ 2 3 = plaq _ _ 2 3
    rw [plaq, plaq, moveOne_dir U a t2, moveOne_dir U a t2, moveOne_site U a s4, moveOne_site U a s3]
  have q1 : pl (moveOne (x + e L 2, 3) a U) (x, 1, false) = pl U (x, 1, false) := by
    change plaq _ _ 1 3 = plaq _ _ 1 3
    rw [plaq, plaq, moveOne_dir U a t1, moveOne_dir U a t1, moveOne_site U a s2, moveOne_site U a s0]
  have q2 : pl (moveOne (x + e L 2, 3) a U) (x - e L 2, 1, false) = pl U (x - e L 2, 1, false) := by
    change plaq _ _ 1 3 = plaq _ _ 1 3
    rw [plaq, plaq, moveOne_dir U a t1, moveOne_dir U a t1, moveOne_site U a s6, moveOne_site U a s5]
  have q3 : ∀ y, pl (moveOne (x + e L 2, 3) a U) (y, 2, false) = pl U (y, 2, false) := fun y =>
    hn _ (by simp [around]) a
  have r0 : pre (moveOne (x + e L 2, 3) a U) x 0 = pre U x 0 := by
    change _ * moveOne _ a U (_, 1) = _ * U (_, 1)
    rw [moveOne_dir U a t0, moveOne_dir U a t1]
  have r1 : pre (moveOne (x + e L 2, 3) a U) x 1 = pre U x 1 := by
    change _ * moveOne _ a U (_, 2) = _ * U (_, 2)
    rw [moveOne_dir U a t0, moveOne_dir U a t2]
  have r2 : pre (moveOne (x + e L 2, 3) a U) x 2 = pre U x 2 := by
    change _ * moveOne _ a U (x - e L 3 + e L 0, 3) = _ * U (x - e L 3 + e L 0, 3)
    rw [moveOne_dir U a t0, moveOne_site U a s8]
  have c0 : (Fin.succ 0 : Fin 4) = 1 := rfl
  have c1 : (Fin.succ 1 : Fin 4) = 2 := rfl
  have c2 : (Fin.succ 2 : Fin 4) = 3 := rfl
  rw [coeff, Fin.sum_univ_three, c0, c1, c2, m0, p0, p1, p2, q0, q1, q2, q3, q3, r0, r1, r2,
    moveOne_dir U a t0, moveOne_dir U a t1, moveOne_dir U a t2, moveOne_site U a s7]
  have hs0 : -(1 / 2) * sgn 0 = -(1 / 2) := by simp [sgn]
  rw [hs0, map_mul ρ _ (U (x + e L 2, 3) * _ * _), map_mul ρ (U (x, 2)) a, mul_one]
  abel

include hρ hf hr0 hr1 hr hg in
/-- **Averaging over the moves of the link `(x + e₂, 3)`.** -/
theorem sum_hs_coeff_ge [NeZero L] (hL : 2 < L) (x : Site L) :
    Fintype.card ι * (4 / 3 * r ^ 6 * weight f U) ≤
      ∑ i, weight f (moveOne (x + e L 2, 3) (g i) U) *
        t.hs (coeff t ρ (moveOne (x + e L 2, 3) (g i) U) x) := by
  obtain ⟨R, hR⟩ := coeff_moveOne (t := t) ρ U hL x
  have u1 : ∀ a, star (ρ a) * ρ a = 1 := fun a => by rw [hρ, ← map_mul, inv_mul_cancel, map_one]
  have u2 : ∀ a, ρ a * star (ρ a) = 1 := fun a => by rw [hρ, ← map_mul, mul_inv_cancel, map_one]
  have h1 := d.sum_hs_ge R (ρ (pl U (x, 0, true))) 1 (ρ (U (x, 2)))
    (ρ (U (x + e L 2, 3) * (U (x + e L 3, 2))⁻¹ * (U (x, 3))⁻¹)) (-(1 / 2)) (u1 _)
    (by rw [star_one, mul_one]) (u1 _) (u2 _) (u1 _) (u2 _)
  have hw := (weight_pos U hf).le
  calc (Fintype.card ι : ℝ) * (4 / 3 * r ^ 6 * weight f U)
      = r ^ 6 * weight f U * (Fintype.card ι * ((-(1 / 2)) ^ 2 * (16 / 3))) := by ring
    _ ≤ r ^ 6 * weight f U * ∑ i, t.hs (coeff t ρ (moveOne (x + e L 2, 3) (g i) U) x) := by
      refine mul_le_mul_of_nonneg_left (h1.trans (le_of_eq ?_)) (by positivity)
      exact sum_congr rfl fun i _ => by rw [hR, hg]
    _ ≤ _ := by
      rw [mul_sum]
      exact sum_le_sum fun i _ => mul_le_mul_of_nonneg_right
        (weight_moveOne U hf hr0 hr1 hr _ _) (t.nonneg _)

/-- Half of the sites are even. -/
theorem two_mul_card_even [NeZero L] : 2 * (Fintype.card (Even' h) : ℝ) = (L : ℝ) ^ 4 := by
  have h1 := sum_sites h (fun _ : Site L => (1 : ℝ)) 0
  simp only [sum_const, card_univ, nsmul_eq_mul, mul_one, Fintype.card_fun, ZMod.card,
    Fintype.card_fin] at h1
  push_cast at h1
  rw [h1]; ring

end QOU.StandardModel.TorusPlaquetteCharge
