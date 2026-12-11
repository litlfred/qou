import QOU.BraidsAndKnots.Hecke

/-!
# Pentagon UV-commutation — Hecke traced-volume operators and inter-level lift

For a triple `(i, j, k)` with `i < j < k` of braid-generator indices
at jet level `n`, define `u = V̂_i V̂_j` and `v = V̂_k`. On the
q-eigenblock `B_λ^trans` (transient summand of the Wedderburn block
where σ_i, σ_j, σ_k act with eigenvalue `q`), the operators satisfy
the quantum-torus relation:

  `u · v = q · v · u`

This is the commutation needed for pentagon ascension of order-3
contributions to jet level `n+1` per
`rem:mass-endomorphism-jet-tower`.

Substantive derivation: 4 steps in the narrative `.md`:
  1. Far-commutativity reduces triple commutator to adjacent pairs
     (`hatV_pair_commutes_of_farCommuting`).
  2. Descent reflection `τ̂_n(x) = 2 τ_desc(x) - x` from any idempotent
     `R`-linear descent projection `τ_desc` squares to the identity
     (`tau_hat_involutive`), splitting `A` into `+1` descended
     (`tau_hat_tau_desc`) and `-1` transient (`tau_hat_tau_trans`)
     eigenspaces; scalar level-`n` elements commute unconditionally
     over `[CommRing R]` (`descended_scalars_commute`).
  3. Braid relation σ_s σ_{s+1} σ_s = σ_{s+1} σ_s σ_{s+1} combined
     with Hecke σ_s² = (q - q⁻¹)σ_s + 1 yields pair-swap identity
     (`hatV_braid_quadratic_swap`).
  4. Descent splitting: residual `R_q = u v - q • (v u)` lies in the
     descended subspace `im τ_desc` (`τ_desc R_q = R_q`), so its transient
     projection `τ_trans R_q = R_q - τ_desc R_q` vanishes
     (`pentagon_uv_commutation_on_transient`). The inter-level relation
     `u * v = q • (v * u)` itself is the open conjecture; it is named, not
     asserted, as `PentagonInterLevelCommutation`.

## Non-nilpotent graded jet-tower model (`JetSeq R := ℕ → R`)

To certify non-vacuity at all jet levels (beyond nilpotent `2 × 2` matrices
where `V² = 0`), `jetScaleQ q` and `jetAscend R` in `Module.End R (ℕ → R)`
satisfy `jetScaleQ q * jetAscend R = q • (jetAscend R * jetScaleQ q)`
unconditionally over any `[CommRing R]`, with `(jetAscend R ^ k) ≠ 0` for
every `k : ℕ` (`jetAscend_pow_ne_zero`), commutative level-0 compression
`jetTauDesc R` (`jetTauDesc_mul_comm`), and an inhabited non-circular
`PentagonInterLevelDescent` witness (`jetPentagonDescent`).

## References

- [conj:pentagon-uv-commutation]
- [def:quantum-bloch-group]
- [conj:descended-level-zero]
-/

namespace QOU.QuantumBloch

universe u

open QOU.Hecke

/-- The Hecke traced-volume operator at generator index `i` is the
Markov-trace value of `σ_i` in the Wedderburn block `B_λ`. We model it
abstractly as the embedded generator `gen i ∈ A`; downstream theorems
restrict to specific blocks via the Wedderburn decomposition. -/
@[reducible]
def hatV
    {R : Type u} {n : ℕ} {q : R} {A : Type u}
    [CommRing R] [Inv R] [Ring A] [Algebra R A] [HA : HeckeAlgebra R n q A]
    (i : Generator n) : A :=
  HA.embed i

/-- **Step 1 (Far-commutativity reduction).**
    When generator `k` is far-commuting (`|idx - k| ≥ 2`) with both `i`
    and `j`, the pair product `u = V̂_i V̂_j` commutes with `v = V̂_k` in
    any Hecke algebra `H_n(q)`. Consequently any non-vanishing quantum-torus
    defect `u v - v u` is localized to triples with at least one adjacent
    pair. -/
