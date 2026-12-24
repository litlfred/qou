import HeckeTemperleyLieb.HeckeDim3

/-!
# `QOU.SchurWeyl.HeckeWedderburn3Ring` — `H_3(q) ≅ K × End(K²) × K` over a commutative ring

The Wedderburn–Artin decomposition of the Iwahori–Hecke algebra `H_3(q)` at generic `q`
(`prop:three-parameters-wedderburn`, cited to Geck–Pfeiffer Ch. 7–8), stated ring-first.

Let `K` be any commutative ring, `q, qi ∈ K` with `q * qi = 1`, and suppose
`D = (q² + 1)(q⁴ + q² + 1)` is a unit of `K` (the genericity hypothesis of the block).
Write `V = K × K` and `End V = Module.End K V` (`≅ M₂(K)`). The three representations

* `(3)`: `σ_i ↦ q` (trivial),
* `(2,1)`: `σ₀ ↦ S₀`, `(x, y) ↦ (q x + y, -qi y)`, and `σ₁ ↦ S₁`, `(x, y) ↦ (-qi x, x + q y)`,
* `(1,1,1)`: `σ_i ↦ -qi` (sign),

assemble into an algebra map `ρ : H_3(q) →ₐ[K] K × End V × K` that is **bijective**
(`hecke3_wedderburn_bijective`), hence an algebra isomorphism (`hecke3WedderburnEquiv`).
Every generator acts with eigenvalue `q` on `(3)`, satisfies `(S_i - q)(S_i + qi) = 0` on `(2,1)`
(`S₀_quadratic`, `S₁_quadratic`), and acts with eigenvalue `-qi` on `(1,1,1)`.

When `K = k` is a field this is the block's statement for `H_3(R, q) ⊗_R k`: base change of the
presentation `Hecke R q qi 2` to `k` is `Hecke k q qi 2`.  No algebraic closure is needed.

## Proof

`H_3(q)` is spanned by the six words `1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀`
(`HeckeDim3.span_sixWords_eq_top`), so `W : K⁶ → H_3(q)`, `c ↦ Σ c_k · word_k`, is onto.
Six explicit combinations `X_m = W(u · P_{·m})`, with `u = D⁻¹` and `P` a table of polynomials
in `q`, are sent by `ρ` to the six coordinate vectors of `K × End V × K` (`coord_rho_X`, 36
polynomial identities modulo `q * qi = 1`).  So `coord ∘ ρ ∘ W : K⁶ → K⁶` is onto, hence
injective (a surjective endomorphism of a finitely generated module over a commutative ring is
injective), which makes `ρ` injective; and `ρ` is onto because `coord` is injective.

Base ring: generic `[CommRing K]` (§7c). No division, no `ℝ`, no coordinate matrices
(matrix-to-end strangler): the two-dimensional factor is `Module.End K (K × K)`.

LaTeX label: `prop:three-parameters-wedderburn`
-/

namespace QOU.SchurWeyl

open Hecke

namespace HeckeWedderburn3Ring

variable {K : Type*} [CommRing K] (q qi : K)

/-- The target algebra `K × End(K²) × K` (factors `(3)`, `(2,1)`, `(1,1,1)`). -/
abbrev Target (K : Type*) [CommRing K] := K × Module.End K (K × K) × K

/-- The image of `σ₀` in the two-dimensional representation `(2,1)`:
`(x, y) ↦ (q x + y, -qi y)`. -/
noncomputable def S₀ : Module.End K (K × K) :=
  (q • LinearMap.fst K K K + LinearMap.snd K K K).prod (-qi • LinearMap.snd K K K)

/-- The image of `σ₁` in the two-dimensional representation `(2,1)`:
`(x, y) ↦ (-qi x, x + q y)`. -/
noncomputable def S₁ : Module.End K (K × K) :=
  (-qi • LinearMap.fst K K K).prod (LinearMap.fst K K K + q • LinearMap.snd K K K)

@[simp] theorem S₀_apply (v : K × K) : S₀ q qi v = (q * v.1 + v.2, -qi * v.2) := by
  simp [S₀]

