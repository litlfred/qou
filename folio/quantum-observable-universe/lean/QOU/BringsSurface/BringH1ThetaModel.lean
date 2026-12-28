import QOU.BringsSurface.BringH1Cup
import BraidKnotOctonion.BringThetaCharacteristicsSymplectic

/-!
# `H¹(Bring; 𝔽₂)` with its cup form is the theta-characteristic model `(V₄ × V₄, ω)`

`BraidKnotOctonion.BringThetaCharacteristicsSymplectic` studies `H = V₄ × V₄` over `𝔽₂` with the
action `Φ(g)(u, v) = (ρ(g) u, ρ*(g) v)` and the hyperbolic form `ω`, and classifies the
quadratic refinements of `ω` and their `S₅`-orbits. This file shows that `H` is the first
cohomology of Bring's regular map with its cup form, so those results are about the map.

* `toModel`: the linear isomorphism `R⁸ → H`, `(x₀, x₁) ↦ (x₀, (J − I) x₁)`, where `R⁸` carries
  the periods of `QOU.BringsSurface.BringH1ModTwo`.
* `toModel_tgt`: it intertwines `tgt σ` (the action on periods) with `Φ σ`, for every `σ ∈ S₅`.
* `omega_toModel`: it carries the cup form of `QOU.BringsSurface.BringH1Cup` to `ω`.
* `thetaEquiv`, `thetaEquiv_equivariant`, `cup_eq_omega`: hence `H¹(Bring; 𝔽₂) ≅ H`,
  `S₅`-equivariantly, with `⟨z ⌣ w, [Bring]⟩ = ω(Θ z, Θ w)`.

## Why

Over `𝔽₂` the standard representation is `ρ`, and `ρ*(g) = (J − I) ρ(g) (J − I)` with
`(J − I)² = I` in size `4`. The cup form has matrix `[[0, J − I], [J − I, 0]]` in period
coordinates, and `ω` has matrix `[[0, I], [I, 0]]`, so `(x₀, x₁) ↦ (x₀, (J − I) x₁)` matches
both. Each identity is checked on the generators `S`, `A` and extended through `closure_S_A`.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §5.2–5.3.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.BringH1ThetaModel

open Equiv Equiv.Perm QOU.BringRegularMap QOU.BringsSurface.BringH1Standard
  QOU.BringsSurface.BringH1ModTwo QOU.BringsSurface.BringH1Cup QOU.BringsSurface.ThetaSymplectic

/-- `(J − I) v`: the sum of the other three coordinates. -/
def jm (v : V4) : V4 := fun i => ∑ k, (if k = i then 0 else v k)

theorem jm_apply (v : V4) : jm v 0 = v 1 + v 2 + v 3 ∧ jm v 1 = v 0 + v 2 + v 3 ∧
    jm v 2 = v 0 + v 1 + v 3 ∧ jm v 3 = v 0 + v 1 + v 2 := by
  simp [jm, Fin.sum_univ_four]

theorem jm_jm (v : V4) : jm (jm v) = v := by
  obtain ⟨a0, a1, a2, a3⟩ := jm_apply v
  funext i
  obtain ⟨b0, b1, b2, b3⟩ := jm_apply (jm v)
  fin_cases i
  · change jm (jm v) 0 = v 0; rw [b0, a1, a2, a3]; ring_nf; simp [show (3 : ZMod 2) = 1 from rfl,
      show (2 : ZMod 2) = 0 from rfl]
  · change jm (jm v) 1 = v 1; rw [b1, a0, a2, a3]; ring_nf; simp [show (3 : ZMod 2) = 1 from rfl,
      show (2 : ZMod 2) = 0 from rfl]
  · change jm (jm v) 2 = v 2; rw [b2, a0, a1, a3]; ring_nf; simp [show (3 : ZMod 2) = 1 from rfl,
      show (2 : ZMod 2) = 0 from rfl]
  · change jm (jm v) 3 = v 3; rw [b3, a0, a1, a2]; ring_nf; simp [show (3 : ZMod 2) = 1 from rfl,
      show (2 : ZMod 2) = 0 from rfl]

