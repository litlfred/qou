import HeckeTemperleyLieb.TLPathModules

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The modules over the algebra of a graph, and which of them are local

`B` is the algebra that represents the closed functions at the vertex `v` of a bipartite graph.

* `exists_smul_twist`, `eq_zero_of_twist`: the twist of the object `M` that represents the paths
  from `v` to `c` is a scalar when all simple summands have the same twist, and no non-zero
  multiple of it is a scalar when two simple summands have twists with an invertible difference;
* `isUnit_sub`: the twists of `V_i` and `V_j`, with `i ≡ j` modulo `2`, differ by a unit when
  `(i - j)(i + j + 2) / 4` is not a multiple of `k + 2`;
* `modules`: every module over `B` is a direct summand of a sum of the modules of the vertices;
* `isModuleList`: these modules have scalar endomorphisms and no morphisms between different ones,
  and every local module is a direct summand of a sum of the local ones among them;
* `exists_isModuleList`: the same, with the hypotheses read from the table of multiplicities.

-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, §4 and §6
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLPathPresheaf

open CategoryTheory MonoidalCategory Finset _root_.MathlibExt Module
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebPath QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLGluedBraided
open IdempotentRankAtStalk

section Units

variable {K : Type*} [CommRing K] {δ q : K} (hq : IsUnit q)
  (hδ : δ = q ^ 2 + Ring.inverse q ^ 2)

include hq hδ in
/-- The quantum integer as a geometric sum. -/
theorem qint_mul_pow (n : ℕ) :
    qint δ (n + 1) * q ^ (2 * n) = ∑ j ∈ range (n + 1), (q ^ 4) ^ j := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have h2 : δ * q ^ 2 = q ^ 4 + 1 := by
    rw [hδ]; linear_combination (q * Ring.inverse q + 1) * h1
  induction n using Nat.twoStepInduction with
  | zero => simp
  | one => simp [qint_two, h2, sum_range_succ, add_comm]
  | more n ih1 ih2 =>
    rw [sum_range_succ, ← ih2]
    rw [sum_range_succ, ← ih1] at ih2
    rw [show n + 2 + 1 = n + 1 + 2 from rfl, qint_add_two δ (n + 1)]
    have e1 : 2 * (n + 2) = 2 * n + 4 := by ring
    have e2 : 2 * (n + 1) = 2 * n + 2 := by ring
    rw [e2] at ih2 ⊢
    rw [e1, pow_succ _ (n + 1), pow_add]
    rw [pow_add] at ih2 ⊢
    linear_combination (qint δ (n + 1 + 1) * q ^ (2 * n) * q ^ 2) * h2 + q ^ 4 * ih2

variable {k : ℕ} (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1))) (h0 : qint δ (k + 2) = 0)
  (hℓ : IsUnit (2 * ((k : K) + 2)))

include hq hδ h0 hℓ in
/-- `q⁴ - 1` is a unit: it divides `k + 2`. -/
theorem isUnit_pow_four_sub : IsUnit (q ^ 4 - 1) := by
  have h1 : ∑ j ∈ range (k + 1 + 1), (q ^ 4) ^ j = 0 := by
    rw [← qint_mul_pow hq hδ, h0, zero_mul]
  have h2 : (q ^ 4 - 1) ∣ (k : K) + 2 := by
    have h3 : ∑ j ∈ range (k + 1 + 1), ((q ^ 4) ^ j - 1) = -((k : K) + 2) := by
      rw [sum_sub_distrib, h1]
      simp; ring
    rw [← dvd_neg, ← h3]
    exact dvd_sum fun j _ => by simpa using sub_dvd_pow_sub_pow (q ^ 4) 1 j
  exact isUnit_of_dvd_unit h2 (isUnit_of_mul_isUnit_right hℓ)

/-- The twist of `V_i`. -/
def θval (ι q : K) (i : ℕ) : K := ι ^ (i * i) * q ^ (i * (i + 2))