@[simp] theorem S₁_apply (v : K × K) : S₁ q qi v = (-qi * v.1, v.1 + q * v.2) := by
  simp [S₁]

/-- `S₀` satisfies the Hecke quadratic relation (no hypothesis on `q`): `(S₀ - q)(S₀ + qi) = 0`. -/
theorem S₀_quadratic :
    S₀ q qi * S₀ q qi = (q - qi) • S₀ q qi + (q * qi) • (1 : Module.End K (K × K)) := by
  ext <;> simp <;> ring

/-- `S₁` satisfies the Hecke quadratic relation (no hypothesis on `q`). -/
theorem S₁_quadratic :
    S₁ q qi * S₁ q qi = (q - qi) • S₁ q qi + (q * qi) • (1 : Module.End K (K × K)) := by
  ext <;> simp <;> ring

/-- `S₀ S₁ S₀ = S₁ S₀ S₁` once `q * qi = 1`. -/
theorem S_braid (hq : q * qi = 1) :
    S₀ q qi * S₁ q qi * S₀ q qi = S₁ q qi * S₀ q qi * S₁ q qi := by
  refine LinearMap.ext fun v => Prod.ext ?_ ?_
  · simp only [Module.End.mul_apply, S₀_apply, S₁_apply]
    linear_combination (-(q + qi) * v.1 - v.2) * hq
  · simp only [Module.End.mul_apply, S₀_apply, S₁_apply]
    linear_combination (v.1 + (q + qi) * v.2) * hq

/-- The images of the two generators in `K × End(K²) × K`. -/
noncomputable def gen : Fin 2 → Target K := ![(q, S₀ q qi, -qi), (q, S₁ q qi, -qi)]

theorem gen_quadratic (i : Fin 2) :
    gen q qi i * gen q qi i = (q - qi) • gen q qi i + (q * qi) • 1 := by
  fin_cases i
  · refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp [gen]; ring
    · simpa [gen] using S₀_quadratic q qi
    · simp [gen]; ring
  · refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp [gen]; ring
    · simpa [gen] using S₁_quadratic q qi
    · simp [gen]; ring

theorem gen_braid (hq : q * qi = 1) (i : Fin 2) (hi : (i : ℕ) + 1 < 2) :
    gen q qi i * gen q qi ⟨(i : ℕ) + 1, hi⟩ * gen q qi i
      = gen q qi ⟨(i : ℕ) + 1, hi⟩ * gen q qi i * gen q qi ⟨(i : ℕ) + 1, hi⟩ := by
  have hi0 : i = 0 := by ext; simp only [Fin.val_zero]; omega
  subst hi0
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp [gen]
  · simpa [gen] using S_braid q qi hq
  · simp [gen]

/-- **The product representation** `ρ = (ρ_(3), ρ_(2,1), ρ_(1,1,1)) : H_3(q) →ₐ[K] K × End(K²) × K`. -/
noncomputable def rho (hq : q * qi = 1) : Hecke K q qi 2 →ₐ[K] Target K :=
  Hecke.lift K q qi 2 (gen q qi) (gen_quadratic q qi) (gen_braid q qi hq)
    (fun i j h => absurd h (by have := i.isLt; omega))

/-- `ρ(σ_i) = (q, S_i, -qi)`. -/
@[simp] theorem rho_σ (hq : q * qi = 1) (i : Fin 2) :
    rho q qi hq (σ K q qi 2 i) = gen q qi i := by
  simp [rho]

/-- The six spanning words `1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀` of `H_3(q)`. -/
def word : Fin 6 → Hecke K q qi 2 :=
  ![1, σ K q qi 2 0, σ K q qi 2 1, σ K q qi 2 0 * σ K q qi 2 1, σ K q qi 2 1 * σ K q qi 2 0,
    σ K q qi 2 0 * σ K q qi 2 1 * σ K q qi 2 0]

