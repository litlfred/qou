import QOU.Transcendental.QCalculus.CyclicDilogPentagon.RatioIbinvPeriodic

/-!
# L4 — Cyclic-dilogarithm pentagon + Faddeev–Volkov uniqueness skeleton

Result **L4** of the Φ_b combinatorial (cyclotomic / tetraplectic) fibre workplan
(`docs/workplans/2026-07-13-phib-combinatorial-fibre-lean-workplan.md`, bean
`qou-evo7`). The pentagon / five-term relation is the standard functional
identity of the quantum dilogarithm; L4 uses it as the **uniqueness lever**:
*pentagon + inversion + unitarity + modular invariance pin `Φ_b` uniquely*
(Faddeev–Volkov rigidity), converting the keystone from an existence hunt into a
rigidity statement — the datum is *forced, not fitted*.

## Honest scope — outcome (B), with a fully-proved finite/lattice rigidity core

The **full operator pentagon** `Φ(𝗉)Φ(𝗊) = Φ(𝗊)Φ(𝗉+𝗊)Φ(𝗉)` is an identity in the
finite Weyl algebra at `ζ_N` (non-commuting `𝗉, 𝗊` with `𝗉𝗊 = ζ² 𝗊𝗉`); a genuine
scalar/commutative "pentagon" identity for `Φ : ℂ → ℂ` would be *false*, so this
file does **not** fabricate one. Instead it delivers, honestly:

* **(A-core, fully proved, sorry-free)** the *finite cyclic* Faddeev–Volkov
  rigidity — the finite-lattice heart of the uniqueness statement. A solution of
  the finite `N`-periodic multiplicative shift recursion (the cyclic quantum
  dilogarithm at `ζ_N`, `CyclotomicDilogCollapse`/L1 → `CyclicQuantumDilog`/L2)
  is **determined by its seed** (`solution_unique_of_seed`), equals the explicit
  partial product (`solution_eq_prod`), and — given the *pentagon closure*
  (`∏` over a full period `= 1`, the cyclotomic-collapse shadow of the pentagon,
  carried as an honest hypothesis in `PentagonClosure`) — is **`N`-periodic**
  (`QOU.QBeta.CyclicDilogPentagon.solution_periodic`). No open input; pure finite algebra over
  a generic `CommRing`.

* **(A-core, fully proved)** the analytic *ambiguity is a periodic function*:
  the ratio of any two `FaddeevPhi` solutions is invariant under the full
  `ib`-shift (`ratio_ib_periodic`) — the concrete step showing the only freedom
  between two solutions is doubly-periodic, which is exactly what the pentagon's
  Liouville rigidity then kills.

* **(B, §3b-cond conditional theorem)** the *global* Faddeev–Volkov uniqueness.
  `PentagonRigidity` carries, as an **honest open hypothesis field**
  (`uniqueUpToScalar`), the analytic rigidity the pentagon buys per
  Faddeev–Kashaev — *every `FaddeevPhi` solution is a constant multiple of a
  fixed one* — which requires the doubly-periodic-⇒-constant (Liouville) step not
  available in Mathlib. `faddeevPhi_unique_of_pentagon` then **derives** genuine
  equality of two solutions from that hypothesis **plus a normalization point**
  (pinning the scalar). This is the §3b-cond pattern: the theorem proves the
  *implication* (rigidity-up-to-scalar + normalization ⇒ equality); the pentagon
  is honestly marked as the open input, not laundered as proved.

No `c_k` is produced or wired; registry untouched; scope-(a) throughout.

The finite algebra of §1–2 lives in `QOU.Core.DilogArgumentMaps` (re-exported here).

`ib`-shift of the Faddeev `Φ_b`; the rest of the file is meant to be restated on cuts).
Polylog family, bean `qou-tnz8`.

-- Ref: [faddeev_kashaev1994] Faddeev–Kashaev, "Quantum dilogarithm",
--        Mod. Phys. Lett. A 9 (1994) 427. https://doi.org/10.1142/S0217732394000447
-- Ref: [faddeev1995] Faddeev, "Discrete Heisenberg–Weyl group and modular group",
--        Lett. Math. Phys. 34 (1995) 249. https://doi.org/10.1007/BF01872779
-- Ref: [kashaev1995] https://arxiv.org/abs/q-alg/9504020 (abstract: the link invariant of the
--        cyclic quantum dilogarithm via its R-matrix, the cyclic analogue of U_q(sl₂)'s)
-- Ref: [leitner2026] docs/workplans/2026-07-13-phib-combinatorial-fibre-lean-workplan.md (L4)