/-- Periods to the model: `(x₀, x₁) ↦ (x₀, (J − I) x₁)`. -/
def toModel (x : Fin 2 × Fin 4 → ZMod 2) : H8 := (fun i => x (0, i), jm (fun i => x (1, i)))

/-- The inverse, `(u, v) ↦ (u, (J − I) v)`. -/
def ofModel (h : H8) : Fin 2 × Fin 4 → ZMod 2 := fun p =>
  if p.1 = 0 then h.1 p.2 else jm h.2 p.2

theorem ofModel_toModel (x : Fin 2 × Fin 4 → ZMod 2) : ofModel (toModel x) = x := by
  funext ⟨a, i⟩
  fin_cases a
  · simp [ofModel, toModel]
  · simp only [ofModel, toModel, jm_jm]; rfl

theorem toModel_ofModel (h : H8) : toModel (ofModel h) = h := by
  obtain ⟨u, v⟩ := h
  simp only [toModel, ofModel, Prod.mk.injEq]
  exact ⟨rfl, by
    have : (fun i => if ((1 : Fin 2) = 0) then u i else jm v i) = jm v := by funext i; simp
    rw [this, jm_jm]⟩

theorem s_vals : S⁻¹ 0 = 0 ∧ S⁻¹ 1 = 4 ∧ S⁻¹ 2 = 1 ∧ S⁻¹ 3 = 2 ∧
    S 0 = 0 ∧ S 1 = 2 ∧ S 2 = 3 ∧ S 3 = 4 := by decide

theorem rho_S_coords (u : V4) : rho S u 0 = u 0 ∧ rho S u 1 = u 0 + u 1 + u 2 + u 3 ∧
    rho S u 2 = u 1 ∧ rho S u 3 = u 2 := by
  obtain ⟨s0, s1, s2, s3, -⟩ := s_vals
  refine ⟨?_, ?_, ?_, ?_⟩
  · change incl u (S⁻¹ 0) = _; rw [s0]; rfl
  · change incl u (S⁻¹ 1) = _; rw [s1]; rfl
  · change incl u (S⁻¹ 2) = _; rw [s2]; rfl
  · change incl u (S⁻¹ 3) = _; rw [s3]; rfl

theorem rhoDual_S_coords (v : V4) : rhoDual S v 0 = v 0 + v 3 ∧ rhoDual S v 1 = v 3 ∧
    rhoDual S v 2 = v 1 + v 3 ∧ rhoDual S v 3 = v 2 + v 3 := by
  obtain ⟨-, -, -, -, t0, t1, t2, t3⟩ := s_vals
  have r : ∀ (w : V4) (j : Fin 4), rho S⁻¹ w j = incl w (S j.castSucc) := by
    intro w j; change incl w ((S⁻¹)⁻¹ j.castSucc) = _; rw [inv_inv]
  have hr : ∀ i : Fin 4, rhoDual S v i =
      incl (e4 i) (S 0) * v 0 + incl (e4 i) (S 1) * v 1 + incl (e4 i) (S 2) * v 2
        + incl (e4 i) (S 3) * v 3 := by
    intro i; simp only [rhoDual, dot4, r]; rfl
  rw [t0, t1, t2, t3] at hr
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [hr] <;> simp [incl, e4]

theorem tgt_S_coords (x : Fin 2 × Fin 4 → ZMod 2) (a : Fin 2) :
    tgt S x (a, 0) = x (a, 0) ∧ tgt S x (a, 1) = x (a, 0) + x (a, 1) + x (a, 2) + x (a, 3) ∧
    tgt S x (a, 2) = x (a, 1) ∧ tgt S x (a, 3) = x (a, 2) := by
  simp only [tgt_apply, sgnR_S, stdR_S, Fin.sum_univ_four]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp

