import QOU.EightfoldWay.UqSl3FundamentalGenerators
import Mathlib.Tactic.Module
import Mathlib.Tactic.FinCases

/-!
# Ribbon twist of `U_q(sl₃)` on the fundamental module (candidate, scope (a), nothing wired)

Over a commutative ring `R` containing `t, ti` with `t * ti = 1`, put `q = t³`, `qi = ti³`
(so `q^{1/3} = t` is a genuine ring element and the cube-root normalisation is *proved*,
not stated).  `W ⊗ W`, `W = R³`, is modelled without coordinates: a ring `B` that carries
elementary units `p ((a, c), (b, d))` indexed by pairs of indices (`RingUnits (Fin 3 × Fin 3) B`;
`p ((a, c), (b, d))` stands for `e_{ab} ⊗ e_{cd}`), and for the three-fold tensor power a ring `C`
with units indexed by triples.  The Jimbo braiding is
`Ř = ti • Ř₀` with `Ř₀ e_aa = q e_aa`, `Ř₀ e_ab = e_ba` (`a < b`),
`Ř₀ e_ba = e_ab + (q - qi) e_ba` (`a < b`), written as a ring element built from the units.

Proved here, by rewriting products of units with `e_{ij} e_{kl} = δ_{jk} e_{il}`:

* `Ř₀` commutes with `Δ(K_i) = K_i ⊗ K_i`, `Δ(E_i) = E_i ⊗ K_i + 1 ⊗ E_i`,
  `Δ(F_i) = F_i ⊗ 1 + K_i⁻¹ ⊗ F_i` (so it is the `U_q(sl₃)`-braiding in that coproduct
  convention), the Hecke relation `Ř₀² = (q - qi) Ř₀ + 1`, hence `(Ř - t²)(Ř + ti⁴) = 0`.
* the braid relation `Ř₁ Ř₂ Ř₁ = Ř₂ Ř₁ Ř₂` on the three-fold tensor power.
* `K_{2ρ} = K₁² K₂² = q² e₁₁ + e₂₂ + qi² e₃₃`, with weights sum `q² + 1 + qi²`, and
  `(q - qi)(q² + 1 + qi²) = q³ - qi³`, i.e. `dim_q W = [3]_q`.
* the quantum partial trace `(id ⊗ tr_q)(Ř₀) = q³ · 1`, therefore
  `(id ⊗ tr_q)(Ř) = t⁸ · 1` and `(id ⊗ tr_q)(Ř⁻¹) = ti⁸ · 1`: the ribbon twist of `W` is the
  scalar `t⁸ = q^{8/3} = q^{(ω₁, ω₁ + 2ρ)}`.  The exponent `(λ, λ + 2ρ)` is tabulated in
  thirds (`casThirds`) and its consistency with the eigenvalues of `Ř²` on `Sym²`/`Λ²` is proved.

The partial trace is not a coordinate extraction: `PartialTrace` is an additive, `R`-homogeneous
map `B → A` that sends the pair unit `e_{ab} ⊗ e_{a'c}` to `δ_{bc} w_b e_{aa'}` with the
`K_{2ρ}` weights `w`.  Theorems about it are conditional on such a map being supplied (the
free realisation provides one; this file does not construct it).

Not proved here (no abstract Hopf algebra is built): that `(id ⊗ tr_q)(Ř)` *is* the action of
the Drinfeld element `u K_{2ρ}⁻¹`; this is the standard ribbon-category identity and is the
interpretation, not a theorem of this file.  No measured value enters; no real numbers.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.UqSl3

open QOU.EightfoldWay

variable {R : Type*} [CommRing R]

/-- The pair units sum to `1`, spelled out (`e_{ab} ⊗ e_{cd}` with `a = b`, `c = d`). -/
theorem RingUnits_one_nine {B : Type*} [Ring B] (P : RingUnits (Fin 3 × Fin 3) B) :
    P.e ((0, 0), (0, 0)) + P.e ((0, 1), (0, 1)) + P.e ((0, 2), (0, 2))
      + (P.e ((1, 0), (1, 0)) + P.e ((1, 1), (1, 1)) + P.e ((1, 2), (1, 2)))
      + (P.e ((2, 0), (2, 0)) + P.e ((2, 1), (2, 1)) + P.e ((2, 2), (2, 2))) = 1 := by
  rw [← P.sum_diag]
  simp [Fintype.sum_prod_type, Fin.sum_univ_three]

