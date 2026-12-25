import CompactQuantumMetrics.FourDCalculus.Frame
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors

set_option autoImplicit false

/-!
# Morphisms of bicovariant bimodules `V ⊗ V → V ⊗ V`

`hom_VV`: when no `qⁿ - 1` (`n > 0`) is a zero divisor, every morphism is `tau A B C D`.
The ring is an arbitrary commutative ring. In the separated frame the diagonal character of
`O_q(SL_2)` and the operator `u 1 1` force a morphism to preserve the number of `e₁`'s in each
pair; then `u 0 1` alone fixes it on the first pair and `u 1 0` alone on the second.
-/

namespace QOU.FourDCalculus

open Finset QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "p" => ((q⁻¹ : Rˣ) : R)

/-- `q` is not a root of unity, also modulo zero divisors. -/
def Generic : Prop := ∀ n : ℕ, 0 < n → ((q : R) ^ n - 1) ∈ nonZeroDivisors R

variable {q}

theorem Generic.zpow (hq : Generic q) {n : ℤ} (hn : n ≠ 0) {x : R} (h : pw q n * x = x) :
    x = 0 := by
  have key : ∀ m : ℕ, 0 < m → (q : R) ^ m * x = x → x = 0 := fun m hm hx =>
    (mem_nonZeroDivisors_iff_right.mp (hq m hm)) x (by linear_combination hx)
  rcases Int.lt_or_gt_of_ne hn with hneg | hpos
  · obtain ⟨m, rfl⟩ : ∃ m : ℕ, n = -m := ⟨n.natAbs, by omega⟩
    refine key m (by omega) ?_
    have h1 : (q : R) ^ m * pw q (-(m : ℤ)) = 1 := by
      simp only [pw, zpow_neg, zpow_natCast]; norm_cast; simp
    linear_combination (-(q : R) ^ m) * h + x * h1
  · obtain ⟨m, rfl⟩ : ∃ m : ℕ, n = m := ⟨n.natAbs, by omega⟩
    refine key m (by omega) ?_
    simpa [pw] using h

theorem pw_add (m n : ℤ) : pw q (m + n) = (pw q m * pw q n : R) := by
  simp [pw, zpow_add]

theorem Generic.eq_zero (hq : Generic q) {m n : ℤ} (hmn : m ≠ n) {x : R}
    (h : pw q m * x = pw q n * x) : x = 0 := by
  refine hq.zpow (n := m - n) (by omega) ?_
  have h1 : pw q (m - n) = (pw q (-n) * pw q m : R) := by rw [← pw_add]; congr 1; ring
  have h2 : (pw q (-n) * pw q n : R) = 1 := by rw [← pw_add]; simp [pw]
  linear_combination x * h1 + pw q (-n) * h + x * h2

theorem Generic.sub (hq : Generic q) {x : R} (h : (q - p) * x = 0) : x = 0 := by
  have h1 : (q : R) * p = 1 := q.mul_inv
  refine (mem_nonZeroDivisors_iff_right.mp (hq 2 (by norm_num))) x ?_
  linear_combination (q : R) * h + x * h1

/-- `[2]_q` is not a zero divisor. -/
theorem Generic.two (hq : Generic q) {x : R} (h : (q + p) * x = 0) : x = 0 := by
  have h1 : (q : R) * p = 1 := q.mul_inv
  refine (mem_nonZeroDivisors_iff_right.mp (hq 4 (by norm_num))) x ?_
  linear_combination ((q : R) * (q ^ 2 - 1)) * h - (x * (q ^ 2 - 1)) * h1

/-! ### One pair of strands -/

variable (q) in
/-- Entries of `cup cap`. -/
def ee (l k : P) : R := cup q l * (if k = (𝟏, 𝟎) then 1 else if k = (𝟎, 𝟏) then -p else 0)