theorem tgt_A_coords (x : Fin 2 × Fin 4 → ZMod 2) (a : Fin 2) :
    tgt A x (a, 0) = x (a, 1) ∧ tgt A x (a, 1) = x (a, 0) ∧
    tgt A x (a, 2) = x (a, 2) ∧ tgt A x (a, 3) = x (a, 3) := by
  simp only [tgt_apply, sgnR_A, stdR_A, Fin.sum_univ_four]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp

theorem toModel_tgt_S (x : Fin 2 × Fin 4 → ZMod 2) : toModel (tgt S x) = Phi S (toModel x) := by
  obtain ⟨a0, a1, a2, a3⟩ := tgt_S_coords x 0
  obtain ⟨b0, b1, b2, b3⟩ := tgt_S_coords x 1
  refine Prod.ext (funext fun i => ?_) (funext fun i => ?_)
  · obtain ⟨r0, r1, r2, r3⟩ := rho_S_coords (fun i => x (0, i))
    fin_cases i
    · change tgt S x (0, 0) = rho S (fun i => x (0, i)) 0; rw [a0, r0]
    · change tgt S x (0, 1) = rho S (fun i => x (0, i)) 1; rw [a1, r1]
    · change tgt S x (0, 2) = rho S (fun i => x (0, i)) 2; rw [a2, r2]
    · change tgt S x (0, 3) = rho S (fun i => x (0, i)) 3; rw [a3, r3]
  · obtain ⟨r0, r1, r2, r3⟩ := rhoDual_S_coords (jm fun i => x (1, i))
    obtain ⟨j0, j1, j2, j3⟩ := jm_apply (fun i => tgt S x (1, i))
    obtain ⟨k0, k1, k2, k3⟩ := jm_apply (fun i => x (1, i))
    fin_cases i
    · change jm (fun i => tgt S x (1, i)) 0 = rhoDual S (jm fun i => x (1, i)) 0
      rw [j0, r0, k0, k3]; simp only [b1, b2, b3]
      ring_nf
    · change jm (fun i => tgt S x (1, i)) 1 = rhoDual S (jm fun i => x (1, i)) 1
      rw [j1, r1, k3]; simp only [b0, b2, b3]
    · change jm (fun i => tgt S x (1, i)) 2 = rhoDual S (jm fun i => x (1, i)) 2
      rw [j2, r2, k1, k3]; simp only [b0, b1, b3]
      ring_nf
    · change jm (fun i => tgt S x (1, i)) 3 = rhoDual S (jm fun i => x (1, i)) 3
      rw [j3, r3, k2, k3]; simp only [b0, b1, b2]
      ring_nf

theorem toModel_tgt_A (x : Fin 2 × Fin 4 → ZMod 2) : toModel (tgt A x) = Phi A (toModel x) := by
  obtain ⟨a0, a1, a2, a3⟩ := tgt_A_coords x 0
  obtain ⟨b0, b1, b2, b3⟩ := tgt_A_coords x 1
  refine Prod.ext (funext fun i => ?_) (funext fun i => ?_)
  · obtain ⟨r0, r1, r2, r3⟩ := rho_swap01_coords (fun i => x (0, i))
    fin_cases i
    · change tgt A x (0, 0) = rho swap01 (fun i => x (0, i)) 0; rw [a0, r0]
    · change tgt A x (0, 1) = rho swap01 (fun i => x (0, i)) 1; rw [a1, r1]
    · change tgt A x (0, 2) = rho swap01 (fun i => x (0, i)) 2; rw [a2, r2]
    · change tgt A x (0, 3) = rho swap01 (fun i => x (0, i)) 3; rw [a3, r3]
  · obtain ⟨r0, r1, r2, r3⟩ := rhoDual_swap01_coords (jm fun i => x (1, i))
    obtain ⟨j0, j1, j2, j3⟩ := jm_apply (fun i => tgt A x (1, i))
    obtain ⟨k0, k1, k2, k3⟩ := jm_apply (fun i => x (1, i))
    fin_cases i
    · change jm (fun i => tgt A x (1, i)) 0 = rhoDual swap01 (jm fun i => x (1, i)) 0
      rw [j0, r0, k1]; simp only [b1, b2, b3]
    · change jm (fun i => tgt A x (1, i)) 1 = rhoDual swap01 (jm fun i => x (1, i)) 1
      rw [j1, r1, k0]; simp only [b0, b2, b3]
    · change jm (fun i => tgt A x (1, i)) 2 = rhoDual swap01 (jm fun i => x (1, i)) 2
      rw [j2, r2, k2]; simp only [b0, b1, b3]; ring
    · change jm (fun i => tgt A x (1, i)) 3 = rhoDual swap01 (jm fun i => x (1, i)) 3
      rw [j3, r3, k3]; simp only [b0, b1, b2]; ring