/-- Coordinates `(a, f₀₀, f₀₁, f₁₀, f₁₁, b)` on `K × End(K²) × K`, where `f_{ij}` is the
`i`-th component of `f` applied to the `j`-th standard vector. -/
def coord : Target K →ₗ[K] (Fin 6 → K) where
  toFun y := ![y.1, (y.2.1 (1, 0)).1, (y.2.1 (0, 1)).1, (y.2.1 (1, 0)).2, (y.2.1 (0, 1)).2, y.2.2]
  map_add' a b := by ext m; fin_cases m <;> simp
  map_smul' c a := by ext m; fin_cases m <;> simp

theorem coord_injective : Function.Injective (coord (K := K)) := by
  intro a b h
  have h' := congrFun h
  refine Prod.ext (by simpa [coord] using h' 0) (Prod.ext ?_ (by simpa [coord] using h' 5))
  refine LinearMap.ext fun v => ?_
  have h1 : a.2.1 (1, 0) = b.2.1 (1, 0) :=
    Prod.ext (by simpa [coord] using h' 1) (by simpa [coord] using h' 3)
  have h2 : a.2.1 (0, 1) = b.2.1 (0, 1) :=
    Prod.ext (by simpa [coord] using h' 2) (by simpa [coord] using h' 4)
  have hv : v = v.1 • ((1 : K), (0 : K)) + v.2 • ((0 : K), (1 : K)) := by ext <;> simp
  rw [hv, map_add, map_add, map_smul, map_smul, map_smul, map_smul, h1, h2]

/-- The coefficients of the six preimages `X_m` (column `m`), before scaling by `u = D⁻¹`. -/
def Pc : Fin 6 → Fin 6 → K :=
  ![
      ![1, q^4 + q^2, 0, 0, q^4 + q^2, q^6],
      ![q, q^5 + q^3, 0, q^4 + q^2, -q^3 - q, -q^5],
      ![q, -q^3 - q, q^4 + q^2, 0, q^5 + q^3, -q^5],
      ![q^2, -q^4 - q^2, q^5 + q^3, -q^3 - q, 0, q^4],
      ![q^2, 0, -q^3 - q, q^5 + q^3, -q^4 - q^2, q^4],
      ![q^3, 0, -q^4 - q^2, -q^4 - q^2, 0, -q^3]]

/-- The preimage `X_m = Σ_k (u · Pc k m) · word_k` of the `m`-th coordinate vector. -/
noncomputable def X (u : K) (m : Fin 6) : Hecke K q qi 2 :=
  Fintype.linearCombination K (word q qi) (fun k => u * Pc q k m)

/-- The coordinates of `ρ(word k)`: entry `Mc i k` is coordinate `i` of `ρ(word k)`. -/
def Mc : Fin 6 → Fin 6 → K :=
  ![
    ![1, q, q, q^2, q^2, q^3],
    ![1, q, -qi, -q*qi + 1, -q*qi, -q^2*qi + q],
    ![0, 1, 0, q, -qi, -2*q*qi + 1],
    ![0, 0, 1, -qi, q, -q*qi],
    ![1, -qi, q, -q*qi, -q*qi + 1, q*qi^2 - qi],
    ![1, -qi, -qi, qi^2, qi^2, -qi^3]]

theorem coord_rho_word (hq : q * qi = 1) (k : Fin 6) :
    coord (rho q qi hq (word q qi k)) = fun i => Mc q qi i k := by
  funext i
  fin_cases k <;> fin_cases i <;> simp [word, coord, gen, Mc] <;> ring

theorem coord_rho_linearCombination (hq : q * qi = 1) (c : Fin 6 → K) :
    coord (rho q qi hq (Fintype.linearCombination K (word q qi) c))
      = fun i => ∑ k, c k * Mc q qi i k := by
  rw [Fintype.linearCombination_apply, map_sum, map_sum]
  funext i
  simp only [map_smul, coord_rho_word q qi hq, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]

