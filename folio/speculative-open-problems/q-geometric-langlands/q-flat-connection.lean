import QOU.QLanglands.QDifferenceConnection

/-!
# q-Flat connection (def:q-flat-connection)

The flat sections of `∇_A = σ - A` are the `s` with `σ s = A s`. A gauge
transformation `g` carries flat sections of `A` to flat sections of `g • A`
(`QOU.QLanglands.flat_gauge`).
-/

namespace QOU.QLanglands.QFlatConnection

variable {G : Type*} [Group G] (σ : G →* G)

theorem gauge_preserves_flat {A s : G} (g : G) (hs : σ s = A * s) :
    σ (g * s) = gauge σ g A * (g * s) := flat_gauge σ g hs

end QOU.QLanglands.QFlatConnection