section braidDef
variable {κ : Type} [Fintype κ] [DecidableEq κ] {C : Type*} [Ring C] [Algebra R C]

/-- The unnormalised braiding `Ř₀` (Jimbo, `gl₃` fundamental) as a ring element, with the two
tensor slots placed into the unit index set `κ` by `emb`. -/
def braidVia (Q : RingUnits κ C) (emb : Fin 3 × Fin 3 → κ) (q qi : R) : C :=
  q • (Q.e (emb (0, 0), emb (0, 0)) + Q.e (emb (1, 1), emb (1, 1)) + Q.e (emb (2, 2), emb (2, 2)))
  + (Q.e (emb (1, 0), emb (0, 1)) + Q.e (emb (2, 0), emb (0, 2)) + Q.e (emb (2, 1), emb (1, 2)))
  + (Q.e (emb (0, 1), emb (1, 0)) + Q.e (emb (0, 2), emb (2, 0)) + Q.e (emb (1, 2), emb (2, 1)))
  + (q - qi) • (Q.e (emb (1, 0), emb (1, 0)) + Q.e (emb (2, 0), emb (2, 0))
      + Q.e (emb (2, 1), emb (2, 1)))

end braidDef

variable {B : Type*} [Ring B] [Algebra R B] (P : RingUnits (Fin 3 × Fin 3) B)

/-- The unnormalised braiding `Ř₀` on `W ⊗ W`. -/
def braid0 (q qi : R) : B := braidVia P (fun x => x) q qi

/-- The normalised braiding `Ř = ti • Ř₀`, with `q = t³`. -/
def braid (t ti : R) : B := ti • braid0 P (t ^ 3) (ti ^ 3)

/-- A diagonal element `diag(a₀,a₁,a₂) ⊗ diag(b₀,b₁,b₂)` of `W ⊗ W`. -/
def dDiag (a0 a1 a2 b0 b1 b2 : R) : B :=
  (a0 * b0) • P.e ((0, 0), (0, 0)) + (a0 * b1) • P.e ((0, 1), (0, 1))
    + (a0 * b2) • P.e ((0, 2), (0, 2))
  + ((a1 * b0) • P.e ((1, 0), (1, 0)) + (a1 * b1) • P.e ((1, 1), (1, 1))
    + (a1 * b2) • P.e ((1, 2), (1, 2)))
  + ((a2 * b0) • P.e ((2, 0), (2, 0)) + (a2 * b1) • P.e ((2, 1), (2, 1))
    + (a2 * b2) • P.e ((2, 2), (2, 2)))

/-- Coproduct images on `W ⊗ W`. -/
def dK1 (q qi : R) : B := dDiag P q qi 1 q qi 1
def dK2 (q qi : R) : B := dDiag P 1 q qi 1 q qi

/-- `Δ(E₁) = E₁ ⊗ K₁ + 1 ⊗ E₁`. -/
def dE1 (q qi : R) : B :=
  (q • P.e ((0, 0), (1, 0)) + qi • P.e ((0, 1), (1, 1)) + P.e ((0, 2), (1, 2)))
    + (P.e ((0, 0), (0, 1)) + P.e ((1, 0), (1, 1)) + P.e ((2, 0), (2, 1)))

/-- `Δ(E₂) = E₂ ⊗ K₂ + 1 ⊗ E₂`. -/
def dE2 (q qi : R) : B :=
  (P.e ((1, 0), (2, 0)) + q • P.e ((1, 1), (2, 1)) + qi • P.e ((1, 2), (2, 2)))
    + (P.e ((0, 1), (0, 2)) + P.e ((1, 1), (1, 2)) + P.e ((2, 1), (2, 2)))

