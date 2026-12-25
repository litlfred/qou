import FothLeitner2003.BruhatQuatrissonBlocks
import FothLeitner2003.RankDomain
import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# The rank of `κ` at a rotation in two rows

`κ(g) = Ad_g Λ - Λ` is the right translate of the quatrisson form of `Sp(n)`. Let `g` be the
rotation by `(c, s)` in the rows `i < j`, with `c s ≠ 0`. Then `Λ` splits as `ω_{ij}`, the sums
`±(ω_{ir} ± ω_{jr})` over the other rows `r`, and terms fixed by `Ad_g`; so `κ(g)` is a sum of
4-vectors on independent summands:

* one on the seven-dimensional span of `E^{ij}`, `S^{ij}` and the imaginary diagonal `H^{ij}`,
* one on the eight-dimensional `V_{ir} ⊕ V_{jr}` for each `r`.

Each has full rank (`full_xD`, `full_yW`), so `κ(g)` has rank `7 + 8 (n - 2)`
(`rank_kappaR_rotG`), which is odd for every `n ≥ 2` (`exists_odd_rank`). Modulo the diagonal
the first span drops to dimension four, and the image `ℵ` of `κ` has rank `4 + 8 (n - 2)`
(`rank_alephR_rotG`). So Theorem 5.7 fails for every `n ≥ 3` and every pair of neighbouring rows
(`theorem_5_7_as_printed`, `theorem_5_7_false`: erratum pair E5.3, adjudicated by the author
2026-12-19; `LeavesErratum` is the case `n = 3` in coordinates). The rank is that of
`RankClassification.rank`, the rank of the image of contraction `⋀³ V* → V`.

The ground ring is any commutative ring in which the few numbers that occur (`2`, `c`, `s`,
`1 + 3 s²`, `(c² - s²)³ - 1`) are nonzerodivisors. Two facts replace division: the image `W` of
contraction contains a multiple `d V` by a nonzerodivisor (`Full`), which already forces its rank
(`Full.finrank_eq`), and the frames have explicit left inverses, read off the matrix entries
(`fr_left_inverse`, `frQ_left_inverse`). The conditions are needed: over `ℤ/4` with
`c = 1`, `s = 2` and `n = 2` one has `c² + s² = 1` and `2 c s = 0`, and `κ(g) = 0`.

-- Ref: [fothleitner2003] P. Foth, F. C. Leitner, quaternionic flag manifolds, §5, §7.
-/

namespace FothLeitner2003.LeafRank

open ExteriorAlgebra Quaternion
open Matrix hiding map
open RankClassification (contrVec contrSpan rank contrVec_map contrVec_mem rank_map)
open scoped nonZeroDivisors
open BruhatQuatrisson

/-! ### Rank and linear maps -/

section General

variable {K : Type*} [CommRing K] {V W : Type*} [AddCommGroup V] [Module K V] [AddCommGroup W]
  [Module K W]

lemma contrVec_add (x y : ExteriorAlgebra K V) (α β γ : Module.Dual K V) :
    contrVec (x + y) α β γ = contrVec x α β γ + contrVec y α β γ := by
  simp [contrVec, map_add]

lemma contrVec_sub (x y : ExteriorAlgebra K V) (α β γ : Module.Dual K V) :
    contrVec (x - y) α β γ = contrVec x α β γ - contrVec y α β γ := by
  simp [contrVec, map_sub]

