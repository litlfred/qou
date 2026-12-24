import MathlibExt.SpinLabelsClassification
import QOU.Transcendental.Representations.SU2Group.SpinRepIrreducible
import QOU.Transcendental.Representations.SU2Group.ExistsIsoSpinRep

/-!
# `SU(2)` itself: its irreducible representations, Clebsch–Gordan, and `Sym²` of the adjoint

`spin_labels`

Part of `QOU.Transcendental.Representations.SU2Group`.

Archimedean step: T3 `spin_labels`

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

open TensorProduct Sl2Mod

namespace QOU.SU2

/-- **Spin labels.** At `q = 1`: every finite-dimensional irreducible continuous complex
representation of `SU(2)` is isomorphic to `V_{n/2}` for exactly one `n`, and then its dimension is
`n + 1`; every `V_{n/2}` is irreducible. For `q` not a root of unity: every simple
finite-dimensional `U_q(sl₂)`-module is isomorphic to a `V_{ε,n}`, `ε = ±1`, of dimension `n + 1`,
and every `V_{ε,n}` is simple; the type-`1` modules are those with `ε = 1`.
[kassel1995, Ch. V, Ch. VI] -/
theorem spin_labels (q : ℂˣ) (hq : ∀ n : ℕ, 0 < n → (q : ℂ) ^ n ≠ 1) :
    (∀ (W : Type) [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W] [Nontrivial W]
        (π : Representation ℂ SU₂ W),
        (∀ (φ : Module.Dual ℂ W) (w : W), Continuous fun u => φ (π u w)) →
        (∀ p : Submodule ℂ W, (∀ u, ∀ w ∈ p, π u w ∈ p) → p = ⊥ ∨ p = ⊤) →
        ∃! n, Module.finrank ℂ W = n + 1 ∧
          ∃ T : (Fin (n + 1) → ℂ) ≃ₗ[ℂ] W, ∀ u v, T (spinRep n u v) = π u (T v)) ∧
      (∀ (n : ℕ) (p : Submodule ℂ (Fin (n + 1) → ℂ)),
        (∀ u, ∀ v ∈ p, spinRep n u v ∈ p) → p = ⊥ ∨ p = ⊤) ∧
      (∀ (W : Type) [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
        (ρ : UqSl2Mod.QRep q W), ρ.IsSimple →
        ∃ n : ℕ, ∃ ε : ℂ, ∃ hε : ε * ε = 1, (ε = 1 ∨ ε = -1) ∧ Module.finrank ℂ W = n + 1 ∧
          ∃ φ : (Fin (n + 1) → ℂ) ≃ₗ[ℂ] W,
            UqSl2Mod.QIntertwines (UqSl2Mod.V q n hε) ρ φ.toLinearMap) ∧
      (∀ (n : ℕ) (ε : ℂ) (hε : ε * ε = 1), (UqSl2Mod.V q n hε).IsSimple) := by
  refine ⟨?_, fun _ p hp => spinRep_irreducible p hp, (UqSl2Mod.spin_labels ℂ q hq).2.2⟩
  intro W _ _ _ _ π hπ hirr
  obtain ⟨n, ⟨T, hT⟩, hn⟩ := exists_iso_spinRep π hπ hirr
  exact ⟨n, ⟨by rw [← T.finrank_eq, Module.finrank_fin_fun], T, hT⟩, fun m hm => hn m hm.2⟩

end QOU.SU2
