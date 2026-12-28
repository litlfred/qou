import QOU.Nuclear.PackedNetworkNoTransfer

/-! # A fixed occupation number leaves no hopping: the whole statement -/

set_option autoImplicit false

namespace QOU.Nuclear.PackedNetwork

open Finset

/-- **A fixed occupation number leaves no hopping, every item.** Let `a`, `c` satisfy the canonical
anticommutation relations, `n_x = Σ_s c_{xs} a_{xs}`, `h_{xy} = Σ_s c_{xs} a_{ys}`, and let `x ≠ y`.
(a) If `n_x P = m P = P n_x` for an integer `m`, then `P c_{xs} a_{yt} P = 0` and
`2 P c_{xs} c_{xt} a_{yu} a_{yv} P = 0` for all labels. (b) `h_{xy} h_{yx} = n_x - K_{xy}` with
`K_{xy} = Σ_{s,t} c_{xs} a_{xt} c_{yt} a_{ys}`, and if `w` is killed by every `a_{xs}` and `a_{ys}`,
then `K_{xy}` exchanges the labels: `K_{xy} c_{xu} c_{yv} w = c_{xv} c_{yu} w`. -/
theorem fixed_occupation_every_item {V S E : Type*} [DecidableEq V] [DecidableEq S] [Fintype S]
    [Ring E] {a c : V × S → E} (h : CAR a c) {x y : V} (hxy : x ≠ y) :
    (∀ (P : E) (m : ℤ), (∑ s, c (x, s) * a (x, s)) * P = m • P →
      P * (∑ s, c (x, s) * a (x, s)) = m • P →
        (∀ s t, P * (c (x, s) * a (y, t)) * P = 0) ∧
        ∀ s t u v, 2 * (P * (c (x, s) * c (x, t) * (a (y, u) * a (y, v))) * P) = 0) ∧
    ((∑ s, c (x, s) * a (y, s)) * (∑ s, c (y, s) * a (x, s))
        = ∑ s, c (x, s) * a (x, s) - ∑ s, ∑ t, c (x, s) * a (x, t) * (c (y, t) * a (y, s))) ∧
    ∀ w : E, (∀ s, a (x, s) * w = 0) → (∀ s, a (y, s) * w = 0) → ∀ u v,
      (∑ s, ∑ t, c (x, s) * a (x, t) * (c (y, t) * a (y, s))) * (c (x, u) * (c (y, v) * w))
        = c (x, v) * (c (y, u) * w) := by
  refine ⟨fun P m h1 h2 => ⟨fun s t => h.hop_compression hxy s t P m h1 h2, fun s t u v => ?_⟩,
    h.hop_mul_hop hxy, fun w hx hy u v => h.exch_apply hxy u v w hx hy⟩
  simpa [two_smul, two_mul] using h.pairTransfer_compression hxy s t u v P m h1 h2

end QOU.Nuclear.PackedNetwork