-- Ref: [conj:pentagon-uv-commutation] Step 1
theorem hatV_pair_commutes_of_farCommuting
    {R : Type u} {n : ℕ} (q : R) {A : Type u}
    [CommRing R] [Inv R] [Ring A] [Algebra R A]
    [HA : HeckeAlgebra R n q A]
    (i j k : Generator n)
    (hik : Generator.farCommuting i k)
    (hjk : Generator.farCommuting j k) :
    (hatV (q := q) (A := A) i * hatV (q := q) (A := A) j) * hatV (q := q) (A := A) k =
      hatV (q := q) (A := A) k * (hatV (q := q) (A := A) i * hatV (q := q) (A := A) j) := by
  have h1 : hatV (q := q) (A := A) i * hatV (q := q) (A := A) k =
      hatV (q := q) (A := A) k * hatV (q := q) (A := A) i :=
    HA.farCommute i k hik
  have h2 : hatV (q := q) (A := A) j * hatV (q := q) (A := A) k =
      hatV (q := q) (A := A) k * hatV (q := q) (A := A) j :=
    HA.farCommute j k hjk
  calc
    (hatV (q := q) (A := A) i * hatV (q := q) (A := A) j) * hatV (q := q) (A := A) k
        = hatV (q := q) (A := A) i * (hatV (q := q) (A := A) j * hatV (q := q) (A := A) k) := by
          rw [mul_assoc]
    _ = hatV (q := q) (A := A) i * (hatV (q := q) (A := A) k * hatV (q := q) (A := A) j) := by
          rw [h2]
    _ = (hatV (q := q) (A := A) i * hatV (q := q) (A := A) k) * hatV (q := q) (A := A) j := by
          rw [← mul_assoc]
    _ = (hatV (q := q) (A := A) k * hatV (q := q) (A := A) i) * hatV (q := q) (A := A) j := by
          rw [h1]
    _ = hatV (q := q) (A := A) k * (hatV (q := q) (A := A) i * hatV (q := q) (A := A) j) := by
          rw [mul_assoc]

/-- **Step 2/3 (Level-internal scalar commutation).**
    At a single jet level, scalar traced volumes `u₀, v₀ ∈ R` embedded into
    any `R`-algebra `A` commute unconditionally without any `q`-factor. -/
-- Ref: [conj:pentagon-uv-commutation] Step 3; [lem:vhat-pair-commutation-trace]
theorem descended_scalars_commute
    {R : Type u} (A : Type u) [CommRing R] [Ring A] [Algebra R A]
    (u₀ v₀ : R) :
    algebraMap R A u₀ * algebraMap R A v₀ =
      algebraMap R A v₀ * algebraMap R A u₀ := by
  rw [← map_mul, mul_comm u₀ v₀, map_mul]

/-- **Step 3 (Braid + Hecke quadratic pair-swap identity).**
    For adjacent generators `(i, j)` in `H_n(q)`, multiplying the braid
    relation `σ_i σ_j σ_i = σ_j σ_i σ_j` on the left by `σ_i` and applying
    the Hecke quadratic relation `σ_i² = (q - q⁻¹) • σ_i + 1` expands
    `σ_i (σ_j σ_i σ_j)` as `(q - q⁻¹) • (σ_i σ_j σ_i) + σ_j σ_i`. -/
-- Ref: [conj:pentagon-uv-commutation] Step 3
theorem hatV_braid_quadratic_swap
    {R : Type u} {n : ℕ} (q : R) {A : Type u}
    [CommRing R] [Inv R] [Ring A] [Algebra R A]
    [HA : HeckeAlgebra R n q A]
    (i j : Generator n)
    (hadj : Generator.adjacent i j) :
    hatV (q := q) (A := A) i *
        (hatV (q := q) (A := A) j * hatV (q := q) (A := A) i * hatV (q := q) (A := A) j) =
      (q - q⁻¹) •
        (hatV (q := q) (A := A) i * hatV (q := q) (A := A) j * hatV (q := q) (A := A) i) +
        hatV (q := q) (A := A) j * hatV (q := q) (A := A) i := by
  have hbraid :
      hatV (q := q) (A := A) i * hatV (q := q) (A := A) j * hatV (q := q) (A := A) i =
        hatV (q := q) (A := A) j * hatV (q := q) (A := A) i * hatV (q := q) (A := A) j :=
    HA.braid i j hadj
  have hquad :
      hatV (q := q) (A := A) i * hatV (q := q) (A := A) i =
        (q - q⁻¹) • hatV (q := q) (A := A) i + 1 :=
    HA.quadratic i
  calc
    hatV (q := q) (A := A) i *
        (hatV (q := q) (A := A) j * hatV (q := q) (A := A) i * hatV (q := q) (A := A) j)
        = hatV (q := q) (A := A) i *
            (hatV (q := q) (A := A) i * hatV (q := q) (A := A) j * hatV (q := q) (A := A) i) := by
          rw [← hbraid]
    _ = (hatV (q := q) (A := A) i * hatV (q := q) (A := A) i) *
          (hatV (q := q) (A := A) j * hatV (q := q) (A := A) i) := by
          simp only [mul_assoc]
    _ = ((q - q⁻¹) • hatV (q := q) (A := A) i + 1) *
          (hatV (q := q) (A := A) j * hatV (q := q) (A := A) i) := by
          rw [hquad]
    _ = (q - q⁻¹) •
          (hatV (q := q) (A := A) i * hatV (q := q) (A := A) j * hatV (q := q) (A := A) i) +
          hatV (q := q) (A := A) j * hatV (q := q) (A := A) i := by
          rw [add_mul, one_mul, smul_mul_assoc, ← mul_assoc]

