import QOU.StandardModel.GaugeCommutantHighestWeight
import Mathlib.Algebra.Module.Pi
import Mathlib.Tactic.FinCases

/-!
# A model of the two-strand highest-weight axioms

The axioms of `GaugeCommutantHighestWeight.TwoStrand` hold on `V ⊗ V` written as functions
`Fin 2 × Fin 2 → R` (a vector `f` stands for `∑ f(i, j) eᵢ ⊗ eⱼ`), with the Jimbo weight
operator, the coproduct of `E`, and the crossing. So the axioms are consistent, and every
consequence in that file applies to `V ⊗ V`. Over a commutative domain we need `q ≠ 0, ±1`.

-- Ref: [jimbo1986] Jimbo (1986), Lett. Math. Phys. 11, 247-252
-/

namespace QOU.StandardModel.GaugeCommutantHighestWeight

variable {R : Type*} [CommRing R]

/-- Index pairs `(i, j)` for `eᵢ ⊗ eⱼ`. -/
abbrev VV := Fin 2 × Fin 2

/-- The basis tensor `eᵢ ⊗ eⱼ`. -/
def ev (i j : Fin 2) : VV → R := fun x => if x = (i, j) then 1 else 0

/-- Weight operator `K ⊗ K`, `K = diag(q, 1)`. -/
def mK (q : R) : Module.End R (VV → R) where
  toFun f x := (if x.1 = 0 then q else 1) * (if x.2 = 0 then q else 1) * f x
  map_add' f g := by funext x; simp [mul_add]
  map_smul' c f := by funext x; simp; ring

/-- Coproduct `ΔE = E ⊗ K + 1 ⊗ E`, with `E e₁ = e₀`, `K e₀ = q e₀`, `K e₁ = qi e₁`. -/
def mE (q qi : R) : Module.End R (VV → R) where
  toFun f x :=
    if x = (0, 0) then f (0, 1) + q * f (1, 0)
    else if x = (0, 1) then qi * f (1, 1)
    else if x = (1, 0) then f (1, 1) else 0
  map_add' f g := by funext x; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' c f := by funext x; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
                      split_ifs <;> ring

/-- The crossing on `V ⊗ V`. -/
def mG (q qi : R) : Module.End R (VV → R) where
  toFun f x :=
    if x = (0, 0) then qi * f (0, 0)
    else if x = (0, 1) then -(q - qi) * f (0, 1) + f (1, 0)
    else if x = (1, 0) then f (0, 1) else qi * f (1, 1)
  map_add' f g := by funext x; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' c f := by funext x; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
                      split_ifs <;> ring

omit [CommRing R] in
theorem vv_cases (x : VV) : x = (0, 0) ∨ x = (0, 1) ∨ x = (1, 0) ∨ x = (1, 1) := by
  obtain ⟨i, j⟩ := x; fin_cases i <;> fin_cases j <;> simp

omit [CommRing R] in
/-- Two vectors agreeing at the four basis indices are equal. -/
theorem vv_ext {f g : VV → R} (h00 : f (0, 0) = g (0, 0)) (h01 : f (0, 1) = g (0, 1))
    (h10 : f (1, 0) = g (1, 0)) (h11 : f (1, 1) = g (1, 1)) : f = g := by
  funext x
  rcases vv_cases x with rfl | rfl | rfl | rfl <;> assumption