/-- `ρ(X_m)` is the `m`-th coordinate vector: 36 polynomial identities modulo `q * qi = 1`,
`u · (q² + 1)(q⁴ + q² + 1) = 1`. -/
theorem coord_rho_X {u : K} (hq : q * qi = 1)
    (hu : u * ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)) = 1) (m : Fin 6) :
    coord (rho q qi hq (X q qi u m)) = Pi.single m 1 := by
  rw [X, coord_rho_linearCombination q qi hq]
  funext i
  fin_cases m <;> fin_cases i <;>
    simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, Pc, Mc] <;> simp
  · linear_combination (u * (0)) * hq + (1 : K) * hu
  · linear_combination (u * (-q^4 - 2*q^2 - 1)) * hq + (0 : K) * hu
  · linear_combination (u * (-2*q^3 - q)) * hq + (0 : K) * hu
  · linear_combination (u * (-q^3 - q)) * hq + (0 : K) * hu
  · linear_combination (u * (q^3*qi - 2*q^2 - 1)) * hq + (0 : K) * hu
  · linear_combination (u * (-q^2*qi^2 + q*qi - 1)) * hq + (0 : K) * hu
  · linear_combination (u * (0)) * hq + (0 : K) * hu
  · linear_combination (u * (q^4 + 2*q^2 + 1)) * hq + (1 : K) * hu
  · linear_combination (u * (0)) * hq + (0 : K) * hu
  · linear_combination (u * (q^3 + q)) * hq + (0 : K) * hu
  · linear_combination (u * (0)) * hq + (0 : K) * hu
  · linear_combination (u * (-q^4 - q^3*qi - q^2 - q*qi)) * hq + (0 : K) * hu
  · linear_combination (u * (0)) * hq + (0 : K) * hu
  · linear_combination (u * (0)) * hq + (0 : K) * hu
  · linear_combination (u * (2*q^4 + 3*q^2 + 1)) * hq + (1 : K) * hu
  · linear_combination (u * (0)) * hq + (0 : K) * hu
  · linear_combination (u * (-q^5 - q^4*qi - q^2*qi + q)) * hq + (0 : K) * hu
  · linear_combination (u * (q^4*qi + q^3*qi^2 + q^2*qi + q*qi^2)) * hq + (0 : K) * hu
  · linear_combination (u * (0)) * hq + (0 : K) * hu
  · linear_combination (u * (q^3 + q)) * hq + (0 : K) * hu
  · linear_combination (u * (q^4 + q^2)) * hq + (0 : K) * hu
  · linear_combination (u * (q^4 + 2*q^2 + 1)) * hq + (1 : K) * hu
  · linear_combination (u * (-q^5 - q^4*qi - q^3 - q^2*qi)) * hq + (0 : K) * hu
  · linear_combination (u * (q^4*qi + q^3*qi^2 + q^2*qi + q*qi^2)) * hq + (0 : K) * hu
  · linear_combination (u * (0)) * hq + (0 : K) * hu
  · linear_combination (u * (0)) * hq + (0 : K) * hu
  · linear_combination (u * (q^3 + q)) * hq + (0 : K) * hu
  · linear_combination (u * (0)) * hq + (0 : K) * hu
  · linear_combination (u * (q^4 + 2*q^2 + 1)) * hq + (1 : K) * hu
  · linear_combination (u * (-q^4 - q^3*qi - q^2 - q*qi)) * hq + (0 : K) * hu
  · linear_combination (u * (0)) * hq + (0 : K) * hu
  · linear_combination (u * (0)) * hq + (0 : K) * hu
  · linear_combination (u * (q^3)) * hq + (0 : K) * hu
  · linear_combination (u * (0)) * hq + (0 : K) * hu
  · linear_combination (u * (-q^4 - q^3*qi)) * hq + (0 : K) * hu
  · linear_combination (u * (2*q^4 + 2*q^3*qi + q^2*qi^2 + 2*q^2 + q*qi + 1)) * hq + (1 : K) * hu

/-- `W : K⁶ → H_3(q)` is onto. -/
theorem linearCombination_word_surjective :
    Function.Surjective (Fintype.linearCombination K (word q qi)) := by
  rw [← LinearMap.range_eq_top, Fintype.range_linearCombination, eq_top_iff,
    ← HeckeDim3.span_sixWords_eq_top (q := q) (qi := qi)]
  refine Submodule.span_mono ?_
  intro w hw
  simp only [HeckeDim3.sixWords, Set.mem_insert_iff, Set.mem_singleton_iff] at hw
  rcases hw with rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨0, rfl⟩
  · exact ⟨1, rfl⟩
  · exact ⟨2, rfl⟩
  · exact ⟨3, rfl⟩
  · exact ⟨4, rfl⟩
  · exact ⟨5, rfl⟩