theorem pair_lower (hq : Generic q) (S : P → P → R) (h0 : ∀ l k, ones l ≠ ones k → S l k = 0)
    (h1 : q * S (𝟎, 𝟎) (𝟎, 𝟎) = q * S (𝟎, 𝟏) (𝟎, 𝟏) + S (𝟎, 𝟏) (𝟏, 𝟎))
    (h2 : S (𝟎, 𝟎) (𝟎, 𝟎) = q * S (𝟏, 𝟎) (𝟎, 𝟏) + S (𝟏, 𝟎) (𝟏, 𝟎))
    (h3 : q * S (𝟎, 𝟏) (𝟎, 𝟏) + S (𝟏, 𝟎) (𝟎, 𝟏) = q * S (𝟏, 𝟏) (𝟏, 𝟏))
    (h4 : q * S (𝟎, 𝟏) (𝟏, 𝟎) + S (𝟏, 𝟎) (𝟏, 𝟎) = S (𝟏, 𝟏) (𝟏, 𝟏)) (l k : P) :
    S l k = S (𝟎, 𝟎) (𝟎, 𝟎) * (if l = k then 1 else 0) + S (𝟏, 𝟎) (𝟎, 𝟏) * ee q l k := by
  have hqp : (q : R) * p = 1 := q.mul_inv
  have e : S (𝟏, 𝟏) (𝟏, 𝟏) - S (𝟎, 𝟎) (𝟎, 𝟎) = 0 := hq.two (by grind)
  obtain ⟨l1, l2⟩ := l; obtain ⟨k1, k2⟩ := k
  cases l1 <;> cases l2 <;> cases k1 <;> cases k2 <;>
    first
    | (rw [h0 _ _ (by decide)]; simp [ee, cup])
    | (clear h0; simp [ee, cup]; done)
    | (clear h0 hq; simp [ee, cup]; grind)

theorem pair_raise (hq : Generic q) (S : P → P → R) (h0 : ∀ l k, ones l ≠ ones k → S l k = 0)
    (h1 : S (𝟏, 𝟏) (𝟏, 𝟏) = S (𝟎, 𝟏) (𝟎, 𝟏) + p * S (𝟎, 𝟏) (𝟏, 𝟎))
    (h2 : p * S (𝟏, 𝟏) (𝟏, 𝟏) = S (𝟏, 𝟎) (𝟎, 𝟏) + p * S (𝟏, 𝟎) (𝟏, 𝟎))
    (h3 : S (𝟎, 𝟏) (𝟎, 𝟏) + p * S (𝟏, 𝟎) (𝟎, 𝟏) = S (𝟎, 𝟎) (𝟎, 𝟎))
    (h4 : S (𝟎, 𝟏) (𝟏, 𝟎) + p * S (𝟏, 𝟎) (𝟏, 𝟎) = p * S (𝟎, 𝟎) (𝟎, 𝟎)) (l k : P) :
    S l k = S (𝟎, 𝟎) (𝟎, 𝟎) * (if l = k then 1 else 0) + S (𝟏, 𝟎) (𝟎, 𝟏) * ee q l k := by
  have hqp : (q : R) * p = 1 := q.mul_inv
  have e : S (𝟏, 𝟏) (𝟏, 𝟏) - S (𝟎, 𝟎) (𝟎, 𝟎) = 0 := hq.two (by grind)
  obtain ⟨l1, l2⟩ := l; obtain ⟨k1, k2⟩ := k
  cases l1 <;> cases l2 <;> cases k1 <;> cases k2 <;>
    first
    | (rw [h0 _ _ (by decide)]; simp [ee, cup])
    | (clear h0; simp [ee, cup]; done)
    | (clear h0 hq; simp [ee, cup]; grind)

/-! ### Entries of a morphism -/

theorem apply_sum {I J : Type*} [Fintype I] [DecidableEq I] (T : (I → R) →ₗ[R] (J → R))
    (t : I → R) (y : J) : T t y = ∑ x, t x * T (sg x) y := by
  have ht : t = ∑ x, t x • sg x := by
    funext i; simp [Finset.sum_apply, sg]
  conv_lhs => rw [ht]
  rw [map_sum, Finset.sum_apply]
  exact Finset.sum_congr rfl fun x _ => by rw [map_smul]; rfl

/-- Weight of a basis vector under the diagonal character `u 0 0 ↦ q⁻¹`, `u 1 1 ↦ q`. -/
def IsWeight {I : Type*} [DecidableEq I] (U : Corep q I) (w : I → ℤ) : Prop :=
  ∀ x' x, diagCharAlgHom (R := R) q q⁻¹ (U x' x) = if x' = x then pw q (w x) else 0

