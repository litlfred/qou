import MathlibExt.Sl2Classification
import MathlibExt.UqSl2Classification

/-!
# Spin labels: the simple finite-dimensional modules of `sl₂` and of `U_q(sl₂)`

One statement for both settings of `prop:spin-labels`, over a field `𝕜`:

* `q = 1`, `char 𝕜 = 0` [kassel1995, Ch. V]: every simple finite-dimensional `sl₂`-module is
  isomorphic to `V(N)` with `N + 1` its dimension, and every `V(N)` is simple;
* `q` not a root of unity [kassel1995, Ch. VI]: every simple finite-dimensional
  `U_q(sl₂)`-module is isomorphic to `V_{ε,n}` with `ε = ±1` and `n + 1` its dimension, and
  every `V_{ε,n}` is simple. The type-1 modules are the `V_{1,n}`.

With `j = N/2` (resp. `n/2`) the simple modules are labelled by `j ∈ {0, 1/2, 1, …}` and have
dimension `2j + 1`; the dimension determines the label.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V and Ch. VI
-/

namespace UqSl2Mod

universe u v

/-- **Spin labels** [kassel1995, Ch. V, Ch. VI]. Over a field `𝕜` of characteristic zero,
and for `q ∈ 𝕜ˣ` not a root of unity:
1. a simple finite-dimensional `sl₂`-module is isomorphic to `V(N)`, `N + 1 = dim`;
2. each `V(N)` is simple;
3. a simple finite-dimensional `U_q(sl₂)`-module is isomorphic to `V_{ε,n}`, `ε = ±1`,
   `n + 1 = dim`;
4. each `V_{ε,n}` is simple. -/
theorem spin_labels (𝕜 : Type u) [Field 𝕜] [CharZero 𝕜] (q : 𝕜ˣ)
    (hq : ∀ n : ℕ, 0 < n → (q : 𝕜) ^ n ≠ 1) :
    (∀ (W : Type v) [AddCommGroup W] [Module 𝕜 W] [FiniteDimensional 𝕜 W]
        (ρ : Sl2Mod.Rep 𝕜 W), ρ.IsSimple →
        ∃ N : ℕ, Module.finrank 𝕜 W = N + 1 ∧
          ∃ φ : (Fin (N + 1) → 𝕜) ≃ₗ[𝕜] W, Sl2Mod.Intertwines (Sl2Mod.V N) ρ φ.toLinearMap) ∧
      (∀ N : ℕ, (Sl2Mod.V (R := 𝕜) N).IsSimple) ∧
      (∀ (W : Type v) [AddCommGroup W] [Module 𝕜 W] [FiniteDimensional 𝕜 W]
        (ρ : QRep q W), ρ.IsSimple →
        ∃ n : ℕ, ∃ ε : 𝕜, ∃ hε : ε * ε = 1, (ε = 1 ∨ ε = -1) ∧ Module.finrank 𝕜 W = n + 1 ∧
          ∃ φ : (Fin (n + 1) → 𝕜) ≃ₗ[𝕜] W, QIntertwines (V q n hε) ρ φ.toLinearMap) ∧
      (∀ (n : ℕ) (ε : 𝕜) (hε : ε * ε = 1), (V q n hε).IsSimple) :=
  ⟨fun _ _ _ _ ρ hs => ρ.exists_iso_of_isSimple hs, Sl2Mod.isSimple_V,
    fun _ _ _ _ ρ hs => ρ.exists_iso_of_isSimple hq hs, fun n _ hε => isSimple_V hq n hε⟩

end UqSl2Mod
