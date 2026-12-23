import MathlibExt.Electrical.ElectricalCells
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Algebra.Ring.Basic

/-!
# The parametrisations of the cells are homeomorphisms (Lam–Pylyavskyy, Proposition 4.2)

Let `K` be a topological commutative ring in which inversion is continuous at the invertible
elements, for example a topological field, a complete normed commutative ring, or a commutative ring
with the discrete topology. For a reduced word `l`, the map `ψ_l(a) = u_{i₁}(a₁) ⋯ u_{i_ℓ}(a_ℓ)` is a
homeomorphism from the invertible parameters onto its image, for the topology of pointwise
convergence on the group (`isEmbedding_evalWord`). For free modules of finite rank this is the
topology of the matrix entries.

Proof. Let `T` have position `w`. Elimination with the pivots given by `w` finds a vector `v` in
`F_j` with last coordinate `1` such that `T v` vanishes above the coordinate `w j`. The pivots are
invertible, so `v` depends continuously on `T` (`exists_tendsto_pivot`). By `HasPosition.param_eq`
the first parameter is a quotient of two coordinates of `T v`, so it depends continuously on the
product. The other parameters follow by induction on the word.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Proposition 4.2. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical.Cells

open Equiv ExpBraid Filter Topology

variable {K : Type*} [CommRing K] [TopologicalSpace K] [IsTopologicalRing K] {m : ℕ} {ι : Type*}
  {L : Filter ι}