/-- `Δ(F₁) = F₁ ⊗ 1 + K₁⁻¹ ⊗ F₁`. -/
def dF1 (q qi : R) : B :=
  (P.e ((1, 0), (0, 0)) + P.e ((1, 1), (0, 1)) + P.e ((1, 2), (0, 2)))
    + (qi • P.e ((0, 1), (0, 0)) + q • P.e ((1, 1), (1, 0)) + P.e ((2, 1), (2, 0)))

/-- `Δ(F₂) = F₂ ⊗ 1 + K₂⁻¹ ⊗ F₂`. -/
def dF2 (q qi : R) : B :=
  (P.e ((2, 0), (1, 0)) + P.e ((2, 1), (1, 1)) + P.e ((2, 2), (1, 2)))
    + (P.e ((0, 2), (0, 1)) + qi • P.e ((1, 2), (1, 1)) + q • P.e ((2, 2), (2, 1)))

section intertwine
variable (q qi : R) (hq : q * qi = 1)
include hq

omit hq in
set_option maxHeartbeats 1600000 in
theorem braid0_comm_dK1 : braid0 P q qi * dK1 P q qi = dK1 P q qi * braid0 P q qi := by
  unfold braid0 braidVia dK1 dDiag; unit_tac

omit hq in
set_option maxHeartbeats 1600000 in
theorem braid0_comm_dK2 : braid0 P q qi * dK2 P q qi = dK2 P q qi * braid0 P q qi := by
  unfold braid0 braidVia dK2 dDiag; unit_tac

set_option maxHeartbeats 1600000 in
theorem braid0_comm_dE1 : braid0 P q qi * dE1 P q qi = dE1 P q qi * braid0 P q qi := by
  unfold braid0 braidVia dE1; unit_tac

set_option maxHeartbeats 1600000 in
theorem braid0_comm_dE2 : braid0 P q qi * dE2 P q qi = dE2 P q qi * braid0 P q qi := by
  unfold braid0 braidVia dE2; unit_tac

set_option maxHeartbeats 1600000 in
theorem braid0_comm_dF1 : braid0 P q qi * dF1 P q qi = dF1 P q qi * braid0 P q qi := by
  unfold braid0 braidVia dF1; unit_tac

set_option maxHeartbeats 1600000 in
theorem braid0_comm_dF2 : braid0 P q qi * dF2 P q qi = dF2 P q qi * braid0 P q qi := by
  unfold braid0 braidVia dF2; unit_tac

set_option maxHeartbeats 1600000 in
/-- Hecke relation `Ř₀² = (q - qi) Ř₀ + 1`, i.e. `(Ř₀ - q)(Ř₀ + qi) = 0`. -/
theorem braid0_hecke :
    braid0 P q qi * braid0 P q qi = (q - qi) • braid0 P q qi + (1 : B) := by
  rw [← RingUnits_one_nine P]
  unfold braid0 braidVia; unit_tac

theorem braid0_mul_inv : braid0 P q qi * (braid0 P q qi - (q - qi) • (1 : B)) = 1 := by
  rw [mul_sub, braid0_hecke P q qi hq, mul_smul_comm, mul_one, add_sub_cancel_left]

end intertwine

/-! ### The braid relation on `W ⊗ W ⊗ W` -/

section triple
variable {C : Type*} [Ring C] [Algebra R C] (Q : RingUnits (Fin 3 × Fin 3 × Fin 3) C)

/-- `Ř₀` acting on tensor factors 1,2 of `W ⊗ W ⊗ W`. -/
def braid1 (q qi : R) : C :=
  ∑ c : Fin 3, braidVia Q (fun x => (x.1, x.2, c)) q qi

/-- `Ř₀` acting on tensor factors 2,3. -/
def braid2 (q qi : R) : C :=
  ∑ c : Fin 3, braidVia Q (fun x => (c, x.1, x.2)) q qi

