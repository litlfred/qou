import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Regular.Basic
import Mathlib.Tactic.Ring

/-!
# QOU.MassTheory.SkeinMassLinkingCommRing — `[CommRing R]` terminal skein-linking & `#10029` alignment (`qou-zko1`)

Purely algebraic `[CommRing R]` companion to
`BraidKnotOctonion.skein_mass_from_linking` (`lem:skein-mass-from-linking`) and
`observations/skein-mass-relation.lean` (`#10029`), formalising:

1. **Cleared-denominator `[CommRing R]` terminal skein-linking relation**:
   For $q \in R^\times$ with $\hbar_q = 1 - q^{-1}$, $q^2 \hbar_q^2 = (q - 1)^2$
   (`units_sq_mul_hbarQ_sq`), giving the division-free terminal decomposition
   $$(q - 1)^2\,\mathfrak{m}(H) = (q - 1)^2\,Q\,\mathfrak{m}(\mathcal{L}_{\mathrm{Hopf}})
     + q^2 \sum_{i < n} \mathrm{Vol}(K_i)$$
   (`skeinMassLinkingCleared`), its torus-knot zero-volume specialisation
   (`skeinMassLinkingCleared_torus`, cancelling $(q - 1)^2$ whenever $q - 1$ is
   regular), and additive constituent-list splitting (`skeinMassLinkingCleared_add_constituents`).
2. **Reconciliation with `rem:skein-mass-relation` (`#10029`) & `rem:skein-generation-hadron-reading`**:
   - At the $\mathfrak{gl}_1$ HOMFLYPT point $a = q$ (`q : Rˣ`), the constant value
     $P \equiv 1$ satisfies $q \cdot 1 - q^{-1} \cdot 1 = (q - q^{-1}) \cdot 1$
     (`gl1_homflypt_constant_one`), identifying the Hopf link with the unknot;
     at Conway $a = 1$, $1 - 1 = 0 \neq q - q^{-1}$ whenever $q \neq q^{-1}$.
   - Any $R$-linear functional $M$ on the rank-$1$ skein module ($M(L) = P_L \cdot M(U)$)
     vanishing on the volume-$0$ unknot ($M(U) = 0$) vanishes identically on every
     link (`linear_skein_functional_zero_of_unknot_zero`), explaining algebraically
     why `lem:skein-mass-from-linking` evaluates a fixed terminal decomposition
     $(Q, \{K_i\})$ rather than asserting a linear skein relation on $\mathfrak{m}$
     (consistent with `no_skein_on_volume_triple` in `skein-mass-relation.lean`).
-/

namespace QOU.MassTheory.SkeinMassLinkingCommRing

section CommRingSkeinLinking

variable {R : Type*} [CommRing R]

/-- For any unit $q \in R^\times$, $q \cdot (1 - q^{-1}) = q - 1$ and
    $q^2 \cdot (1 - q^{-1})^2 = (q - 1)^2$ over `[CommRing R]`. -/
theorem units_sq_mul_hbarQ_sq (q : Rˣ) :
    (q : R) * (1 - (↑q⁻¹ : R)) = (q : R) - 1 ∧
    (q : R) ^ 2 * (1 - (↑q⁻¹ : R)) ^ 2 = ((q : R) - 1) ^ 2 := by
  have h1 : (q : R) * (1 - (↑q⁻¹ : R)) = (q : R) - 1 := by
    calc (q : R) * (1 - (↑q⁻¹ : R))
        = (q : R) - (q : R) * (↑q⁻¹ : R) := by ring
      _ = (q : R) - 1 := by rw [Units.mul_inv]
  refine ⟨h1, ?_⟩
  calc (q : R) ^ 2 * (1 - (↑q⁻¹ : R)) ^ 2
      = ((q : R) * (1 - (↑q⁻¹ : R))) ^ 2 := by ring
    _ = ((q : R) - 1) ^ 2 := by rw [h1]

/-- Cleared-denominator `[CommRing R]` predicate for `lem:skein-mass-from-linking`:
    $(q - 1)^2 \cdot \mathrm{mass} = (q - 1)^2 \cdot (Q \cdot \mathrm{massHopf})
     + q^2 \cdot \sum_{i < n} \mathrm{volK}(i)$. -/
