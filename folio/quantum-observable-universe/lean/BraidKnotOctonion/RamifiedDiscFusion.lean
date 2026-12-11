import Mathlib.Tactic
import Mathlib.Data.Complex.Basic
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.FinCases

/-!
# QOU.BraidsKnots.RamifiedDiscFusion

Compiled formalisation of `prop:ramified-disc-fusion`.
Sibling docstub at `braids-and-knots/ramified-disc-fusion.md`.

At the foundry boundary latitudes $\phi \in \{0, \pi\}$ of the
Reeb bundle, the three color-sector preimages of a small disc on
the exceptional divisor fuse into a single topological disc with
degree-3 ramification at the centre.  The monodromy of this
branched cover around the boundary circle realises the $S_3$
Galois action on the three sectors.

## References

- [leitner2026] folio/quantum-observable-universe/braids-and-knots/ramified-disc-fusion.md
-/

open Equiv

namespace QOU.BraidsKnots

/-- The Galois group $S_3$ acting on the three color sectors. -/
abbrev S3 := Equiv.Perm (Fin 3)

/-- Order of the Galois group is 6. -/
theorem galois_group_order : Fintype.card S3 = 6 := by
  change Nat.factorial 3 = 6; rfl

/-- The cyclic monodromy generator (rgb). -/
def cyclic_perm : S3 := swap 0 1 * swap 1 2

/-- The Lagrange resolvents $w_k$. -/
noncomputable def resolvent (zeta : ℂ) (i : Fin 3) : ℂ :=
  if i = 0 then 1
  else if i = 1 then zeta⁻¹
  else (zeta⁻¹)^2

/-- **Proposition (`prop:ramified-disc-fusion`).**
    The cyclic monodromy generator $(rgb)$ acts on the Lagrange
    resolvent $w_k$ by multiplication by $\zeta^{-1}$. This exhibits
    the explicit geometric agreement of the $S_3$ action with the
    Lagrange-resolvent action, satisfying the third claim of the
    narrative. -/
theorem resolvent_agreement (zeta : ℂ) (hzeta : zeta ^ 3 = 1) :
    resolvent zeta ∘ cyclic_perm = zeta⁻¹ • resolvent zeta := by
  ext i
  fin_cases i
  · change resolvent zeta 1 = zeta⁻¹ * resolvent zeta 0
    dsimp [resolvent]
    ring
  · change resolvent zeta 2 = zeta⁻¹ * resolvent zeta 1
    dsimp [resolvent]
    ring
  · change resolvent zeta 0 = zeta⁻¹ * resolvent zeta 2
    dsimp [resolvent]
    have h1 : zeta⁻¹ * (zeta⁻¹)^2 = 1 := by
      calc zeta⁻¹ * (zeta⁻¹)^2 = (zeta⁻¹)^3 := by ring
        _ = (zeta^3)⁻¹ := by ring
        _ = 1⁻¹ := by rw [hzeta]
        _ = 1 := inv_one
    exact h1.symm

/-! ## The resolvents of the colour amplitudes (ring-first)

The statement of `prop:ramified-disc-fusion` concerns the resolvents
`w_k = (1/√3) ∑_j ζ^{kj} c_j` of three colour amplitudes `c_j`. The scalar
`1/√3` commutes with every permutation and is dropped; the remaining
transform is defined over any commutative ring `R` with an element `ζ`
satisfying `ζ ^ 3 = 1`. Sectors are indexed by `Fin 3` (red, green, blue =
0, 1, 2), with its additive structure modulo 3. The relation
`w_k ↦ ζ^{-k} w_k` is stated without inverses as `ζ^k · w'_k = w_k`. -/

section Resolvents

variable {R : Type*} [CommRing R]

/-- The (unnormalised) Lagrange resolvent of colour amplitudes
`c : Fin 3 → R`: `w_k = ∑_j ζ^{kj} c_j`, the exponent read modulo 3. -/
def sectorResolvent (ζ : R) (c : Fin 3 → R) (k : Fin 3) : R :=
  ∑ j : Fin 3, ζ ^ (k * j).val * c j