/-- Left action of `Ř₀₁` on a unit: the first two slots of the row index are permuted. -/
theorem braid1_mul_unit (q qi : R) (a b c : Fin 3) (y : Fin 3 × Fin 3 × Fin 3) :
    braid1 Q q qi * Q.e ((a, b, c), y) =
      if a = b then q • Q.e ((a, b, c), y)
      else if a < b then Q.e ((b, a, c), y)
      else Q.e ((b, a, c), y) + (q - qi) • Q.e ((a, b, c), y) := by
  unfold braid1 braidVia
  fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp [Fin.sum_univ_three, add_mul, RingUnits.mul]

/-- Left action of `Ř₀₂` on a unit. -/
theorem braid2_mul_unit (q qi : R) (a b c : Fin 3) (y : Fin 3 × Fin 3 × Fin 3) :
    braid2 Q q qi * Q.e ((a, b, c), y) =
      if b = c then q • Q.e ((a, b, c), y)
      else if b < c then Q.e ((a, c, b), y)
      else Q.e ((a, c, b), y) + (q - qi) • Q.e ((a, b, c), y) := by
  unfold braid2 braidVia
  fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp [Fin.sum_univ_three, add_mul, RingUnits.mul]

set_option maxHeartbeats 16000000 in
/-- The braid relation `Ř₁ Ř₂ Ř₁ = Ř₂ Ř₁ Ř₂` on `W ⊗ W ⊗ W`. -/
theorem braid0_braid_relation (q qi : R) (hq : q * qi = 1) :
    braid1 Q q qi * braid2 Q q qi * braid1 Q q qi
      = braid2 Q q qi * braid1 Q q qi * braid2 Q q qi := by
  rw [mul_assoc, mul_assoc]
  conv_lhs => arg 2; arg 2; unfold braid1 braidVia
  conv_rhs => arg 2; arg 2; unfold braid2 braidVia
  simp [Fin.sum_univ_three, mul_add, braid1_mul_unit, braid2_mul_unit]
  match_scalars <;> grind

end triple

section ribbon
variable {A : Type*} [Ring A] [Algebra R A] (U : RingUnits (Fin 3) A) (q qi : R)

/-- `K_{2ρ} = K₁² K₂²`, in closed form `q² e₁₁ + e₂₂ + qi² e₃₃`. -/
def K2rho : A := (q ^ 2) • U.e (0, 0) + U.e (1, 1) + (qi ^ 2) • U.e (2, 2)

theorem K2rho_eq (hq : q * qi = 1) :
    K1 U q qi * K1 U q qi * (K2 U q qi * K2 U q qi) = K2rho U q qi := by
  unfold K1 K2 K2rho; unit_tac