/-- **Step 2 & Step 4 (Inter-level descent/transient splitting structure).**
    At adjacent jet levels `n, n+1`, an `R`-linear idempotent descent
    projection `tau_desc : A →ₗ[R] A` decomposes every operator `x ∈ A` into
    its descended component `tau_desc x` and its transient component
    `tau_trans x := x - tau_desc x`, with associated reflection involution
    `tau_hat x := tau_desc x - tau_trans x`. When the quantum-torus residual
    `R_q := u * v - q • (v * u)` lies in the descended image
    (`tau_desc R_q = R_q`), its transient component vanishes. -/
-- Ref: [conj:pentagon-uv-commutation] Steps 2, 4; [leitner2026] docs/audits/2026-05-02-r7-pentagon-trace-vs-operator.md
structure PentagonInterLevelDescent (R : Type u) (A : Type u)
    [CommRing R] [Ring A] [Algebra R A] where
  /-- Quantum deformation parameter `q`. -/
  q : R
  /-- Inter-level lifted pair operator `u = Ũ_i Ũ_j`. -/
  u : A
  /-- Inter-level lifted singleton operator `v = Ũ_k`. -/
  v : A
  /-- `R`-linear descent projection `τ_desc : A →ₗ[R] A`. -/
  tau_desc : A →ₗ[R] A
  /-- Idempotence of the descent projection: `τ_desc ∘ τ_desc = τ_desc`. -/
  tau_desc_idem : ∀ x : A, tau_desc (tau_desc x) = tau_desc x
  /-- Descent-splitting condition: the quantum-torus residual
      `R_q = u * v - q • (v * u)` lies in the image of `tau_desc`. -/
  residual_in_descended :
    tau_desc (u * v - q • (v * u)) = u * v - q • (v * u)

namespace PentagonInterLevelDescent

variable {R : Type u} {A : Type u} [CommRing R] [Ring A] [Algebra R A]

/-- The quantum-torus residual `R_q := u * v - q • (v * u)`. -/
def residual (d : PentagonInterLevelDescent R A) : A :=
  d.u * d.v - d.q • (d.v * d.u)

/-- The complementary transient projection `τ_trans(x) := x - τ_desc(x)`. -/
def tau_trans (d : PentagonInterLevelDescent R A) (x : A) : A :=
  x - d.tau_desc x

/-- The descent reflection `τ̂_n(x) := τ_desc(x) - τ_trans(x) = 2 τ_desc(x) - x`,
    derived directly from the idempotent projection `tau_desc`. -/
def tau_hat (d : PentagonInterLevelDescent R A) (x : A) : A :=
  d.tau_desc x - d.tau_trans x

/-- **Step 2 (Descent projection proved from projection idempotence).**
    Over any `[CommRing R]` (without needing `2` invertible), the reflection
    `τ̂_n(x) = τ_desc(x) - τ_trans(x)` squares to the identity:
    `τ̂_n(τ̂_n(x)) = x`. -/
-- Ref: [conj:pentagon-uv-commutation] Step 2
theorem tau_hat_involutive (d : PentagonInterLevelDescent R A) (x : A) :
    d.tau_hat (d.tau_hat x) = x := by
  unfold tau_hat tau_trans
  have hidem : d.tau_desc (d.tau_desc x - (x - d.tau_desc x)) = d.tau_desc x := by
    rw [map_sub, map_sub, d.tau_desc_idem]
    abel
  rw [hidem]
  abel

