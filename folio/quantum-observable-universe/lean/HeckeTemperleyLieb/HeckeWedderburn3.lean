import HeckeTemperleyLieb.HeckeDim3Dim

/-!
# QOU.SchurWeyl.HeckeWedderburn3 — the Wedderburn iso `H_3(q) ≅ R × R × M₂(R)` (SW-7, R2-inst at n=3)

Let `R` be a commutative ring with `q·qi = 1` and `q² + 1` a unit.  The three representations of
`H_3(q) = Hecke R q qi 2` — the trivial `rhoTriv`, the sign `rhoSign`, and the `(2,1)` seminormal
`seminormalRep21`, read in the standard basis of `R²` (`LinearMap.toMatrixAlgEquiv'`) — assemble
into a single algebra map

  `ρ = (rhoTriv, rhoSign, seminormalRep21) : H_3(q) →ₐ[R] R × R × M₂(R)`.

When `q⁴ + q² + 1` is a unit too:

* **injective** (`rho_injective`): `ρ x = 0` gives the three representation images
  of `x` are zero; expanding `x` in the six-word basis reduces to the component
  core `sixCoeffs_zero`, so every coordinate — hence `x` — vanishes;
* **surjective** (`rho_surjective`): explicit preimages of the two scalar idempotents and of the
  four matrix units.

Hence `wedderburn3 : H_3(q) ≃ₐ[R] R × R × M₂(R)`, matching
`1² + 1² + 2² = 6 = 3!`.  This is **R2-inst at n = 3**.

LaTeX label: `prop:hecke3-wedderburn`
-/

namespace QOU.SchurWeyl

open Hecke Matrix

section Wedderburn

variable {R : Type*} [CommRing R] (q qi : R)

local notation3 "t₀" => σ R q qi 2 0
local notation3 "t₁" => σ R q qi 2 1