/-- The quantum dimension `q² + 1 + qi²` (the sum of the `K_{2ρ}` weights). -/
def qdim (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- `[3]_q = (q³ - qi³)/(q - qi)`, cleared. -/
theorem qdim_is_q3 (hq : q * qi = 1) : (q - qi) * qdim q qi = q ^ 3 - qi ^ 3 := by
  unfold qdim; grind

/-- A quantum partial trace over the second tensor factor, `tr₂(X (1 ⊗ K))` with `K` diagonal with
weights `w`: an additive, `R`-homogeneous map `B → A` sending the pair unit `e_{ab} ⊗ e_{a'c}` to
`δ_{bc} w_b e_{aa'}`.  Supplied as data (a hypothesis of the theorems below); the free realisation
provides one. -/
structure PartialTrace (U : RingUnits (Fin 3) A) (w : Fin 3 → R) where
  toFun : B → A
  map_add : ∀ x y, toFun (x + y) = toFun x + toFun y
  map_smul : ∀ (c : R) x, toFun (c • x) = c • toFun x
  on_unit : ∀ a b c a' : Fin 3,
    toFun (P.e ((a, b), (a', c))) = if b = c then w b • U.e (a, a') else 0

namespace PartialTrace

variable {P U} {w : Fin 3 → R} (T : PartialTrace P U w)

theorem map_sub (x y : B) : T.toFun (x - y) = T.toFun x - T.toFun y := by
  have h := T.map_add (x - y) y
  rw [sub_add_cancel] at h
  rw [h, add_sub_cancel_right]

theorem map_one : T.toFun (1 : B) = (w 0 + w 1 + w 2) • (1 : A) := by
  rw [← RingUnits_one_nine P, ← U.one_three]
  simp only [T.map_add, T.on_unit]
  simp [add_smul, smul_add]

end PartialTrace

/-- The `K_{2ρ}` weights. -/
def rhoWeights (q qi : R) : Fin 3 → R := fun b => if b = 0 then q ^ 2 else if b = 1 then 1 else qi ^ 2

/-- `(id ⊗ tr_q)(Ř₀) = q³ · 1`. -/
theorem ptr2_braid0 (T : PartialTrace P U (rhoWeights q qi)) (hq : q * qi = 1) :
    T.toFun (braid0 P q qi) = (q ^ 3) • (1 : A) := by
  rw [← U.one_three]
  unfold braid0 braidVia
  simp only [T.map_add, T.map_smul, T.on_unit, rhoWeights]
  simp
  match_scalars <;> grind

/-- `(id ⊗ tr_q)(Ř₀⁻¹) = qi³ · 1`. -/
theorem ptr2_braid0_inv (T : PartialTrace P U (rhoWeights q qi)) (hq : q * qi = 1) :
    T.toFun (braid0 P q qi - (q - qi) • (1 : B)) = (qi ^ 3) • (1 : A) := by
  rw [T.map_sub, ptr2_braid0 P U q qi T hq, T.map_smul, T.map_one]
  simp only [rhoWeights]
  simp
  rw [← U.one_three]
  match_scalars <;> grind

end ribbon

section twist
variable {A : Type*} [Ring A] [Algebra R A] (U : RingUnits (Fin 3) A)
variable (t ti : R) (ht : t * ti = 1)
include ht

/-- The cube-root normalisation is PROVED: `q = t³`, `qi = ti³` satisfy `q * qi = 1`. -/
theorem cube_root_pair : t ^ 3 * ti ^ 3 = 1 := by
  rw [← mul_pow, ht, one_pow]

/-- `(Ř - t²)(Ř + ti⁴) = 0`: eigenvalues `q^{2/3}` on `Sym²`, `-q^{-4/3}` on `Λ²`. -/
theorem braid_hecke_eigen :
    (braid P t ti - (t ^ 2) • (1 : B)) * (braid P t ti + (ti ^ 4) • (1 : B)) = 0 := by
  have h0 := braid0_hecke P (t ^ 3) (ti ^ 3) (cube_root_pair t ti ht)
  unfold braid
  have key : (ti • braid0 P (t ^ 3) (ti ^ 3) - (t ^ 2) • (1 : B)) *
      (ti • braid0 P (t ^ 3) (ti ^ 3) + (ti ^ 4) • (1 : B)) =
      (ti ^ 2) • (braid0 P (t ^ 3) (ti ^ 3) * braid0 P (t ^ 3) (ti ^ 3)) +
      (ti * ti ^ 4 - ti * t ^ 2) • braid0 P (t ^ 3) (ti ^ 3) - (t ^ 2 * ti ^ 4) • (1 : B) := by
    simp only [sub_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul,
      mul_one, smul_smul, smul_sub, sub_smul]
    module
  rw [key, h0]
  have a1 : ti ^ 2 * (t ^ 3 - ti ^ 3) + (ti * ti ^ 4 - ti * t ^ 2) = 0 := by grind
  have a2 : ti ^ 2 - t ^ 2 * ti ^ 4 = 0 := by grind
  have e : (ti ^ 2) • ((t ^ 3 - ti ^ 3) • braid0 P (t ^ 3) (ti ^ 3) + (1 : B)) +
      (ti * ti ^ 4 - ti * t ^ 2) • braid0 P (t ^ 3) (ti ^ 3) - (t ^ 2 * ti ^ 4) • (1 : B) =
      (ti ^ 2 * (t ^ 3 - ti ^ 3) + (ti * ti ^ 4 - ti * t ^ 2)) • braid0 P (t ^ 3) (ti ^ 3) +
      (ti ^ 2 - t ^ 2 * ti ^ 4) • (1 : B) := by module
  rw [e, a1, a2]; simp

/-- `(id ⊗ tr_q)(Ř) = t⁸ · 1`: the ribbon twist of `W` is the scalar `t⁸ = q^{8/3}`. -/
theorem ribbon_twist (T : PartialTrace P U (rhoWeights (t ^ 3) (ti ^ 3))) :
    T.toFun (braid P t ti) = (t ^ 8) • (1 : A) := by
  have := ptr2_braid0 P U (t ^ 3) (ti ^ 3) T (cube_root_pair t ti ht)
  unfold braid
  rw [T.map_smul, this, smul_smul]
  congr 1
  grind

end twist

/-- The inverse braiding `Ř⁻¹ = t • (Ř₀ - (q - qi))`. -/
def braidInv (t ti : R) : B := t • (braid0 P (t ^ 3) (ti ^ 3) - (t ^ 3 - ti ^ 3) • (1 : B))

section twist_inv
variable {A : Type*} [Ring A] [Algebra R A] (U : RingUnits (Fin 3) A)
variable (t ti : R) (ht : t * ti = 1)
include ht

theorem braid_mul_braidInv : braid P t ti * braidInv P t ti = 1 := by
  unfold braid braidInv
  rw [smul_mul_assoc, mul_smul_comm, smul_smul, braid0_mul_inv P _ _ (cube_root_pair t ti ht),
    mul_comm ti t, ht, one_smul]

/-- `(id ⊗ tr_q)(Ř⁻¹) = ti⁸ · 1`. -/
theorem ribbon_twist_inv (T : PartialTrace P U (rhoWeights (t ^ 3) (ti ^ 3))) :
    T.toFun (braidInv P t ti) = (ti ^ 8) • (1 : A) := by
  unfold braidInv
  rw [T.map_smul, ptr2_braid0_inv P U _ _ T (cube_root_pair t ti ht), smul_smul]
  congr 1
  grind

end twist_inv

/-! ### The exponent `(λ, λ + 2ρ)` and its consistency with `Ř²` -/

/-- `3 (λ, λ + 2ρ)` for `λ = a ω₁ + b ω₂` (`(ω₁,ω₁) = (ω₂,ω₂) = 2/3`, `(ω₁,ω₂) = 1/3`,
`(ρ, ω_i) = 1`): `2(a² + ab + b²) + 6(a + b)`. The twist is `t^{casThirds a b}`, `q = t³`. -/
def casThirds (a b : ℕ) : ℕ := 2 * (a ^ 2 + a * b + b ^ 2) + 6 * (a + b)

theorem casThirds_omega1 : casThirds 1 0 = 8 := by decide
theorem casThirds_omega2 : casThirds 0 1 = 8 := by decide
theorem casThirds_sym : casThirds 2 0 = 20 := by decide
theorem casThirds_adjoint : casThirds 1 1 = 18 := by decide

section consistency
variable (t ti : R) (ht : t * ti = 1)
include ht

/-- The ribbon axiom `θ_{V⊗V} = Ř² (θ ⊗ θ)` on the two simple summands, with the eigenvalues of
`Ř` from `braid_hecke_eigen`: `θ_{2ω₁} = θ_{ω₁}² · (t²)²` and `θ_{ω₂} = θ_{ω₁}² · (ti⁴)²`. -/
theorem twist_consistency :
    t ^ casThirds 2 0 = (t ^ casThirds 1 0) ^ 2 * (t ^ 2) ^ 2 ∧
    t ^ casThirds 0 1 = (t ^ casThirds 1 0) ^ 2 * (ti ^ 4) ^ 2 := by
  refine ⟨by simp [casThirds]; ring, ?_⟩
  simp only [casThirds]
  have : (t ^ 8) ^ 2 * (ti ^ 4) ^ 2 = t ^ 8 := by grind
  simpa using this.symm

end consistency

end QOU.EightfoldWay.UqSl3
