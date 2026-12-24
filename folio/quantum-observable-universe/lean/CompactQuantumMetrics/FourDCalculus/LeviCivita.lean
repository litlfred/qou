import CompactQuantumMetrics.FourDCalculus.Connection

set_option autoImplicit false

/-!
# Metric compatibility

For a metric `g = c • capcap` and a bicovariant bimodule connection `∇ v = θ ⊗ v - S (v ⊗ θ)`:

* `Strict`: `(1 ⊗ g) ∇ (v ⊗ w) = 0` with `∇ (v ⊗ w) = ∇ v ⊗ w + (S ⊗ 1) (v ⊗ ∇ w)`;
* `HS`: Heckenberger and Schmüdgen's condition
  `(1 ⊗ g) (∇ v ⊗ w) + (g ⊗ 1) (v ⊗ σ ∇ w) = 0`.
-/

namespace QOU.FourDCalculus

open Finset

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "p" => ((q⁻¹ : Rˣ) : R)

theorem capcap_table (t : V × V → R) : capcap q t = t ((𝟏, 𝟏), (𝟎, 𝟎)) +
    p ^ 2 * (t ((𝟎, 𝟎), (𝟏, 𝟏)) - t ((𝟎, 𝟏), (𝟏, 𝟎)) - t ((𝟏, 𝟎), (𝟎, 𝟏)) -
      (q - p) * t ((𝟎, 𝟏), (𝟎, 𝟏))) := by
  have h : (q : R) * p = 1 := q.mul_inv
  simp [capcap_apply, mid_apply, cup]; grind

/-- `S (v ⊗ θ)` for `S = tau A B C D`, entry by entry. -/
def Strict (g : (V × V → R) →ₗ[R] R) (nab : (V → R) →ₗ[R] (V × V → R))
    (S : (V × V → R) →ₗ[R] (V × V → R)) : Prop :=
  ∀ (v w : V → R) (y : V), g (fun x => nab v (y, x.1) * w x.2) +
    g (fun x => S (fun z => v z.1 * nab w (z.2, x.2)) (y, x.1)) = 0

def HS (g : (V × V → R) →ₗ[R] R) (nab : (V → R) →ₗ[R] (V × V → R)) : Prop :=
  ∀ (v w : V → R) (y : V), g (fun x => nab v (y, x.1) * w x.2) +
    g (fun x => v x.1 * sig q (nab w) (x.2, y)) = 0

theorem hs_zero (A B : R) : HS q (capcap q) (conn q (tau q A B (q + p - B) (2 - A))) := by
  have h : (q : R) * p = 1 := q.mul_inv
  rintro v w ⟨a, b⟩
  rw [capcap_table, capcap_table, sig_eq]
  cases a <;> cases b <;>
    simp [conn_apply, thL_apply, thR_apply, tau, pairs_apply, mid_apply, cup] <;> grind

theorem hs_iff (A B C D : R) : HS q (capcap q) (conn q (tau q A B C D)) ↔
    A + D = 2 ∧ B + C = q + p := by
  have h : (q : R) * p = 1 := q.mul_inv
  constructor
  · intro hs
    have h1 := hs (sg (𝟎, 𝟏)) (sg (𝟏, 𝟎)) (𝟎, 𝟏)
    have h2 := hs (sg (𝟏, 𝟏)) (sg (𝟎, 𝟎)) (𝟎, 𝟏)
    rw [capcap_table, capcap_table, sig_eq] at h1 h2
    simp [conn_apply, thL_apply, thR_apply, tau, pairs_apply, mid_apply, cup, sg] at h1 h2
    constructor <;> grind
  · rintro ⟨h1, h2⟩
    rw [show D = 2 - A by linear_combination h1, show C = q + p - B by linear_combination h2]
    exact hs_zero q A B

end QOU.FourDCalculus