/-- `tau_hat` fixes the descended image (`+1` eigenspace). -/
theorem tau_hat_tau_desc (d : PentagonInterLevelDescent R A) (x : A) :
    d.tau_hat (d.tau_desc x) = d.tau_desc x := by
  unfold tau_hat tau_trans
  rw [d.tau_desc_idem, sub_self, sub_zero]

/-- `tau_hat` negates the transient summand (`-1` eigenspace). -/
theorem tau_hat_tau_trans (d : PentagonInterLevelDescent R A) (x : A) :
    d.tau_hat (d.tau_trans x) = -d.tau_trans x := by
  unfold tau_hat tau_trans
  have h0 : d.tau_desc (x - d.tau_desc x) = 0 := by
    rw [map_sub, d.tau_desc_idem, sub_self]
  rw [h0]
  abel

/-- `tau_trans` annihilates any element in the image of `tau_desc`. -/
theorem tau_trans_tau_desc (d : PentagonInterLevelDescent R A) (x : A) :
    d.tau_trans (d.tau_desc x) = 0 := by
  unfold tau_trans
  rw [d.tau_desc_idem, sub_self]

/-- The transient projection of the quantum-torus residual vanishes:
    `τ_trans(u * v - q • (v * u)) = 0`. -/
theorem tau_trans_residual_eq_zero (d : PentagonInterLevelDescent R A) :
    d.tau_trans d.residual = 0 := by
  unfold tau_trans residual
  rw [d.residual_in_descended, sub_self]

/-- **Transient quantum-torus commutation.**
    Applying the transient projection `τ_trans` to `u * v` and `v * u`
    yields the exact quantum-torus relation
    `τ_trans (u * v) = q • τ_trans (v * u)`. -/
-- Ref: [conj:pentagon-uv-commutation] Step 4
theorem pentagon_uv_commutation_on_transient
    (d : PentagonInterLevelDescent R A) :
    d.tau_trans (d.u * d.v) = d.q • d.tau_trans (d.v * d.u) := by
  have h0 : d.tau_trans (d.u * d.v - d.q • (d.v * d.u)) = 0 :=
    d.tau_trans_residual_eq_zero
  unfold tau_trans at h0 ⊢
  have hlin :
      d.tau_desc (d.u * d.v - d.q • (d.v * d.u)) =
        d.tau_desc (d.u * d.v) - d.q • d.tau_desc (d.v * d.u) := by
    rw [map_sub, map_smul]
  rw [hlin] at h0
  have hsub :
      (d.u * d.v - d.tau_desc (d.u * d.v)) -
          d.q • (d.v * d.u - d.tau_desc (d.v * d.u)) =
        (d.u * d.v - d.q • (d.v * d.u)) -
          (d.tau_desc (d.u * d.v) - d.q • d.tau_desc (d.v * d.u)) := by
    rw [smul_sub]
    abel
  exact sub_eq_zero.mp (hsub.trans h0)

end PentagonInterLevelDescent

/-- **The statement of `conj:pentagon-uv-commutation`, named and not asserted.**
    For an inter-level descent datum `d`, the lifted pair `u = Ũ_i Ũ_j` and the
    singleton `v = Ũ_k` satisfy the quantum-torus relation `u v = q v u`.

    This is a `Prop`, not a theorem: nothing here proves it, and no hypothesis
    supplies it. The objects it should be applied to, the operator lifts of the
    traced volumes at adjacent jet levels together with the operator
    quantisation of the descent involution, are not yet constructed; until
    they are, `d` ranges over arbitrary descent data. -/
-- Ref: [leitner2026] conj:pentagon-uv-commutation
def PentagonInterLevelCommutation {R : Type u} {A : Type u}
    [CommRing R] [Ring A] [Algebra R A] (d : PentagonInterLevelDescent R A) : Prop :=
  d.u * d.v = d.q • (d.v * d.u)

/-! ## Non-nilpotent graded jet-tower operator model (`JetSeq R := ℕ → R`)

On the formal jet-graded module `JetSeq R := ℕ → R` over any `[CommRing R]`,
the `q`-grading operator `(jetScaleQ q f) m = q^m * f m` and the jet-level
ascension operator `(jetAscend R f) (m + 1) = f m`, `(jetAscend R f) 0 = 0`
satisfy:
1. `jetScaleQ q * jetAscend R = q • (jetAscend R * jetScaleQ q)` in
   `Module.End R (ℕ → R)`;