The earlier steps of this file are a chain of modules under `CyclicDilogPentagon/`, one
archimedean step each (issue #12834).

Archimedean step: T1 faddeevPhi_unique_of_pentagon
-/

namespace QOU.QBeta.CyclicDilogPentagon
open scoped BigOperators
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm

/-! ## 4. Conditional global Faddeev–Volkov uniqueness (§3b-cond)

`PentagonRigidity` carries the analytic rigidity the pentagon buys per
Faddeev–Kashaev — *every `FaddeevPhi` solution is a scalar multiple of a fixed
one* — as an **honest open hypothesis** (`uniqueUpToScalar`; it needs the
doubly-periodic-⇒-constant Liouville step not in Mathlib). The theorem then
**derives** genuine equality of two solutions from that hypothesis plus a
normalization point, which pins the scalar. Proves the *implication*; marks the
pentagon as the open input. -/

/-- **Pentagon-rigidity datum (§3b, open input).** For a fixed nowhere-zero
`FaddeevPhi` reference solution `Φ` at `b`, the field `uniqueUpToScalar` records
Faddeev–Volkov rigidity: any `FaddeevPhi` solution is a *constant* multiple of
`Φ`. This is the analytic content the pentagon / five-term relation supplies
(Faddeev–Kashaev); it is **not** proved here — the Liouville step is the open
input. -/
structure PentagonRigidity (b : ℂ) (Φ : ℂ → ℂ) : Prop where
  /-- `Re b > 0`. -/
  hb : 0 < b.re
  /-- The reference solution is nowhere zero. -/
  nonzero : ∀ z, Φ z ≠ 0
  /-- **Rigidity up to scalar** — the pentagon's Faddeev–Volkov content (open). -/
  uniqueUpToScalar : ∀ Ψ : ℂ → ℂ, FaddeevPhi b Ψ → (∀ z, Ψ z ≠ 0) →
      ∃ c : ℂ, ∀ z, Ψ z = c * Φ z

/-- **Conditional Faddeev–Volkov uniqueness.** Assuming pentagon rigidity
(`PentagonRigidity`, the open input) for a reference `Φ`, any two nowhere-zero
`FaddeevPhi` solutions that agree at a single normalization point `z₀` are
**equal** everywhere. Genuine derivation: rigidity gives `Φ₁ = c₁·Φ`, `Φ₂ = c₂·Φ`;
the normalization at `z₀` (with `Φ z₀ ≠ 0`) forces `c₁ = c₂`; hence `Φ₁ = Φ₂`.

This proves the *implication* — the pentagon (via `uniqueUpToScalar`) is an
explicit hypothesis, not a proved fact. It converts the keystone into rigidity:
the datum is forced by pentagon + normalization, not fitted. -/
theorem faddeevPhi_unique_of_pentagon {b : ℂ} {Φ Φ₁ Φ₂ : ℂ → ℂ}
    (hR : PentagonRigidity b Φ)
    (h₁ : FaddeevPhi b Φ₁) (h₂ : FaddeevPhi b Φ₂)
    (hn₁ : ∀ z, Φ₁ z ≠ 0) (hn₂ : ∀ z, Φ₂ z ≠ 0)
    {z₀ : ℂ} (hnorm : Φ₁ z₀ = Φ₂ z₀) :
    Φ₁ = Φ₂ := by
  obtain ⟨c₁, hc₁⟩ := hR.uniqueUpToScalar Φ₁ h₁ hn₁
  obtain ⟨c₂, hc₂⟩ := hR.uniqueUpToScalar Φ₂ h₂ hn₂
  have hz₀ : c₁ * Φ z₀ = c₂ * Φ z₀ := by rw [← hc₁ z₀, ← hc₂ z₀]; exact hnorm
  have hceq : c₁ = c₂ := mul_right_cancel₀ (hR.nonzero z₀) hz₀
  funext z
  rw [hc₁ z, hc₂ z, hceq]

end QOU.QBeta.CyclicDilogPentagon