/-- The **product representation** `ρ = (rhoTriv, rhoSign, seminormalRep21)` of
`H_3(q)` into `R × R × M₂(R)` (`q` and `q² + 1` units). -/
noncomputable def rho (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1)) :
    Hecke R q qi 2 →ₐ[R] R × R × Matrix (Fin 2) (Fin 2) R :=
  (rhoTriv R q qi 2).prod ((rhoSign R q qi 2).prod
    (LinearMap.toMatrixAlgEquiv'.toAlgHom.comp (seminormalRep21 q qi hq h2)))

@[simp] theorem rho_apply (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1)) (x : Hecke R q qi 2) :
    rho q qi hq h2 x = (rhoTriv R q qi 2 x, rhoSign R q qi 2 x,
      LinearMap.toMatrixAlgEquiv' (seminormalRep21 q qi hq h2 x)) := by
  simp [rho, AlgHom.prod_apply]

/-- `rank (R × R × M₂(R)) = 6`. -/
theorem finrank_rhs [Nontrivial R] :
    Module.finrank R (R × R × Matrix (Fin 2) (Fin 2) R) = 6 := by
  rw [Module.finrank_prod, Module.finrank_prod, Module.finrank_self, Module.finrank_matrix]
  simp

/-- **`ρ` is injective** when also `q⁴ + q² + 1` is a unit: the three representations jointly
separate points, via the six-word basis and the component core `sixCoeffs_zero`. -/
theorem rho_injective (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) : Function.Injective (rho q qi hq h2) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  set b := sixBasis hq with hb
  -- `x` expanded in the six-word basis, in the exact shape `sixCoeffs_zero` expects.
  have key : ∑ i, b.repr x i • sixFamily q qi i = x := by
    have h := b.sum_repr x
    simpa only [hb, sixBasis, Module.Basis.mk_apply] using h
  have hexp : (∑ i, b.repr x i • sixFamily q qi i)
      = b.repr x 0 • (1 : Hecke R q qi 2) + b.repr x 1 • t₀ + b.repr x 2 • t₁
        + b.repr x 3 • (t₀ * t₁) + b.repr x 4 • (t₁ * t₀) + b.repr x 5 • (t₀ * t₁ * t₀) := by
    simp [Fin.sum_univ_six, sixFamily]
  have hxe := key.symm.trans hexp
  -- The three representation images of `x` vanish.
  rw [rho_apply] at hx
  obtain ⟨hT0, hS0, hM0⟩ := by simpa only [Prod.ext_iff] using hx
  replace hM0 : seminormalRep21 q qi hq h2 x = 0 :=
    LinearMap.toMatrixAlgEquiv'.injective (by simpa using hM0)
  rw [hxe] at hT0 hS0 hM0
  obtain ⟨e1, e2, e3, e4, e5, e6⟩ :=
    sixCoeffs_zero q qi hq h2 h3 _ _ _ _ _ _ hT0 hS0 hM0
  rw [hxe, e1, e2, e3, e4, e5, e6]
  simp

/-- **`ρ` is surjective**, by explicit matrix units.  With `v = (q²+1)⁻¹` and `p = q⁴+q²+1`, the
element `P = qv(σ₀ + q⁻¹)` goes to `(1, 0, E₀₀)` and `Q = 1 - P` to `(0, 1, E₁₁)`;
`Pσ₁P + q⁻¹vP` goes to `(q⁻¹vp, 0, 0)` and `Qσ₁Q - q³vQ` to `(0, -q⁻¹vp, 0)`, while
`Pσ₁Q` and `Qσ₁P` go to `E₀₁` and to `pv²·E₁₀`. -/
theorem rho_surjective (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) : Function.Surjective (rho q qi hq h2) := by
  have hv := Ring.mul_inverse_cancel _ h2
  have hw := Ring.mul_inverse_cancel _ h3
  set v := Ring.inverse (q ^ 2 + 1) with hvd
  set w := Ring.inverse (q ^ 4 + q ^ 2 + 1)
  have r0 : rho q qi hq h2 t₀ = (q, -qi, S0 q qi) := by
    simp [T0, LinearMap.toMatrixAlgEquiv'_toLinAlgEquiv']
  have r1 : rho q qi hq h2 t₁ = (q, -qi, S1 q qi) := by
    simp [T1, LinearMap.toMatrixAlgEquiv'_toLinAlgEquiv']
  obtain ⟨P, hP⟩ : ∃ P : Hecke R q qi 2, P = (q * v) • (t₀ + qi • 1) := ⟨_, rfl⟩
  have rP : rho q qi hq h2 P = (1, 0, !![1, 0; 0, 0]) := by
    rw [hP, map_smul, map_add, map_smul, map_one, r0]
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp; grind
    · simp
    · ext i j; fin_cases i <;> fin_cases j <;> simp [S0]; grind
  have rQ : rho q qi hq h2 (1 - P) = (0, 1, !![0, 0; 0, 1]) := by
    rw [map_sub, map_one, rP]
    refine Prod.ext (by simp) (Prod.ext (by simp) ?_)
    ext i j; fin_cases i <;> fin_cases j <;> simp
  rintro ⟨a, b, M⟩
  -- the central parts
  obtain ⟨e, he⟩ : ∃ e : Hecke R q qi 2,
      e = (q * (q ^ 2 + 1) * w) • (P * t₁ * P + (qi * v) • P) := ⟨_, rfl⟩
  obtain ⟨f, hf⟩ : ∃ f : Hecke R q qi 2,
      f = (-(q * (q ^ 2 + 1) * w)) •
        ((1 - P) * t₁ * (1 - P) - (q ^ 3 * v) • (1 - P)) := ⟨_, rfl⟩
  have re : rho q qi hq h2 e = (1, 0, 0) := by
    rw [he, map_smul, map_add, map_mul, map_mul, map_smul, rP, r1]
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp; grind
    · simp
    · ext i j; fin_cases i <;> fin_cases j <;>
        simp [S1, ← hvd]
  have rf' : rho q qi hq h2 f = (0, 1, 0) := by
    rw [hf, map_smul, map_sub, map_mul, map_mul, map_smul, rQ, r1]
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp
    · simp; grind
    · ext i j; fin_cases i <;> fin_cases j <;>
        simp [S1, ← hvd]
  refine ⟨a • e + b • f + M 0 0 • (P - e) + M 1 1 • (1 - P - f)
    + M 0 1 • (P * t₁ * (1 - P))
    + (M 1 0 * (q ^ 2 + 1) ^ 2 * w) • ((1 - P) * t₁ * P), ?_⟩
  simp only [map_add, map_smul, map_mul, map_sub _ P e, map_sub _ (1 - P) f, re, rf', rP, rQ, r1]
  refine Prod.ext (by simp) (Prod.ext (by simp) ?_)
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [S1, ← hvd]
  linear_combination M 1 0 * ((q ^ 2 + 1) ^ 2 * v ^ 2 * hw + ((q ^ 2 + 1) * v + 1) * hv)

/-- **`ρ` is bijective** when `q`, `q² + 1` and `q⁴ + q² + 1` are units. -/
theorem rho_bijective (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) : Function.Bijective (rho q qi hq h2) :=
  ⟨rho_injective q qi hq h2 h3, rho_surjective q qi hq h2 h3⟩

/-- **The Wedderburn isomorphism** `H_3(q) ≅ R × R × M₂(R)` — the Artin–Wedderburn
decomposition of the Iwahori–Hecke algebra at `n = 3`, matching `1² + 1² + 2² = 6 = 3!`, over any
commutative ring in which `q`, `q² + 1` and `q⁴ + q² + 1` are units.  R2-inst at `n = 3`. -/
noncomputable def wedderburn3 (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    Hecke R q qi 2 ≃ₐ[R] R × R × Matrix (Fin 2) (Fin 2) R :=
  AlgEquiv.ofBijective (rho q qi hq h2) (rho_bijective q qi hq h2 h3)

end Wedderburn

end QOU.SchurWeyl