2. `(jetAscend R ^ k) ≠ 0` at every jet level `k : ℕ` when `[Nontrivial R]`
   (non-nilpotent at all finite orders);
3. Level-`0` descent compression `jetTauDesc R` is idempotent, its image is
   commutative (`jetTauDesc_mul_comm`), and `jetPentagonDescent q` inhabits
   `PentagonInterLevelDescent R (Module.End R (ℕ → R))` with zero residual. -/

/-- Formal jet-graded coefficient sequence `ℕ → R` over `R`. -/
abbrev JetSeq (R : Type u) := ℕ → R

/-- `q`-graded scaling endomorphism `(Û_q f)_m = q^m · f_m` on `JetSeq R`. -/
def jetScaleQ {R : Type u} [CommRing R] (q : R) : Module.End R (JetSeq R) where
  toFun f m := q ^ m * f m
  map_add' f g := by ext m; exact mul_add (q ^ m) (f m) (g m)
  map_smul' c f := by
    ext m
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    ring

/-- Inter-level ascension shift `(V̂ f)_0 = 0`, `(V̂ f)_{m+1} = f_m` on `JetSeq R`. -/
def jetAscend (R : Type u) [CommRing R] : Module.End R (JetSeq R) where
  toFun f
    | 0 => 0
    | m + 1 => f m
  map_add' f g := by
    ext m
    cases m <;> simp
  map_smul' c f := by
    ext m
    cases m <;> simp

/-- Level-`0` projection `(π_0 f)_0 = f_0`, `(π_0 f)_{m+1} = 0` on `JetSeq R`. -/
def jetDescend0 (R : Type u) [CommRing R] : Module.End R (JetSeq R) where
  toFun f
    | 0 => f 0
    | _ + 1 => 0
  map_add' f g := by
    ext m
    cases m <;> simp
  map_smul' c f := by
    ext m
    cases m <;> simp

/-- Unit impulse concentrated at jet level `0`. -/
def jetDelta0 (R : Type u) [CommRing R] : JetSeq R
  | 0 => 1
  | _ + 1 => 0

/-- **Exact graded jet-tower quantum-torus relation in `Module.End R (JetSeq R)`:**
    `jetScaleQ q * jetAscend R = q • (jetAscend R * jetScaleQ q)` over any `[CommRing R]`. -/
