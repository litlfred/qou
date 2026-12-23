import CompactQuantumMetrics.FourDCalculus.Connection
import CompactQuantumMetrics.OqSU2ModularNakayama

set_option autoImplicit false

/-!
# Maps of comodules `V → V ⊗ V`

`colin_iff`: for generic `q` they are the combinations of five maps, given by the five planar
diagrams with two strands in and four strands out. The bicovariant left connections are the
translates by `θ ⊗ v` of these maps.

The proof reads the equation of a comodule map through triangular `2 × 2` representations that
send `β` or `γ` to `1`. Five entries of the map determine the others.
-/

namespace QOU.FourDCalculus

open Finset QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "p" => ((q⁻¹ : Rˣ) : R)

/-- Triangular matrices `(t, o, b)`: diagonal `t, b` and corner `o`. -/
def triMul (x y : R × R × R) : R × R × R :=
  (x.1 * y.1, x.1 * y.2.1 + x.2.1 * y.2.2, x.2.2 * y.2.2)

def triEnd (x : R × R × R) : Module.End R (R × R) := borelEnd x.1 x.2.1 x.2.2

theorem triEnd_mul (x y : R × R × R) : triEnd x * triEnd y = triEnd (triMul x y) := by
  refine LinearMap.ext fun v => ?_
  simp only [triEnd, triMul, Module.End.mul_apply, borelEnd_apply]
  ext <;> simp <;> ring

/-- `α ↦ diag (q, 1)`, `δ ↦ diag (q⁻¹, 1)`, and `β`, `γ` to multiples `b`, `c` of one nilpotent. -/
noncomputable def triHom (b c : R) : OqSU2 R q →ₐ[R] Module.End R (R × R) :=
  liftQuadruple q (triEnd (q, 0, 1)) (triEnd (0, b, 0)) (triEnd (0, c, 0)) (triEnd (p, 0, 1))
    { ab := by refine LinearMap.ext fun v => ?_; ext <;> simp [triEnd]
      ag := by refine LinearMap.ext fun v => ?_; ext <;> simp [triEnd]
      bd := by refine LinearMap.ext fun v => ?_; ext <;> simp [triEnd]
      gd := by refine LinearMap.ext fun v => ?_; ext <;> simp [triEnd]
      bg := by refine LinearMap.ext fun v => ?_; ext <;> simp [triEnd]
      det_left := by refine LinearMap.ext fun v => ?_; ext <;> simp [triEnd]
      det_right := by refine LinearMap.ext fun v => ?_; ext <;> simp [triEnd] }

def triU (b c : R) : E → E → R × R × R
  | 𝟎, 𝟎 => (q, 0, 1)
  | 𝟎, 𝟏 => (0, b, 0)
  | 𝟏, 𝟎 => (0, c, 0)
  | 𝟏, 𝟏 => (p, 0, 1)

theorem triHom_u (b c : R) (i j : E) : triHom q b c (u q i j) = triEnd (triU q b c i j) := by
  cases i <;> cases j <;> simp only [u, triHom, liftQuadruple_alpha, liftQuadruple_beta,
    liftQuadruple_gamma, liftQuadruple_delta, triU]

def triV (b c : R) (x y : V) : R × R × R := triMul (triU q b c x.1 y.1) (triU q b c x.2 y.2)
def triVV (b c : R) (x y : V × V) : R × R × R := triMul (triV q b c x.1 y.1) (triV q b c x.2 y.2)

/-- The corner entry. -/
noncomputable def corner (b c : R) : OqSU2 R q →ₗ[R] R where
  toFun a := (triHom q b c a (0, 1)).1
  map_add' x y := by simp
  map_smul' r x := by simp

theorem corner_V (b c : R) (x y : V) : corner q b c (coV q x y) = (triV q b c x y).2.1 := by
  simp only [corner, coV, coT, map_mul, triHom_u, triEnd_mul, LinearMap.coe_mk, AddHom.coe_mk]
  simp [triV, triEnd]

theorem corner_VV (b c : R) (x y : V × V) :
    corner q b c (coVV q x y) = (triVV q b c x y).2.1 := by
  simp only [corner, coVV, coV, coT, map_mul, triHom_u, triEnd_mul, LinearMap.coe_mk,
    AddHom.coe_mk]
  simp [triVV, triV, triEnd]

variable {q}

