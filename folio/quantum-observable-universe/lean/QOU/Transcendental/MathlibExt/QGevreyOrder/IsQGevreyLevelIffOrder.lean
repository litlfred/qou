import QOU.Transcendental.MathlibExt.QGevreyOrder.OrderEventuallyGe

/-!
# `QGevreyOrder`, step 13 of 41: `isQGevreyLevel_iff_order`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 isQGevreyLevel_iff_order
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-! ### q-Gevrey LEVEL — the reciprocal notion, and the one RSZ ties to slopes

Ramis–Sauloy–Zhang, Astérisque 355 §1.3.2, verbatim:

> we introduce the space of formal series of q-Gevrey **order** `s`:
> `C[[z]]_{q;s} := { Σ aₙzⁿ | ∃A > 0 : aₙ = O(Aⁿ q^{s n²/2}) }`.
> We also say that `f ∈ C[[z]]_{q;s}` is of q-Gevrey **level** `1/s`.

So `IsQGevreyOrder` above **is** RSZ's *order*, on the nose. The *level* is its
reciprocal, and the level is what RSZ attaches to the Newton polygon: §2.3.2
calls the two-slope case the *"one level case, because the q-Gevrey level
`µ₂ − µ₁` is the fundamental parameter"*, and Example 3.3.3 writes
`d := µ₂ − µ₁` for *"the level"*, with the q-Borel kernel `tₙ` of *"order of
growth `q^{n²/2d}`"* — which is exactly order `1/d`.

Both words are therefore in play, they are reciprocal, and the corpus has used
"q-Gevrey ½" for both. This section makes the level a definition so the two
numbers stop travelling as prose. -/

/-- **q-Gevrey level** (RSZ §1.3.2): level `d` means order `1/d`. -/
def IsQGevreyLevel (q : ℝ) (d : ℝ) (a : ℕ → K) : Prop := IsQGevreyOrder q d⁻¹ a

/-- Level and order are reciprocal, by definition. -/
theorem isQGevreyLevel_iff_order {q d : ℝ} {a : ℕ → K} :
    IsQGevreyLevel q d a ↔ IsQGevreyOrder q d⁻¹ a := Iff.rfl

end QGevreyOrder