include hU hq hδ h0 hℓ in
/-- **The difference of two twists is a unit.** -/
theorem isUnit_sub {ι : K} (hι : ι ^ 2 = -1) {i j m : ℕ} (hij : i % 2 = j % 2)
    (hm : i * (i + 2) = j * (j + 2) + 4 * m) (hm1 : 1 ≤ m) (hmk : m ≤ k + 1) :
    IsUnit (θval ι q i - θval ι q j) := by
  have h4 : ι ^ 4 = 1 := by linear_combination (ι ^ 2 - 1) * hι
  have hιu : IsUnit ι := IsUnit.of_mul_eq_one (a := ι) (-ι) (by linear_combination -hι)
  have hsq : ∀ n, ι ^ (n * n) = ι ^ (n % 2) := fun n => by
    obtain ⟨a, ha⟩ : ∃ a, n = 2 * a + n % 2 := ⟨n / 2, by omega⟩
    have : n * n = 4 * (a * a + a * (n % 2)) + (n % 2) * (n % 2) := by
      conv_lhs => rw [ha]
      ring
    rw [this, pow_add, pow_mul, h4, one_pow, one_mul]
    rcases Nat.mod_two_eq_zero_or_one n with h | h <;> rw [h]
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  have h5 : q ^ (4 * (n + 1)) - 1 = qint δ (n + 1) * q ^ (2 * n) * (q ^ 4 - 1) := by
    rw [qint_mul_pow hq hδ, geom_sum_mul, pow_mul]
  have h6 : θval ι q i - θval ι q j =
      ι ^ (j % 2) * q ^ (j * (j + 2)) * (qint δ (n + 1) * q ^ (2 * n) * (q ^ 4 - 1)) := by
    rw [← h5, θval, θval, hsq, hsq, hij, hm, pow_add]; ring
  rw [h6]
  exact ((hιu.pow _).mul (hq.pow _)).mul (((hU n (by omega)).mul (hq.pow _)).mul
    (isUnit_pow_four_sub hq hδ h0 hℓ))

end Units

variable {K : Type*} [CommRing K] {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop}
  [DecidableRel A] {w : V → V → K} {δ ε : K} {T : MarkovTower δ ε} (H : GraphAction T A w)
  (hε : δ * ε = 1) {μ : V → Kˣ} (hμ : ∀ a x, A a x → w a x = ((μ x * (μ a)⁻¹ : Kˣ) : K))
  {s : V → ℕ} (hs : ∀ a x, A a x → (s a + s x) % 2 = 1) (hs1 : ∀ a, s a ≤ 1)
  {k : ℕ} (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)))
  {q ι : K} (hq : IsUnit q) (hδ : δ = q ^ 2 + Ring.inverse q ^ 2) (hι : ι ^ 2 = -1)
  (h0 : qint δ (k + 2) = 0) (hz : (-q ^ 2) ^ (k + 2) = -1) (hℓ : IsUnit (2 * ((k : K) + 2)))
  {v : V}

section Twist

variable {c : V} {M : TLMonObj T hε} (S : (pathCat H hε hμ hs hs1).Rep v c M)

include hU in
/-- The twist of `M` on an element over `V_i`. -/
theorem res_twist {i : ℕ} (hi : i ≤ k) (a : segs H hε v c (obj T hε hU i (by omega))) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
    (segLin H hε v c).res (S.lift a ≫ BalancedCategory.twist M) S.e = θval ι q i • a := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  rw [← BalancedCategory.twist_naturality, twist_obj hq hδ hι hU i hi, Linear.smul_comp,
    Category.id_comp, (segLin H hε v c).res_smul]
  exact congrArg _ (S.res_lift a)