/-- **Wedderburn–Artin decomposition of `H_3(q)` (ring-first).**  Over any commutative ring `K`
with `q * qi = 1` and `(q² + 1)(q⁴ + q² + 1)` a unit, the product of the representations
`(3)`, `(2,1)`, `(1,1,1)` is a bijection `H_3(q) → K × End(K²) × K`. -/
theorem hecke3_wedderburn_bijective (hq : q * qi = 1)
    (hD : IsUnit ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1))) :
    Function.Bijective (rho q qi hq) := by
  obtain ⟨u, hu⟩ := hD.exists_left_inv
  set W := Fintype.linearCombination K (word q qi)
  set Φ : (Fin 6 → K) →ₗ[K] (Fin 6 → K) := coord ∘ₗ (rho q qi hq).toLinearMap ∘ₗ W with hΦ
  have hΦs : Function.Surjective Φ := by
    rw [← LinearMap.range_eq_top, eq_top_iff, ← (Pi.basisFun K (Fin 6)).span_eq,
      Submodule.span_le]
    rintro _ ⟨m, rfl⟩
    rw [Pi.basisFun_apply]
    exact ⟨fun k => u * Pc q k m, by simpa [Φ, X] using coord_rho_X q qi hq hu m⟩
  have hΦi : Function.Injective Φ := OrzechProperty.injective_of_surjective_endomorphism Φ hΦs
  have hWs := linearCombination_word_surjective (K := K) q qi
  refine ⟨fun x x' hxx' => ?_, fun y => ?_⟩
  · obtain ⟨c, rfl⟩ := hWs x
    obtain ⟨c', rfl⟩ := hWs x'
    have : Φ c = Φ c' := by
      change coord (rho q qi hq (W c)) = coord (rho q qi hq (W c'))
      rw [hxx']
    rw [hΦi this]
  · obtain ⟨c, hc⟩ := hΦs (coord y)
    exact ⟨W c, coord_injective (by simpa [Φ] using hc)⟩

/-- **`H_3(q) ≃ₐ[K] K × End(K²) × K`** at generic `q` (`prop:three-parameters-wedderburn`). -/
noncomputable def hecke3WedderburnEquiv (hq : q * qi = 1)
    (hD : IsUnit ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1))) :
    Hecke K q qi 2 ≃ₐ[K] Target K :=
  AlgEquiv.ofBijective (rho q qi hq) (hecke3_wedderburn_bijective q qi hq hD)

/-- **`prop:three-parameters-wedderburn`, as cited.**  At generic `q`, `H_3(q)` is isomorphic as
a `K`-algebra to `M₁(K) × M₂(K) × M₁(K)` (with `M₂(K) = End(K²)`, `M₁(K) = K`), by an isomorphism
sending each generator `σ_i` to `(q, S_i, -qi)`, where `S_i` satisfies `(S_i - q)(S_i + qi) = 0`. -/
theorem three_parameters_wedderburn_ring (hq : q * qi = 1)
    (hD : IsUnit ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1))) :
    ∃ e : Hecke K q qi 2 ≃ₐ[K] Target K,
      (∀ i : Fin 2, e (σ K q qi 2 i) = gen q qi i) ∧
      S₀ q qi * S₀ q qi = (q - qi) • S₀ q qi + (q * qi) • (1 : Module.End K (K × K)) ∧
      S₁ q qi * S₁ q qi = (q - qi) • S₁ q qi + (q * qi) • (1 : Module.End K (K × K)) :=
  ⟨hecke3WedderburnEquiv q qi hq hD, fun i => by simp [hecke3WedderburnEquiv],
    S₀_quadratic q qi, S₁_quadratic q qi⟩

end HeckeWedderburn3Ring

end QOU.SchurWeyl