-- Ref: [conj:pentagon-uv-commutation] Step 4
theorem jetScaleQ_mul_jetAscend_eq_q_smul {R : Type u} [CommRing R] (q : R) :
    jetScaleQ q * jetAscend R = q • (jetAscend R * jetScaleQ q) := by
  ext f m
  cases m with
  | zero =>
    simp [jetScaleQ, jetAscend]
  | succ m =>
    simp only [Module.End.mul_apply, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul,
      jetScaleQ, jetAscend, LinearMap.coe_mk, AddHom.coe_mk]
    rw [pow_succ']
    ring

/-- **Strict non-commutativity of the graded jet-tower lift away from `q = 1`.** -/
theorem jetScaleQ_mul_jetAscend_ne_comm {R : Type u} [CommRing R] (q : R) (hq : q ≠ 1) :
    jetScaleQ q * jetAscend R ≠ jetAscend R * jetScaleQ q := by
  intro h
  have h1 := congrFun (LinearMap.congr_fun h (jetDelta0 R)) 1
  simp only [Module.End.mul_apply, jetScaleQ, jetAscend, jetDelta0,
    LinearMap.coe_mk, AddHom.coe_mk, pow_one, pow_zero, mul_one] at h1
  exact hq h1

/-- Iterating `jetAscend R` `k` times transports the level-`0` impulse to jet level `k`. -/
theorem jetAscend_pow_apply_delta0 {R : Type u} [CommRing R] :
    ∀ k m : ℕ, ((jetAscend R ^ k) (jetDelta0 R)) m = if m = k then 1 else 0
  | 0, m => by
    cases m <;> rfl
  | k + 1, 0 => by
    rw [pow_succ', Module.End.mul_apply]
    rfl
  | k + 1, m + 1 => by
    rw [pow_succ', Module.End.mul_apply]
    change ((jetAscend R ^ k) (jetDelta0 R)) m = if m + 1 = k + 1 then 1 else 0
    rw [jetAscend_pow_apply_delta0 k m]
    simp

/-- **Non-nilpotency at every jet level `k : ℕ`:**
    Unlike finite-dimensional shift matrices, `jetAscend R ^ k ≠ 0` for all `k : ℕ`
    over any `[CommRing R]` with `[Nontrivial R]`. -/
theorem jetAscend_pow_ne_zero {R : Type u} [CommRing R] [Nontrivial R] (k : ℕ) :
    (jetAscend R ^ k : Module.End R (JetSeq R)) ≠ 0 := by
  intro h0
  have hk := congrFun (LinearMap.congr_fun h0 (jetDelta0 R)) k
  rw [jetAscend_pow_apply_delta0 k k, if_pos rfl] at hk
  exact one_ne_zero hk

/-- Level-`0` projection `jetDescend0` is idempotent. -/
theorem jetDescend0_idem (R : Type u) [CommRing R] :
    jetDescend0 R * jetDescend0 R = jetDescend0 R := by
  ext f m
  cases m <;> rfl

/-- `R`-linear operator compression `T ↦ π_0 ∘ T ∘ π_0` onto jet level `0`. -/
def jetTauDesc (R : Type u) [CommRing R] :
    Module.End R (JetSeq R) →ₗ[R] Module.End R (JetSeq R) where
  toFun T := jetDescend0 R * T * jetDescend0 R
  map_add' T₁ T₂ := by
    ext f m
    cases m <;> simp [jetDescend0, mul_add, add_mul]
  map_smul' c T := by
    ext f m
    cases m <;> simp [jetDescend0]

/-- `jetTauDesc R` is an idempotent projection on `Module.End R (JetSeq R)`. -/
theorem jetTauDesc_idem (R : Type u) [CommRing R] (T : Module.End R (JetSeq R)) :
    jetTauDesc R (jetTauDesc R T) = jetTauDesc R T := by
  change jetDescend0 R * (jetDescend0 R * T * jetDescend0 R) * jetDescend0 R =
    jetDescend0 R * T * jetDescend0 R
  have hidem := jetDescend0_idem R
  calc
    jetDescend0 R * (jetDescend0 R * T * jetDescend0 R) * jetDescend0 R
        = (jetDescend0 R * jetDescend0 R) * T * (jetDescend0 R * jetDescend0 R) := by
          simp only [mul_assoc]
    _ = jetDescend0 R * T * jetDescend0 R := by
          rw [hidem]

/-- Any two operators compressed to jet level `0` commute unconditionally over `[CommRing R]`. -/
theorem jetTauDesc_mul_comm {R : Type u} [CommRing R]
    (T₁ T₂ : Module.End R (JetSeq R)) :
    jetTauDesc R T₁ * jetTauDesc R T₂ = jetTauDesc R T₂ * jetTauDesc R T₁ := by
  ext f m
  cases m with
  | zero =>
    have hlin : ∀ (S : Module.End R (JetSeq R)) (g : JetSeq R),
        S (jetDescend0 R g) 0 = g 0 * S (jetDelta0 R) 0 := by
      intro S g
      have hg : jetDescend0 R g = g 0 • jetDelta0 R := by
        ext k
        cases k <;> simp [jetDescend0, jetDelta0]
      rw [hg, map_smul, Pi.smul_apply, smul_eq_mul]
    simp only [jetTauDesc, Module.End.mul_apply, LinearMap.coe_mk, AddHom.coe_mk]
    change (T₁ (jetDescend0 R (jetDescend0 R (T₂ (jetDescend0 R f))))) 0 =
      (T₂ (jetDescend0 R (jetDescend0 R (T₁ (jetDescend0 R f))))) 0
    rw [hlin, hlin]
    change (T₂ (jetDescend0 R f)) 0 * (T₁ (jetDelta0 R)) 0 =
      (T₁ (jetDescend0 R f)) 0 * (T₂ (jetDelta0 R)) 0
    rw [hlin T₂ f, hlin T₁ f]
    ring
  | succ m =>
    rfl

/-- **Concrete inhabited `PentagonInterLevelDescent` on `Module.End R (JetSeq R)`.** -/
def jetPentagonDescent {R : Type u} [CommRing R] (q : R) :
    PentagonInterLevelDescent R (Module.End R (JetSeq R)) where
  q := q
  u := jetScaleQ q
  v := jetAscend R
  tau_desc := jetTauDesc R
  tau_desc_idem := jetTauDesc_idem R
  residual_in_descended := by
    rw [jetScaleQ_mul_jetAscend_eq_q_smul q, sub_self, map_zero]

/-- The descended residual of `jetPentagonDescent q` vanishes unconditionally: the jet-sequence
    model satisfies `u * v = q • (v * u)` exactly (`jetScaleQ_mul_jetAscend_eq_q_smul`). -/
theorem jetPentagonDescent_residual_eq_zero {R : Type u} [CommRing R] (q : R) :
    (jetPentagonDescent q).tau_desc (jetPentagonDescent q).residual = 0 := by
  unfold PentagonInterLevelDescent.residual jetPentagonDescent
  simp only [jetScaleQ_mul_jetAscend_eq_q_smul q, sub_self, map_zero]

/-! ## Concrete inhabited non-commutative `2 × 2` Weyl-pair model

To witness that the quantum-torus relation `U * V = q • (V * U)` with
`U * V ≠ V * U` (for `q ≠ 1`) is also satisfiable by minimal `2 × 2` matrices,
we equip `WeylMat2 R := R × R × R × R` (`2 × 2` matrices `[[a, b], [c, d]]`)
with matrix multiplication and exhibit `weylU q = [[q, 0], [0, 1]]` and
`weylV = [[0, 1], [0, 0]]`. -/

/-- Concrete `2 × 2` matrix carrier `[[a, b], [c, d]]` over `R`. -/
abbrev WeylMat2 (R : Type u) := R × R × R × R

/-- `2 × 2` matrix multiplication on `WeylMat2 R`. -/
def weylMul {R : Type u} [CommRing R] (M N : WeylMat2 R) : WeylMat2 R :=
  (M.1 * N.1 + M.2.1 * N.2.2.1,
   M.1 * N.2.1 + M.2.1 * N.2.2.2,
   M.2.2.1 * N.1 + M.2.2.2 * N.2.2.1,
   M.2.2.1 * N.2.1 + M.2.2.2 * N.2.2.2)

/-- Scalar multiplication on `WeylMat2 R`. -/
def weylSmul {R : Type u} [CommRing R] (c : R) (M : WeylMat2 R) : WeylMat2 R :=
  (c * M.1, c * M.2.1, c * M.2.2.1, c * M.2.2.2)

/-- The diagonal clock operator `U(q) = [[q, 0], [0, 1]]`. -/
def weylU {R : Type u} [CommRing R] (q : R) : WeylMat2 R :=
  (q, 0, 0, 1)

/-- The upper-triangular shift operator `V = [[0, 1], [0, 0]]`. -/
def weylV (R : Type u) [CommRing R] : WeylMat2 R :=
  (0, 1, 0, 0)

/-- **Concrete quantum-torus identity:** `U(q) · V = q • (V · U(q)) = [[0, q], [0, 0]]`. -/
-- Ref: [conj:pentagon-uv-commutation]
theorem weylU_mul_weylV_eq_q_smul {R : Type u} [CommRing R] (q : R) :
    weylMul (weylU q) (weylV R) = weylSmul q (weylMul (weylV R) (weylU q)) ∧
    weylMul (weylU q) (weylV R) = (0, q, 0, 0) ∧
    weylMul (weylV R) (weylU q) = (0, 1, 0, 0) := by
  unfold weylMul weylSmul weylU weylV
  refine ⟨?_, ?_, ?_⟩
  · ext <;> ring
  · ext <;> ring
  · ext <;> ring

/-- **Non-commutativity of the concrete model for `q ≠ 1`:**
    `U(q) · V ≠ V · U(q)` whenever `q ≠ 1`, witnessing that the
    quantum-torus relation is strictly non-commutative away from `q = 1`. -/
theorem weylU_mul_weylV_ne_comm {R : Type u} [CommRing R] (q : R) (hq : q ≠ 1) :
    weylMul (weylU q) (weylV R) ≠ weylMul (weylV R) (weylU q) := by
  obtain ⟨_, huv, hvu⟩ := weylU_mul_weylV_eq_q_smul q
  rw [huv, hvu]
  intro h
  have h2 : q = 1 := by
    have := congrArg (fun x : WeylMat2 R => x.2.1) h
    exact this
  exact hq h2

end QOU.QuantumBloch
