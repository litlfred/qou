/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Electrical.Pushforward

/-!
# Topological Folding, Network Pleating, and Two-Stage Fold-Then-Rebound Mechanics

When a high-energy impact drives an electrical or braided network across a topological folding
threshold `ΔE_fold > 0`, two coupled phenomena govern the collision:

1. **Topological pleating stiffens the network (`pleating_increases_effective_conductance`):**
   Folding or pleating identifies vertices via a surjective quotient `π : V → W`, summing
   conductances between distinct fibres into `N.pleat π`. Over any `[CommRing R]`, every folded
   potential `ψ : W → R` pulls back to `ψ ∘ π : V → R` with identical Dirichlet pairing
   (`RNetwork.pleat_dirichlet_pullback_eq`) and identical quadratic edge-difference sum
   (`RNetwork.pleat_quadForm_pullback_eq`). Over any ordered field `[Field K] [LinearOrder K]
   [IsStrictOrderedRing K]`, surjective pleating preserves `Connected` and `Liouville`, reduces
   effective resistance `(N.pleat π).effRes (π a) (π b) ≤ N.effRes a b` (`Network.pleat_effRes_le`),
   and increases two-terminal effective conductance `N.effCond a b ≤ (N.pleat π).effCond (π a) (π b)`
   (`Network.pleating_increases_effective_conductance`).