/-- The model of the axioms over a commutative domain, `q * qi = 1`, `q ≠ 1`, `q ≠ -1`. -/
noncomputable def model [IsDomain R] {q qi : R} (hq : q * qi = 1) (h1 : q - 1 ≠ 0)
    (h2 : q + 1 ≠ 0) : TwoStrand R (VV → R) where
  q := q
  qi := qi
  K := mK q
  E := mE q qi
  g := mG q qi
  s := ev 0 0
  b := ev 1 1
  n := ev 0 1
  hq := hq
  KE x := by apply vv_ext <;> simp [mK, mE] <;> ring
  Ks := by apply vv_ext <;> simp [mK, ev]
  Kb := by apply vv_ext <;> simp [mK, ev]
  Kn := by apply vv_ext <;> simp [mK, ev]
  decomp x := by
    refine ⟨x (0, 0) • ev 0 0, x (0, 1) • ev 0 1 + x (1, 0) • ev 1 0, x (1, 1) • ev 1 1,
      ?_, ?_, ?_, ?_⟩ <;> apply vv_ext <;> simp [mK, ev] <;> ring
  top y hy := by
    have hq0 : q ≠ 0 := by rintro rfl; simp at hq
    have c01 := congrFun hy (0, 1); have c10 := congrFun hy (1, 0); have c11 := congrFun hy (1, 1)
    simp [mK, -mul_eq_mul_right_iff, -mul_eq_mul_left_iff] at c01 c10 c11
    have e1 : (q * (q - 1)) * y (0, 1) = 0 := by linear_combination -c01
    have e2 : (q * (q - 1)) * y (1, 0) = 0 := by linear_combination -c10
    have e3 : ((q - 1) * (q + 1)) * y (1, 1) = 0 := by linear_combination -c11
    have n1 : q * (q - 1) ≠ 0 := mul_ne_zero hq0 h1
    have n3 : (q - 1) * (q + 1) ≠ 0 := mul_ne_zero h1 h2
    refine ⟨y (0, 0), ?_⟩
    apply vv_ext <;> simp [ev]
    · exact (mul_eq_zero.mp e1).resolve_left n1
    · exact (mul_eq_zero.mp e2).resolve_left n1
    · exact (mul_eq_zero.mp e3).resolve_left n3
  bot y hy := by
    have c00 := congrFun hy (0, 0); have c01 := congrFun hy (0, 1); have c10 := congrFun hy (1, 0)
    simp [mK, -mul_eq_mul_right_iff, -mul_eq_mul_left_iff] at c00 c01 c10
    have e0 : ((q - 1) * (q + 1)) * y (0, 0) = 0 := by linear_combination c00
    have e1 : (q - 1) * y (0, 1) = 0 := by linear_combination c01
    have e2 : (q - 1) * y (1, 0) = 0 := by linear_combination c10
    refine ⟨y (1, 1), ?_⟩
    apply vv_ext <;> simp [ev]
    · exact (mul_eq_zero.mp e0).resolve_left (mul_ne_zero h1 h2)
    · exact (mul_eq_zero.mp e1).resolve_left h1
    · exact (mul_eq_zero.mp e2).resolve_left h1
  mid y hy := by
    have hq0 : q ≠ 0 := by rintro rfl; simp at hq
    have c00 := congrFun hy (0, 0); have c11 := congrFun hy (1, 1)
    simp [mK, -mul_eq_mul_right_iff, -mul_eq_mul_left_iff] at c00 c11
    have e0 : (q * (q - 1)) * y (0, 0) = 0 := by linear_combination c00
    have e1 : (q - 1) * y (1, 1) = 0 := by linear_combination -c11
    have z0 := (mul_eq_zero.mp e0).resolve_left (mul_ne_zero hq0 h1)
    have z1 := (mul_eq_zero.mp e1).resolve_left h1
    refine ⟨y (1, 0), y (0, 1) - qi * y (1, 0), ?_⟩
    apply vv_ext <;> simp [mE, ev, z0, z1] <;> ring
  EEb := by apply vv_ext <;> simp [mE, ev] <;> ring
  prim y hy hE := by
    have hq0 : q ≠ 0 := by rintro rfl; simp at hq
    have c00 := congrFun hy (0, 0); have c11 := congrFun hy (1, 1)
    simp [mK, -mul_eq_mul_right_iff, -mul_eq_mul_left_iff] at c00 c11
    have e0 : (q * (q - 1)) * y (0, 0) = 0 := by linear_combination c00
    have e1 : (q - 1) * y (1, 1) = 0 := by linear_combination -c11
    have z0 := (mul_eq_zero.mp e0).resolve_left (mul_ne_zero hq0 h1)
    have z1 := (mul_eq_zero.mp e1).resolve_left h1
    have k := congrFun hE (0, 0)
    simp [mE] at k
    refine ⟨y (1, 0), ?_⟩
    apply vv_ext <;> simp [mG, ev, z0, z1] <;>
      first | ring1 | linear_combination k | linear_combination -k | linear_combination y (1, 0) * hq | linear_combination -(y (1, 0) * hq) | linear_combination k + y (1, 0) * hq | linear_combination -k - y (1, 0) * hq | linear_combination k - y (1, 0) * hq | linear_combination -k + y (1, 0) * hq
  s_free r hr := by simpa [ev] using congrFun hr (0, 0)
  hecke x := by apply vv_ext <;> simp [mG] <;> 
      (first | ring1 | linear_combination x (0, 0) * hq | linear_combination -(x (0, 0) * hq) | linear_combination x (0, 1) * hq | linear_combination -(x (0, 1) * hq) | linear_combination x (1, 0) * hq | linear_combination -(x (1, 0) * hq) | linear_combination x (1, 1) * hq | linear_combination -(x (1, 1) * hq))
  gK x := by apply vv_ext <;> simp [mG, mK] <;> ring
  gE x := by apply vv_ext <;> simp [mG, mE] <;> 
      (first | ring1 | linear_combination x (0, 0) * hq | linear_combination -(x (0, 0) * hq) | linear_combination x (0, 1) * hq | linear_combination -(x (0, 1) * hq) | linear_combination x (1, 0) * hq | linear_combination -(x (1, 0) * hq) | linear_combination x (1, 1) * hq | linear_combination -(x (1, 1) * hq))
  gs := by apply vv_ext <;> simp [mG, ev]
  gb := by apply vv_ext <;> simp [mG, ev]

/-- **Two-strand Jimbo commutant on `V ⊗ V`.** Over a commutative domain with `q * qi = 1` and
`q ≠ 0, ±1`, `q² ≠ -1`, every endomorphism of `V ⊗ V` commuting with `K ⊗ K` and `ΔE` is
`u + v g`. -/
theorem gl2_commutant [IsDomain R] {q qi : R} (hq : q * qi = 1) (h1 : q - 1 ≠ 0)
    (h2 : q + 1 ≠ 0) (h3 : q ^ 2 + 1 ≠ 0) (T : Module.End R (VV → R))
    (hK : ∀ x, T (mK q x) = mK q (T x)) (hE : ∀ x, T (mE q qi x) = mE q qi (T x)) :
    ∃ u v : R, T = u • (1 : Module.End R (VV → R)) + v • mG q qi := by
  have hqi : q + qi ≠ 0 := by
    intro h; apply h3; linear_combination q * h - hq
  exact (model hq h1 h2).commutant_eq_span T hqi hK hE

end QOU.StandardModel.GaugeCommutantHighestWeight

