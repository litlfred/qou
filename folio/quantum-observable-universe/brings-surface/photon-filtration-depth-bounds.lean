import QOU.StandardModel.PhotonStoppingDepth

/-!
# `prop:photon-filtration-depth-bounds` — the lower bound

LaTeX label: `prop:photon-filtration-depth-bounds`

`photon_depth_lower_bound` (2026-12-11): for a multiplicative, monotone filtration
`C_•` of an algebra with `1 ∈ C₀` (the Iwahori–Matsumoto length filtration of `H_n(q)`),
a photon space `F₁ ≤ C₂` and an element `x ∉ C_{N−1}` (the longest basis element
`T_{w₀}`, `N = n(n−1)/2`): if `F₁ᵏ` contains `x`, in particular if `F₁ᵏ` is the whole
algebra, then `⌈N/2⌉ ≤ k`. The three filtration facts are the hypotheses of the
proposition. No `sorry`, no axiom beyond the standard three.
-/

set_option autoImplicit false

namespace QOU.PhotonStoppingDepth

variable {R A : Type*} [CommSemiring R] [Semiring A] [Algebra R A]

theorem photon_depth_lower_bound (C : ℕ → Submodule R A) (hmono : Monotone C)
    (hmul : ∀ a b, C a * C b ≤ C (a + b)) (hone : (1 : Submodule R A) ≤ C 0)
    (F₁ : Submodule R A) (hF : F₁ ≤ C 2) {N : ℕ} {x : A} (hx : x ∉ C (N - 1)) :
    (∀ k : ℕ, x ∈ F₁ ^ k → (N + 1) / 2 ≤ k) ∧
      (∀ k : ℕ, F₁ ^ k = ⊤ → (N + 1) / 2 ≤ k) := by
  have h : ∀ k : ℕ, x ∈ F₁ ^ k → (N + 1) / 2 ≤ k := by
    intro k hk
    have := depth_lower_bound C hmono hmul hone F₁ hF hx hk
    omega
  exact ⟨h, fun k hk => h k (by rw [hk]; exact Submodule.mem_top)⟩

end QOU.PhotonStoppingDepth