/-- **The periods intertwine `tgt σ` with the model action `Φ σ`**, for every `σ ∈ S₅`. -/
theorem toModel_tgt (σ : Dart) (x : Fin 2 × Fin 4 → ZMod 2) :
    toModel (tgt σ x) = Phi σ (toModel x) := by
  suffices H : ∀ τ ∈ Subgroup.closure ({S, A} : Set Dart), ∀ y,
      toModel (tgt τ y) = Phi τ (toModel y) from
    H σ (by rw [closure_S_A]; exact Subgroup.mem_top σ) x
  intro τ hτ
  induction hτ using Subgroup.closure_induction with
  | mem g hg =>
    rcases hg with rfl | rfl
    · exact toModel_tgt_S
    · exact toModel_tgt_A
  | one => intro y; rw [tgt_one, Phi_one]
  | mul g h _ _ ihg ihh => intro y; rw [tgt_mul, ihg, ihh, Phi_mul]
  | inv g _ ihg =>
    intro y
    have e := ihg (tgt g⁻¹ y)
    rw [← tgt_mul, mul_inv_cancel, tgt_one] at e
    rw [e, Phi_inv_apply]

/-- **The cup form is `ω`**: in period coordinates, `∑_{a ≠ b, j ≠ k} x(a, j) y(b, k)` is
`ω (toModel x) (toModel y)`. -/
theorem omega_toModel (x y : Fin 2 × Fin 4 → ZMod 2) :
    omega (toModel x) (toModel y)
      = ∑ p, ∑ q, (if p.1 ≠ q.1 ∧ p.2 ≠ q.2 then 1 else 0) * x p * y q := by
  obtain ⟨j0, j1, j2, j3⟩ := jm_apply (fun i => x (1, i))
  obtain ⟨k0, k1, k2, k3⟩ := jm_apply (fun i => y (1, i))
  simp only [omega, dot4, toModel, j0, j1, j2, j3, k0, k1, k2, k3, Fintype.sum_prod_type,
    Fin.sum_univ_two, Fin.sum_univ_four]
  simp
  ring

/-- `2 = 0` in `𝔽₂`. -/
theorem two_eq_zero : (2 : ZMod 2) = 0 := rfl

/-- **`H¹(Bring; 𝔽₂) ≅ V₄ × V₄`**: periods over the eight cycles, then `toModel`. -/
def thetaEquiv : H1 (ZMod 2) ≃ H8 :=
  (h1Equiv2 two_eq_zero).toEquiv.trans
    ⟨toModel, ofModel, ofModel_toModel, toModel_ofModel⟩

theorem thetaEquiv_mk (z : Z1 (ZMod 2)) :
    thetaEquiv (Submodule.Quotient.mk z) = toModel (period2 z) := by
  change toModel ((h1Equiv2 two_eq_zero) (Submodule.Quotient.mk z)) = _
  simp only [h1Equiv2, LinearEquiv.ofLinear_apply, phi2_mk]

