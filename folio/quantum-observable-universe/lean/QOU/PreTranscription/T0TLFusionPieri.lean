import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Module

/-!
# Pieri step for the Jones–Wenzl tower (register row N46, Conditional)

`p k` is the Jones–Wenzl idempotent `P_k ⊗ 1` in the tower algebra, so `p k - p (k+1)` is the
extra summand left when `P_k ⊗ 1` is split by `P_{k+1}` (the run decomposition of
`QOU.MTower.JonesWenzlPaths`). The fusion rule `V₁ ⊗ V_k = V_{k+1} ⊕ V_{k-1}` says that this
extra summand is isomorphic to `V_{k-1}`. In a ring this is Murray–von Neumann equivalence of the
idempotents `p k - p (k+1)` and `pm k`, exhibited by the cup and cap `x`, `y`.

`PieriLink` carries that pair of products, up to a unit `c k`, as a hypothesis: it is the Wenzl
partial-trace identity (`pm k = P_{k-1}`), which needs duals for `V` and `e² = [2] e`, and is NOT
proved here. No instance is supplied. Scope: the algebra below the hypothesis only.
-/

namespace QOU.PreTranscription

section Pieri

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- Conditional hypothesis (no instance): cup and cap `x k`, `y k` exhibit the extra summand of
`P_k ⊗ 1` as a copy of `pm k`, up to the unit `c k`. -/
class PieriLink (p pm x y : ℕ → A) (c : ℕ → K) : Prop where
  unit_c : ∀ k, IsUnit (c k)
  xy : ∀ k, x k * y k = c k • (p k - p (k + 1))
  yx : ∀ k, y k * x k = c k • pm k

variable {p pm x y : ℕ → A} {c : ℕ → K}

theorem pieri_mvn [PieriLink p pm x y c] (k : ℕ) :
    ∃ x' : A, x' * y k = p k - p (k + 1) ∧ y k * x' = pm k := by
  have I : PieriLink p pm x y c := inferInstance
  obtain ⟨u, hu⟩ := I.unit_c k
  refine ⟨((u⁻¹ : Kˣ) : K) • x k, ?_, ?_⟩
  · rw [smul_mul_assoc, I.xy k, ← hu,
      smul_smul, Units.inv_mul, one_smul]
  · rw [mul_smul_comm, I.yx k, ← hu,
      smul_smul, Units.inv_mul, one_smul]

/-- **Dimension recursion**: for any `K`-linear trace `τ`, `τ(p (k+1)) = τ(p k) - τ(pm k)`. -/
theorem trace_pieri {M : Type*} [AddCommGroup M] [Module K M] (τ : A →ₗ[K] M)
    (hτ : ∀ a b, τ (a * b) = τ (b * a)) [PieriLink p pm x y c] (k : ℕ) :
    τ (p (k + 1)) = τ (p k) - τ (pm k) := by
  obtain ⟨x', h1, h2⟩ := pieri_mvn (p := p) (pm := pm) (x := x) (y := y) (c := c) k
  have h : τ (p k - p (k + 1)) = τ (pm k) := by
    rw [← h1, ← h2]; exact hτ _ _
  rw [map_sub] at h
  rw [← h]; abel

end Pieri

section CupCap
variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]
/-- Hecke relation `σ² = (q - q⁻¹)σ + 1` with `q·q⁻¹ = 1` gives `e² = [2] e` for `e = q - σ`. -/
theorem hecke_cupcap_sq (q qi : K) (σ : A) (hq : q * qi = 1)
    (hσ : σ * σ = (q - qi) • σ + 1) :
    (q • (1 : A) - σ) * (q • (1 : A) - σ) = (q + qi) • (q • (1 : A) - σ) := by
  have h1 : (q • (1:A)) * (q • (1:A)) = (q*q) • (1:A) := by
    rw [smul_mul_smul_comm, one_mul]
  have h2 : (q • (1:A)) * σ = q • σ := by rw [smul_mul_assoc, one_mul]
  have h3 : σ * (q • (1:A)) = q • σ := by rw [mul_smul_comm, mul_one]
  have hqq : qi * q = 1 := by rw [mul_comm]; exact hq
  rw [mul_sub, sub_mul, sub_mul, h1, h2, h3, hσ]
  have h5 : (q + qi) • (q • (1:A) - σ) = (q*q + qi*q) • (1:A) - (q+qi) • σ := by
    rw [smul_sub, smul_smul, add_mul, add_smul]
  rw [h5, hqq]
  module
end CupCap

end QOU.PreTranscription