include S hz hℓ h0 in
/-- **The twist of `M` is a scalar** when all `V_i` that carry an element have the same twist. -/
theorem exists_smul_twist {z : K}
    (h : ∀ i (hi : i ≤ k), (∀ a : segs H hε v c (obj T hε hU i (by omega)), a = 0) ∨
      θval ι q i = z) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
    BalancedCategory.twist M = z • 𝟙 M := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  have hM := isModularFamily (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ
  obtain ⟨J, _, u, x, hux⟩ := IsModularFamily.exists_sum_of_mem_factoring (hM.dominates M)
  have key : ∀ (l : Fin (k + 1)) (f : obj T hε hU l (by omega) ⟶ M),
      f ≫ BalancedCategory.twist M = f ≫ (z • 𝟙 M) := fun l f => S.hom_ext (by
    have h1 : f = S.lift ((segLin H hε v c).res f S.e) := S.hom_ext (S.res_lift _).symm
    rw [h1]
    refine (res_twist H hε hμ hs hs1 hU hq hδ hι S l.is_le _).trans ?_
    rw [Linear.comp_smul, Category.comp_id]
    refine Eq.trans ?_ ((segLin H hε v c).res_smul _ _ _).symm
    rw [show (segLin H hε v c).res (S.lift _) S.e = _ from S.res_lift _]
    rcases h l l.is_le with h2 | h2
    · rw [h2 ((segLin H hε v c).res f S.e), smul_zero, smul_zero]
    · rw [h2])
  have h1 : ∀ f : M ⟶ M, f = ∑ l, ∑ t, u l t ≫ x l t ≫ f := fun f => by
    conv_lhs => rw [← Category.id_comp f, hux]
    simp only [Preadditive.sum_comp, Category.assoc]
  rw [h1 (BalancedCategory.twist M), h1 (z • 𝟙 M)]
  simp only [key]

include S hU in
/-- If two summands `V_i` and `V_j` occur once and their twists differ by a unit, then no non-zero
multiple of the twist of `M` is a scalar. -/
theorem eq_zero_of_twist {i j : ℕ} (hi : i ≤ k) (hj : j ≤ k)
    (ei : Nonempty (segs H hε v c (obj T hε hU i (by omega)) ≃ₗ[K] (Fin 1 → K)))
    (ej : Nonempty (segs H hε v c (obj T hε hU j (by omega)) ≃ₗ[K] (Fin 1 → K)))
    (hu : IsUnit (θval ι q i - θval ι q j)) {x y : K}
    (h : letI := braidedCategory (T := T) (hε := hε) hq hδ hι
      letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
      x • BalancedCategory.twist M = y • 𝟙 M) : x = 0 := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  have key : ∀ l (hl : l ≤ k),
      Nonempty (segs H hε v c (obj T hε hU l (by omega)) ≃ₗ[K] (Fin 1 → K)) →
        x * θval ι q l = y := fun l hl ⟨e⟩ => by
    let a := e.symm fun _ => 1
    have h1 : (segLin H hε v c).res (S.lift a ≫ (x • BalancedCategory.twist M)) S.e =
        (segLin H hε v c).res (S.lift a ≫ (y • 𝟙 M)) S.e := by rw [h]
    rw [Linear.comp_smul, Linear.comp_smul, Category.comp_id, (segLin H hε v c).res_smul,
      (segLin H hε v c).res_smul, res_twist H hε hμ hs hs1 hU hq hδ hι S hl,
      show (segLin H hε v c).res (S.lift a) S.e = a from S.res_lift a, smul_smul] at h1
    have h2 := congrFun (congrArg e h1) 0
    rw [map_smul, map_smul] at h2
    simpa [a] using h2
  have h1 : x * (θval ι q i - θval ι q j) = 0 := by
    rw [mul_sub, key i hi ei, key j hj ej, sub_self]
  exact hu.mul_left_eq_zero.1 h1

end Twist

section Modules

open LinPresheafCat SeparableAlgebra

variable {B : TLMonObj T hε} (R : (pathAlg H hε v hμ).Rep B)
  (hc : ∀ c, ∃ (n : ℕ) (g : IPath A), g.1 0 = c ∧ g.1 (n + 1) = v)
  {M : V → TLMonObj T hε} (S : ∀ c, (pathCat H hε hμ hs hs1).Rep v c (M c))

include hU hq hδ hι h0 hz hℓ in
/-- **Every module over `B` is a direct summand of a sum of the modules of the vertices.** -/
theorem modules
    (hsep : letI := (repCat H hε hμ hs hs1 R).monObj; Separable B) :
    letI := (repCat H hε hμ hs hs1 R).monObj
    ∀ N : Mod (TLMonObj T hε) B, ∃ (J : Type) (_ : Fintype J) (c : J → V)
      (f : ∀ j, N ⟶ modOf (repCat H hε hμ hs hs1 R) (S (c j)))
      (g : ∀ j, modOf (repCat H hε hμ hs hs1 R) (S (c j)) ⟶ N), ∑ j, f j ≫ g j = 𝟙 N := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  letI := (repCat H hε hμ hs hs1 R).monObj
  intro N
  rcases subsingleton_or_nontrivial K with hK | hK
  · refine ⟨Empty, inferInstance, Empty.elim, fun j => j.elim, fun j => j.elim, ?_⟩
    rw [← one_smul K (𝟙 N), Subsingleton.elim (1 : K) 0, zero_smul]
    rfl
  have hM := isModularFamily (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ
  obtain ⟨J, _, u, x, hux⟩ := IsModularFamily.exists_sum_of_mem_factoring (hM.dominates N.X)
  let W : Fin (k + 1) × J → TLMonObj T hε := fun j => obj T hε hU j.1 (by omega)
  letI P : ∀ j, ExactPairing (W j) (W j) := fun j =>
    (selfDual (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ j.1.is_le).some
  exact dominated (repCat H hε hμ hs hs1 R) S (I := Fin (k + 1) × J)
    (W := W) (D := W)
    (fun _ => split_pathCat H hε hμ hs hs1 _ _ _ _) hsep N (fun j => u j.1 j.2)
    (fun j => x j.1 j.2) (by rw [Fintype.sum_prod_type]; exact hux.symm)

include hc in
/-- Every vertex is connected to `v` in the category of paths. -/
theorem conn (c : V) : (pathCat H hε hμ hs hs1).Conn v c := by
  obtain ⟨n, g, h1, h2⟩ := hc c
  exact conn_pathCat H hε hμ hs hs1 n g h1 h2

include hc in
/-- A multiple of the identity of `M` determines the scalar. -/
theorem smul_id_injective {c : V} {M : TLMonObj T hε} (S : (pathCat H hε hμ hs hs1).Rep v c M) :
    Function.Injective fun x : K => x • 𝟙 M := fun x y hxy => by
  obtain ⟨X, Y, κ, p, r, hκ⟩ := conn H hε hμ hs hs1 hc c
  have h1 : ∀ x : K, (segLin H hε v c).res (S.lift r ≫ (x • 𝟙 M)) S.e = x • r := fun x => by
    rw [Linear.comp_smul, Category.comp_id, (segLin H hε v c).res_smul]
    exact congrArg _ (S.res_lift r)
  have h2 : x • r = y • r := by
    rw [← h1, ← h1]; exact congrArg (fun f => (segLin H hε v c).res (S.lift r ≫ f) S.e) hxy
  have h3 : x • (pathCat H hε hμ hs hs1).one c = y • (pathCat H hε hμ hs hs1).one c := by
    rw [← hκ, ← map_smul, ← map_smul, ← map_smul, ← map_smul]
    exact congrArg (fun z => ((pathCat H hε hμ hs hs1).hom c c).res κ
      ((pathCat H hε hμ hs hs1).mul p z)) h2
  obtain ⟨e⟩ := elems_unit H hε c
  let t := e.symm fun _ => 1
  obtain ⟨a, ha⟩ := exists_smul_one_pathCat H hε hμ hs hs1 c t
  have h4 : x • t = y • t := by
    rw [ha, smul_comm x, smul_comm y]; exact congrArg (a • ·) h3
  have h5 := congrFun (congrArg e h4) 0
  rw [map_smul, map_smul] at h5
  simpa [t] using h5

include hU hq hδ hι h0 hz hℓ hc in
/-- **The local modules.** Let `L` be a set of vertices such that for `c` in `L` all `V_i` that
occur in `M c` have the same twist, and for `c` outside `L` two `V_i` that occur once in `M c`
have twists that differ by a unit. Then the module of `c` is local exactly when `c` is in `L`, and
every local module is a direct summand of a sum of the modules of the vertices in `L`. -/
theorem isModuleList
    (hsep : letI := (repCat H hε hμ hs hs1 R).monObj; Separable B)
    (L : V → Prop) [DecidablePred L] (z : V → K) (hv : L v) (hzv : z v = 1)
    (hL : ∀ c, L c → ∀ i (hi : i ≤ k),
      (∀ a : segs H hε v c (obj T hε hU i (by omega)), a = 0) ∨ θval ι q i = z c)
    (hN : ∀ c, ¬ L c → ∃ (i j : ℕ) (hi : i ≤ k) (hj : j ≤ k),
      Nonempty (segs H hε v c (obj T hε hU i (by omega)) ≃ₗ[K] (Fin 1 → K)) ∧
      Nonempty (segs H hε v c (obj T hε hU j (by omega)) ≃ₗ[K] (Fin 1 → K)) ∧
      IsUnit (θval ι q i - θval ι q j)) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    letI := (repCat H hε hμ hs hs1 R).monObj
    IsModuleList K (fun c => modOf (repCat H hε hμ hs hs1 R) (S c)) L := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  letI := (repCat H hε hμ hs hs1 R).monObj
  have hB : BalancedCategory.twist B = 𝟙 B := by
    have := exists_smul_twist H hε hμ hs hs1 hU hq hδ hι h0 hz hℓ
      (Rep.ofAlg (repCat H hε hμ hs hs1 R)) (hL v hv)
    rwa [hzv, one_smul] at this
  have hN' : ∀ c, ¬ L c → ∀ x y : K, x • BalancedCategory.twist (M c) = y • 𝟙 (M c) → x = 0 :=
    fun c hcL x y hxy => by
      obtain ⟨i, j, hi, hj, ei, ej, hu⟩ := hN c hcL
      exact eq_zero_of_twist H hε hμ hs hs1 hU hq hδ hι (S c) hi hj ei ej hu hxy
  refine ⟨fun c d hcd f => Mod.hom_ext _ _ (hom_eq_zero (repCat H hε hμ hs hs1 R)
      (conn H hε hμ hs hs1 hc c) (fun t => hom_unit_eq_zero H hε hμ hs hs1 hcd t) (S c) (S d) f),
    fun c => ⟨fun x y hxy => ?_, fun f => ?_⟩, modules H hε hμ hs hs1 hU hq hδ hι h0 hz hℓ R S hsep,
    fun c hcL => isLocal_of_twist (K := K) hB _
      (exists_smul_twist H hε hμ hs hs1 hU hq hδ hι h0 hz hℓ (S c) (hL c hcL)), ?_, ?_⟩
  · exact smul_id_injective H hε hμ hs hs1 hc (S c) (congrArg Mod.Hom.hom hxy)
  · obtain ⟨x, hx⟩ := exists_smul_id (repCat H hε hμ hs hs1 R)
      (conn H hε hμ hs hs1 hc c) (exists_smul_one_pathCat H hε hμ hs hs1 c) (S c) f
    exact ⟨x, Mod.hom_ext _ _ hx.symm⟩
  · intro hK c hcl
    by_contra hcL
    obtain ⟨y, hy⟩ := exists_smul_id (repCat H hε hμ hs hs1 R)
      (conn H hε hμ hs hs1 hc c) (exists_smul_one_pathCat H hε hμ hs hs1 c) (S c)
      (homMk _ ((isLocal_iff hB _).1 hcl))
    exact one_ne_zero (hN' c hcL 1 y ((one_smul K _).trans hy))
  · intro N hNl
    obtain ⟨J, hJ, c, f, g, hfg⟩ := modules H hε hμ hs hs1 hU hq hδ hι h0 hz hℓ R S hsep N
    exact ⟨{j // L (c j)}, inferInstance, fun j => c j, fun j => j.2, fun j => f j, fun j => g j,
      local_dominated (repCat H hε hμ hs hs1 R) S hB (conn H hε hμ hs hs1 hc)
        (fun c d hcd t => hom_unit_eq_zero H hε hμ hs hs1 hcd t)
        (exists_smul_one_pathCat H hε hμ hs hs1) L hN' N hNl J hJ c f g hfg⟩

include hU hq hδ hι h0 hz hℓ hc in
/-- **The modules over the algebra of a graph, from the table of multiplicities.** Let `t c i` be
the number of the `V_i` between `v` and `c`, and let `L` be a set of vertices. Suppose that for `c`
in `L` these numbers are at most `1`, a direct sum with these multiplicities exists, and all its
summands have the same twist; and that for `c` outside `L` there are two members `V_i` and `V_j`
that occur once and whose twists differ by a unit. Then `B` has one module for every vertex, and
the module of `c` is local exactly when `c` is in `L`. -/
theorem exists_isModuleList_of_isUnit
    (hsep : letI := (repCat H hε hμ hs hs1 R).monObj; Separable B)
    (t : V → ℕ → ℕ) (ht0 : ∀ c, t c 0 = if v = c then 1 else 0)
    (hr : ∀ c, ∀ n < k, rk (cutE H.symm (· = v) c H.inv H.sum n (jw δ n)) = fun _ => t c (n + 1))
    (L : V → Prop) [DecidablePred L] (z : V → K) (hv : L v) (hzv : z v = 1)
    (hB : IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega)) B fun l => t v l)
    (ht1 : ∀ c, L c → ∀ i ≤ k, t c i ≤ 1)
    (hX : ∀ c, L c → ∃ X, IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega)) X
      fun l => t c l)
    (hL : ∀ c, L c → ∀ i ≤ k, t c i ≠ 0 → θval ι q i = z c)
    (hN : ∀ c, ¬ L c → ∃ m ≤ k, (∀ i ≤ m, t c i ≤ 1) ∧ ∃ i ≤ m, ∃ j ≤ m, t c i = 1 ∧ t c j = 1 ∧
      IsUnit (θval ι q i - θval ι q j)) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    letI := (repCat H hε hμ hs hs1 R).monObj
    ∃ M : V → Mod (TLMonObj T hε) B, Nonempty (M v ≅ Mod.regular B) ∧
      (∀ c, L c → IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega)) (M c).X
        fun l => t c l) ∧ IsModuleList K M L := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  letI := (repCat H hε hμ hs hs1 R).monObj
  have hfree : ∀ c m, m ≤ k → (∀ i ≤ m, t c i ≤ 1) → ∀ i (hi : i ≤ m) (hik : i ≤ k),
      Nonempty (segs H hε v c (obj T hε hU i (by omega)) ≃ₗ[K] (Fin (t c i) → K)) :=
    fun c m hm h i hi _ => free_segs_obj H hε v c hU hm (t c) (ht0 c) h
      (fun n hn => hr c n (by omega)) i hi
  have key : ∀ c, ∃ (M : TLMonObj T hε) (S : (pathCat H hε hμ hs hs1).Rep v c M),
      (L c → IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega)) M fun l => t c l) ∧
      (c = v → Nonempty (modOf (repCat H hε hμ hs hs1 R) S ≅ Mod.regular B)) := fun c => by
    by_cases h : c = v
    · subst h
      exact ⟨B, Rep.ofAlg (repCat H hε hμ hs hs1 R), fun _ => hB, fun _ => ⟨Iso.refl _⟩⟩
    by_cases hcL : L c
    · obtain ⟨X, hX⟩ := hX c hcL
      obtain ⟨e, he⟩ := rep_of_free hε hU hq hδ hι h0 hz hℓ (segLin H hε v c) (t c)
        (fun l => hfree c k le_rfl (ht1 c hcL) l l.is_le l.is_le) hX
      exact ⟨X, ⟨e, he⟩, fun _ => hX, fun h' => absurd h' h⟩
    · obtain ⟨M, ⟨S⟩⟩ := exists_rep (Rep.ofAlg (repCat H hε hμ hs hs1 R))
        (conn H hε hμ hs hs1 hc c)
      exact ⟨M, S, fun h' => absurd h' hcL, fun h' => absurd h' h⟩
  choose M S hS hreg using key
  refine ⟨fun c => modOf (repCat H hε hμ hs hs1 R) (S c), hreg v rfl, hS,
    isModuleList H hε hμ hs hs1 hU hq hδ hι h0 hz hℓ R hc S hsep L z hv hzv
      (fun c hcL i hi => ?_) fun c hcL => ?_⟩
  · by_cases h : t c i = 0
    · refine Or.inl fun a => ?_
      obtain ⟨e⟩ := hfree c k le_rfl (ht1 c hcL) i hi hi
      rw [h] at e
      exact e.injective (Subsingleton.elim _ _)
    · exact Or.inr (hL c hcL i hi h)
  · obtain ⟨m, hm, h1, i, hi, j, hj, hti, htj, hu⟩ := hN c hcL
    obtain ⟨ei⟩ := hfree c m hm h1 i hi (by omega)
    obtain ⟨ej⟩ := hfree c m hm h1 j hj (by omega)
    rw [hti] at ei
    rw [htj] at ej
    exact ⟨i, j, by omega, by omega, ⟨ei⟩, ⟨ej⟩, hu⟩