theorem colin_corner {T : (V → R) →ₗ[R] (V × V → R)} (hT : IsColin q (coV q) (coVV q) T)
    (b c : R) (y : V × V) (x : V) : ∑ x', T (sg x') y * (triV q b c x' x).2.1 =
      ∑ y', T (sg x) y' * (triVV q b c y y').2.1 := by
  have h := congrArg (corner q b c) (hT y x)
  simpa only [map_sum, map_smul, smul_eq_mul, corner_V, corner_VV] using h

theorem colin_zero (hq : Generic q) {T : (V → R) →ₗ[R] (V × V → R)}
    (hT : IsColin q (coV q) (coVV q) T) (x : V) (y : V × V)
    (h : ones x + 1 ≠ ones y.1 + ones y.2) : T (sg x) y = 0 :=
  hq.eq_zero (by omega) (hT.weight weight_V weight_VV y x)

variable (q)

/-- `v ↦` the middle cup inside `v`. -/
def thM : (V → R) →ₗ[R] (V × V → R) := mid q (0 : R) ∘ₗ thL q
/-- `v ↦ cap v • θ ⊗ θ`. -/
def thC : (V → R) →ₗ[R] (V × V → R) := pairs q (0 : R) 1 0 0 ∘ₗ thR q
/-- `v ↦ cap v •` the two nested cups. -/
def thN : (V → R) →ₗ[R] (V × V → R) := mid q (0 : R) ∘ₗ thC q

theorem thM_apply (v : V → R) (y : V × V) :
    thM q v y = v (y.1.1, y.2.2) * cup q (y.1.2, y.2.1) := by
  have h : (q : R) * p = 1 := q.mul_inv
  obtain ⟨⟨a, b⟩, ⟨c, d⟩⟩ := y
  cases a <;> simp [thM, mid_apply, thL_apply, cup] <;> grind

theorem thC_apply (v : V → R) (y : V × V) :
    thC q v y = (v (𝟏, 𝟎) - p * v (𝟎, 𝟏)) * (cup q y.1 * cup q y.2) := by
  simp [thC, pairs_apply, thR_apply]; ring

theorem thN_apply (v : V → R) (y : V × V) :
    thN q v y = (v (𝟏, 𝟎) - p * v (𝟎, 𝟏)) * (cup q (y.1.1, y.2.2) * cup q (y.1.2, y.2.1)) := by
  have h : (q : R) * p = 1 := q.mul_inv
  obtain ⟨⟨a, b⟩, ⟨c, d⟩⟩ := y
  cases a <;> cases d <;> simp [thN, mid_apply, thC_apply, cup] <;> grind

/-- The five-parameter family. -/
def five (l r m c n : R) : (V → R) →ₗ[R] (V × V → R) :=
  l • thL q + r • thR q + m • thM q + c • thC q + n • thN q

theorem five_apply (l r m c n : R) (v : V → R) (y : V × V) : five q l r m c n v y =
    l * thL q v y + r * thR q v y + m * thM q v y + c * thC q v y + n * thN q v y := by
  simp [five]

theorem five_colin (l r m c n : R) : IsColin q (coV q) (coVV q) (five q l r m c n) :=
  ((((colin_thL.smul l).add (colin_thR.smul r)).add ((colin_mid_zero.comp colin_thL).smul m)).add
    ((colin_left.comp colin_thR).smul c)).add
      ((colin_mid_zero.comp (colin_left.comp colin_thR)).smul n)

variable {q}

/-- A map of comodules with five zero entries is zero. -/
theorem colin_eq_zero (hq : Generic q) {T : (V → R) →ₗ[R] (V × V → R)}
    (hT : IsColin q (coV q) (coVV q) T)
    (h1 : T (sg (𝟎, 𝟎)) ((𝟎, 𝟎), (𝟎, 𝟏)) = 0) (h2 : T (sg (𝟎, 𝟎)) ((𝟎, 𝟎), (𝟏, 𝟎)) = 0)
    (h3 : T (sg (𝟎, 𝟎)) ((𝟎, 𝟏), (𝟎, 𝟎)) = 0) (h4 : T (sg (𝟎, 𝟏)) ((𝟎, 𝟎), (𝟏, 𝟏)) = 0)
    (h5 : T (sg (𝟎, 𝟏)) ((𝟎, 𝟏), (𝟎, 𝟏)) = 0) : T = 0 := by
  have h : (q : R) * p = 1 := q.mul_inv
  have z := colin_zero hq hT
  have e00 : T (sg (𝟎, 𝟎)) = 0 := by
    have k := colin_corner hT 1 0 ((𝟎, 𝟎), (𝟎, 𝟎)) (𝟎, 𝟎)
    simp [Fintype.sum_prod_type, triV, triVV, triMul, triU, h1, h2, h3] at k
    funext ⟨⟨a, b⟩, ⟨c, d⟩⟩
    cases a <;> cases b <;> cases c <;> cases d <;>
      first
      | assumption
      | exact z _ _ (by decide)
      | (simp; grind)
  have e01 : T (sg (𝟎, 𝟏)) = 0 := by
    have k1 := colin_corner hT 1 0 ((𝟎, 𝟎), (𝟎, 𝟏)) (𝟎, 𝟏)
    have k2 := colin_corner hT 1 0 ((𝟎, 𝟎), (𝟏, 𝟎)) (𝟎, 𝟏)
    have k3 := colin_corner hT 1 0 ((𝟎, 𝟏), (𝟎, 𝟎)) (𝟎, 𝟏)
    have k4 := colin_corner hT 1 0 ((𝟏, 𝟎), (𝟎, 𝟎)) (𝟎, 𝟏)
    simp [Fintype.sum_prod_type, triV, triVV, triMul, triU, h4, h5, e00] at k1 k2 k3 k4
    have k5 : T (sg (𝟎, 𝟏)) ((𝟎, 𝟏), (𝟏, 𝟎)) = 0 :=
      hq.two (by linear_combination k4 - p * k3 - k2 - q * k1)
    rw [k5] at k2 k3
    funext ⟨⟨a, b⟩, ⟨c, d⟩⟩
    cases a <;> cases b <;> cases c <;> cases d <;>
      first
      | assumption
      | exact z _ _ (by decide)
      | (simp; grind)
  have e10 : T (sg (𝟏, 𝟎)) = 0 := by
    funext y
    have k := colin_corner hT 0 1 y (𝟎, 𝟎)
    simpa [Fintype.sum_prod_type, triV, triMul, triU, e00, e01] using k
  have e11 : T (sg (𝟏, 𝟏)) = 0 := by
    funext y
    have k := colin_corner hT 0 1 y (𝟏, 𝟎)
    simpa [Fintype.sum_prod_type, triV, triMul, triU, e00, e01, e10] using k
  refine LinearMap.ext fun v => funext fun y => ?_
  rw [apply_sum]
  refine Finset.sum_eq_zero fun x _ => ?_
  obtain ⟨a, b⟩ := x
  cases a <;> cases b <;> simp [e00, e01, e10, e11]

/-- **Maps of comodules `V → V ⊗ V`.** -/
theorem colin_iff (hq : Generic q) (T : (V → R) →ₗ[R] (V × V → R)) :
    IsColin q (coV q) (coVV q) T ↔ ∃ l r m c n : R, T = five q l r m c n := by
  constructor
  · intro hT
    have h : (q : R) * p = 1 := q.mul_inv
    obtain ⟨r, hr⟩ : ∃ r, r = T (sg (𝟎, 𝟎)) ((𝟎, 𝟎), (𝟎, 𝟏)) := ⟨_, rfl⟩
    obtain ⟨m, hm⟩ : ∃ m, m = T (sg (𝟎, 𝟎)) ((𝟎, 𝟎), (𝟏, 𝟎)) + q * r := ⟨_, rfl⟩
    obtain ⟨l, hl⟩ : ∃ l, l = T (sg (𝟎, 𝟎)) ((𝟎, 𝟏), (𝟎, 𝟎)) + q * m := ⟨_, rfl⟩
    obtain ⟨n, hn⟩ : ∃ n, n = q * (m - T (sg (𝟎, 𝟏)) ((𝟎, 𝟎), (𝟏, 𝟏))) := ⟨_, rfl⟩
    obtain ⟨c, hc⟩ : ∃ c, c = q * (l + r - q * m + n -
      T (sg (𝟎, 𝟏)) ((𝟎, 𝟏), (𝟎, 𝟏))) := ⟨_, rfl⟩
    refine ⟨l, r, m, c, n, sub_eq_zero.1 (colin_eq_zero hq (hT.sub (five_colin q l r m c n))
      ?_ ?_ ?_ ?_ ?_)⟩ <;>
      simp [five_apply, thL_apply, thR_apply, thM_apply, thC_apply, thN_apply, cup, sg] <;> grind
  · rintro ⟨l, r, m, c, n, rfl⟩
    exact five_colin q l r m c n

end QOU.FourDCalculus
