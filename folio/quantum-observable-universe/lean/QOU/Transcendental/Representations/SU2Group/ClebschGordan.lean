import QOU.Transcendental.Representations.SU2Group.SpinRepIrreducible

/-!
# `SU(2)` itself: its irreducible representations, Clebsch–Gordan, and `Sym²` of the adjoint

`clebsch_gordan`

Part of `QOU.Transcendental.Representations.SU2Group`.

Archimedean step: T3 `clebsch_gordan`

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

open TensorProduct Sl2Mod

namespace QOU.SU2

/-- **Clebsch–Gordan for `SU(2)`.** Every `V_{n/2}` is irreducible. `V_{m/2} ⊗ V_{n/2}` is the direct sum of the
`V_{(m+n)/2−k}`, `0 ≤ k ≤ min(m,n)`, as representations of `SU(2)`. For `m = n` the swap acts on the
summand with index `k` by `(−1)^k`: it lies in the symmetric square for even `k` and in the
alternating square for odd `k`. -/
theorem clebsch_gordan (m n : ℕ) :
    (∀ (r : ℕ) (p : Submodule ℂ (Fin (r + 1) → ℂ)),
      (∀ u, ∀ v ∈ p, spinRep r u v ∈ p) → p = ⊥ ∨ p = ⊤) ∧
    (∃ Φ : CGDom ℂ m n ≃ₗ[ℂ] (Fin (m + 1) → ℂ) ⊗[ℂ] (Fin (n + 1) → ℂ),
      ∀ (u : SU₂) y, Φ (fun k => spinRep (m + n - 2 * k.val) u (y k)) =
        (spinRep m).tprod (spinRep n) u (Φ y)) ∧
    ∃ Φ : CGDom ℂ m m ≃ₗ[ℂ] (Fin (m + 1) → ℂ) ⊗[ℂ] (Fin (m + 1) → ℂ),
      (∀ (u : SU₂) y, Φ (fun k => spinRep (m + m - 2 * k.val) u (y k)) =
        (spinRep m).tprod (spinRep m) u (Φ y)) ∧
      ∀ (k : Fin (min m m + 1)) (v : Fin (m + m - 2 * k.val + 1) → ℂ),
        TensorProduct.comm ℂ _ _ (Φ (Pi.single k v)) = (-1 : ℂ) ^ k.val • Φ (Pi.single k v) := by
  obtain ⟨⟨Φ, hΦ⟩, Ψ, hΨ, hs⟩ := SL2.clebsch_gordan (K := ℂ) m n
  exact ⟨fun _ p hp => spinRep_irreducible p hp, ⟨Φ, fun u => hΦ (toSL2 u)⟩, Ψ, fun u => hΨ (toSL2 u), hs⟩

end QOU.SU2