/-- A colinear map preserves weights. -/
theorem IsColin.weight {I J : Type*} [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J]
    {U : Corep q I} {W : Corep q J} {T : (I → R) →ₗ[R] (J → R)}
    (hT : IsColin q U W T) {wI : I → ℤ} {wJ : J → ℤ} (hI : IsWeight U wI) (hJ : IsWeight W wJ)
    (y : J) (x : I) :
    pw q (wI x) * T (sg x) y = pw q (wJ y) * T (sg x) y := by
  have h := congrArg (diagCharAlgHom (R := R) q q⁻¹) (hT y x)
  simp only [map_sum, map_smul, hI _ _, hJ _ _, smul_eq_mul, mul_ite, mul_zero,
    Finset.sum_ite_eq, Finset.sum_ite_eq', Finset.mem_univ, if_true] at h
  linear_combination h

theorem weight_V : IsWeight (coV (R := R) q) (fun x => 2 * ones x - 2) := by
  rintro ⟨a, b⟩ ⟨c, d⟩
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp [coV, coT, u, diagCharAlgHom, ones, pw] <;> norm_cast <;> simp [sq]

theorem weight_T {I J : Type*} [DecidableEq I] [DecidableEq J] {U : Corep q I} {W : Corep q J}
    {wI : I → ℤ} {wJ : J → ℤ} (hI : IsWeight U wI) (hJ : IsWeight W wJ) :
    IsWeight (coT q U W) (fun x => wI x.1 + wJ x.2) := by
  rintro ⟨a, b⟩ ⟨c, d⟩
  simp only [coT, map_mul, hI _ _, hJ _ _, Prod.mk.injEq, pw_add]
  by_cases h1 : a = c <;> by_cases h2 : b = d <;> simp [h1, h2]

variable (q) in
/-- Coaction on `V ⊗ V`. -/
noncomputable def coVV : Corep (R := R) q (V × V) := coT q (coV q) (coV q)

theorem weight_VV : IsWeight (coVV (R := R) q) (fun x => (2 * ones x.1 - 2) + (2 * ones x.2 - 2)) :=
  weight_T weight_V weight_V

/-! ### Morphisms of `V ⊗ V` -/

/-- Multiplication by the total weight. -/
def Kop (t : P × P → R) : P × P → R := fun x => pw q ((2 * ones x.1 - 2) + (2 * ones x.2 - 2)) * t x

theorem mid_Kop (a : R) (t : V × V → R) : mid q a (Kop (q := q) t) = Kop (q := q) (mid q a t) := by
  funext ⟨⟨a, b⟩, ⟨c, d⟩⟩
  cases a <;> cases b <;> cases c <;> cases d <;> simp [mid_apply, cup, Kop, ones] <;> ring

variable {T : (V × V → R) →ₗ[R] (V × V → R)}

/-- `T` in the separated frame. -/
def frame (q : Rˣ) (T : (V × V → R) →ₗ[R] (V × V → R)) : (P × P → R) →ₗ[R] (P × P → R) :=
  mid q ((q⁻¹ : Rˣ) : R) ∘ₗ T ∘ₗ mid q (q : R)

theorem frame_comm (hT : IsHom q (actVV q) (coVV q) (actVV q) (coVV q) T) (i j : E)
    (t : P × P → R) : frame q T (mid q p (actVV q i j (mid q (q : R) t))) =
      mid q p (actVV q i j (mid q (q : R) (frame q T t))) := by
  simp only [frame, LinearMap.comp_apply, mid_mid, hT.act]

theorem frame_weight (hT : IsHom q (actVV q) (coVV q) (actVV q) (coVV q) T) (l k : P × P) :
    pw q ((2 * ones k.1 - 2) + (2 * ones k.2 - 2)) * frame q T (sg k) l =
      pw q ((2 * ones l.1 - 2) + (2 * ones l.2 - 2)) * frame q T (sg k) l := by
  have hK : ∀ t, T (Kop (q := q) t) = Kop (q := q) (T t) := by
    intro t; funext y
    rw [apply_sum T, Kop, apply_sum T t, Finset.mul_sum]
    refine Finset.sum_congr rfl fun x _ => ?_
    have := hT.coact.weight weight_VV weight_VV y x
    simp only [Kop]; linear_combination t x * this
  have h1 : Kop (q := q) (sg k) =
      pw q ((2 * ones k.1 - 2) + (2 * ones k.2 - 2)) • sg k := by
    funext x; by_cases h : x = k <;> simp [Kop, sg, h]
  have h2 : frame q T (Kop (q := q) (sg k)) = Kop (q := q) (frame q T (sg k)) := by
    simp only [frame, LinearMap.comp_apply, mid_Kop, hK]
  rw [h1, map_smul] at h2
  exact congrFun h2 l

attribute [local irreducible] frame mid actVV in
theorem frame_diag (hT : IsHom q (actVV q) (coVV q) (actVV q) (coVV q) T) (l k : P × P) :
    pw q (ones k.1 - ones k.2) * frame q T (sg k) l =
      pw q (ones l.1 - ones l.2) * frame q T (sg k) l := by
  have h1 : mid q p (actVV q 𝟏 𝟏 (mid q (q : R) (sg k))) =
      pw q (ones k.1 - ones k.2) • sg k := by
    funext x; obtain ⟨a, b⟩ := x
    rw [frame_act11]
    by_cases h : (a, b) = k
    · subst h; simp
    · simp [sg, h]
  have h2 := congrFun ((congrArg (frame q T) h1).symm.trans (frame_comm hT 𝟏 𝟏 (sg k))) l
  rw [map_smul] at h2
  obtain ⟨a, b⟩ := l
  rw [frame_act11] at h2
  exact h2

theorem frame_zero (hq : Generic q) (hT : IsHom q (actVV q) (coVV q) (actVV q) (coVV q) T)
    (l k : P × P) (h : ones l.1 ≠ ones k.1 ∨ ones l.2 ≠ ones k.2) :
    frame q T (sg k) l = 0 := by
  by_cases h1 : ones k.1 - ones k.2 = ones l.1 - ones l.2
  · exact hq.eq_zero (by omega) (frame_weight hT l k)
  · exact hq.eq_zero h1 (frame_diag hT l k)

theorem single01 (c b : P) : mid q p (actVV q 𝟎 𝟏 (mid q (q : R) (sg (c, b)))) =
    ((q - p) * pw q (-ones b)) • (Fr q (sg c) (𝟎, 𝟏) • sg ((𝟎, 𝟏), b) +
      Fr q (sg c) (𝟏, 𝟎) • sg ((𝟏, 𝟎), b) +
      Fr q (sg c) (𝟏, 𝟏) • sg ((𝟏, 𝟏), b)) := by
  funext ⟨a, b'⟩
  rw [frame_act01]
  by_cases h : b' = b
  · subst h
    have : (fun x => (sg (c, b') : P × P → R) (x, b')) = sg c := by
      funext x; simp [sg]
    rw [this]
    have h0 : Fr q (sg c) (𝟎, 𝟎) = 0 := rfl
    generalize Fr q (sg c) = w at *
    obtain ⟨a1, a2⟩ := a
    cases a1 <;> cases a2 <;> simp [sg, h0] <;> ring
  · have : (fun x => (sg (c, b) : P × P → R) (x, b')) = 0 := by
      funext x; simp [sg, h]
    rw [this]
    generalize Fr q (sg c) = w at *
    obtain ⟨a1, a2⟩ := a
    cases a1 <;> cases a2 <;> simp [sg, Fr, h]

theorem single10 (c b : P) : mid q p (actVV q 𝟏 𝟎 (mid q (q : R) (sg (b, c)))) =
    ((q - p) * -pw q (ones b)) • (Er q (sg c) (𝟎, 𝟎) • sg (b, (𝟎, 𝟎)) +
      Er q (sg c) (𝟎, 𝟏) • sg (b, (𝟎, 𝟏)) +
      Er q (sg c) (𝟏, 𝟎) • sg (b, (𝟏, 𝟎))) := by
  funext ⟨b', a⟩
  rw [frame_act10]
  by_cases h : b' = b
  · subst h
    have : (fun x => (sg (b', c) : P × P → R) (b', x)) = sg c := by
      funext x; simp [sg]
    rw [this]
    have h0 : Er q (sg c) (𝟏, 𝟏) = 0 := rfl
    generalize Er q (sg c) = w at *
    obtain ⟨a1, a2⟩ := a
    cases a1 <;> cases a2 <;> simp [sg, h0] <;> ring
  · have : (fun x => (sg (b, c) : P × P → R) (b', x)) = 0 := by
      funext x; simp [sg, h]
    rw [this]
    generalize Er q (sg c) = w at *
    obtain ⟨a1, a2⟩ := a
    cases a1 <;> cases a2 <;> simp [sg, Er, h]

end QOU.FourDCalculus
