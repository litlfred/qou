import QOU.Transcendental.MathlibExt.PrimitiveGrowth.GrowthAverage

/-!
# The growth of the invariant primitive

Let a group `Γ` act by linear maps on a convex open set `U`, with a cutoff function, and let `η` be
a closed form of degree `q + 1` on `U` that is invariant under `Γ` and under a family of linear maps
`a(x)`, `x ∈ X`, with a weight `H ≥ 1` on `X`.  Suppose that

* for each finite set of vertices `p`, the form `η` has bounded derivatives on a convex set that
  contains `o` and all the points `a(x)⁻¹ p`, and the distance from `a(x)⁻¹ p` to `o` is at most a
  constant times `H(x)²`;
* only finitely many translates of the cutoff function are not zero near a point `a(x) o`, and
  their derivatives have growth zero.

If the cocycle of `η` is the coboundary of an equivariant cochain, then `η = dξ` with `ξ` a
`Γ`-invariant form of growth `3q + 2`.  So the first derivatives of `ξ` near `a(x) o`, measured
through `a(x)`, are at most a constant times `H(x)³⁽q⁺¹⁾`.  The exponent does not depend on `U`.

* `SmoothForms.growth_coneProd`: the growth of the products of cone operators.
* `SmoothForms.Cutoff.growth_average`: averages keep the growth.
* `SmoothForms.Cutoff.exists_invariant_primitive_growth`: the invariant primitive.

Archimedean step: T3 `SmoothForms.Cutoff.exists_invariant_primitive_growth`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare
open scoped ContDiff Topology

variable {X Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] {U : Opens E}

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ}

namespace Cutoff

variable {A : SmoothAction Γ U} (c : Cutoff A) (σ : Γ →* (F →L[ℝ] F)) {e : ℕ}

/-- **The growth of the invariant primitive.** -/
theorem exists_invariant_primitive_growth [CompleteSpace F] (hU : Convex ℝ (U : Set E))
    (hH : ∀ x, 1 ≤ H x) (T : Finset Γ)
    (hT : ∀ x, ∀ᶠ y in 𝓝 (a x o), ∀ g ∉ T, c.χ (A.act g⁻¹ y) = 0)
    (hχ : ∀ g ∈ T, ∀ j, ∃ C, 0 ≤ C ∧ ∀ x,
      ‖iteratedFDeriv ℝ j (fun y => c.χ (A.act g⁻¹ (a x y))) o‖ ≤ C * H x ^ j)
    (ho : o ∈ U) (L : Γ → E →L[ℝ] E)
    (hL : ∀ g, A.act g = L g) (y : Γ → U) (hyΓ : ∀ g γ, (y (g * γ) : E) = A.act g (y γ))
    (y' : X → Γ → U) (hy : ∀ x γ, (y γ : E) = a x (y' x γ))
    (hyH : ∀ γ, ∃ C, ∀ x, ‖(y' x γ : E) - o‖ ≤ C * H x ^ 2) (q : ℕ)
    (η : smoothForms F U (q + 1)) (hη : SmoothForms.d η = 0)
    (hηΓ : η ∈ (A.formsρ σ (q + 1)).invariants)
    (hηa : ∀ x, pull (a x) (a x).contDiff.contDiffOn (ha x) η = η)
    {p : ℕ} (hK : ∀ s : Finset Γ, ∃ K : X → Set E, (∀ x, K x ⊆ U) ∧ (∀ x, Convex ℝ (K x)) ∧
      (∀ x, o ∈ K x) ∧ (∀ x, ∀ γ ∈ s, (y' x γ : E) ∈ K x) ∧
      ∀ j, ∃ M, ∀ x, ∀ z ∈ K x, ‖iteratedFDeriv ℝ j η.1 z‖ ≤ M * H x ^ (p + j))
          (b : (Fin (q + 1) → Γ) → F)
    (hbΓ : ∀ g γ, b (fun i => g * γ i) = σ g (b γ))
    (hb : ∀ γ : Fin (q + 2) → Γ, simplexIntegral hU (q + 1) (y ∘ γ) η =
      ∑ i : Fin (q + 2), (-1 : ℤ) ^ (i : ℕ) • b (i.removeNth γ)) :
    ∃ ξ ∈ (A.formsρ σ q).invariants, η = SmoothForms.d ξ ∧
      Growth a ha o H (p + (3 * q + 2)) ξ := by
  have hP (k : ℕ) (γ : Fin k → Γ) :
      ∀ n, Growth a ha o H (p + 2 * k) (coneProd F hU y k γ (homog U (q + 1) η) n) := by
    obtain ⟨K, hKU, hK, hoK, hyK, hηK⟩ := hK (Set.finite_range γ).toFinset
    exact growth_coneProd hU hH hKU hK hoK y y' hy hyH η hηa hηK k γ
      fun x i => hyK x _ ((Set.finite_range γ).mem_toFinset.2 (mem_range_self i))
  have hD {e : ℕ} (t : TotalForms F U) (ht : ∀ n, Growth a ha o H e (t n)) (n : ℕ) :
      Growth a ha o H (e + 1) (totalD t n) :=
    match n with
    | 0 => Growth.zero
    | n + 1 => (ht n).d ho
  have hA {e k : ℕ} (w : (Fin (k + 1) → Γ) → TotalForms F U)
      (hw : ∀ γ n, Growth a ha o H e (w γ n)) (γ : Fin k → Γ) (n : ℕ) :
      Growth a ha o H e (fill (c.totalAvg σ) k w γ n) :=
    c.growth_average σ ho hH T hT hχ _ n fun g => hw (Fin.cons g γ) n
  obtain ⟨w, hw, hw₁, hw₂⟩ := c.exists_invariant_primitive_mem σ hU L hL y hyΓ q η hη hηΓ b hbΓ hb
    (fun k => {w | k ≤ q + 1 ∧ ∀ γ n, Growth a ha o H (p + (3 * (q + 1) - k)) (w γ n)})
    (fun k w ⟨hk, hw⟩ => ⟨Nat.le_of_succ_le hk, fun γ n =>
      (((hP k γ n).zsmul ho _).mono hH (by omega)).sub ho
        ((hD _ (hA w hw γ) n).mono hH (by omega))⟩)
    ⟨le_rfl, fun γ n => (((hP (q + 1) γ n).mono hH (by omega)).sub ho
      (((growth_constTotal ho hH (b γ) n).zsmul ho _).mono hH (Nat.zero_le _))).zsmul ho _⟩
  exact ⟨_, hw₁, hw₂, (hA w hw.2 Fin.elim0 q).mono hH (by omega)⟩

end Cutoff

end MathlibExt.SmoothForms