/-- **`Θ` is `S₅`-equivariant**: `Θ (σ · x) = Φ σ (Θ x)` for every `σ ∈ S₅`. -/
theorem thetaEquiv_equivariant (σ : Dart) (x : H1 (ZMod 2)) :
    thetaEquiv ((h1Rep (R := ZMod 2) σ) x) = Phi σ (thetaEquiv x) := by
  change toModel (h1Equiv2 two_eq_zero _) = Phi σ (toModel (h1Equiv2 two_eq_zero x))
  rw [h1Equiv2_equivariant, toModel_tgt]

/-- **The cup form is `ω`**: `⟨z ⌣ w, [Bring]⟩ = ω (Θ [z]) (Θ [w])` over `𝔽₂`. -/
theorem cup_eq_omega (z w : Z1 (ZMod 2)) :
    cupZ (z : Dart → ZMod 2) w
      = omega (thetaEquiv (Submodule.Quotient.mk z)) (thetaEquiv (Submodule.Quotient.mk w)) := by
  rw [thetaEquiv_mk, thetaEquiv_mk, omega_toModel, cupZ_periods two_eq_zero]

/-- **Every item of the theta-model page.** The action `ρ` extends to five coordinates, permutes
and forgets the last one; `ρ*` is its contragredient; `Φ` and `ω` are the stated action and form;
`Θ[z]` is the first row of periods together with `J − I` applied to the second row. `Θ` is a
bijection, commutes with `S₅`, and carries the cup form to `ω`. -/
theorem theta_model_every_item :
    (∀ u : V4, incl u = fun k : Fin 5 => if h : (k : ℕ) < 4 then u ⟨(k : ℕ), h⟩ else u 0 + u 1 + u 2 + u 3) ∧
    (∀ (σ : Perm (Fin 5)) (u : V4) (i : Fin 4), rho σ u i = incl u (σ⁻¹ i.castSucc)) ∧
    (∀ (σ : Perm (Fin 5)) (u v : V4), dot4 (rho σ⁻¹ u) v = dot4 u (rhoDual σ v)) ∧
    (∀ (σ : Perm (Fin 5)) (u v : V4), Phi σ (u, v) = (rho σ u, rhoDual σ v)) ∧
    (∀ u v u' v' : V4, omega (u, v) (u', v') = dot4 u v' + dot4 u' v) ∧
    (∀ z : Z1 (ZMod 2), thetaEquiv (Submodule.Quotient.mk z) =
      (fun i => period2 z (0, i),
        fun i => ∑ k, ((1 : ZMod 2) - if k = i then 1 else 0) * period2 z (1, k))) ∧
    Function.Bijective thetaEquiv ∧
    (∀ (σ : Dart) (x : H1 (ZMod 2)),
      thetaEquiv ((h1Rep (R := ZMod 2) σ) x) = Phi σ (thetaEquiv x)) ∧
    (∀ z w : Z1 (ZMod 2), cupZ (z : Dart → ZMod 2) w =
      omega (thetaEquiv (Submodule.Quotient.mk z)) (thetaEquiv (Submodule.Quotient.mk w))) := by
  have key : ∀ (y : V4) (i : Fin 4),
      jm y i = ∑ k, ((1 : ZMod 2) - if k = i then 1 else 0) * y k := by
    intro y i
    unfold jm
    refine Finset.sum_congr rfl fun k _ => ?_
    split_ifs
    · rw [sub_self, zero_mul]
    · rw [sub_zero, one_mul]
  refine ⟨fun u => ?_, fun _ _ _ => rfl, dot4_rho_inv_eq_rhoDual, fun _ _ _ => rfl,
    fun _ _ _ _ => rfl, fun z => ?_, thetaEquiv.bijective, thetaEquiv_equivariant, cup_eq_omega⟩
  · funext k
    fin_cases k <;> rfl
  · rw [thetaEquiv_mk]
    unfold toModel
    exact congrArg (Prod.mk _) (funext (key fun k => period2 z (1, k)))

end QOU.BringsSurface.BringH1ThetaModel