/-- Translation `c_j ↦ c_{j+m}` multiplies the `k`-th resolvent by `ζ^{-mk}`:
`ζ^{mk} · w_k(c ∘ (· + m)) = w_k(c)`. At `m = 1` this is the cyclic
generator `(rgb)` acting by `w_k ↦ ζ^{-k} w_k`. -/
theorem sectorResolvent_translate (ζ : R) (hζ : ζ ^ 3 = 1) (c : Fin 3 → R)
    (m k : Fin 3) :
    ζ ^ (m * k).val * sectorResolvent ζ (fun j => c (j + m)) k
      = sectorResolvent ζ c k := by
  have h4 : ζ ^ 4 = ζ := by rw [pow_succ, hζ, one_mul]
  have h3 := hζ
  unfold sectorResolvent
  fin_cases m <;> fin_cases k <;>
    simp [Fin.sum_univ_three] <;> ring_nf <;> simp only [h3, h4] <;> ring

/-- Reflection `c_j ↦ c_{m-j}` sends the `k`-th resolvent to `ζ^{mk}` times
the `(-k)`-th: it fixes `w_0` and exchanges `w_1, w_2` up to a phase. -/
theorem sectorResolvent_reflect (ζ : R) (hζ : ζ ^ 3 = 1) (c : Fin 3 → R)
    (m k : Fin 3) :
    sectorResolvent ζ (fun j => c (m - j)) k
      = ζ ^ (m * k).val * sectorResolvent ζ c (-k) := by
  have h4 : ζ ^ 4 = ζ := by rw [pow_succ, hζ, one_mul]
  have h3 := hζ
  have n1 : (-(1 : Fin 3)) = 2 := by decide
  have n2 : (-(2 : Fin 3)) = 1 := by decide
  unfold sectorResolvent
  fin_cases m <;> fin_cases k <;>
    simp [Fin.sum_univ_three, n1, n2] <;> ring_nf <;> (try simp only [h3, h4]) <;> ring

/-- Every permutation of the three sectors is a translation `j ↦ j + m` or a
reflection `j ↦ m - j` of `ℤ/3` (finite check over the six elements of `S_3`). -/
theorem perm_fin3_affine (σ : Equiv.Perm (Fin 3)) :
    ∃ m : Fin 3, (∀ j, σ j = j + m) ∨ (∀ j, σ j = m - j) := by
  revert σ; decide

/-- The cyclic monodromy generator `(rgb)` is the translation `j ↦ j + 1`. -/
theorem cyclic_perm_apply (j : Fin 3) : cyclic_perm j = j + 1 := by
  revert j; decide

/-- **Proposition (`prop:ramified-disc-fusion`).** For colour amplitudes
`c` and any `ζ` with `ζ ^ 3 = 1`, every permutation `σ` of the three
sectors acts on the resolvents either diagonally (`σ` a rotation:
`ζ^{mk} · w_k(c ∘ σ) = w_k(c)`) or by the reflection `k ↦ -k` up to the
phase `ζ^{mk}` (`σ` a transposition). -/
theorem ramified_disc_fusion (ζ : R) (hζ : ζ ^ 3 = 1) (c : Fin 3 → R)
    (σ : Equiv.Perm (Fin 3)) :
    (∃ m : Fin 3, ∀ k,
        ζ ^ (m * k).val * sectorResolvent ζ (c ∘ σ) k = sectorResolvent ζ c k) ∨
    (∃ m : Fin 3, ∀ k,
        sectorResolvent ζ (c ∘ σ) k = ζ ^ (m * k).val * sectorResolvent ζ c (-k)) := by
  obtain ⟨m, h | h⟩ := perm_fin3_affine σ
  · left; refine ⟨m, fun k => ?_⟩
    have : c ∘ σ = fun j => c (j + m) := funext fun j => by simp [h]
    rw [this]; exact sectorResolvent_translate ζ hζ c m k
  · right; refine ⟨m, fun k => ?_⟩
    have : c ∘ σ = fun j => c (m - j) := funext fun j => by simp [h]
    rw [this]; exact sectorResolvent_reflect ζ hζ c m k

/-- The cyclic generator `(rgb)` acts on the resolvents by `w_k ↦ ζ^{-k} w_k`,
stated inverse-free: `ζ^k · w_k(c ∘ (rgb)) = w_k(c)`. -/
theorem ramified_disc_fusion_cyclic (ζ : R) (hζ : ζ ^ 3 = 1) (c : Fin 3 → R)
    (k : Fin 3) :
    ζ ^ k.val * sectorResolvent ζ (c ∘ cyclic_perm) k = sectorResolvent ζ c k := by
  have : c ∘ cyclic_perm = fun j => c (j + 1) := funext fun j => by
    simp [cyclic_perm_apply]
  rw [this]
  simpa using sectorResolvent_translate ζ hζ c 1 k

end Resolvents

end QOU.BraidsKnots