def skeinMassLinkingCleared
    (q mass Q massHopf : R) (n : ℕ) (volK : ℕ → R) : Prop :=
  (q - 1) ^ 2 * mass =
    (q - 1) ^ 2 * (Q * massHopf) + q ^ 2 * (Finset.range n).sum volK

/-- **Torus-knot specialisation over `[CommRing R]`**: when every constituent has
    `volK i = 0`, $(q - 1)^2 \cdot \mathrm{mass} = (q - 1)^2 \cdot (Q \cdot \mathrm{massHopf})$. -/
theorem skeinMassLinkingCleared_torus
    {q mass Q massHopf : R} {n : ℕ} {volK : ℕ → R}
    (hmain : skeinMassLinkingCleared q mass Q massHopf n volK)
    (hvol : ∀ i ∈ Finset.range n, volK i = 0) :
    (q - 1) ^ 2 * mass = (q - 1) ^ 2 * (Q * massHopf) := by
  unfold skeinMassLinkingCleared at hmain
  rw [Finset.sum_eq_zero hvol, mul_zero, add_zero] at hmain
  exact hmain

/-- When additionally `IsRegular (q - 1)` holds in `R`, torus-knot constituents give
    `mass = Q * massHopf` directly over `[CommRing R]`. -/
theorem skeinMassLinkingCleared_torus_cancel
    {q mass Q massHopf : R} {n : ℕ} {volK : ℕ → R}
    (hreg : IsRegular (q - 1))
    (hmain : skeinMassLinkingCleared q mass Q massHopf n volK)
    (hvol : ∀ i ∈ Finset.range n, volK i = 0) :
    mass = Q * massHopf := by
  have hsq : IsRegular ((q - 1) ^ 2) := hreg.pow 2
  exact hsq.left (skeinMassLinkingCleared_torus hmain hvol)

/-- **Additive constituent splitting over `[CommRing R]`**: partitioning $n_1 + n_2$
    constituents splits the volume sum linearly across the two sub-families. -/
theorem skeinMassLinkingCleared_add_constituents
    (q Q massHopf : R) (n₁ n₂ : ℕ) (volK : ℕ → R) :
    (q - 1) ^ 2 * (Q * massHopf) + q ^ 2 * (Finset.range (n₁ + n₂)).sum volK =
      ((q - 1) ^ 2 * (Q * massHopf) + q ^ 2 * (Finset.range n₁).sum volK) +
      q ^ 2 * (Finset.range n₂).sum (fun j => volK (n₁ + j)) := by
  rw [Finset.sum_range_add, left_distrib, add_assoc]

/-- At the $\mathfrak{gl}_1$ HOMFLYPT point $a = q$ (`q : Rˣ`), constant $1$ satisfies
    $q \cdot 1 - q^{-1} \cdot 1 = (q - q^{-1}) \cdot 1$ (`rem:skein-generation-hadron-reading`). -/
theorem gl1_homflypt_constant_one (q : Rˣ) :
    (q : R) * 1 - (↑q⁻¹ : R) * 1 = ((q : R) - (↑q⁻¹ : R)) * 1 := by
  ring

/-- **Why `lem:skein-mass-from-linking` is not a linear skein functional (`#10029` bridge)**:
    if $M : L \mapsto R$ factored $R$-linearly through the rank-$1$ skein module
    ($M(L) = P(L) \cdot M(U)$) and assigned $M(U) = 0$ to the volume-$0$ unknot $U$,
    then $M(L) = 0$ for every link $L$ — incompatible with $M(\mathcal{L}_{\mathrm{Hopf}}) \neq 0$
    or $M(4_1) \neq 0$. -/
theorem linear_skein_functional_zero_of_unknot_zero
    {Link : Type*} (M P : Link → R) (U : Link)
    (hlin : ∀ L : Link, M L = P L * M U)
    (hU : M U = 0) (L : Link) :
    M L = 0 := by
  rw [hlin L, hU, mul_zero]

end CommRingSkeinLinking

end QOU.MassTheory.SkeinMassLinkingCommRing