/-- If `T n → T₀` pointwise and `v n → v₀`, then `T n (v n) → T₀ v₀`. -/
theorem tendsto_apply {T : ι → Module.End K (Fin m → K)} {T₀ : Module.End K (Fin m → K)}
    (hT : ∀ v, Tendsto (fun n => T n v) L (𝓝 (T₀ v))) {v : ι → Fin m → K} {v₀ : Fin m → K}
    (hv : Tendsto v L (𝓝 v₀)) : Tendsto (fun n => T n (v n)) L (𝓝 (T₀ v₀)) := by
  have key : ∀ (S : Module.End K (Fin m → K)) (v : Fin m → K),
      S v = ∑ j, v j • S (Pi.single j 1) := by
    intro S v
    conv_lhs => rw [← Finset.univ_sum_single v, map_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [← map_smul, ← Pi.single_smul, smul_eq_mul, mul_one]
  simp only [key _ (v _), key T₀ v₀]
  exact tendsto_finset_sum _ fun j _ => (tendsto_pi_nhds.mp hv j).smul (hT _)

/-- `v` is in `F_j` with last coordinate `1`, and `T v` vanishes above the coordinate `w j`. -/
structure IsPivot (T : Module.End K (Fin m → K)) (w : Perm (Fin m)) (j : Fin m) (v : Fin m → K) :
    Prop where
  above : ∀ k, j < k → v k = 0
  last : v j = 1
  image : ∀ k, w j < k → T v k = 0

omit [TopologicalSpace K] [IsTopologicalRing K] in
theorem IsPivot.isUnit {T : Module.End K (Fin m → K)} {w : Perm (Fin m)} {j : Fin m}
    {v : Fin m → K} (h : IsPivot T w j v) (hT : HasPosition T w) : IsUnit (T v (w j)) :=
  hT.isUnit_apply h.above (h.last ▸ isUnit_one) h.image

/-- **The pivot vectors depend continuously on `T`**, among the `T` with position `w`. -/
theorem exists_tendsto_pivot (hinv : ∀ u : Kˣ, ContinuousAt Ring.inverse (u : K))
    {T : ι → Module.End K (Fin m → K)} {T₀ : Module.End K (Fin m → K)} {w : Perm (Fin m)}
    (hT : ∀ v, Tendsto (fun n => T n v) L (𝓝 (T₀ v))) (hp : ∀ n, HasPosition (T n) w)
    (hp₀ : HasPosition T₀ w) (N : ℕ) : ∀ j : Fin m, (j : ℕ) = N →
      ∃ (v : ι → Fin m → K) (v₀ : Fin m → K), Tendsto v L (𝓝 v₀) ∧ (∀ n, IsPivot (T n) w j (v n)) ∧
        IsPivot T₀ w j v₀ := by
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    intro j hj
    -- eliminate the coordinates `m - 1, m - 2, …, m - d` of the image
    have key : ∀ d : ℕ, ∃ (v : ι → Fin m → K) (v₀ : Fin m → K), Tendsto v L (𝓝 v₀) ∧
        (∀ n, (∀ k, j < k → v n k = 0) ∧ v n j = 1 ∧
          ∀ k, w j < k → m ≤ (k : ℕ) + d → T n (v n) k = 0) ∧
        ((∀ k, j < k → v₀ k = 0) ∧ v₀ j = 1 ∧ ∀ k, w j < k → m ≤ (k : ℕ) + d → T₀ v₀ k = 0) := by
      intro d
      induction d with
      | zero =>
        have h : ∀ T : Module.End K (Fin m → K), (∀ k, j < k → (Pi.single j 1 : Fin m → K) k = 0) ∧
            (Pi.single j 1 : Fin m → K) j = 1 ∧
            ∀ k, w j < k → m ≤ (k : ℕ) + 0 → T (Pi.single j 1) k = 0 := fun T =>
          ⟨fun k hk => Pi.single_eq_of_ne hk.ne' _, Pi.single_eq_same _ _,
            fun k _ hk => absurd k.2 (by omega)⟩
        exact ⟨fun _ => Pi.single j 1, Pi.single j 1, tendsto_const_nhds, fun n => h _, h _⟩
      | succ d ihd =>
        obtain ⟨v, v₀, hv, h, h₀⟩ := ihd
        -- nothing to do if the new coordinate `q` is out of range, or not above `w j`
        by_cases hq : ∃ q : Fin m, (q : ℕ) + d + 1 = m ∧ w j < q
        swap
        · have h1 : ∀ k : Fin m, w j < k → m ≤ (k : ℕ) + (d + 1) → m ≤ (k : ℕ) + d :=
            fun k hk hk' => by
              by_contra hlt
              exact hq ⟨k, by omega, hk⟩
          exact ⟨v, v₀, hv, fun n => ⟨(h n).1, (h n).2.1, fun k hk hk' =>
            (h n).2.2 k hk (h1 k hk hk')⟩, h₀.1, h₀.2.1, fun k hk hk' => h₀.2.2 k hk (h1 k hk hk')⟩
        · obtain ⟨q, hqd, hq⟩ := hq
          have habove : ∀ k : Fin m, q < k → w j < k ∧ m ≤ (k : ℕ) + d := fun k hk =>
            ⟨hq.trans hk, by have := Fin.lt_def.mp hk; omega⟩
          have hcase : ∀ k : Fin m, m ≤ (k : ℕ) + (d + 1) → m ≤ (k : ℕ) + d ∨ k = q :=
            fun k hk => by
              by_cases hk' : m ≤ (k : ℕ) + d
              · exact .inl hk'
              · exact .inr (Fin.ext (by omega))
          have hne : w⁻¹ q ≠ j := fun he => by
            rw [← he, Perm.apply_inv_self] at hq; exact lt_irrefl _ hq
          rcases lt_or_gt_of_ne hne with hlt | hgt
          · -- the pivot for `q` is available: subtract a multiple of it
            obtain ⟨u, u₀, hu, hpu, hpu₀⟩ := ih (w⁻¹ q) (hj ▸ Fin.lt_def.mp hlt) (w⁻¹ q) rfl
            have hstep : ∀ {T : Module.End K (Fin m → K)} {u v : Fin m → K}, HasPosition T w →
                IsPivot T w (w⁻¹ q) u → ((∀ k, j < k → v k = 0) ∧ v j = 1 ∧
                  ∀ k, w j < k → m ≤ (k : ℕ) + d → T v k = 0) →
                let v' := v - (T v q * Ring.inverse (T u q)) • u
                (∀ k, j < k → v' k = 0) ∧ v' j = 1 ∧
                  ∀ k, w j < k → m ≤ (k : ℕ) + (d + 1) → T v' k = 0 := by
              intro T u v hT hu hv v'
              have hunit := hu.isUnit hT
              rw [Perm.apply_inv_self] at hunit
              refine ⟨fun k hk => ?_, ?_, fun k hk hk' => ?_⟩
              · simp only [v', Pi.sub_apply, Pi.smul_apply, hv.1 k hk, hu.above k (hlt.trans hk),
                  smul_zero, sub_zero]
              · simp only [v', Pi.sub_apply, Pi.smul_apply, hv.2.1, hu.above j hlt, smul_zero,
                  sub_zero]
              · have he : T v' k = T v k - T v q * Ring.inverse (T u q) * T u k := by
                  simp only [v', map_sub, map_smul, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
                rw [he]
                rcases hcase k hk' with h1 | rfl
                · by_cases hkq : k = q
                  · subst hkq; exact absurd h1 (by omega)
                  · rw [hv.2.2 k hk h1, hu.image k, mul_zero, sub_zero]
                    rw [Perm.apply_inv_self]
                    exact Fin.lt_def.mpr (by omega)
                · rw [mul_assoc, Ring.inverse_mul_cancel _ hunit, mul_one, sub_self]
            refine ⟨_, _, hv.sub (Tendsto.smul (Tendsto.mul ?_ ?_) hu),
              fun n => hstep (hp n) (hpu n) (h n), hstep hp₀ hpu₀ h₀⟩
            · exact tendsto_pi_nhds.mp (tendsto_apply hT hv) q
            · have hunit := hpu₀.isUnit hp₀
              rw [Perm.apply_inv_self] at hunit
              obtain ⟨c, hc⟩ := hunit
              have h1 := hinv c
              rw [hc] at h1
              exact h1.tendsto.comp (tendsto_pi_nhds.mp (tendsto_apply hT hu) q)
          · -- the coordinate vanishes already
            have h1 : ∀ {T : Module.End K (Fin m → K)} {v : Fin m → K}, HasPosition T w →
                ((∀ k, j < k → v k = 0) ∧ v j = 1 ∧
                  ∀ k, w j < k → m ≤ (k : ℕ) + d → T v k = 0) →
                (∀ k, j < k → v k = 0) ∧ v j = 1 ∧
                  ∀ k, w j < k → m ≤ (k : ℕ) + (d + 1) → T v k = 0 := by
              intro T v hT hv
              refine ⟨hv.1, hv.2.1, fun k hk hk' => ?_⟩
              rcases hcase k hk' with h1 | rfl
              · exact hv.2.2 k hk h1
              · exact hT.apply_eq_zero hv.1 hgt fun k' hk' =>
                  hv.2.2 k' (habove k' hk').1 (habove k' hk').2
            exact ⟨v, v₀, hv, fun n => h1 (hp n) (h n), h1 hp₀ h₀⟩
    obtain ⟨v, v₀, hv, h, h₀⟩ := key m
    exact ⟨v, v₀, hv, fun n => ⟨(h n).1, (h n).2.1, fun k hk => (h n).2.2 k hk (by omega)⟩,
      h₀.1, h₀.2.1, fun k hk => h₀.2.2 k hk (by omega)⟩

/-- The first parameter depends continuously on the product. -/
theorem tendsto_param (hinv : ∀ u : Kˣ, ContinuousAt Ring.inverse (u : K))
    {G : ι → Module.End K (Fin (m + 1) → K)}
    {G₀ : Module.End K (Fin (m + 1) → K)} {w : Perm (Fin (m + 1))} {i : Fin m} {a : ι → K} {a₀ : K}
    (hi : Ascent w i) (ha : ∀ n, IsUnit (a n)) (ha₀ : IsUnit a₀) (hG : ∀ n, HasPosition (G n) w)
    (hG₀ : HasPosition G₀ w)
    (h : ∀ v, Tendsto (fun n => (stdExp K m i (a n) * G n) v) L (𝓝 ((stdExp K m i a₀ * G₀) v))) :
    Tendsto a L (𝓝 a₀) := by
  obtain ⟨v, v₀, hv, hp, hp₀⟩ := exists_tendsto_pivot hinv h (fun n => (hG n).stdExp_mul hi (ha n))
    (hG₀.stdExp_mul hi ha₀) _ (w⁻¹ i.castSucc) rfl
  have hquot : ∀ {G : Module.End K (Fin (m + 1) → K)} {b v}, HasPosition G w →
      IsPivot (stdExp K m i b * G) (adj i * w) (w⁻¹ i.castSucc) v →
      IsUnit ((stdExp K m i b * G) v i.castSucc) ∧
      b = -(-1) ^ (i : ℕ) * ((stdExp K m i b * G) v i.succ
        * Ring.inverse ((stdExp K m i b * G) v i.castSucc)) := by
    intro G b v hG hp
    have h0 := hp.image
    rw [Perm.mul_apply, Perm.apply_inv_self, adj_castSucc] at h0
    obtain ⟨h1, h2⟩ := hG.param_eq hi b hp.above (hp.last ▸ isUnit_one) h0
    refine ⟨h1, ?_⟩
    have h3 : ((-1 : K) ^ (i : ℕ)) * (-1) ^ (i : ℕ) = 1 := by rw [← mul_pow]; simp
    have h4 := Ring.mul_inverse_cancel _ h1
    rw [Module.End.mul_apply, h2]
    linear_combination (-b) * h3 - b * (-1) ^ (i : ℕ) * (-1) ^ (i : ℕ) * h4
  have hT := tendsto_pi_nhds.mp (tendsto_apply h hv)
  obtain ⟨⟨c, hc⟩, h0⟩ := hquot hG₀ hp₀
  have h1 := hinv c
  rw [hc] at h1
  have h2 := ((hT i.succ).mul (h1.tendsto.comp (hT i.castSucc))).const_mul (-(-1 : K) ^ (i : ℕ))
  rw [← h0] at h2
  exact h2.congr fun n => (hquot (hG n) (hp n)).2.symm

/-- If the products converge, the parameters converge. -/
theorem tendsto_of_tendsto_evalWord (hinv : ∀ u : Kˣ, ContinuousAt Ring.inverse (u : K))
    {l : List (Fin m)} {w} (hl : IsReduced l w) :
    ∀ {a : ι → Fin l.length → K} {a₀ : Fin l.length → K}, (∀ n k, IsUnit (a n k)) →
      (∀ k, IsUnit (a₀ k)) → (∀ v, Tendsto (fun n => evalWord (stdExp K m) l (a n) v) L
        (𝓝 (evalWord (stdExp K m) l a₀ v))) → Tendsto a L (𝓝 a₀) := by
  induction hl with
  | nil => exact fun _ _ _ => tendsto_pi_nhds.mpr fun k => k.elim0
  | @cons i l w hl hi ih =>
    intro a a₀ ha ha₀ h
    have h1 : Tendsto (fun n => a n ⟨0, Nat.succ_pos _⟩) L (𝓝 (a₀ ⟨0, Nat.succ_pos _⟩)) :=
      tendsto_param hinv hi (fun n => ha n _) (ha₀ _) (fun n => hl.hasPosition _ fun k => ha n _)
        (hl.hasPosition _ fun k => ha₀ _) h
    have h2 : Tendsto (fun n (k : Fin l.length) => a n k.succ) L (𝓝 fun k => a₀ k.succ) := by
      refine ih (fun n k => ha n _) (fun k => ha₀ _) fun v => ?_
      have hback : ∀ (b : Fin (i :: l).length → K), evalWord (stdExp K m) l (fun k => b k.succ) v
          = stdExp K m i (-(b ⟨0, Nat.succ_pos _⟩)) (evalWord (stdExp K m) (i :: l) b v) :=
        fun b => (LinearMap.congr_fun (stdExp_neg_mul i (b ⟨0, Nat.succ_pos _⟩)
          (evalWord (stdExp K m) l fun k => b k.succ)) v).symm
      simp only [hback]
      refine tendsto_pi_nhds.mpr fun k => ?_
      by_cases hk : k = i.succ
      · subst hk
        simp only [stdExp_apply_succ]
        have hpad : Tendsto (fun n => pad (evalWord (stdExp K m) (i :: l) (a n) v) (i + 2)) L
            (𝓝 (pad (evalWord (stdExp K m) (i :: l) a₀ v) (i + 2))) := by
          by_cases hm : (i : ℕ) + 2 < m + 1
          · simp only [pad, LinearMap.coe_mk, AddHom.coe_mk, dif_pos hm]
            exact tendsto_pi_nhds.mp (h v) _
          · simp only [pad_of_le _ (not_lt.mp hm)]
            exact tendsto_const_nhds
        exact (tendsto_pi_nhds.mp (h v) _).add
          ((h1.neg.mul_const _).mul (hpad.sub (tendsto_pi_nhds.mp (h v) _)))
      · simp only [stdExp_apply_of_ne _ _ _ hk]
        exact tendsto_pi_nhds.mp (h v) _
    exact tendsto_pi_nhds.mpr fun k => Fin.cases h1 (fun k => tendsto_pi_nhds.mp h2 k) k

section Path

variable {V : Type*} [AddCommGroup V] [Module K V] [TopologicalSpace V] [IsTopologicalAddGroup V]
  [ContinuousSMul K V] {ω : LinearMap.BilinForm K V} {x : Fin m → V}

omit [IsTopologicalRing K] in
theorem continuous_evalWord (hω : ω.IsAlt) (hc : ∀ i, Continuous (ω (x i))) (l : List (Fin m)) :
    Continuous fun p : (Fin l.length → K) × V => evalWord (expGen hω x) l p.1 p.2 := by
  induction l with
  | nil => exact continuous_snd
  | cons i l ih =>
    simp only [evalWord, Module.End.mul_apply]
    have h1 : Continuous fun p : (Fin (i :: l).length → K) × V =>
        evalWord (expGen hω x) l (fun k => p.1 k.succ) p.2 :=
      ih.comp (f := fun p : (Fin (i :: l).length → K) × V =>
        ((fun k : Fin l.length => p.1 k.succ), p.2)) ((continuous_pi fun k => (continuous_apply _).comp continuous_fst).prodMk
        continuous_snd)
    simp only [expGen_eq, gen, LinearMap.add_apply, Module.End.one_apply, LinearMap.smul_apply,
      ExpBraid.trans_apply]
    exact h1.add (((continuous_apply _).comp continuous_fst).smul
      ((((hc i).comp h1).smul continuous_const).const_smul _))

/-- **The parametrisation of a cell is a homeomorphism onto its image**, for invertible parameters
in a topological commutative ring with continuous inversion, and the topology of pointwise
convergence. The vectors `x` form a path with a left end `y`, the forms `ω(xᵢ, ·)` are continuous,
and the coordinates on the span of `x` are given by a continuous linear map `g`. -/
theorem isEmbedding_evalWord (hinv : ∀ u : Kˣ, ContinuousAt Ring.inverse (u : K)) (hω : ω.IsAlt)
    (hx : IsPath ω x) (hc : ∀ i, Continuous (ω (x i))) (g : V →L[K] (Fin m → K))
    (hg : ∀ i, g (x i) = Pi.single i 1) {y : V} (hy : IsLeftEnd ω x y) {l : List (Fin m)} {w}
    (hl : IsReduced l w) :
    IsEmbedding fun (a : {a : Fin l.length → K // ∀ k, IsUnit (a k)}) (v : V) =>
      evalWord (expGen hω x) l a v := by
  have hgx : ∀ c : Fin m → K, g (∑ i, c i • x i) = c := fun c => by
    rw [map_sum]
    simp only [map_smul, hg]
    funext k
    simp [Finset.sum_apply, Pi.single_apply]
  have hli : LinearIndependent K x := Fintype.linearIndependent_iff.mpr fun c h i => by
    rw [← hgx c, h, map_zero]; rfl
  have hcont : Continuous fun (a : {a : Fin l.length → K // ∀ k, IsUnit (a k)}) (v : V) =>
      evalWord (expGen hω x) l a v :=
    continuous_pi fun v => (continuous_evalWord hω hc l).comp
      (continuous_subtype_val.prodMk continuous_const)
  refine ⟨isInducing_iff_nhds.mpr fun a₀ => le_antisymm (hcont.tendsto a₀).le_comap ?_, ?_⟩
  · rw [nhds_subtype_eq_comap, ← tendsto_iff_comap]
    refine tendsto_of_tendsto_evalWord hinv hl (fun n => n.2) a₀.2 fun v => ?_
    have hrec : ∀ (a : Fin l.length → K) (k : Fin m), evalWord (stdExp K m) l a v k.succ
        = g (evalWord (expGen hω x) l a (fromStd x y v) - v 0 • y) k := fun a k => by
      rw [← fromStd_evalWord hω hx hy, fromStd_apply, evalWord_stdExp_zero, add_sub_cancel_left, hgx]
    refine tendsto_pi_nhds.mpr fun k => ?_
    refine Fin.cases ?_ (fun k => ?_) k
    · simp only [evalWord_stdExp_zero]; exact tendsto_const_nhds
    · simp only [hrec]
      exact ((continuous_apply k).comp g.continuous).continuousAt.tendsto.comp
        ((tendsto_pi_nhds.mp tendsto_comap (fromStd x y v)).sub_const _)
  · intro a a' h
    exact Subtype.ext (evalWord_injective hω hx hli hy hl (fun k => (a.2 k).mem_nonZeroDivisors)
      (fun k => (a'.2 k).mem_nonZeroDivisors) (LinearMap.ext fun v => congrFun h v))

end Path

/-- **Lam–Pylyavskyy, Proposition 4.2**, for the nonnegative part of the symplectic group of
`K^{2n}`, with the generators `uᵢ(a) = exp(a eᵢ)`, `1 ≤ i ≤ 2n`: the cells `E(w)`, `w ∈ S_{2n+1}`,
are disjoint and cover the nonnegative part, and for every reduced word `l` of `w` the map `ψ_l` is
a homeomorphism from the positive parameters onto `E(w)`. `K` is an ordered commutative ring with a
topology for which it is a topological ring with continuous inversion, and its positive elements are
invertible, as the relation (3) of Theorem 4.1 requires; the source has `K = ℝ`.
Ref: [lam-pylyavskyy2015] Proposition 4.2. Cited result: arxiv-1103.3475v3#proposition:4.2 -/
theorem proposition_4_2_symplectic [LinearOrder K] [IsStrictOrderedRing K]
    (hinv : ∀ u : Kˣ, ContinuousAt Ring.inverse (u : K)) (hK : ∀ a : K, 0 < a → IsUnit a) (n : ℕ) :
    let hω := pathForm_isAlt (k := K) (2 * n)
    let x : Fin (2 * n) → Fin (2 * n) → K := fun i => Pi.single i 1
    (∀ w w', w ≠ w' → Disjoint (cell hω x w) (cell hω x w')) ∧
    (⋃ w, cell hω x w = nonnegPart (expGen hω x)) ∧
    ∀ l w, IsReduced l w →
      IsEmbedding (fun (a : {a : Fin l.length → K // ∀ k, 0 < a k}) v =>
        evalWord (expGen hω x) l a v) ∧
      Set.range (fun a : {a : Fin l.length → K // ∀ k, 0 < a k} => evalWord (expGen hω x) l a)
        = cell hω x w := by
  intro hω x
  obtain ⟨y, hy⟩ := exists_isLeftEnd (K := K) n
  have hx : IsPath (pathForm K (2 * n)) x := isPath_single _
  obtain ⟨h1, -, h3⟩ := proposition_4_2 hω hx (Pi.linearIndependent_single_one _ _) hy
  refine ⟨h1, (h3 hK).2, fun l w hl => ⟨?_, ?_⟩⟩
  · have hc : ∀ i, Continuous (pathForm K (2 * n) (x i)) := fun i => by
      have hpad : ∀ j, Continuous fun v : Fin (2 * n) → K => pad v j := fun j => by
        by_cases hj : j < 2 * n
        · simp only [pad, LinearMap.coe_mk, AddHom.coe_mk, dif_pos hj]
          exact continuous_apply _
        · simp only [pad_of_le _ (not_lt.mp hj)]
          exact continuous_const
      change Continuous fun v => ∑ j ∈ Finset.range (2 * n),
        (pad (x i) j * pad v (j + 1) - pad (x i) (j + 1) * pad v j)
      exact continuous_finset_sum _ fun j _ =>
        (continuous_const.mul (hpad _)).sub (continuous_const.mul (hpad _))
    have h := isEmbedding_evalWord hinv hω hx hc (ContinuousLinearMap.id K _) (fun i => rfl) hy hl
    refine h.comp (f := fun a : {a : Fin l.length → K // ∀ k, 0 < a k} =>
      ⟨a.1, fun k => hK _ (a.2 k)⟩) ?_
    exact IsEmbedding.of_comp (continuous_subtype_val.subtype_mk _) continuous_subtype_val
      IsEmbedding.subtypeVal
  · rw [(h3 hK).1 l w hl]
    ext g
    constructor
    · rintro ⟨a, rfl⟩; exact ⟨a.1, a.2, rfl⟩
    · rintro ⟨a, ha, rfl⟩; exact ⟨⟨a, ha⟩, rfl⟩

end MathlibExt.Electrical.Cells