lemma contrVec_sum {ι' : Type*} (s : Finset ι') (x : ι' → ExteriorAlgebra K V)
    (α β γ : Module.Dual K V) : contrVec (∑ i ∈ s, x i) α β γ = ∑ i ∈ s, contrVec (x i) α β γ := by
  simp [contrVec, map_sum]

lemma contrVec_smul (r : K) (x : ExteriorAlgebra K V) (α β γ : Module.Dual K V) :
    contrVec (r • x) α β γ = r • contrVec x α β γ := by
  simp [contrVec, map_smul]

lemma contrVec_zero (x : ExteriorAlgebra K V) (β γ : Module.Dual K V) :
    contrVec x 0 β γ = 0 := by
  simp [contrVec]

/-- `S` contains a multiple `d • V` of the module, `d` a nonzerodivisor. Over a field this means
`S = ⊤`. -/
def Full (S : Submodule K V) : Prop := ∃ d ∈ K⁰, ∀ v, d • v ∈ S

/-- A submodule that contains `d • V`, `d` a nonzerodivisor, has the rank of `V`: it lies between
`V` and a copy of `V`. -/
lemma Full.finrank_eq [Module.Free K V] {S : Submodule K V} (h : Full S) :
    Module.finrank K S = Module.finrank K V := by
  obtain ⟨d, hd, h⟩ := h
  refine congrArg Cardinal.toNat (le_antisymm (Submodule.rank_le S) ?_)
  refine LinearMap.rank_le_of_injective
    ((LinearMap.lsmul K V d).codRestrict S h) fun a b hab => ?_
  have h1 : d • a = d • b := congrArg Subtype.val hab
  refine (Module.Free.chooseBasis K V).repr.injective (Finsupp.ext fun i => ?_)
  have h2 := congrArg (fun v => (Module.Free.chooseBasis K V).repr v i) h1
  simp only [map_smul, Finsupp.smul_apply, smul_eq_mul] at h2
  exact (mul_cancel_left_mem_nonZeroDivisors hd).1 h2

lemma Full.smul {x : ExteriorAlgebra K V} (h : Full (contrSpan x)) {r : K} (hr : r ∈ K⁰) :
    Full (contrSpan (r • x)) := by
  obtain ⟨d, hd, h⟩ := h
  refine ⟨r * d, Submonoid.mul_mem _ hr hd, fun v => ?_⟩
  have h1 : contrSpan x ≤ (contrSpan (r • x)).comap (LinearMap.lsmul K V r) := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨⟨α, β, γ⟩, rfl⟩
    change r • contrVec x α β γ ∈ contrSpan (r • x)
    rw [← contrVec_smul]
    exact contrVec_mem _ _ _ _
  rw [← smul_smul]
  exact h1 (h v)

/-- `det (α, β, γ)(x, y, z)`. -/
def det3 (α β γ : Module.Dual K V) (x y z : V) : K :=
  α x * (β y * γ z - β z * γ y) - α y * (β x * γ z - β z * γ x) + α z * (β x * γ y - β y * γ x)

/-- `a ∧ b ∧ c ∧ d`. -/
noncomputable def w4 (a b c d : V) : ExteriorAlgebra K V := ιMulti K 4 ![a, b, c, d]

lemma map_w4 (φ : V →ₗ[K] W) (a b c d : V) :
    map φ (w4 (K := K) a b c d) = w4 (φ a) (φ b) (φ c) (φ d) := by
  rw [w4, map_apply_ιMulti, w4]
  congr 1
  funext i
  fin_cases i <;> rfl

theorem contr_w4 (α β γ : Module.Dual K V) (a b c d : V) :
    contrVec (w4 a b c d) α β γ =
      det3 α β γ a b c • d - det3 α β γ a b d • c + det3 α β γ a c d • b -
        det3 α β γ b c d • a := by
  have hι : ∀ v : V, ιInv (ι K v) = v := ExteriorAlgebra.ι_leftInverse
  have hw : w4 (K := K) a b c d = ι K a * (ι K b * (ι K c * ι K d)) := by
    simp [w4, ιMulti_apply]
  rw [hw]
  simp only [contrVec, RankClassification.cl_ι_mul, RankClassification.cl_ι, map_sub, map_smul,
    Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one, smul_sub, mul_sub, hι]
  simp only [det3, smul_smul]
  module

/-- A sum of multivectors of full rank on independent summands has full rank. -/
theorem full_sum {ι' : Type*} [Fintype ι'] [DecidableEq ι']
    {x : ExteriorAlgebra K V} {y : ι' → ExteriorAlgebra K W} (hx : Full (contrSpan x))
    (hy : ∀ r, Full (contrSpan (y r))) :
    Full (contrSpan (map (LinearMap.inl K V (ι' → W)) x +
      ∑ r, map (LinearMap.inr K V (ι' → W) ∘ₗ LinearMap.single K (fun _ => W) r) (y r))) := by
  obtain ⟨d, hd, hx⟩ := hx
  choose d' hd' hy using hy
  set z := map (LinearMap.inl K V (ι' → W)) x +
      ∑ r, map (LinearMap.inr K V (ι' → W) ∘ₗ LinearMap.single K (fun _ => W) r) (y r) with hz
  have h1 : ∀ v : V, ((d • v, 0) : V × (ι' → W)) ∈ contrSpan z := by
    have h : contrSpan x ≤ (contrSpan z).comap (LinearMap.inl K V (ι' → W)) := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨⟨α, β, γ⟩, rfl⟩
      have key : contrVec z (α ∘ₗ LinearMap.fst K V (ι' → W)) (β ∘ₗ LinearMap.fst K V (ι' → W))
          (γ ∘ₗ LinearMap.fst K V (ι' → W)) = LinearMap.inl K V (ι' → W) (contrVec x α β γ) := by
        have hd : ∀ d : Module.Dual K V,
            (d ∘ₗ LinearMap.fst K V (ι' → W)) ∘ₗ LinearMap.inl K V (ι' → W) = d := fun d => by
          ext; simp
        have h0 : ∀ r : ι', (α ∘ₗ LinearMap.fst K V (ι' → W)) ∘ₗ
            (LinearMap.inr K V (ι' → W) ∘ₗ LinearMap.single K (fun _ => W) r) = 0 := fun r => by
          ext; simp
        rw [hz, contrVec_add, contrVec_sum]
        simp only [contrVec_map, hd, h0, contrVec_zero, map_zero, Finset.sum_const_zero, add_zero]
      change _ ∈ contrSpan z
      rw [← key]
      exact contrVec_mem z _ _ _
    exact fun v => h (hx v)
  have h2 : ∀ (r : ι') (v : W), ((0, Pi.single r (d' r • v)) : V × (ι' → W)) ∈ contrSpan z := by
    intro r
    have h : contrSpan (y r) ≤ (contrSpan z).comap
        (LinearMap.inr K V (ι' → W) ∘ₗ LinearMap.single K (fun _ => W) r) := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨⟨α, β, γ⟩, rfl⟩
      let π : V × (ι' → W) →ₗ[K] W := LinearMap.proj r ∘ₗ LinearMap.snd K V (ι' → W)
      have hπ : ∀ d : Module.Dual K W, (d ∘ₗ π) ∘ₗ
          (LinearMap.inr K V (ι' → W) ∘ₗ LinearMap.single K (fun _ => W) r) = d := fun d => by
        ext; simp [π]
      have key : contrVec z (α ∘ₗ π) (β ∘ₗ π) (γ ∘ₗ π) =
          (LinearMap.inr K V (ι' → W) ∘ₗ LinearMap.single K (fun _ => W) r)
            (contrVec (y r) α β γ) := by
        have h0 : (α ∘ₗ π) ∘ₗ LinearMap.inl K V (ι' → W) = 0 := by ext; simp [π]
        have h0' : ∀ r', r' ≠ r → (α ∘ₗ π) ∘ₗ
            (LinearMap.inr K V (ι' → W) ∘ₗ LinearMap.single K (fun _ => W) r') = 0 := by
          intro r' hr
          ext v; simp [π, Pi.single_eq_of_ne' hr]
        rw [hz, contrVec_add, contrVec_sum, Finset.sum_eq_single r]
        · rw [contrVec_map, contrVec_map, h0, contrVec_zero, map_zero, zero_add, hπ, hπ, hπ]
        · intro r' _ hr
          rw [contrVec_map, h0' r' hr, contrVec_zero, map_zero]
        · simp
      change _ ∈ contrSpan z
      rw [← key]
      exact contrVec_mem z _ _ _
    exact fun v => h (hy r v)
  refine ⟨d * ∏ r, d' r, Submonoid.mul_mem _ hd (Submonoid.prod_mem _ fun r _ => hd' r),
    fun ⟨v, w⟩ => ?_⟩
  have hs : (d * ∏ r, d' r) • ((v, w) : V × (ι' → W)) = (∏ r, d' r) • (d • v, 0) +
      ∑ r, (d * ∏ r' ∈ Finset.univ.erase r, d' r') • (0, Pi.single r (d' r • w r)) := by
    have h3 : ∀ r, d' r * ∏ r' ∈ Finset.univ.erase r, d' r' = ∏ r', d' r' := fun r =>
      Finset.mul_prod_erase _ _ (Finset.mem_univ r)
    ext i
    · simp [Prod.fst_sum, smul_smul, mul_comm]
    · simp only [Prod.smul_snd, Prod.snd_add, Prod.snd_sum, Pi.add_apply, Finset.sum_apply,
        Pi.smul_apply, Pi.zero_apply, smul_zero, zero_add]
      rw [Finset.sum_eq_single i]
      · rw [Pi.single_eq_same, smul_smul, ← h3 i]
        congr 1; ring
      · intro r _ hr; rw [Pi.single_eq_of_ne' hr, smul_zero]
      · simp
  rw [hs]
  exact add_mem (Submodule.smul_mem _ _ (h1 v))
    (sum_mem fun r _ => Submodule.smul_mem _ _ (h2 r _))

end General

/-! ### The two models -/

section Models

variable {K : Type*} [CommRing K]

/-- Standard basis vector. -/
def e {k : ℕ} (i : Fin k) : Fin k → K := Pi.single i 1

/-- Coordinate covector. -/
def ec {k : ℕ} (i : Fin k) : Module.Dual K (Fin k → K) := LinearMap.proj i

lemma ec_e {k : ℕ} (i j : Fin k) : ec i (e j : Fin k → K) = if j = i then 1 else 0 := by
  simp [ec, e, Pi.single_apply, eq_comm]

lemma full_of_e {k : ℕ} {S : Submodule K (Fin k → K)} {d : K} (hd : d ∈ K⁰)
    (h : ∀ i, d • e i ∈ S) : Full S := by
  refine ⟨d, hd, fun v => ?_⟩
  have h1 : (⊤ : Submodule K (Fin k → K)) ≤ S.comap (LinearMap.lsmul K (Fin k → K) d) := by
    rw [← (Pi.basisFun K (Fin k)).span_eq, Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    have hb : (Pi.basisFun K (Fin k)) i = e i := by simp [e]
    rw [hb]
    exact h i
  exact h1 (Submodule.mem_top (x := v))

/-- The part of `κ` in `𝔰𝔭_2`: coordinates `0, …, 3` are `E, S_i, S_j, S_k`, and `4, 5, 6` are
`H_i, H_j, H_k`. -/
noncomputable def xD (a b : K) : ExteriorAlgebra K (Fin 7 → K) :=
  w4 (e 0) (a • e 1 + b • e 4) (a • e 2 + b • e 5) (a • e 3 + b • e 6) -
    w4 (e 0) (e 1) (e 2) (e 3)

/-- The part of `κ` in `V_{ir} ⊕ V_{jr}`; `ε` is the relative sign of the two volume forms. -/
noncomputable def yW (ε c s : K) : ExteriorAlgebra K (Fin 8 → K) :=
  (w4 (c • e 0 + s • e 4) (c • e 1 + s • e 5) (c • e 2 + s • e 6) (c • e 3 + s • e 7) +
    ε • w4 ((-s) • e 0 + c • e 4) ((-s) • e 1 + c • e 5) ((-s) • e 2 + c • e 6)
      ((-s) • e 3 + c • e 7)) -
    (w4 (e 0) (e 1) (e 2) (e 3) + ε • w4 (e 4) (e 5) (e 6) (e 7))

local macro "contr_simp" d:ident : tactic =>
  `(tactic| (rw [$d:ident]
             simp only [contrVec_sub, contrVec_add, contrVec_smul, contr_w4]
             simp (config := { decide := true }) only [det3, map_add, map_smul, map_neg,
               ec_e, ite_true, ite_false, smul_eq_mul, mul_one, mul_zero, zero_mul, one_mul,
               add_zero, zero_add, sub_zero, zero_sub, neg_zero]
             module))

theorem full_xD {a b : K} (hb : b ∈ K⁰) : Full (contrSpan (xD a b)) := by
  set S := contrSpan (xD a b) with hS
  have mem : ∀ α β γ, contrVec (xD a b) α β γ ∈ S := contrVec_mem _
  have h0 : (b ^ 3) • e 0 ∈ S := by
    have h : contrVec (xD a b) (ec 4) (ec 5) (ec 6) = -((b ^ 3) • e 0) := by contr_simp xD
    exact S.neg_mem_iff.1 (h ▸ mem _ _ _)
  have t1 : (b ^ 2) • (a • e 1 + b • e 4) ∈ S := by
    have h : contrVec (xD a b) (ec 0) (ec 5) (ec 6) = (b ^ 2) • (a • e 1 + b • e 4) := by
      contr_simp xD
    exact h ▸ mem _ _ _
  have t2 : (b ^ 2) • (a • e 2 + b • e 5) ∈ S := by
    have h : contrVec (xD a b) (ec 0) (ec 4) (ec 6) = -((b ^ 2) • (a • e 2 + b • e 5)) := by
      contr_simp xD
    exact S.neg_mem_iff.1 (h ▸ mem _ _ _)
  have t3 : (b ^ 2) • (a • e 3 + b • e 6) ∈ S := by
    have h : contrVec (xD a b) (ec 0) (ec 4) (ec 5) = (b ^ 2) • (a • e 3 + b • e 6) := by
      contr_simp xD
    exact h ▸ mem _ _ _
  -- `b² u = a² (b² t) - b² (a² t - u)` for `t = a u + b v`, then `b³ v = b² t - a (b² u)`.
  have key : ∀ u v : Fin 7 → K, (b ^ 2) • (a • u + b • v) ∈ S →
      (a ^ 2) • (a • u + b • v) - u ∈ S → (b ^ 3) • u ∈ S ∧ (b ^ 3) • v ∈ S := by
    intro u v h1 h2
    have h3 : (b ^ 2) • u ∈ S := by
      have := S.sub_mem (S.smul_mem (a ^ 2) h1) (S.smul_mem (b ^ 2) h2)
      convert this using 1; module
    refine ⟨?_, ?_⟩
    · convert S.smul_mem b h3 using 1; module
    · convert S.sub_mem h1 (S.smul_mem a h3) using 1; module
  obtain ⟨h1, h4⟩ := key _ _ t1 (by
    have h : contrVec (xD a b) (ec 0) (ec 2) (ec 3) =
        (a ^ 2) • (a • e 1 + b • e 4) - e 1 := by contr_simp xD
    exact h ▸ mem _ _ _)
  obtain ⟨h2, h5⟩ := key _ _ t2 (by
    have h : contrVec (xD a b) (ec 0) (ec 1) (ec 3) =
        -((a ^ 2) • (a • e 2 + b • e 5) - e 2) := by contr_simp xD
    exact S.neg_mem_iff.1 (h ▸ mem _ _ _))
  obtain ⟨h3, h6⟩ := key _ _ t3 (by
    have h : contrVec (xD a b) (ec 0) (ec 1) (ec 2) =
        (a ^ 2) • (a • e 3 + b • e 6) - e 3 := by contr_simp xD
    exact h ▸ mem _ _ _)
  refine full_of_e (d := b ^ 3) (Submonoid.pow_mem _ hb 3) fun i => ?_
  fin_cases i
  exacts [h0, h1, h2, h3, h4, h5, h6]

/-- If `p a + q b` and `-q a + p b` lie in `S`, so do `(p² + q²) a` and `(p² + q²) b`. -/
lemma pair_mem {V : Type*} [AddCommGroup V] [Module K V] (S : Submodule K V) (p q : K) (a b : V)
    (h1 : p • a + q • b ∈ S) (h2 : (-q) • a + p • b ∈ S) :
    (p ^ 2 + q ^ 2) • a ∈ S ∧ (p ^ 2 + q ^ 2) • b ∈ S := by
  constructor
  · convert S.sub_mem (S.smul_mem p h1) (S.smul_mem q h2) using 1; module
  · convert S.add_mem (S.smul_mem q h1) (S.smul_mem p h2) using 1; module

set_option maxHeartbeats 1600000 in
theorem full_yW {ε c s : K} (hε : ε ^ 2 = 1)
    (h : (1 - c ^ 4 - ε * s ^ 4) ^ 2 + (c * s * (ε * s ^ 2 - c ^ 2)) ^ 2 ∈ K⁰) :
    Full (contrSpan (yW ε c s)) := by
  set S := contrSpan (yW ε c s) with hS
  have mem : ∀ α β γ, contrVec (yW ε c s) α β γ ∈ S := contrVec_mem _
  set p := 1 - c ^ 4 - ε * s ^ 4 with hp
  set q := c * s * (ε * s ^ 2 - c ^ 2) with hq
  have a0 : contrVec (yW ε c s) (ec 1) (ec 2) (ec 3) = p • e 0 + q • e 4 := by
    simp only [hp, hq]; contr_simp yW
  have b0 : contrVec (yW ε c s) (ec 5) (ec 6) (ec 7) =
      ((s ^ 3 * c * (-1) + ε * (c ^ 3 * s)) • e 0 + (ε - s ^ 4 - ε * c ^ 4) • e 4) := by
    contr_simp yW
  have a1 : contrVec (yW ε c s) (ec 0) (ec 2) (ec 3) = -(p • e 1 + q • e 5) := by
    simp only [hp, hq]; contr_simp yW
  have b1 : contrVec (yW ε c s) (ec 4) (ec 6) (ec 7) =
      -((s ^ 3 * c * (-1) + ε * (c ^ 3 * s)) • e 1 + (ε - s ^ 4 - ε * c ^ 4) • e 5) := by
    contr_simp yW
  have a2 : contrVec (yW ε c s) (ec 0) (ec 1) (ec 3) = p • e 2 + q • e 6 := by
    simp only [hp, hq]; contr_simp yW
  have b2 : contrVec (yW ε c s) (ec 4) (ec 5) (ec 7) =
      ((s ^ 3 * c * (-1) + ε * (c ^ 3 * s)) • e 2 + (ε - s ^ 4 - ε * c ^ 4) • e 6) := by
    contr_simp yW
  have a3 : contrVec (yW ε c s) (ec 0) (ec 1) (ec 2) = -(p • e 3 + q • e 7) := by
    simp only [hp, hq]; contr_simp yW
  have b3 : contrVec (yW ε c s) (ec 4) (ec 5) (ec 6) =
      -((s ^ 3 * c * (-1) + ε * (c ^ 3 * s)) • e 3 + (ε - s ^ 4 - ε * c ^ 4) • e 7) := by
    contr_simp yW
  have hu : ∀ v : Fin 8 → K, ε • v ∈ S → v ∈ S := fun v hv => by
    have := S.smul_mem ε hv
    rwa [smul_smul, ← pow_two, hε, one_smul] at this
  have hb : ∀ x y : Fin 8 → K, (s ^ 3 * c * (-1) + ε * (c ^ 3 * s)) • x +
      (ε - s ^ 4 - ε * c ^ 4) • y = ε • ((-q) • x + p • y) := fun x y => by
    rw [smul_add, smul_smul, smul_smul]
    congr 2
    · rw [hq]; linear_combination (c * s ^ 3) * hε
    · rw [hp]; linear_combination (s ^ 4) * hε
  rw [hb] at b0 b1 b2 b3
  obtain ⟨h0, h4⟩ := pair_mem S p q _ _ (a0 ▸ mem _ _ _) (hu _ (b0 ▸ mem _ _ _))
  obtain ⟨h1, h5⟩ := pair_mem S p q _ _ (S.neg_mem_iff.1 (a1 ▸ mem _ _ _))
    (hu _ (S.neg_mem_iff.1 (b1 ▸ mem _ _ _)))
  obtain ⟨h2, h6⟩ := pair_mem S p q _ _ (a2 ▸ mem _ _ _) (hu _ (b2 ▸ mem _ _ _))
  obtain ⟨h3, h7⟩ := pair_mem S p q _ _ (S.neg_mem_iff.1 (a3 ▸ mem _ _ _))
    (hu _ (S.neg_mem_iff.1 (b3 ▸ mem _ _ _)))
  refine full_of_e h fun i => ?_
  fin_cases i
  exacts [h0, h1, h2, h3, h4, h5, h6, h7]

end Models

/-! ### `κ` at a rotation in two rows -/

section Rotation

variable {K : Type*} [CommRing K] {n : ℕ}

/-- The rotation in the rows `i`, `j`. -/
def rotG (i j : Fin n) (c s : K) : Mat K n := extG ![i, j] (rot2 c s)

variable {i j : Fin n}

lemma rotG_col (hij : i ≠ j) (c s : K) (a : Fin n) :
    rotG i j c s a i = (if a = i then (c : ℍ[K]) else if a = j then (s : ℍ[K]) else 0) ∧
    rotG i j c s a j = (if a = i then (-s : ℍ[K]) else if a = j then (c : ℍ[K]) else 0) ∧
    ∀ r, r ≠ i → r ≠ j → rotG i j c s a r = if a = r then 1 else 0 := by
  refine ⟨?_, ?_, fun r h1 h2 => ?_⟩
  · simp only [rotG, extG, Matrix.add_apply, Matrix.sub_apply, Matrix.mul_apply,
      Fin.sum_univ_two, conjTranspose_apply, P, rot2, of_apply, Matrix.one_apply]
    by_cases hi : a = i
    · subst hi; simp [hij]
    · by_cases hj : a = j
      · subst hj; simp [hij, hij.symm]
      · simp [hi, hj, hij]
  · simp only [rotG, extG, Matrix.add_apply, Matrix.sub_apply, Matrix.mul_apply,
      Fin.sum_univ_two, conjTranspose_apply, P, rot2, of_apply, Matrix.one_apply]
    by_cases hi : a = i
    · subst hi; simp [hij, hij.symm]
    · by_cases hj : a = j
      · subst hj; simp [hij.symm]
      · simp [hi, hj, hij.symm]
  · simp [rotG, extG, Matrix.mul_apply, P, Matrix.one_apply, h1, h2]

lemma Ad_E_apply (g : Mat K n) (p q : Fin n) (u : ℍ[K]) (a b : Fin n) :
    Ad g (E p q u) a b = g a p * u * star (g b q) - g a q * star u * star (g b p) := by
  have h : ∀ (p q : Fin n) (u : ℍ[K]), (g * single p q u * star g) a b =
      g a p * u * star (g b q) := fun p q u => by
    rw [Matrix.mul_apply, Finset.sum_eq_single q, Matrix.mul_apply, Finset.sum_eq_single p]
    · simp
    · intro k _ hk; simp [Matrix.single, hk.symm]
    · simp
    · intro k _ hk
      rw [Matrix.mul_apply, Finset.sum_eq_zero, zero_mul]
      intro l _; simp [Matrix.single, hk.symm]
    · simp
  change (g * (single p q u - single q p (star u)) * star g) a b = _
  rw [Matrix.mul_sub, Matrix.sub_mul, Matrix.sub_apply, h, h]

/-- `u` at `(j, j)` and `-u` at `(i, i)`. -/
def Hd (i j : Fin n) : ℍ[K] →ₗ[K] Mat K n where
  toFun u := single j j u - single i i u
  map_add' u v := by simp only [single_add]; abel
  map_smul' r u := by simp only [smul_sub, smul_single, RingHom.id_apply]

lemma E_apply (p q : Fin n) (u : ℍ[K]) (a b : Fin n) : E p q u a b =
    (if a = p ∧ b = q then u else 0) - if a = q ∧ b = p then star u else 0 := by
  simp [E, Matrix.single, eq_comm]

lemma Hd_apply (u : ℍ[K]) (a b : Fin n) : Hd i j u a b =
    (if a = j ∧ b = j then u else 0) - if a = i ∧ b = i then u else 0 := by
  simp [Hd, Matrix.single, eq_comm]

lemma Ad_rot_ir (hij : i ≠ j) (c s : K) {r : Fin n} (h1 : r ≠ i) (h2 : r ≠ j) (u : ℍ[K]) :
    Ad (rotG i j c s) (E i r u) = c • E i r u + s • E j r u := by
  refine Matrix.ext fun a b => ?_
  rw [Ad_E_apply, (rotG_col hij c s a).1, (rotG_col hij c s b).1,
    (rotG_col hij c s a).2.2 r h1 h2, (rotG_col hij c s b).2.2 r h1 h2]
  simp only [Matrix.add_apply, Matrix.smul_apply, E_apply]
  by_cases ha : a = i <;> by_cases ha' : a = j <;> by_cases ha'' : a = r <;>
  by_cases hb : b = i <;> by_cases hb' : b = j <;> by_cases hb'' : b = r <;>
  first
  | (exfalso; simp_all; done)
  | (simp [ha, ha', ha'', hb, hb', hb'', hij, hij.symm, h1, h2, h1.symm, h2.symm,
      Quaternion.coe_mul_eq_smul, Quaternion.mul_coe_eq_smul])

lemma Ad_rot_jr (hij : i ≠ j) (c s : K) {r : Fin n} (h1 : r ≠ i) (h2 : r ≠ j) (u : ℍ[K]) :
    Ad (rotG i j c s) (E j r u) = (-s) • E i r u + c • E j r u := by
  refine Matrix.ext fun a b => ?_
  rw [Ad_E_apply, (rotG_col hij c s a).2.1, (rotG_col hij c s b).2.1,
    (rotG_col hij c s a).2.2 r h1 h2, (rotG_col hij c s b).2.2 r h1 h2]
  simp only [Matrix.add_apply, Matrix.smul_apply, E_apply]
  by_cases ha : a = i <;> by_cases ha' : a = j <;> by_cases ha'' : a = r <;>
  by_cases hb : b = i <;> by_cases hb' : b = j <;> by_cases hb'' : b = r <;>
  first
  | (exfalso; simp_all; done)
  | (simp [ha, ha', ha'', hb, hb', hb'', hij, hij.symm, h1, h2, h1.symm, h2.symm,
      Quaternion.coe_mul_eq_smul, Quaternion.mul_coe_eq_smul])

lemma Ad_rot_pq (hij : i ≠ j) (c s : K) {p q : Fin n} (h1 : p ≠ i) (h2 : p ≠ j) (h3 : q ≠ i)
    (h4 : q ≠ j) (u : ℍ[K]) : Ad (rotG i j c s) (E p q u) = E p q u := by
  refine Matrix.ext fun a b => ?_
  rw [Ad_E_apply, (rotG_col hij c s a).2.2 p h1 h2, (rotG_col hij c s b).2.2 p h1 h2,
    (rotG_col hij c s a).2.2 q h3 h4, (rotG_col hij c s b).2.2 q h3 h4, E_apply]
  have hstar : ∀ t : Prop, [Decidable t] →
      star (if t then 1 else 0 : ℍ[K]) = if t then 1 else 0 := fun t _ => by split_ifs <;> simp
  simp only [hstar, ite_and]
  split_ifs <;> simp

/-- `E^{ij}` is fixed by the rotation. -/
lemma Ad_rot_ij_one (hij : i ≠ j) {c s : K} (h : c ^ 2 + s ^ 2 = 1) :
    Ad (rotG i j c s) (E i j 1) = E i j 1 := by
  refine Matrix.ext fun a b => ?_
  rw [Ad_E_apply, (rotG_col hij c s a).1, (rotG_col hij c s b).1,
    (rotG_col hij c s a).2.1, (rotG_col hij c s b).2.1, E_apply]
  by_cases ha : a = i <;> by_cases ha' : a = j <;> by_cases hb : b = i <;>
    by_cases hb' : b = j <;>
  first
  | exact absurd (ha.symm.trans ha') hij
  | exact absurd (hb.symm.trans hb') hij
  | (ext <;> simp [ha, ha', hb, hb', hij, hij.symm] <;>
      (first | done | ring1 | linear_combination h | linear_combination (-1 : K) * h))

/-- An imaginary `S^{ij}` turns towards the diagonal. -/
lemma Ad_rot_ij_im (hij : i ≠ j) (c s : K) {u : ℍ[K]} (hu : u.re = 0) :
    Ad (rotG i j c s) (E i j u) = (c ^ 2 - s ^ 2) • E i j u + (2 * c * s) • Hd i j u := by
  refine Matrix.ext fun a b => ?_
  rw [Ad_E_apply, (rotG_col hij c s a).1, (rotG_col hij c s b).1,
    (rotG_col hij c s a).2.1, (rotG_col hij c s b).2.1]
  simp only [Matrix.add_apply, Matrix.smul_apply, E_apply, Hd_apply]
  by_cases ha : a = i <;> by_cases ha' : a = j <;> by_cases hb : b = i <;>
    by_cases hb' : b = j <;>
  first
  | exact absurd (ha.symm.trans ha') hij
  | exact absurd (hb.symm.trans hb') hij
  | (ext <;> simp [ha, ha', hb, hb', hij, hij.symm, hu] <;> ring1)

lemma omega_eq_w4' (p q : Fin n) : (omega p q : ExteriorAlgebra K (Mat K n)) =
    ιMulti K 4 ![E p q 1, E p q (unit 1), E p q (unit 2), E p q (unit 3)] := by
  rw [omega]
  congr 1
  funext k
  fin_cases k <;> rfl

/-- `ω_{qp} = -ω_{pq}`. -/
lemma omega_swap (p q : Fin n) : (omega q p : ExteriorAlgebra K (Mat K n)) = -omega p q := by
  have hE : ∀ u : ℍ[K], E q p u = -E p q (star u) := fun u => by
    change single q p u - single p q (star u) =
      -(single p q (star u) - single q p (star (star u)))
    rw [star_star]; abel
  have h : (E q p ∘ unit : Fin 4 → Mat K n) =
      fun k => (![-1, 1, 1, 1] : Fin 4 → K) k • (E p q ∘ unit) k := by
    funext k
    have h1 : star (unit k : ℍ[K]) = (star ∘ unit) k := rfl
    rw [Function.comp_apply, hE, h1, star_unit]
    fin_cases k <;> simp
  rw [omega, h]
  refine ((ιMulti (M := Mat K n) K 4).toMultilinearMap.map_smul_univ _ _).trans ?_
  rw [Fin.prod_univ_four, omega]
  simp

end Rotation

/-- A sum over pairs `p < q` of a symmetric function vanishing off the rows `i`, `j`. -/
lemma sum_pairs {ι' M : Type*} [Fintype ι'] [LinearOrder ι'] [AddCommMonoid M] {i j : ι'}
    (hij : i < j) (F : ι' → ι' → M) (hs : ∀ p q, F p q = F q p)
    (h0 : ∀ p q, p ≠ i → p ≠ j → q ≠ i → q ≠ j → F p q = 0) :
    (∑ p, ∑ q, if p < q then F p q else 0) =
      F i j + ∑ r : {r // r ≠ i ∧ r ≠ j}, (F i r + F j r) := by
  have split : ∀ G : ι' → M, ∑ p, G p = G i + (G j + ∑ r : {r // r ≠ i ∧ r ≠ j}, G r) := by
    intro G
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i),
      ← Finset.add_sum_erase _ _ (Finset.mem_erase.2 ⟨hij.ne', Finset.mem_univ j⟩)]
    congr 2
    refine Finset.sum_subtype _ (fun r => ?_) _
    simp [and_comm]
  rw [split]
  simp only [split fun q => if _ < q then F _ q else 0]
  have hr : ∀ r : {r // r ≠ i ∧ r ≠ j},
      (∑ q : {r // r ≠ i ∧ r ≠ j}, if (r : ι') < q then F r q else 0) = 0 := fun r =>
    Finset.sum_eq_zero fun q _ => by
      rw [h0 _ _ r.2.1 r.2.2 q.2.1 q.2.2, ite_self]
  simp only [hr, lt_irrefl, if_false, if_pos hij, if_neg hij.not_gt, zero_add, add_zero,
    add_assoc]
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  congr 1
  refine Finset.sum_congr rfl fun r _ => ?_
  rw [hs r i, hs r j]
  rcases lt_or_gt_of_ne r.2.1 with h1 | h1 <;> rcases lt_or_gt_of_ne r.2.2 with h2 | h2 <;>
    simp [h1, h2, h1.not_gt, h2.not_gt, add_comm]

section Rank

variable {K : Type*} [CommRing K] {n : ℕ} {i j : Fin n}

/-- `𝔰𝔭_2` part of the frame. -/
def frA (i j : Fin n) : (Fin 7 → K) →ₗ[K] Mat K n :=
  Fintype.linearCombination K ![E i j 1, E i j (unit 1), E i j (unit 2), E i j (unit 3),
    Hd i j (unit 1), Hd i j (unit 2), Hd i j (unit 3)]

/-- `V_{ir} ⊕ V_{jr}` part of the frame. -/
def frB (i j r : Fin n) : (Fin 8 → K) →ₗ[K] Mat K n :=
  Fintype.linearCombination K ![E i r 1, E i r (unit 1), E i r (unit 2), E i r (unit 3),
    E j r 1, E j r (unit 1), E j r (unit 2), E j r (unit 3)]

lemma lc_e {V : Type*} [AddCommGroup V] [Module K V] {k : ℕ} (v : Fin k → V) (a : Fin k) :
    Fintype.linearCombination K v (e a) = v a := by
  rw [e, Fintype.linearCombination_apply_single, one_smul]

/-- `x ↦ Ad_g x - x` on multivectors. -/
noncomputable def D (g : Mat K n) :
    ExteriorAlgebra K (Mat K n) →ₗ[K] ExteriorAlgebra K (Mat K n) :=
  (map (Ad g)).toLinearMap - LinearMap.id

lemma omega_eq_w4 (p q : Fin n) : (omega p q : ExteriorAlgebra K (Mat K n)) =
    w4 (E p q 1) (E p q (unit 1)) (E p q (unit 2)) (E p q (unit 3)) := omega_eq_w4' p q

lemma D_ij (hij : i ≠ j) {c s : K} (h : c ^ 2 + s ^ 2 = 1) :
    D (rotG i j c s) (omega i j) = map (frA i j) (xD (c ^ 2 - s ^ 2) (2 * c * s)) := by
  change map (Ad _) _ - _ = _
  rw [omega_eq_w4, map_w4, Ad_rot_ij_one hij h, Ad_rot_ij_im hij c s (by simp [unit]),
    Ad_rot_ij_im hij c s (by simp [unit]), Ad_rot_ij_im hij c s (by simp [unit]), xD, map_sub,
    map_w4, map_w4]
  simp only [map_add, map_smul, frA, lc_e]
  rfl

lemma D_r (hij : i ≠ j) (c s ε : K) {r : Fin n} (h1 : r ≠ i) (h2 : r ≠ j) :
    D (rotG i j c s) (omega i r + ε • omega j r) = map (frB i j r) (yW ε c s) := by
  change map (Ad _) _ - _ = _
  rw [omega_eq_w4, omega_eq_w4, map_add, map_smul, map_w4, map_w4]
  simp only [Ad_rot_ir hij c s h1 h2, Ad_rot_jr hij c s h1 h2, yW, map_sub, map_add, map_smul,
    map_w4, frB, lc_e]
  rfl

lemma D_pq (hij : i ≠ j) (c s : K) {p q : Fin n} (h1 : p ≠ i) (h2 : p ≠ j) (h3 : q ≠ i)
    (h4 : q ≠ j) : D (rotG i j c s) (omega p q) = 0 := by
  change map (Ad _) _ - _ = _
  rw [omega_eq_w4, map_w4]
  simp only [Ad_rot_pq hij c s h1 h2 h3 h4]
  exact sub_self _

/-- The sign of a pair of rows. -/
def sg (K : Type*) [CommRing K] (p q : Fin n) : K := if p < q then 1 else if q < p then -1 else 0

lemma sg_sq {p q : Fin n} (h : p ≠ q) : sg K p q * sg K p q = 1 := by
  rcases lt_or_gt_of_ne h with h | h <;> simp [sg, h, h.not_gt]

lemma sg_swap (p q : Fin n) : sg K q p = -sg K p q := by
  rcases lt_trichotomy p q with h | h | h
  · simp [sg, h, h.not_gt]
  · simp [sg, h]
  · simp [sg, h, h.not_gt]

/-- The frame `𝔰𝔭_2 ⊕ ⨁_r (V_{ir} ⊕ V_{jr}) → 𝔰𝔭_n`. -/
noncomputable def fr (i j : Fin n) :
    (Fin 7 → K) × ({r : Fin n // r ≠ i ∧ r ≠ j} → Fin 8 → K) →ₗ[K] Mat K n :=
  (frA i j).coprod (LinearMap.lsum K (fun _ => Fin 8 → K) K fun r => frB i j r)

lemma fr_apply (x : Fin 7 → K) (y : {r : Fin n // r ≠ i ∧ r ≠ j} → Fin 8 → K) (a b : Fin n) :
    fr i j (x, y) a b = frA i j x a b +
      ∑ r : {r : Fin n // r ≠ i ∧ r ≠ j}, frB i j r (y r) a b := by
  simp [fr, LinearMap.lsum_apply, Matrix.sum_apply]

lemma frB_apply_eq_zero {r : Fin n} (z : Fin 8 → K) {a b : Fin n} (ha : a ≠ r) (hb : b ≠ r) :
    frB i j r z a b = 0 := by
  simp [frB, Fintype.linearCombination_apply, Fin.sum_univ_succ, Matrix.add_apply, E_apply,
    ha, hb]

/-- The coordinates `E, S_i, S_j, S_k` and those of the other rows, read off the entries of a
matrix off the diagonal. -/
def offD (i j : Fin n) :
    Mat K n →ₗ[K] (Fin 4 → K) × ({r : Fin n // r ≠ i ∧ r ≠ j} → Fin 8 → K) where
  toFun X := (![(X i j).re, (X i j).imI, (X i j).imJ, (X i j).imK], fun r =>
    ![(X i r).re, (X i r).imI, (X i r).imJ, (X i r).imK,
      (X j r).re, (X j r).imI, (X j r).imJ, (X j r).imK])
  map_add' X Y := by
    refine Prod.ext (funext fun k => ?_) (funext fun r => funext fun k => ?_) <;>
      fin_cases k <;> rfl
  map_smul' t X := by
    refine Prod.ext (funext fun k => ?_) (funext fun r => funext fun k => ?_) <;>
      fin_cases k <;> rfl

/-- The coordinates of `H^{ij}`, read off the entry at `(j, j)`. -/
def onD (j : Fin n) : Mat K n →ₗ[K] (Fin 3 → K) where
  toFun X := ![(X j j).imI, (X j j).imJ, (X j j).imK]
  map_add' X Y := by funext k; fin_cases k <;> rfl
  map_smul' t X := by funext k; fin_cases k <;> rfl

/-- The entries off the diagonal give all coordinates except those of `H^{ij}`. -/
lemma offD_fr (hij : i ≠ j) (x : Fin 7 → K) (y : {r : Fin n // r ≠ i ∧ r ≠ j} → Fin 8 → K) :
    offD i j (fr i j (x, y)) = (![x 0, x 1, x 2, x 3], y) := by
  have hA0 : ∀ (z : Fin 7 → K) (a b : Fin n), b ≠ i → b ≠ j → frA i j z a b = 0 :=
    fun z a b hi hj => by
    simp [frA, Fintype.linearCombination_apply, Fin.sum_univ_succ, Matrix.add_apply, E_apply,
      Hd_apply, hi, hj]
  have hy : ∀ (r : {r : Fin n // r ≠ i ∧ r ≠ j}) (a : Fin n), (a = i ∨ a = j) →
      fr i j (x, y) a r = frB i j r (y r) a r := fun r a ha => by
    have hne : ∀ r' : {r : Fin n // r ≠ i ∧ r ≠ j}, a ≠ r' := fun r' => by
      rcases ha with rfl | rfl
      exacts [r'.2.1.symm, r'.2.2.symm]
    rw [fr_apply, hA0 _ _ _ r.2.1 r.2.2, zero_add, Finset.sum_eq_single r]
    · intro r' _ hr
      exact frB_apply_eq_zero _ (hne r') fun h' => hr (Subtype.ext h'.symm)
    · simp
  have hx : fr i j (x, y) i j = frA i j x i j := by
    rw [fr_apply, Finset.sum_eq_zero fun (r : {r : Fin n // r ≠ i ∧ r ≠ j}) _ =>
      frB_apply_eq_zero _ r.2.1.symm r.2.2.symm, add_zero]
  refine Prod.ext (funext fun k => ?_) (funext fun r => funext fun k => ?_)
  · simp only [offD, LinearMap.coe_mk, AddHom.coe_mk, hx]
    fin_cases k <;>
      simp [frA, Fintype.linearCombination_apply, Fin.sum_univ_succ, Matrix.add_apply, E_apply,
        Hd_apply, hij, hij.symm, unit]
  · simp only [offD, LinearMap.coe_mk, AddHom.coe_mk, hy r i (Or.inl rfl), hy r j (Or.inr rfl)]
    fin_cases k <;>
      simp [frB, Fintype.linearCombination_apply, Fin.sum_univ_succ, Matrix.add_apply, E_apply,
        hij, hij.symm, r.2.1, r.2.2, r.2.1.symm, r.2.2.symm, unit]

lemma onD_fr (hij : i ≠ j) (x : Fin 7 → K) (y : {r : Fin n // r ≠ i ∧ r ≠ j} → Fin 8 → K) :
    onD j (fr i j (x, y)) = ![x 4, x 5, x 6] := by
  have hx : fr i j (x, y) j j = frA i j x j j := by
    rw [fr_apply, Finset.sum_eq_zero fun (r : {r : Fin n // r ≠ i ∧ r ≠ j}) _ =>
      frB_apply_eq_zero _ r.2.2.symm r.2.2.symm, add_zero]
  funext k
  simp only [onD, LinearMap.coe_mk, AddHom.coe_mk, hx]
  fin_cases k <;>
    simp [frA, Fintype.linearCombination_apply, Fin.sum_univ_succ, Matrix.add_apply, E_apply,
      Hd_apply, hij.symm, unit]

/-- `K⁴ ⊕ K³ → K⁷`. -/
def join (K : Type*) [CommRing K] : (Fin 4 → K) × (Fin 3 → K) →ₗ[K] (Fin 7 → K) where
  toFun z := ![z.1 0, z.1 1, z.1 2, z.1 3, z.2 0, z.2 1, z.2 2]
  map_add' x y := by funext k; fin_cases k <;> rfl
  map_smul' r x := by funext k; fin_cases k <;> rfl

/-- The frame has a left inverse, over every commutative ring. -/
lemma fr_left_inverse (hij : i ≠ j) :
    ((join K ∘ₗ (LinearMap.fst K _ _ ∘ₗ offD i j).prod (onD j)).prod
      (LinearMap.snd K _ _ ∘ₗ offD i j)) ∘ₗ fr (K := K) i j = LinearMap.id := by
  refine LinearMap.ext fun ⟨x, y⟩ => ?_
  change (join K ((offD i j (fr i j (x, y))).1, onD j (fr i j (x, y))),
    (offD i j (fr i j (x, y))).2) = (x, y)
  rw [offD_fr hij, onD_fr hij]
  refine Prod.ext (funext fun k => ?_) rfl
  fin_cases k <;> rfl

lemma map_map' {V W Z : Type*} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
    [AddCommGroup Z] [Module K Z] (ψ : W →ₗ[K] Z) (φ : V →ₗ[K] W) (x : ExteriorAlgebra K V) :
    map ψ (map φ x) = map (ψ ∘ₗ φ) x := by
  rw [← map_comp_map, AlgHom.comp_apply]

lemma map_smul' {V W : Type*} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
    (φ : V →ₗ[K] W) (r : K) (x : ExteriorAlgebra K V) : map φ (r • x) = r • map φ x :=
  map_smul _ _ _

lemma smul_split {A : Type*} [AddCommMonoid A] [Module K A] (T : A →ₗ[K] A) {σ : K}
    (h : σ * σ = 1) (τ : K) (x y : A) :
    σ • T x + τ • T y = σ • T (x + (σ * τ) • y) := by
  rw [map_add, map_smul, smul_add, smul_smul, ← mul_assoc, h, one_mul]

lemma D_r' (hij : i ≠ j) (c s : K) {r : Fin n} (h1 : r ≠ i) (h2 : r ≠ j) :
    sg K i r • D (rotG i j c s) (omega i r) + sg K j r • D (rotG i j c s) (omega j r) =
      map (frB i j r) (sg K i r • yW (sg K i r * sg K j r) c s) := by
  have h3 := smul_split (D (rotG i j c s)) (sg_sq (K := K) h1.symm) (sg K j r) (omega i r)
    (omega j r)
  rw [D_r hij c s _ h1 h2] at h3
  rw [h3, map_smul']

/-- `κ` at the rotation in the rows `i < j`, in the frame. -/
theorem kappaR_rotG (hij : i < j) {c s : K} (h : c ^ 2 + s ^ 2 = 1) :
    kappaR (rotG i j c s) = map (fr i j)
      (map (LinearMap.inl K (Fin 7 → K) ({r : Fin n // r ≠ i ∧ r ≠ j} → Fin 8 → K))
          (xD (c ^ 2 - s ^ 2) (2 * c * s)) +
        ∑ r : {r : Fin n // r ≠ i ∧ r ≠ j},
          map (LinearMap.inr K (Fin 7 → K) ({r : Fin n // r ≠ i ∧ r ≠ j} → Fin 8 → K) ∘ₗ
            LinearMap.single K (fun _ => Fin 8 → K) r)
            (sg K i r • yW (sg K i r * sg K j r) c s)) := by
  have h1 : kappaR (rotG i j c s) = D (rotG i j c s) (Lam K n) := rfl
  have h2 : D (rotG i j c s) (Lam K n) = ∑ p, ∑ q, if p < q then
      sg K p q • D (rotG i j c s) (omega p q) else 0 := by
    rw [Lam, map_sum]
    refine Finset.sum_congr rfl fun p _ => ?_
    rw [map_sum]
    refine Finset.sum_congr rfl fun q _ => ?_
    split_ifs with hpq
    · rw [sg, if_pos hpq, one_smul]
    · exact map_zero _
  rw [h1, h2, sum_pairs hij (fun p q => sg K p q • D (rotG i j c s) (omega p q))
    (fun p q => by dsimp only; rw [sg_swap q p, omega_swap q p, map_neg, smul_neg, neg_smul, neg_neg])
    (fun p q a b c' d => by dsimp only; rw [D_pq hij.ne c s a b c' d, smul_zero]), map_add, map_sum]
  congr 1
  · rw [D_ij hij.ne h, sg, if_pos hij, one_smul, map_map']
    congr 2
    exact (LinearMap.coprod_inl _ _).symm
  · refine Finset.sum_congr rfl fun r _ => ?_
    have h3 : fr i j ∘ₗ (LinearMap.inr K (Fin 7 → K) ({r : Fin n // r ≠ i ∧ r ≠ j} → Fin 8 → K) ∘ₗ
        LinearMap.single K (fun _ => Fin 8 → K) r) = frB i j r := by
      rw [← LinearMap.comp_assoc, fr, LinearMap.coprod_inr]
      refine LinearMap.ext fun v => ?_
      rw [LinearMap.comp_apply, LinearMap.lsum_apply, LinearMap.sum_apply,
        Finset.sum_eq_single r]
      · simp
      · intro r' _ hr; simp [Pi.single_eq_of_ne hr]
      · simp
    rw [map_map', h3]
    exact D_r' hij.ne c s r.2.1 r.2.2

lemma finrank_rows [Nontrivial K] (hij : i ≠ j) :
    Module.finrank K ({r : Fin n // r ≠ i ∧ r ≠ j} → Fin 8 → K) = 8 * (n - 2) := by
  have hcard : Fintype.card {r : Fin n // r ≠ i ∧ r ≠ j} = n - 2 := by
    rw [Fintype.card_subtype]
    have : (Finset.univ.filter fun r : Fin n => r ≠ i ∧ r ≠ j) = ({i, j} : Finset (Fin n))ᶜ := by
      ext r; simp
    rw [this, Finset.card_compl, Finset.card_pair hij, Fintype.card_fin]
  rw [Module.finrank_pi_fintype K]
  simp only [Module.finrank_fin_fun, Finset.sum_const, Finset.card_univ, hcard, smul_eq_mul,
    mul_comm]

/-- The parts of `κ` in `V_{ir} ⊕ V_{jr}` have full rank. -/
lemma full_rows (hij : i < j) {c s : K} (h : c ^ 2 + s ^ 2 = 1)
    (hc : c ∈ K⁰) (hs : s ∈ K⁰) (hm : ∀ r, i < r → r < j → 1 + 3 * s ^ 2 ∈ K⁰)
    (r : {r : Fin n // r ≠ i ∧ r ≠ j}) :
    Full (contrSpan (sg K i r • yW (sg K i r * sg K j r) c s)) := by
  have hsi : sg K i r ∈ K⁰ := (IsUnit.of_mul_eq_one (a := _) _ (sg_sq r.2.1.symm)).mem_nonZeroDivisors
  refine Full.smul ?_ hsi
  have hcase : sg K i r * sg K j r = 1 ∨
      (sg K i r * sg K j r = -1 ∧ 1 + 3 * s ^ 2 ∈ K⁰) := by
    rcases lt_or_gt_of_ne r.2.1 with h1 | h1 <;> rcases lt_or_gt_of_ne r.2.2 with h3 | h3
    · left; simp [sg, h1, h3, h1.not_gt, h3.not_gt]
    · exact absurd (h1.trans hij) h3.not_gt
    · right; exact ⟨by simp [sg, h1, h3, h3.not_gt], hm r h1 h3⟩
    · left; simp [sg, h1, h3]
  have hc' : c ^ 2 = 1 - s ^ 2 := by linear_combination h
  have e4 : c ^ 4 = (1 - s ^ 2) ^ 2 := by rw [← hc']; ring
  rcases hcase with he | ⟨he, h3⟩
  · rw [he]
    refine full_yW (by ring) ?_
    have : (1 - c ^ 4 - 1 * s ^ 4) ^ 2 + (c * s * (1 * s ^ 2 - c ^ 2)) ^ 2 = c ^ 2 * s ^ 2 := by
      rw [mul_pow, mul_pow, e4, hc']; ring
    rw [this]
    exact Submonoid.mul_mem _ (Submonoid.pow_mem _ hc 2) (Submonoid.pow_mem _ hs 2)
  · rw [he]
    refine full_yW (by ring) ?_
    have : (1 - c ^ 4 - -1 * s ^ 4) ^ 2 + (c * s * (-1 * s ^ 2 - c ^ 2)) ^ 2 =
        s ^ 2 * (1 + 3 * s ^ 2) := by
      rw [mul_pow, mul_pow, e4, hc']; ring
    rw [this]
    exact Submonoid.mul_mem _ (Submonoid.pow_mem _ hs 2) h3

/-- **The rank of `κ` at a rotation in two rows** is `7 + 8 (n - 2)`, over every commutative ring
in which `2`, `c` and `s` are nonzerodivisors. For rows with a row between them `1 + 3 s²` must
also be a nonzerodivisor, which holds in every ordered ring. -/
theorem rank_kappaR_rotG [Nontrivial K] (h2 : (2 : K) ∈ K⁰) (hij : i < j) {c s : K}
    (h : c ^ 2 + s ^ 2 = 1) (hc : c ∈ K⁰) (hs : s ∈ K⁰)
    (hm : ∀ r, i < r → r < j → 1 + 3 * s ^ 2 ∈ K⁰) :
    rank (kappaR (rotG i j c s)) = 7 + 8 * (n - 2) := by
  rw [kappaR_rotG hij h, rank_map (fr_left_inverse hij.ne), rank,
    (full_sum (full_xD (Submonoid.mul_mem _ (Submonoid.mul_mem _ h2 hc) hs))
      (full_rows hij h hc hs hm)).finrank_eq, Module.finrank_prod, finrank_rows hij.ne,
    Module.finrank_fin_fun]

/-- Over an ordered commutative ring the rank is `7 + 8 (n - 2)` for every pair of rows. -/
theorem rank_kappaR_rotG_of_ordered {F : Type*} [CommRing F] [LinearOrder F]
    [IsStrictOrderedRing F] (hij : i < j) {c s : F} (h : c ^ 2 + s ^ 2 = 1) (hc : c ≠ 0)
    (hs : s ≠ 0) : rank (kappaR (rotG i j c s)) = 7 + 8 * (n - 2) :=
  rank_kappaR_rotG (mem_nonZeroDivisors_of_ne_zero two_ne_zero) hij h
    (mem_nonZeroDivisors_of_ne_zero hc) (mem_nonZeroDivisors_of_ne_zero hs) fun _ _ _ =>
      mem_nonZeroDivisors_of_ne_zero (by positivity)

/-- **For every `n ≥ 2` there is a point of `Sp(n)` at which `κ` has odd rank**; so the values of
`κ` there do not span a space whose dimension is a multiple of four. -/
theorem exists_odd_rank (hn : 2 ≤ n) :
    ∃ g : Mat ℝ n, IsSp g ∧ rank (kappaR g) = 7 + 8 * (n - 2) ∧ Odd (rank (kappaR g)) := by
  have hij : (⟨0, by omega⟩ : Fin n) < ⟨1, by omega⟩ := by simp [Fin.lt_def]
  have hu : (3 / 5 : ℝ) ^ 2 + (4 / 5) ^ 2 = 1 := by norm_num
  have hr := rank_kappaR_rotG_of_ordered hij hu (by norm_num) (by norm_num)
  refine ⟨rotG ⟨0, by omega⟩ ⟨1, by omega⟩ (3 / 5) (4 / 5), extG_mem ?_ (rot2_mem hu), hr, ?_⟩
  · intro a b
    fin_cases a <;> fin_cases b <;> simp
  · rw [hr]
    exact ⟨3 + 4 * (n - 2), by ring⟩

/-! ### `ℵ` on `Σ\Sp(n)`: Theorem 5.7 for every `n ≥ 3` -/

/-- `ℵ` at `Σ g`, in `⋀⁴(𝔤𝔩_n(ℍ) / 𝔰)`. -/
noncomputable def alephR (g : Mat K n) : ExteriorAlgebra K (Mat K n ⧸ diagS K n) :=
  map (diagS K n).mkQ (kappaR g)

/-- Forget the diagonal coordinates. -/
def pr47 : (Fin 7 → K) →ₗ[K] (Fin 4 → K) where
  toFun x := ![x 0, x 1, x 2, x 3]
  map_add' x y := by funext k; fin_cases k <;> simp
  map_smul' r x := by funext k; fin_cases k <;> simp

/-- Extend by zero diagonal coordinates. -/
def in47 : (Fin 4 → K) →ₗ[K] (Fin 7 → K) where
  toFun x := ![x 0, x 1, x 2, x 3, 0, 0, 0]
  map_add' x y := by funext k; fin_cases k <;> simp
  map_smul' r x := by funext k; fin_cases k <;> simp

/-- The frame of `𝔰𝔭_n / 𝔰`. -/
noncomputable def frQ (i j : Fin n) :
    (Fin 4 → K) × ({r : Fin n // r ≠ i ∧ r ≠ j} → Fin 8 → K) →ₗ[K] Mat K n ⧸ diagS K n :=
  (diagS K n).mkQ ∘ₗ fr i j ∘ₗ in47.prodMap LinearMap.id

lemma diagS_le_ker_offD (hij : i ≠ j) : diagS K n ≤ LinearMap.ker (offD i j) := by
  rintro X ⟨h, -⟩
  rw [LinearMap.mem_ker]
  refine Prod.ext (funext fun k => ?_) (funext fun r => funext fun k => ?_)
  · simp only [offD, LinearMap.coe_mk, AddHom.coe_mk, h i j hij]
    fin_cases k <;> rfl
  · simp only [offD, LinearMap.coe_mk, AddHom.coe_mk, h i r r.2.1.symm, h j r r.2.2.symm]
    fin_cases k <;> rfl

/-- The frame of `𝔰𝔭_n / 𝔰` has a left inverse, over every commutative ring. -/
lemma frQ_left_inverse (hij : i ≠ j) :
    (diagS K n).liftQ (offD i j) (diagS_le_ker_offD hij) ∘ₗ frQ (K := K) i j =
      LinearMap.id := by
  refine LinearMap.ext fun ⟨x, y⟩ => ?_
  change offD i j (fr i j (in47 x, y)) = (x, y)
  rw [offD_fr hij]
  refine Prod.ext (funext fun k => ?_) rfl
  fin_cases k <;> rfl

lemma Hd_mem {u : ℍ[K]} (hu : star u = -u) : Hd i j u ∈ diagS K n := by
  refine ⟨fun p q hpq => ?_, fun p => ?_⟩
  · rw [Hd_apply, if_neg fun h => hpq (h.1.trans h.2.symm),
      if_neg fun h => hpq (h.1.trans h.2.symm), sub_zero]
  · rw [Hd_apply]
    split_ifs <;> simp [hu]

/-- The frame of `𝔰𝔭_n` descends to that of `𝔰𝔭_n / 𝔰`. -/
lemma mkQ_fr : (diagS K n).mkQ ∘ₗ fr i j = frQ i j ∘ₗ pr47.prodMap LinearMap.id := by
  refine LinearMap.ext fun ⟨x, y⟩ => ?_
  refine (Submodule.Quotient.eq _).2 ?_
  have h : fr i j (x, y) - fr i j (in47 (pr47 x), y) =
      x 4 • Hd i j (unit 1) + x 5 • Hd i j (unit 2) + x 6 • Hd i j (unit 3) := by
    rw [← map_sub]
    have h1 : ((x, y) - (in47 (pr47 x), y) :
        (Fin 7 → K) × ({r : Fin n // r ≠ i ∧ r ≠ j} → Fin 8 → K)) =
        (x - in47 (pr47 x), 0) := by simp
    rw [h1, fr, LinearMap.coprod_apply, map_zero, add_zero, frA,
      Fintype.linearCombination_apply]
    simp [Fin.sum_univ_succ, in47, pr47, add_assoc]
  change fr i j (x, y) - fr i j (in47 (pr47 x), y) ∈ _
  rw [h]
  have hu : ∀ k : Fin 3, star (unit k.succ : ℍ[K]) = -unit k.succ := fun k =>
    (congrFun star_unit k.succ).trans (by fin_cases k <;> rfl)
  exact add_mem (add_mem (Submodule.smul_mem _ _ (Hd_mem (hu 0)))
    (Submodule.smul_mem _ _ (Hd_mem (hu 1)))) (Submodule.smul_mem _ _ (Hd_mem (hu 2)))

lemma map_pr47_xD (a b : K) :
    map pr47 (xD a b) = (a ^ 3 - 1) • w4 (e 0) (e 1) (e 2) (e 3) := by
  have h0 : pr47 (e 0 : Fin 7 → K) = e 0 := by funext k; fin_cases k <;> simp [pr47, e]
  have h1 : pr47 (e 1 : Fin 7 → K) = e 1 := by funext k; fin_cases k <;> simp [pr47, e]
  have h2 : pr47 (e 2 : Fin 7 → K) = e 2 := by funext k; fin_cases k <;> simp [pr47, e]
  have h3 : pr47 (e 3 : Fin 7 → K) = e 3 := by funext k; fin_cases k <;> simp [pr47, e]
  have h4 : pr47 (e 4 : Fin 7 → K) = 0 := by funext k; fin_cases k <;> simp [pr47, e]
  have h5 : pr47 (e 5 : Fin 7 → K) = 0 := by funext k; fin_cases k <;> simp [pr47, e]
  have h6 : pr47 (e 6 : Fin 7 → K) = 0 := by funext k; fin_cases k <;> simp [pr47, e]
  rw [xD, map_sub, map_w4, map_w4]
  simp only [map_add, map_smul, h0, h1, h2, h3, h4, h5, h6, smul_zero, add_zero]
  have h : w4 (e 0) (a • e 1) (a • e 2) (a • e 3) =
      a ^ 3 • (w4 (e 0) (e 1) (e 2) (e 3) : ExteriorAlgebra K (Fin 4 → K)) := by
    have := (ιMulti (M := Fin 4 → K) K 4).toMultilinearMap.map_smul_univ ![1, a, a, a]
      ![e 0, e 1, e 2, e 3]
    rw [Fin.prod_univ_four] at this
    refine Eq.trans ?_ (this.trans ?_)
    · rw [w4]
      refine congrArg (ιMulti K 4) ?_
      funext k
      fin_cases k <;> simp
    · rw [w4]
      congr 1
      simp only [Matrix.cons_val]
      ring
  rw [h, sub_smul, one_smul]

lemma full_vol {t : K} (ht : t ∈ K⁰) :
    Full (contrSpan (t • w4 (e 0) (e 1) (e 2) (e 3) : ExteriorAlgebra K (Fin 4 → K))) := by
  refine Full.smul ?_ ht
  set S := contrSpan (w4 (e 0) (e 1) (e 2) (e 3) : ExteriorAlgebra K (Fin 4 → K)) with hS
  have mem : ∀ α β γ, contrVec (w4 (e 0) (e 1) (e 2) (e 3)) α β γ ∈ S := contrVec_mem _
  have h0 : contrVec (w4 (e 0) (e 1) (e 2) (e 3)) (ec 1) (ec 2) (ec 3) =
      -(e 0 : Fin 4 → K) := by
    rw [contr_w4]; simp (config := { decide := true }) [det3, ec_e]
  have h1 : contrVec (w4 (e 0) (e 1) (e 2) (e 3)) (ec 0) (ec 2) (ec 3) =
      (e 1 : Fin 4 → K) := by
    rw [contr_w4]; simp (config := { decide := true }) [det3, ec_e]
  have h2 : contrVec (w4 (e 0) (e 1) (e 2) (e 3)) (ec 0) (ec 1) (ec 3) =
      -(e 2 : Fin 4 → K) := by
    rw [contr_w4]; simp (config := { decide := true }) [det3, ec_e]
  have h3 : contrVec (w4 (e 0) (e 1) (e 2) (e 3)) (ec 0) (ec 1) (ec 2) =
      (e 3 : Fin 4 → K) := by
    rw [contr_w4]; simp (config := { decide := true }) [det3, ec_e]
  refine full_of_e (Submonoid.one_mem _) fun k => ?_
  rw [one_smul]
  fin_cases k
  exacts [S.neg_mem_iff.1 (h0 ▸ mem _ _ _), h1 ▸ mem _ _ _, S.neg_mem_iff.1 (h2 ▸ mem _ _ _),
    h3 ▸ mem _ _ _]

/-- **The rank of `ℵ` at a rotation in two rows** is `4 + 8 (n - 2)`, over every commutative
ring in which `c`, `s`, `(c² - s²)³ - 1` and, for rows with a row between them, `1 + 3 s²` are
nonzerodivisors. -/
theorem rank_alephR_rotG [Nontrivial K] (hij : i < j) {c s : K} (h : c ^ 2 + s ^ 2 = 1)
    (hc : c ∈ K⁰) (hs : s ∈ K⁰) (hL : (c ^ 2 - s ^ 2) ^ 3 - 1 ∈ K⁰)
    (hm : ∀ r, i < r → r < j → 1 + 3 * s ^ 2 ∈ K⁰) :
    rank (alephR (rotG i j c s)) = 4 + 8 * (n - 2) := by
  have hz : alephR (rotG i j c s) = map (frQ i j)
      (map (LinearMap.inl K (Fin 4 → K) ({r : Fin n // r ≠ i ∧ r ≠ j} → Fin 8 → K))
          (((c ^ 2 - s ^ 2) ^ 3 - 1) • w4 (e 0) (e 1) (e 2) (e 3)) +
        ∑ r : {r : Fin n // r ≠ i ∧ r ≠ j},
          map (LinearMap.inr K (Fin 4 → K) ({r : Fin n // r ≠ i ∧ r ≠ j} → Fin 8 → K) ∘ₗ
            LinearMap.single K (fun _ => Fin 8 → K) r)
            (sg K i r • yW (sg K i r * sg K j r) c s)) := by
    rw [alephR, kappaR_rotG hij h, map_map', mkQ_fr, ← map_map', map_add, map_sum, map_map',
      ← map_pr47_xD _ (2 * c * s), map_map']
    congr 2
    refine Finset.sum_congr rfl fun r _ => ?_
    rw [map_map']
    exact congrArg (fun φ => map φ _)
      (LinearMap.ext fun v => Prod.ext (LinearMap.map_zero (pr47 (K := K))) rfl)
  rw [hz, rank_map (frQ_left_inverse hij.ne), rank,
    (full_sum (full_vol hL) (full_rows hij h hc hs hm)).finrank_eq,
    Module.finrank_prod, finrank_rows hij.ne, Module.finrank_fin_fun]

/-- Over an ordered commutative ring the rank of `ℵ` is `4 + 8 (n - 2)` for every pair of rows. -/
theorem rank_alephR_rotG_of_ordered {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    (hij : i < j) {c s : F} (h : c ^ 2 + s ^ 2 = 1) (hc : c ≠ 0) (hs : s ≠ 0) :
    rank (alephR (rotG i j c s)) = 4 + 8 * (n - 2) := by
  refine rank_alephR_rotG hij h (mem_nonZeroDivisors_of_ne_zero hc)
    (mem_nonZeroDivisors_of_ne_zero hs) (mem_nonZeroDivisors_of_ne_zero fun h1 => ?_)
    fun _ _ _ => mem_nonZeroDivisors_of_ne_zero (by positivity)
  have h2 : c ^ 2 - s ^ 2 = 1 := by
    have h3 : (c ^ 2 - s ^ 2) ^ 3 = 1 ^ 3 := by rw [sub_eq_zero.1 h1, one_pow]
    exact (Odd.strictMono_pow (by decide : Odd 3)).injective h3
  have h4 : 2 * s ^ 2 = 0 := by linear_combination h - h2
  exact hs (by simpa using h4)

/-- **Theorem 5.7 of [fothleitner2003] as printed, for every `n`**, read through the rank of `ℵ`:
at a rotation in the neighbouring rows `i, i + 1` that is not diagonal the leaf is the
four-dimensional Bruhat cell of `(i, i + 1)`, so `ℵ` has rank `4`.
-- Ref: [fothleitner2003, Theorem 5.7]
Erratum: E5.3 (as printed). False for every `n ≥ 3`: see `theorem_5_7_false`. -/
theorem theorem_5_7_as_printed (n : ℕ) (i j : Fin n) (hij : (i : ℕ) + 1 = j) (c s : ℝ)
    (h : c ^ 2 + s ^ 2 = 1) (hs : s ≠ 0) : rank (alephR (rotG i j c s)) = 4 := by
  sorry

/-- **Theorem 5.7 is false for every `n ≥ 3` and every pair of neighbouring rows**: at
`c = 3/5`, `s = 4/5` the rank is `4 + 8 (n - 2)`, the dimension of the span of `V_{ij}` and all
`V_{ir}`, `V_{jr}`. -/
theorem theorem_5_7_false (hn : 3 ≤ n) (hij : (i : ℕ) + 1 = j) :
    ¬ ∀ c s : ℝ, c ^ 2 + s ^ 2 = 1 → s ≠ 0 → rank (alephR (rotG i j c s)) = 4 := by
  intro h
  have hlt : i < j := by rw [Fin.lt_def]; omega
  have hu : (3 / 5 : ℝ) ^ 2 + (4 / 5) ^ 2 = 1 := by norm_num
  have h1 := h _ _ hu (by norm_num)
  rw [rank_alephR_rotG_of_ordered hlt hu (by norm_num) (by norm_num)] at h1
  omega

end Rank

end FothLeitner2003.LeafRank