2. **Two-stage fold-then-rebound energy split, hysteresis, and restitution staircase:**
   Over any ordered commutative ring `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
   an unfolded approach potential `U_approach` switching at a fold cusp to a folded branch
   `U_folded(s) = ΔE_fold + Φ_fold(s)` (`ΔE_fold > 0`, `Φ_fold ≥ 0`) exhibits:
   * `folding_threshold_dichotomy`: sub-threshold elastic reflection (`E_cm < ΔE_fold`) versus
     super-threshold topological folding (`ΔE_fold < E_cm`) leaving strictly positive residual
     rebound kinetic energy `0 < E_cm - ΔE_fold < E_cm` with exact conservation
     `(E_cm - ΔE_fold) + ΔE_fold = E_cm`;
   * `folding_restitution_sq_dichotomy`: unit squared restitution `e² = 1` below threshold and
     strictly attenuated `0 < e_fold² = 1 - ΔE_fold / E_cm < 1` above threshold (`0` square roots);
   * `fold_then_rebound_turnaround`: zero kinetic energy and positive outward restoring force at
     maximum folded compression `s_min`, followed by asymptotic kinetic recovery `E_cm - ΔE_fold`;
   * `hysteresis_work_eq_folding_energy`: net mechanical hysteresis work around the approach–fold–
     rebound cycle equals `ΔE_fold > 0`, matching the relaxation emission energy upon unfolding;
   * `multifold_restitution_staircase`: across cumulative thresholds `0 < E₁ < E₂ < ⋯ < E_m`,
     `e²(E_cm)` increases strictly with `E_cm` along each topological plateau and drops strictly
     at each newly opened fold threshold;
   * `peak_force_amplification_iff`: exact dynamic observables of rebound stiffening `S > 1`,
     including `1 / S` shorter squared snap-back duration, `e_fold² / S` penetration reduction, and
     peak turnaround force amplification `F_fold² > F_el² ↔ E_cm > (S / (S - 1)) * ΔE_fold`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

/-- Symmetric conductance network over an arbitrary commutative ring `R`. -/
structure RNetwork (V R : Type*) [CommRing R] where
  /-- Symmetric edge conductance between `x` and `y`. -/
  c : V → V → R
  /-- Symmetry `c x y = c y x`. -/
  symm : ∀ x y, c x y = c y x

/-- Graph Laplacian `(Δ φ)(x) = ∑_y c(x, y) (φ x - φ y)` over `[CommRing R]`. -/
def RNetwork.lap {V R : Type*} [Fintype V] [CommRing R]
    (N : RNetwork V R) (φ : V → R) (x : V) : R :=
  ∑ y : V, N.c x y * (φ x - φ y)

section RingPleating

variable {V W R : Type*} [Fintype V] [Fintype W] [DecidableEq W] [CommRing R]

private lemma sum_fiberwise_univ {M : Type*} [AddCommMonoid M] (π : V → W) (g : V → M) :
    (∑ u : W, ∑ x ∈ univ.filter (fun z => π z = u), g x) = ∑ x : V, g x := by
  simp only [Finset.sum_filter]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun x _ => ?_
  simp

/-- **Pleated (quotient) ring network.** Identifying vertices along `π : V → W` sums off-diagonal
conductances between fibres and zeros self-loops. -/
def RNetwork.pleat (N : RNetwork V R) (π : V → W) : RNetwork W R where
  c u v :=
    if u = v then 0
    else ∑ x ∈ univ.filter (fun z => π z = u),
         ∑ y ∈ univ.filter (fun z => π z = v), N.c x y
  symm u v := by
    by_cases huv : u = v
    · subst huv; simp
    · have hvu : v ≠ u := Ne.symm huv
      simp only [if_neg huv, if_neg hvu]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun x _ => ?_
      exact N.symm x y

/-- **Exact Dirichlet pullback identity under topological pleating (`[CommRing R]`).**
Every potential `ψ : W → R` on the pleated network pulls back to `ψ ∘ π : V → R` on the unfolded
network with identical Dirichlet pairing `⟨ψ, Δ_pleat ψ⟩ = ⟨ψ ∘ π, Δ (ψ ∘ π)⟩`. -/
theorem RNetwork.pleat_dirichlet_pullback_eq (N : RNetwork V R) (π : V → W) (ψ : W → R) :
    (∑ u : W, ψ u * (N.pleat π).lap ψ u) = ∑ x : V, ψ (π x) * N.lap (ψ ∘ π) x := by
  have lhs_eq : (∑ u : W, ψ u * (N.pleat π).lap ψ u) =
      ∑ u : W, ∑ v : W,
        (∑ x ∈ univ.filter (fun z => π z = u),
         ∑ y ∈ univ.filter (fun z => π z = v), N.c x y * (ψ u * (ψ u - ψ v))) := by
    refine Finset.sum_congr rfl fun u _ => ?_
    simp only [RNetwork.lap, Finset.mul_sum]
    refine Finset.sum_congr rfl fun v _ => ?_
    by_cases huv : u = v
    · subst huv
      simp [RNetwork.pleat]
    · simp only [RNetwork.pleat, if_neg huv]
      have hpull : (∑ x ∈ univ.filter (fun z => π z = u),
          ∑ y ∈ univ.filter (fun z => π z = v), N.c x y) * (ψ u * (ψ u - ψ v)) =
          ∑ x ∈ univ.filter (fun z => π z = u),
            ∑ y ∈ univ.filter (fun z => π z = v), N.c x y * (ψ u * (ψ u - ψ v)) := by
        rw [Finset.sum_mul]
        refine Finset.sum_congr rfl fun x _ => ?_
        rw [Finset.sum_mul]
      have hassoc : ψ u * ((∑ x ∈ univ.filter (fun z => π z = u),
          ∑ y ∈ univ.filter (fun z => π z = v), N.c x y) * (ψ u - ψ v)) =
          (∑ x ∈ univ.filter (fun z => π z = u),
          ∑ y ∈ univ.filter (fun z => π z = v), N.c x y) * (ψ u * (ψ u - ψ v)) := by
        ring
      rw [hassoc, hpull]
  rw [lhs_eq]
  have step1 : (∑ u : W, ∑ v : W,
        ∑ x ∈ univ.filter (fun z => π z = u),
        ∑ y ∈ univ.filter (fun z => π z = v), N.c x y * (ψ u * (ψ u - ψ v))) =
      ∑ u : W, ∑ x ∈ univ.filter (fun z => π z = u),
        ∑ v : W, ∑ y ∈ univ.filter (fun z => π z = v), N.c x y * (ψ (π x) * (ψ (π x) - ψ (π y))) := by
    refine Finset.sum_congr rfl fun u _ => ?_
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun x hx => ?_
    have hxu : π x = u := (Finset.mem_filter.1 hx).2
    refine Finset.sum_congr rfl fun v _ => Finset.sum_congr rfl fun y hy => ?_
    have hyv : π y = v := (Finset.mem_filter.1 hy).2
    rw [hxu, hyv]
  rw [step1]
  have step2 : (∑ u : W, ∑ x ∈ univ.filter (fun z => π z = u),
        ∑ v : W, ∑ y ∈ univ.filter (fun z => π z = v), N.c x y * (ψ (π x) * (ψ (π x) - ψ (π y)))) =
      ∑ x : V, ∑ y : V, N.c x y * (ψ (π x) * (ψ (π x) - ψ (π y))) := by
    rw [sum_fiberwise_univ π]
    refine Finset.sum_congr rfl fun x _ => ?_
    exact sum_fiberwise_univ π (fun y => N.c x y * (ψ (π x) * (ψ (π x) - ψ (π y))))
  rw [step2]
  refine Finset.sum_congr rfl fun x _ => ?_
  simp only [RNetwork.lap, Function.comp_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun y _ => ?_
  ring

/-- **Exact quadratic edge-difference pullback identity under pleating (`[CommRing R]`).** -/
theorem RNetwork.pleat_quadForm_pullback_eq (N : RNetwork V R) (π : V → W) (ψ : W → R) :
    (∑ u : W, ∑ v : W, (N.pleat π).c u v * (ψ u - ψ v) ^ 2) =
      ∑ x : V, ∑ y : V, N.c x y * (ψ (π x) - ψ (π y)) ^ 2 := by
  have lhs_eq : (∑ u : W, ∑ v : W, (N.pleat π).c u v * (ψ u - ψ v) ^ 2) =
      ∑ u : W, ∑ v : W,
        ∑ x ∈ univ.filter (fun z => π z = u),
        ∑ y ∈ univ.filter (fun z => π z = v), N.c x y * (ψ u - ψ v) ^ 2 := by
    refine Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun v _ => ?_
    by_cases huv : u = v
    · subst huv
      simp [RNetwork.pleat]
    · simp only [RNetwork.pleat, if_neg huv, Finset.sum_mul]
  rw [lhs_eq]
  have step1 : (∑ u : W, ∑ v : W,
        ∑ x ∈ univ.filter (fun z => π z = u),
        ∑ y ∈ univ.filter (fun z => π z = v), N.c x y * (ψ u - ψ v) ^ 2) =
      ∑ u : W, ∑ x ∈ univ.filter (fun z => π z = u),
        ∑ v : W, ∑ y ∈ univ.filter (fun z => π z = v), N.c x y * (ψ (π x) - ψ (π y)) ^ 2 := by
    refine Finset.sum_congr rfl fun u _ => ?_
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun x hx => ?_
    have hxu : π x = u := (Finset.mem_filter.1 hx).2
    refine Finset.sum_congr rfl fun v _ => Finset.sum_congr rfl fun y hy => ?_
    have hyv : π y = v := (Finset.mem_filter.1 hy).2
    rw [hxu, hyv]
  rw [step1, sum_fiberwise_univ π]
  refine Finset.sum_congr rfl fun x _ => ?_
  exact sum_fiberwise_univ π (fun y => N.c x y * (ψ (π x) - ψ (π y)) ^ 2)

end RingPleating

section OrderedFieldPleating

variable {V W : Type*} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W]
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Pleated (quotient) resistor network.** Identifying vertices via `π : V → W` sums conductances
between distinct fibres and zeros diagonal entries. -/
def Network.pleat (N : Network V K) (π : V → W) : Network W K where
  c u v :=
    if u = v then 0
    else ∑ x ∈ univ.filter (fun z => π z = u),
         ∑ y ∈ univ.filter (fun z => π z = v), N.c x y
  symm u v := by
    by_cases huv : u = v
    · subst huv; simp
    · have hvu : v ≠ u := Ne.symm huv
      simp only [if_neg huv, if_neg hvu]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun x _ => ?_
      exact N.symm x y
  nonneg u v := by
    by_cases huv : u = v
    · subst huv; simp
    · simp only [if_neg huv]
      exact Finset.sum_nonneg fun x _ => Finset.sum_nonneg fun y _ => N.nonneg x y

/-- Underlying ring network associated to an ordered-field `Network`. -/
def Network.toRNetwork (N : Network V K) : RNetwork V K where
  c := N.c
  symm := N.symm

/-- **Dirichlet pullback identity for `Network.pleat`.** -/
theorem Network.pleat_dirichlet_pullback_eq (N : Network V K) (π : V → W) (ψ : W → K) :
    (∑ u : W, ψ u * (N.pleat π).lap ψ u) = ∑ x : V, ψ (π x) * N.lap (ψ ∘ π) x := by
  change (∑ u : W, ψ u * (N.toRNetwork.pleat π).lap ψ u) =
    ∑ x : V, ψ (π x) * N.toRNetwork.lap (ψ ∘ π) x
  exact RNetwork.pleat_dirichlet_pullback_eq N.toRNetwork π ψ

/-- An edge of positive conductance between distinct fibres descends to an edge in `N.pleat π`. -/
theorem Network.pleat_adj_of_adj (N : Network V K) {π : V → W} {x y : V}
    (hxy : N.Adj x y) (hne : π x ≠ π y) : (N.pleat π).Adj (π x) (π y) := by
  unfold Network.Adj at hxy ⊢
  simp only [Network.pleat, if_neg hne]
  have hx : x ∈ univ.filter (fun z => π z = π x) := Finset.mem_filter.2 ⟨mem_univ x, rfl⟩
  have hy : y ∈ univ.filter (fun z => π z = π y) := Finset.mem_filter.2 ⟨mem_univ y, rfl⟩
  have h1 : N.c x y ≤ ∑ y' ∈ univ.filter (fun z => π z = π y), N.c x y' :=
    Finset.single_le_sum (fun y' _ => N.nonneg x y') hy
  have h2 : (∑ y' ∈ univ.filter (fun z => π z = π y), N.c x y') ≤
      ∑ x' ∈ univ.filter (fun z => π z = π x),
      ∑ y' ∈ univ.filter (fun z => π z = π y), N.c x' y' :=
    Finset.single_le_sum
      (fun x' _ => Finset.sum_nonneg fun y' _ => N.nonneg x' y') hx
  exact lt_of_lt_of_le hxy (le_trans h1 h2)

/-- **Surjective topological pleating preserves connectivity.** -/
theorem Network.pleat_connected (N : Network V K) {π : V → W}
    (hN : N.Connected) (hπ : Function.Surjective π) : (N.pleat π).Connected := by
  intro u v
  obtain ⟨x, rfl⟩ := hπ u
  obtain ⟨y, rfl⟩ := hπ v
  induction hN x y with
  | refl => exact Relation.ReflTransGen.refl
  | @tail b c _ hbc ih =>
    by_cases hne : π b = π c
    · rwa [← hne]
    · exact ih.tail (N.pleat_adj_of_adj hbc hne)

/-- **Surjective topological pleating preserves the Liouville property.**
Harmonic potentials on `N.pleat π` have zero Dirichlet energy, so their pullback `ψ ∘ π` has zero
Dirichlet energy on `N`, hence zero Laplacian on `N`, hence is constant on `V` and therefore on `W`. -/
theorem Network.pleat_liouville (N : Network V K) {π : V → W}
    (hL : N.Liouville) (hπ : Function.Surjective π) : (N.pleat π).Liouville := by
  intro ψ hψ u v
  obtain ⟨x, rfl⟩ := hπ u
  obtain ⟨y, rfl⟩ := hπ v
  have hE_pleat : ∑ w : W, ψ w * (N.pleat π).lap ψ w = 0 := by simp [hψ]
  have hE_orig : ∑ z : V, (ψ ∘ π) z * N.lap (ψ ∘ π) z = 0 := by
    simpa [Function.comp_apply] using (N.pleat_dirichlet_pullback_eq π ψ).symm.trans hE_pleat
  have hlap_orig : N.lap (ψ ∘ π) = 0 := N.lap_eq_zero_of_energy_zero (ψ ∘ π) hE_orig
  exact hL (ψ ∘ π) hlap_orig x y

/-- **Pleating decreases effective resistance (`R_eff(G_fold; π a, π b) ≤ R_eff(G; a, b)`).** -/
theorem Network.pleat_effRes_le [Nonempty V] (N : Network V K) {π : V → W}
    (hL : N.Liouville) (hπ : Function.Surjective π) (a b : V) :
    (N.pleat π).effRes (π a) (π b) ≤ N.effRes a b := by
  refine Network.effRes_map_le N (N.pleat π) π (fun u v huv => ?_) hL
    (N.pleat_liouville hL hπ) a b
  change (∑ x ∈ univ.filter (fun z => π z = u), ∑ y ∈ univ.filter (fun z => π z = v), N.c x y) ≤
    (N.pleat π).c u v
  exact le_of_eq (if_neg huv).symm

/-- **Two-terminal effective conductance `C_eff(a, b) = R_eff(a, b)⁻¹`.** -/
noncomputable def Network.effCond (N : Network V K) (a b : V) : K :=
  (N.effRes a b)⁻¹

/-- Effective conductance between distinct vertices of a Liouville network is strictly positive. -/
theorem Network.effCond_pos [Nonempty V] (N : Network V K) (hL : N.Liouville)
    {a b : V} (hab : a ≠ b) : 0 < N.effCond a b :=
  inv_pos.2 (N.effRes_pos hL hab)

/-- **Topological pleating increases effective conductance
(`C_eff(G; a, b) ≤ C_eff(G_fold; π a, π b)`).**
Shorting or folding internal contact vertices restricts the Dirichlet variational subspace while
summing parallel conductances across fibres, stiffening the two-terminal response. -/
theorem Network.pleating_increases_effective_conductance [Nonempty V] (N : Network V K)
    {π : V → W} (hL : N.Liouville) (hπ : Function.Surjective π) {a b : V}
    (hπab : π a ≠ π b) :
    N.effCond a b ≤ (N.pleat π).effCond (π a) (π b) := by
  haveI : Nonempty W := ‹Nonempty V›.map π
  have hL' : (N.pleat π).Liouville := N.pleat_liouville hL hπ
  have hpos : 0 < (N.pleat π).effRes (π a) (π b) := (N.pleat π).effRes_pos hL' hπab
  have hle : (N.pleat π).effRes (π a) (π b) ≤ N.effRes a b := N.pleat_effRes_le hL hπ a b
  exact inv_anti₀ hpos hle

/-- **Strict effective-conductance jump whenever pleating strictly lowers effective resistance.** -/
theorem Network.pleat_effCond_lt_of_effRes_lt [Nonempty V] (N : Network V K)
    {π : V → W} (hL : N.Liouville) (hπ : Function.Surjective π) {a b : V}
    (hπab : π a ≠ π b) (hlt : (N.pleat π).effRes (π a) (π b) < N.effRes a b) :
    N.effCond a b < (N.pleat π).effCond (π a) (π b) := by
  haveI : Nonempty W := ‹Nonempty V›.map π
  have hL' : (N.pleat π).Liouville := N.pleat_liouville hL hπ
  have hpos : 0 < (N.pleat π).effRes (π a) (π b) := (N.pleat π).effRes_pos hL' hπab
  exact inv_strictAnti₀ hpos hlt

end OrderedFieldPleating

/-! ## §1b. Division-Free Covariant Star–Mesh and Parallel Frustration Identities -/

section CovariantStarMeshAndParallel

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- **Division-free covariant 2-channel parallel completion of squares (`[CommRing R]`).**
For any `R`-bilinear pairing `B : M →ₗ[R] M →ₗ[R] R` (including scalar products, real dot
products, and real parts of Hermitian/Frobenius pairings), merging two parallel channels of
conductances `α, β` carrying transported endpoint vectors `y₁, y₂` separates into the merged
harmonic residual plus the channel-frustration defect `α * β * B (y₁ - y₂) (y₁ - y₂)`. -/
theorem parallel_two_channel_completion_of_squares (B : M →ₗ[R] M →ₗ[R] R)
    (α β : R) (x y₁ y₂ : M) :
    (α + β) * (α * B (x - y₁) (x - y₁) + β * B (x - y₂) (x - y₂)) =
      B ((α + β) • x - (α • y₁ + β • y₂)) ((α + β) • x - (α • y₁ + β • y₂)) +
        α * β * B (y₁ - y₂) (y₁ - y₂) := by
  simp only [map_sub, map_add, map_smul, LinearMap.sub_apply, LinearMap.add_apply,
    LinearMap.smul_apply, smul_eq_mul]
  ring

/-- **Division-free 3-spoke Lagrange / Kennelly star elimination identity (`[CommRing R]`).**
For apex conductances `c₁, c₂, c₃` (`d₀ = c₁ + c₂ + c₃`) and spoke-transported base states
`z₁, z₂, z₃`, multiplying the 3-spoke Dirichlet sum by `d₀` separates the Kron harmonic-apex
equation `d₀ • ψ₀ = c₁ • z₁ + c₂ • z₂ + c₃ • z₃` from the induced `Δ`-triangle sum
`∑_{i < j} cᵢ * cⱼ * B (zᵢ - zⱼ) (zᵢ - zⱼ)`. -/
theorem star_three_spoke_lagrange_identity (B : M →ₗ[R] M →ₗ[R] R)
    (c₁ c₂ c₃ : R) (ψ₀ z₁ z₂ z₃ : M) :
    let d₀ := c₁ + c₂ + c₃
    d₀ * (c₁ * B (ψ₀ - z₁) (ψ₀ - z₁) + c₂ * B (ψ₀ - z₂) (ψ₀ - z₂) +
          c₃ * B (ψ₀ - z₃) (ψ₀ - z₃)) =
      B (d₀ • ψ₀ - (c₁ • z₁ + c₂ • z₂ + c₃ • z₃))
        (d₀ • ψ₀ - (c₁ • z₁ + c₂ • z₂ + c₃ • z₃)) +
        (c₁ * c₂ * B (z₁ - z₂) (z₁ - z₂) +
         c₁ * c₃ * B (z₁ - z₃) (z₁ - z₃) +
         c₂ * c₃ * B (z₂ - z₃) (z₂ - z₃)) := by
  dsimp only
  simp only [map_sub, map_add, map_smul, LinearMap.sub_apply, LinearMap.add_apply,
    LinearMap.smul_apply, smul_eq_mul]
  ring

/-- **Two-term Cauchy–Schwarz / parallelogram upper bound (`B (u + v) (u + v) ≤ 2 (B u u + B v v)`).** -/
theorem psd_two_term_sum_sq_le {R₁ M₁ : Type*}
    [CommRing R₁] [LinearOrder R₁] [IsStrictOrderedRing R₁]
    [AddCommGroup M₁] [Module R₁ M₁]
    (B : M₁ →ₗ[R₁] M₁ →ₗ[R₁] R₁)
    (hsymm : ∀ u v, B u v = B v u)
    (hpsd : ∀ u, 0 ≤ B u u) (u v : M₁) :
    2 * (B u u + B v v) - B (u + v) (u + v) = B (u - v) (u - v) ∧
    B (u + v) (u + v) ≤ 2 * (B u u + B v v) := by
  have hid : 2 * (B u u + B v v) - B (u + v) (u + v) = B (u - v) (u - v) := by
    simp only [map_sub, map_add, LinearMap.sub_apply, LinearMap.add_apply, hsymm v u]
    ring
  exact ⟨hid, by linarith [hpsd (u - v)]⟩

/-- **Three-term Cauchy–Schwarz / Lagrange upper bound
(`B (u + v + w) (u + v + w) ≤ 3 (B u u + B v v + B w w)`).** -/
theorem psd_three_term_sum_sq_le {R₁ M₁ : Type*}
    [CommRing R₁] [LinearOrder R₁] [IsStrictOrderedRing R₁]
    [AddCommGroup M₁] [Module R₁ M₁]
    (B : M₁ →ₗ[R₁] M₁ →ₗ[R₁] R₁)
    (hsymm : ∀ u v, B u v = B v u)
    (hpsd : ∀ u, 0 ≤ B u u) (u v w : M₁) :
    3 * (B u u + B v v + B w w) - B (u + v + w) (u + v + w) =
      B (u - v) (u - v) + B (u - w) (u - w) + B (v - w) (v - w) ∧
    B (u + v + w) (u + v + w) ≤ 3 * (B u u + B v v + B w w) := by
  have hid : 3 * (B u u + B v v + B w w) - B (u + v + w) (u + v + w) =
      B (u - v) (u - v) + B (u - w) (u - w) + B (v - w) (v - w) := by
    simp only [map_sub, map_add, LinearMap.sub_apply, LinearMap.add_apply,
      hsymm v u, hsymm w u, hsymm w v]
    ring
  exact ⟨hid, by linarith [hpsd (u - v), hpsd (u - w), hpsd (v - w)]⟩

end CovariantStarMeshAndParallel

/-! ## §2. Two-Stage Fold-Then-Rebound Energy Split, Turnaround, Hysteresis, and Staircase -/

section FoldThenReboundRing

variable {S R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Two-branch folding potential over an ordered commutative ring (`0` square roots).**
* `U_approach s`: unfolded elastic potential along approach;
* `ΔE_fold > 0`: positive topological energy stored when the fold forms;
* `Φ_fold s ≥ 0`: post-fold repulsive elastic potential along the folded branch. -/
structure TwoBranchFoldPotential (S R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Unfolded potential along the incoming approach branch. -/
  U_approach : S → R
  /-- Topological energy locked into the newly formed fold (`ΔE_fold > 0`). -/
  ΔE_fold : R
  /-- Elastic wall potential along the folded rebound branch (`Φ_fold ≥ 0`). -/
  Φ_fold : S → R
  /-- Folding stores strictly positive topological energy. -/
  hΔE_pos : 0 < ΔE_fold
  /-- Post-fold elastic wall potential is nonnegative. -/
  hΦ_nonneg : ∀ s, 0 ≤ Φ_fold s

/-- Total potential `U_fold(s) = ΔE_fold + Φ_fold(s)` along the folded branch. -/
def TwoBranchFoldPotential.U_folded (M : TwoBranchFoldPotential S R) (s : S) : R :=
  M.ΔE_fold + M.Φ_fold s

/-- Instantaneous kinetic energy `E_cm - U_fold(s)` on the folded branch. -/
def TwoBranchFoldPotential.foldedKineticAt (M : TwoBranchFoldPotential S R) (E_cm : R) (s : S) : R :=
  E_cm - M.U_folded s

/-- Residual asymptotic rebound kinetic energy `E_rebound = E_cm - ΔE_fold` above threshold. -/
def reboundKinetic (ΔE_fold E_cm : R) : R :=
  E_cm - ΔE_fold

/-- Two-regime asymptotic outgoing kinetic energy: elastic `E_cm` below `ΔE_fold`, and
`E_cm - ΔE_fold` once `E_cm ≥ ΔE_fold`. -/
def postImpactKinetic (ΔE_fold E_cm : R) : R :=
  if E_cm < ΔE_fold then E_cm else E_cm - ΔE_fold

/-- **Folding threshold dichotomy (`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`).**
1. Below threshold (`E_cm < ΔE_fold`), the folded branch is energetically closed everywhere
   (`foldedKineticAt E_cm s < 0`) and outgoing kinetic energy equals `E_cm`.
2. At threshold (`E_cm = ΔE_fold`), residual rebound kinetic energy vanishes (`reboundKinetic = 0`).
3. Above threshold (`ΔE_fold < E_cm`), topological folding absorbs `ΔE_fold > 0` and leaves strictly
   positive rebound kinetic energy `0 < E_rebound < E_cm` with `(E_cm - ΔE_fold) + ΔE_fold = E_cm`. -/
theorem folding_threshold_dichotomy (M : TwoBranchFoldPotential S R) (E_cm : R) :
    (E_cm < M.ΔE_fold →
      postImpactKinetic M.ΔE_fold E_cm = E_cm ∧ ∀ s : S, M.foldedKineticAt E_cm s < 0) ∧
    (E_cm = M.ΔE_fold →
      postImpactKinetic M.ΔE_fold E_cm = 0 ∧ reboundKinetic M.ΔE_fold E_cm = 0) ∧
    (M.ΔE_fold < E_cm →
      postImpactKinetic M.ΔE_fold E_cm = reboundKinetic M.ΔE_fold E_cm ∧
      0 < reboundKinetic M.ΔE_fold E_cm ∧
      reboundKinetic M.ΔE_fold E_cm < E_cm ∧
      reboundKinetic M.ΔE_fold E_cm + M.ΔE_fold = E_cm) := by
  refine ⟨?_, ?_, ?_⟩
  · intro hlt
    refine ⟨if_pos hlt, fun s => ?_⟩
    unfold TwoBranchFoldPotential.foldedKineticAt TwoBranchFoldPotential.U_folded
    have hΦ := M.hΦ_nonneg s
    have hΔ := M.hΔE_pos
    linarith
  · intro heq
    subst heq
    simp [postImpactKinetic, reboundKinetic]
  · intro hgt
    have hnotlt : ¬ E_cm < M.ΔE_fold := not_lt.2 (le_of_lt hgt)
    have hΔ := M.hΔE_pos
    refine ⟨if_neg hnotlt, ?_, ?_, ?_⟩
    · unfold reboundKinetic; linarith
    · unfold reboundKinetic; linarith
    · unfold reboundKinetic; ring

/-- **Fold-then-rebound turnaround theorem (`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`).**
When `ΔE_fold < E_cm`, compression on the folded branch reaches turnaround `s_min` where
`Φ_fold(s_min) = E_cm - ΔE_fold > 0` and instantaneous kinetic energy vanishes; a negative potential
gradient `Φ'_fold(s_min) < 0` gives strictly positive outward restoring force `-Φ'_fold(s_min) > 0`,
and relaxation along the folded branch to `Φ_fold(s_inf) = 0` returns kinetic energy
`E_rebound = E_cm - ΔE_fold > 0`. -/
theorem fold_then_rebound_turnaround (M : TwoBranchFoldPotential S R)
    {E_cm : R} (hE : M.ΔE_fold < E_cm)
    {s_min s_inf : S}
    (hturn : M.Φ_fold s_min = E_cm - M.ΔE_fold)
    (hinf : M.Φ_fold s_inf = 0)
    {Φ_prime_smin : R} (hslope : Φ_prime_smin < 0) :
    0 < M.Φ_fold s_min ∧
    M.U_folded s_min = E_cm ∧
    M.foldedKineticAt E_cm s_min = 0 ∧
    0 < -Φ_prime_smin ∧
    M.foldedKineticAt E_cm s_inf = reboundKinetic M.ΔE_fold E_cm ∧
    0 < M.foldedKineticAt E_cm s_inf ∧
    M.foldedKineticAt E_cm s_inf + M.ΔE_fold = E_cm := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · linarith
  · unfold TwoBranchFoldPotential.U_folded
    linarith
  · unfold TwoBranchFoldPotential.foldedKineticAt TwoBranchFoldPotential.U_folded
    linarith
  · linarith
  · unfold TwoBranchFoldPotential.foldedKineticAt TwoBranchFoldPotential.U_folded reboundKinetic
    rw [hinf]
    ring
  · unfold TwoBranchFoldPotential.foldedKineticAt TwoBranchFoldPotential.U_folded
    rw [hinf]
    linarith
  · unfold TwoBranchFoldPotential.foldedKineticAt TwoBranchFoldPotential.U_folded
    rw [hinf]
    ring

/-- **Hysteresis loop work equals stored folding energy (`W_in - W_out = ΔE_fold > 0`).**
Along an approach from `s_inf` (`U_approach(s_inf) = 0`), continuous branch switching at `s_fold`
(`U_approach(s_fold) = U_folded(s_fold)`), compression to `s_min`, and outward rebound on `U_folded`
back to `s_inf` (`Φ_fold(s_inf) = 0`), the difference between inward compression work `W_in` and
outward rebound work `W_out` equals `ΔE_fold > 0`, which is subsequently released (`E_emit = ΔE_fold`)
if the fold relaxes back to `U_approach(s_inf)`. -/
theorem hysteresis_work_eq_folding_energy (M : TwoBranchFoldPotential S R)
    {s_inf s_fold s_min : S}
    (happ_inf : M.U_approach s_inf = 0)
    (hswitch : M.U_approach s_fold = M.U_folded s_fold)
    (hfold_inf : M.Φ_fold s_inf = 0) :
    let W_in := (M.U_approach s_fold - M.U_approach s_inf) +
                (M.U_folded s_min - M.U_folded s_fold)
    let W_out := M.U_folded s_min - M.U_folded s_inf
    let E_emit := M.U_folded s_inf - M.U_approach s_inf
    W_in - W_out = M.ΔE_fold ∧
    0 < W_in - W_out ∧
    E_emit = M.ΔE_fold ∧
    W_out + E_emit = W_in := by
  dsimp only
  have hU_inf : M.U_folded s_inf = M.ΔE_fold := by
    unfold TwoBranchFoldPotential.U_folded
    rw [hfold_inf, add_zero]
  have hdiff : ((M.U_approach s_fold - M.U_approach s_inf) +
      (M.U_folded s_min - M.U_folded s_fold)) -
      (M.U_folded s_min - M.U_folded s_inf) = M.ΔE_fold := by
    rw [hswitch, happ_inf, hU_inf]
    ring
  refine ⟨hdiff, ?_, ?_, ?_⟩
  · rw [hdiff]
    exact M.hΔE_pos
  · rw [hU_inf, happ_inf, sub_zero]
  · rw [hswitch, happ_inf, hU_inf]
    ring

end FoldThenReboundRing

section RestitutionStaircase

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Squared coefficient of restitution `e_fold²` (`0` square roots).**
Equals `1` below the folding threshold `ΔE_fold` and `1 - ΔE_fold / E_cm` above threshold. -/
def foldRestitutionSq (ΔE_fold E_cm : K) : K :=
  if E_cm < ΔE_fold then 1 else 1 - ΔE_fold / E_cm

/-- **Squared restitution dichotomy (`0` square roots, `[Field K]`).**
Below threshold `e_fold² = 1`; strictly above threshold `0 < e_fold² = (E_cm - ΔE_fold)/E_cm < 1`. -/
theorem folding_restitution_sq_dichotomy {ΔE_fold E_cm : K} (hΔ : 0 < ΔE_fold) :
    (E_cm < ΔE_fold → foldRestitutionSq ΔE_fold E_cm = 1) ∧
    (E_cm = ΔE_fold → foldRestitutionSq ΔE_fold E_cm = 0) ∧
    (ΔE_fold < E_cm →
      foldRestitutionSq ΔE_fold E_cm = (E_cm - ΔE_fold) / E_cm ∧
      0 < foldRestitutionSq ΔE_fold E_cm ∧
      foldRestitutionSq ΔE_fold E_cm < 1) := by
  refine ⟨fun hlt => if_pos hlt, ?_, ?_⟩
  · intro heq
    subst heq
    simp [foldRestitutionSq, div_self (ne_of_gt hΔ)]
  · intro hgt
    have hE_pos : 0 < E_cm := lt_trans hΔ hgt
    have hE_ne : E_cm ≠ 0 := ne_of_gt hE_pos
    have hnotlt : ¬ E_cm < ΔE_fold := not_lt.2 (le_of_lt hgt)
    have hform : foldRestitutionSq ΔE_fold E_cm = (E_cm - ΔE_fold) / E_cm := by
      rw [foldRestitutionSq, if_neg hnotlt, sub_div, div_self hE_ne]
    refine ⟨hform, ?_, ?_⟩
    · rw [hform]
      exact div_pos (sub_pos.2 hgt) hE_pos
    · rw [foldRestitutionSq, if_neg hnotlt]
      have hdiv_pos : 0 < ΔE_fold / E_cm := div_pos hΔ hE_pos
      linarith

/-- **Multi-fold sawtooth restitution staircase (`[Field K] [LinearOrder K] [IsStrictOrderedRing K]`).**
Given strictly increasing positive cumulative folding thresholds `0 < E_thresh 0 < ⋯ < E_thresh (m-1)`:
1. Crossing from plateau `i` to a higher fold `j` (`i < j`, `E_thresh j < E_cm`) strictly decreases
   `1 - E_thresh j / E_cm < 1 - E_thresh i / E_cm` by `(E_thresh j - E_thresh i) / E_cm > 0`;
2. Increasing impact energy `E_cm₁ < E_cm₂` within a fixed active fold `E_thresh i` strictly increases
   `1 - E_thresh i / E_cm₁ < 1 - E_thresh i / E_cm₂`. -/
theorem multifold_restitution_staircase {m : ℕ} (E_thresh : Fin m → K)
    (hpos : ∀ i, 0 < E_thresh i) (hmono : StrictMono E_thresh) :
    (∀ {i j : Fin m} {E_cm : K}, i < j → E_thresh j < E_cm →
      0 < 1 - E_thresh j / E_cm ∧
      1 - E_thresh j / E_cm < 1 - E_thresh i / E_cm ∧
      1 - E_thresh i / E_cm < 1 ∧
      (1 - E_thresh i / E_cm) - (1 - E_thresh j / E_cm) =
        (E_thresh j - E_thresh i) / E_cm) ∧
    (∀ (i : Fin m) {E_cm₁ E_cm₂ : K}, E_thresh i < E_cm₁ → E_cm₁ < E_cm₂ →
      1 - E_thresh i / E_cm₁ < 1 - E_thresh i / E_cm₂) := by
  refine ⟨?_, ?_⟩
  · intro i j E_cm hij hE
    have hij_val : E_thresh i < E_thresh j := hmono hij
    have hEj_pos : 0 < E_thresh j := hpos j
    have hEi_pos : 0 < E_thresh i := hpos i
    have hE_pos : 0 < E_cm := lt_trans hEj_pos hE
    have hdiv_lt : E_thresh i / E_cm < E_thresh j / E_cm :=
      div_lt_div_of_pos_right hij_val hE_pos
    have hdiv_j_lt_one : E_thresh j / E_cm < 1 := (div_lt_one hE_pos).2 hE
    have hdiv_i_pos : 0 < E_thresh i / E_cm := div_pos hEi_pos hE_pos
    refine ⟨by linarith, by linarith, by linarith, ?_⟩
    ring
  · intro i E_cm₁ E_cm₂ hE₁ hE₁₂
    have hEi_pos : 0 < E_thresh i := hpos i
    have hE₁_pos : 0 < E_cm₁ := lt_trans hEi_pos hE₁
    have hdiv_gt : E_thresh i / E_cm₂ < E_thresh i / E_cm₁ :=
      div_lt_div_of_pos_left hEi_pos hE₁_pos hE₁₂
    linarith

/-- **Exact dynamic observables of rebound stiffening `S = k_fold / k_unfold > 1` (`0` square roots).**
For unfolded wall stiffness `0 < k_unfold`, stiffening factor `1 < S`, folding threshold
`0 < ΔE_fold`, and super-threshold impact energy `ΔE_fold < E_cm`:
1. **Faster decompression snap-back duration:** `0 < 1 / S ∧ 1 / S < 1` (`τ_rebound² / τ_approach² = 1/S`);
2. **Reduced penetration depth vs elastic encounter:**
   `(2 (E_cm - ΔE_fold) / (S k_unfold)) / (2 E_cm / k_unfold) = foldRestitutionSq ΔE_fold E_cm / S < 1 / S`;
3. **Peak turnaround force amplification crossover (`peak_force_amplification_iff`):**
   `1 < (2 (S k_unfold) (E_cm - ΔE_fold)) / (2 k_unfold E_cm) ↔ (S / (S - 1)) * ΔE_fold < E_cm`
   (`E_cm > 3 ΔE_fold` head-on for `S = 3/2`, and `E_cm > 4 ΔE_fold` single-wing for `S = 4/3`). -/
theorem peak_force_amplification_iff {k_unfold S ΔE_fold E_cm : K}
    (hk : 0 < k_unfold) (hS : 1 < S) (hΔ : 0 < ΔE_fold) (hE : ΔE_fold < E_cm) :
    let x_el_sq := 2 * E_cm / k_unfold
    let x_fold_sq := 2 * (E_cm - ΔE_fold) / (S * k_unfold)
    let F_el_sq := 2 * k_unfold * E_cm
    let F_fold_sq := 2 * (S * k_unfold) * (E_cm - ΔE_fold)
    (0 < 1 / S ∧ 1 / S < 1) ∧
    (x_fold_sq / x_el_sq = foldRestitutionSq ΔE_fold E_cm / S ∧
     0 < x_fold_sq / x_el_sq ∧
     x_fold_sq / x_el_sq < 1 / S) ∧
    (F_fold_sq / F_el_sq = S * (1 - ΔE_fold / E_cm) ∧
     (1 < F_fold_sq / F_el_sq ↔ (S / (S - 1)) * ΔE_fold < E_cm)) := by
  dsimp only
  have hS_pos : 0 < S := lt_trans zero_lt_one hS
  have hS_sub_pos : 0 < S - 1 := sub_pos.2 hS
  have hE_pos : 0 < E_cm := lt_trans hΔ hE
  have hk_ne : k_unfold ≠ 0 := ne_of_gt hk
  have hS_ne : S ≠ 0 := ne_of_gt hS_pos
  have hE_ne : E_cm ≠ 0 := ne_of_gt hE_pos
  have hrest := (folding_restitution_sq_dichotomy hΔ).2.2 hE
  have hx_ratio : (2 * (E_cm - ΔE_fold) / (S * k_unfold)) / (2 * E_cm / k_unfold) =
      foldRestitutionSq ΔE_fold E_cm / S := by
    rw [hrest.1]
    field_simp [hk_ne, hS_ne, hE_ne]
  have hF_ratio : (2 * (S * k_unfold) * (E_cm - ΔE_fold)) / (2 * k_unfold * E_cm) =
      S * (1 - ΔE_fold / E_cm) := by
    field_simp [hk_ne, hE_ne]
  refine ⟨⟨div_pos one_pos hS_pos, (div_lt_one hS_pos).2 hS⟩,
    ⟨hx_ratio, ?_, ?_⟩, ⟨hF_ratio, ?_⟩⟩
  · rw [hx_ratio]
    exact div_pos hrest.2.1 hS_pos
  · rw [hx_ratio]
    exact div_lt_div_of_pos_right hrest.2.2 hS_pos
  · rw [hF_ratio]
    constructor
    · intro h1
      have hmul : E_cm < S * (1 - ΔE_fold / E_cm) * E_cm := by
        have := mul_lt_mul_of_pos_right h1 hE_pos
        simpa using this
      have hexp : S * (1 - ΔE_fold / E_cm) * E_cm = S * E_cm - S * ΔE_fold := by
        try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
        · linear_combination (-ΔE_fold*S) * (mul_inv_cancel₀ hE_ne)
      rw [hexp] at hmul
      have hlin : S * ΔE_fold < (S - 1) * E_cm := by linarith
      rw [div_mul_eq_mul_div, div_lt_iff₀ hS_sub_pos]
      linarith
    · intro hcrit
      rw [div_mul_eq_mul_div, div_lt_iff₀ hS_sub_pos] at hcrit
      have hmul : 1 * E_cm < S * (1 - ΔE_fold / E_cm) * E_cm := by
        have hexp : S * (1 - ΔE_fold / E_cm) * E_cm = S * E_cm - S * ΔE_fold := by
          try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
          · linear_combination (-ΔE_fold*S) * (mul_inv_cancel₀ hE_ne)
        rw [hexp]
        linarith
      exact (mul_lt_mul_iff_left₀ hE_pos).1 hmul

end RestitutionStaircase

end MathlibExt.Electrical