include hU hq hδ hι h0 hz hℓ hc in
/-- **The modules over the algebra of a graph, from the table of multiplicities**, with the difference of the two
twists read from their labels. -/
theorem exists_isModuleList
    (hsep : letI := (repCat H hε hμ hs hs1 R).monObj; Separable B)
    (t : V → ℕ → ℕ) (ht0 : ∀ c, t c 0 = if v = c then 1 else 0)
    (hr : ∀ c, ∀ n < k, rk (cutE H.symm (· = v) c H.inv H.sum n (jw δ n)) = fun _ => t c (n + 1))
    (L : V → Prop) [DecidablePred L] (z : V → K) (hv : L v) (hzv : z v = 1)
    (hB : IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega)) B fun l => t v l)
    (ht1 : ∀ c, L c → ∀ i ≤ k, t c i ≤ 1)
    (hX : ∀ c, L c → ∃ X, IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega)) X
      fun l => t c l)
    (hL : ∀ c, L c → ∀ i ≤ k, t c i ≠ 0 → θval ι q i = z c)
    (hN : ∀ c, ¬ L c → ∃ m ≤ k, (∀ i ≤ m, t c i ≤ 1) ∧ ∃ i ≤ m, ∃ j ≤ m, t c i = 1 ∧ t c j = 1 ∧
      i % 2 = j % 2 ∧ ∃ d, i * (i + 2) = j * (j + 2) + 4 * d ∧ 1 ≤ d ∧ d ≤ k + 1) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    letI := (repCat H hε hμ hs hs1 R).monObj
    ∃ M : V → Mod_ (TLMonObj T hε) B, Nonempty (M v ≅ Mod_.regular B) ∧
      (∀ c, L c → IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega)) (M c).X
        fun l => t c l) ∧ IsModuleList K M L :=
  exists_isModuleList_of_isUnit H hε hμ hs hs1 hU hq hδ hι h0 hz hℓ R hc hsep t ht0 hr L z hv hzv hB ht1 hX hL
    fun c hcL => by
      obtain ⟨m, hm, h1, i, hi, j, hj, hti, htj, hij, d, hd, hd1, hdk⟩ := hN c hcL
      exact ⟨m, hm, h1, i, hi, j, hj, hti, htj, isUnit_sub hq hδ hU h0 hℓ hι hij hd hd1 hdk⟩

end Modules

end QOU.HeckeTemperleyLieb.TLPathPresheaf
