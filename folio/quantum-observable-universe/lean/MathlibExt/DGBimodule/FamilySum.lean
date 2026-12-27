import MathlibExt.DGBimodule.Central
import MathlibExt.DGBimodule.Family

/-!
# Families of finite support and the connecting map

Families `Φ` as in `Family`, on a free complex `P` on which left multiplication by `s` and right multiplication by `t` are
homotopic, by the homotopy `η`. The shift `Φ ↦ Φ (k - 1)` is then homotopic to the identity on all families. On the
families that vanish for small `k`, and on those that vanish for large `k`, the difference operator
`U ↦ U k - U (k - 1)` is bijective, so these two complexes are acyclic. Their intersection is the complex of families of
finite support and their sum is the complex of all families. So a cocycle of the complex of all families comes from a cocycle
of finite support, of degree one higher. The connecting map is `Ψ ↦ (∑ k, Ψ k) η`. The two theorems state this by
elements, where `V` and `W` are the two partial sums of `Ψ`.
-/

set_option autoImplicit false

open TensorProduct DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R S T A B : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {𝒜 : Unit → Submodule R A}
  {ℬ : Unit → Submodule R B} {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B}
  {P : BiCpx 𝒮 𝒯} {M : BiCpx 𝒜 ℬ} {I : Type} {e : I → P.X} {c γ : I → ℤ}

/-- The difference of a family. -/
def famDiff (U : ℤ → P.X →ₗ[R] M.X) : ℤ → P.X →ₗ[R] M.X := fun k => U k - U (k - 1)

theorem famDiff_add (U V : ℤ → P.X →ₗ[R] M.X) : famDiff (U + V) = famDiff U + famDiff V := by
  funext k; exact add_sub_add_comm _ _ _ _

theorem famDiff_famD (m : ℤ) (U : ℤ → P.X →ₗ[R] M.X) : famDiff (famD m U) = famD m (famDiff U) := by
  funext k; refine LinearMap.ext fun x => ?_
  change (M.d (U k x) - (eps m : R) • U k (P.d x)) - (M.d (U (k - 1) x) - (eps m : R) • U (k - 1) (P.d x)) =
    M.d (U k x - U (k - 1) x) - (eps m : R) • (U k (P.d x) - U (k - 1) (P.d x))
  rw [map_sub, smul_sub]; abel

/-- `s - t` acts on a family as the difference. -/
theorem IsFam.apply_diff {U : ℤ → P.X →ₗ[R] M.X} (h : IsFam πS πT U) (hs : πS s = 1) (ht : πT t = 1) (htm : t ∈ 𝒯 1) (k : ℤ)
    (x : P.X) : U k (diff P s t x) = famDiff U k x := by
  rw [diff_apply, map_sub, h.left, h.right k 1 t htm, hs, ht, one_smul, one_smul]; rfl

/-- The differential of `U η`. -/
theorem famD_comp {U : ℤ → P.X →ₗ[R] M.X} (h : IsFam πS πT U) (hs : πS s = 1) (ht : πT t = 1) (htm : t ∈ 𝒯 1)
    {η : P.X →ₗ[R] P.X} (hη : ∀ x, diff P s t x = P.d (η x) + η (P.d x)) (m m' : ℤ) (hm : m = m' + 1) :
    famD m' (fun k => U k ∘ₗ η) = (fun k => famD m U k ∘ₗ η) + (eps m : R) • famDiff U := by
  subst hm
  funext k; refine LinearMap.ext fun x => ?_
  change M.d (U k (η x)) - (eps m' : R) • U k (η (P.d x)) =
    (M.d (U k (η x)) - (eps (m' + 1) : R) • U k (P.d (η x))) + (eps (m' + 1) : R) • famDiff U k x
  rw [← h.apply_diff hs ht htm, hη, map_add, eps_succ, smul_add, neg_smul, neg_smul]; abel

/-- **Summation of a family that vanishes for small `k`.** -/
theorem IsBasis.exists_sum_low (he : IsBasis P e c γ) (hT : IsGradedAlg 𝒯) (h𝒜 : ∀ a, a ∈ 𝒜 ()) (hℬ : ∀ b, b ∈ ℬ ()) {m : ℤ}
    {Φ : ℤ → P.X →ₗ[R] M.X} (h : IsFam πS πT Φ) (hm : FamDeg Φ m) (hl : FamLow Φ) :
    ∃ U : ℤ → P.X →ₗ[R] M.X, IsFam πS πT U ∧ FamDeg U m ∧ FamLow U ∧ famDiff U = Φ := by
  choose K hK using fun i => hl (e i)
  obtain ⟨U, h1, h2, h3⟩ := he.exists_fam (πS := πS) (πT := πT) hT (m := m)
    (fun i k => ∑ j ∈ Finset.Icc (K i) k, Φ j (e i)) (fun i k => Submodule.sum_mem _ fun j _ => hm j _ _ _ (he.mem i)) h𝒜 hℬ
  refine ⟨U, h1, h2, he.famLow hT.internal h1 fun i => ⟨K i, fun k hk => by
    rw [h3, Finset.Icc_eq_empty (by omega), Finset.sum_empty]⟩, ?_⟩
  refine he.fam_ext hT.internal (πS := πS) (πT := πT) ⟨fun k u x => ?_, fun k q v hv x => ?_⟩ h fun k i => ?_
  · change U k (u • x) - U (k - 1) (u • x) = πS u • (U k x - U (k - 1) x)
    rw [h1.left, h1.left, smul_sub]
  · change U k (v • x) - U (k - 1) (v • x) = πT v • (U (k - q) x - U (k - q - 1) x)
    rw [h1.right k q v hv, h1.right _ q v hv, smul_sub, sub_right_comm k 1 q]
  · change U k (e i) - U (k - 1) (e i) = Φ k (e i)
    rw [h3, h3]
    rcases lt_or_ge k (K i) with hk | hk
    · rw [Finset.Icc_eq_empty (by omega), Finset.Icc_eq_empty (by omega), hK i k hk]; simp
    · have : Finset.Icc (K i) k = insert k (Finset.Icc (K i) (k - 1)) := by
        ext j; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
      rw [this, Finset.sum_insert (by simp only [Finset.mem_Icc]; omega), add_sub_cancel_right]

/-- **Summation of a family that vanishes for large `k`.** -/
theorem IsBasis.exists_sum_high (he : IsBasis P e c γ) (hT : IsGradedAlg 𝒯) (h𝒜 : ∀ a, a ∈ 𝒜 ()) (hℬ : ∀ b, b ∈ ℬ ())
    {m : ℤ} {Φ : ℤ → P.X →ₗ[R] M.X} (h : IsFam πS πT Φ) (hm : FamDeg Φ m) (hl : FamHigh Φ) :
    ∃ U : ℤ → P.X →ₗ[R] M.X, IsFam πS πT U ∧ FamDeg U m ∧ FamHigh U ∧ famDiff U = Φ := by
  choose K hK using fun i => hl (e i)
  obtain ⟨U, h1, h2, h3⟩ := he.exists_fam (πS := πS) (πT := πT) hT (m := m)
    (fun i k => -∑ j ∈ Finset.Ioc k (K i), Φ j (e i))
    (fun i k => neg_mem (Submodule.sum_mem _ fun j _ => hm j _ _ _ (he.mem i))) h𝒜 hℬ
  refine ⟨U, h1, h2, he.famHigh hT.internal h1 fun i => ⟨K i, fun k hk => by
    rw [h3, Finset.Ioc_eq_empty (by omega), Finset.sum_empty, neg_zero]⟩, ?_⟩
  refine he.fam_ext hT.internal (πS := πS) (πT := πT) ⟨fun k u x => ?_, fun k q v hv x => ?_⟩ h fun k i => ?_
  · change U k (u • x) - U (k - 1) (u • x) = πS u • (U k x - U (k - 1) x)
    rw [h1.left, h1.left, smul_sub]
  · change U k (v • x) - U (k - 1) (v • x) = πT v • (U (k - q) x - U (k - q - 1) x)
    rw [h1.right k q v hv, h1.right _ q v hv, smul_sub, sub_right_comm k 1 q]
  · change U k (e i) - U (k - 1) (e i) = Φ k (e i)
    rw [h3, h3]
    rcases lt_or_ge (K i) k with hk | hk
    · rw [Finset.Ioc_eq_empty (by omega), Finset.Ioc_eq_empty (by omega), hK i k hk]; simp
    · have : Finset.Ioc (k - 1) (K i) = insert k (Finset.Ioc k (K i)) := by
        ext j; simp only [Finset.mem_Ioc, Finset.mem_insert]; omega
      rw [this, Finset.sum_insert (by simp only [Finset.mem_Ioc]; omega)]; abel

/-- Every family is the sum of one that vanishes for small `k` and one that vanishes for large `k`. -/
theorem IsBasis.exists_split (he : IsBasis P e c γ) (hT : IsGradedAlg 𝒯) (h𝒜 : ∀ a, a ∈ 𝒜 ()) (hℬ : ∀ b, b ∈ ℬ ())
    {m : ℤ} {Φ : ℤ → P.X →ₗ[R] M.X} (h : IsFam πS πT Φ) (hm : FamDeg Φ m) :
    ∃ V W : ℤ → P.X →ₗ[R] M.X, (IsFam πS πT V ∧ FamDeg V m ∧ FamLow V) ∧ (IsFam πS πT W ∧ FamDeg W m ∧ FamHigh W) ∧
      Φ = V + W := by
  obtain ⟨V, h1, h2, h3⟩ := he.exists_fam (πS := πS) (πT := πT) hT (m := m) (fun i k => if 0 ≤ k then Φ k (e i) else 0)
    (fun i k => by
      beta_reduce
      split_ifs
      · exact hm k _ _ _ (he.mem i)
      · exact zero_mem _) h𝒜 hℬ
  refine ⟨V, Φ - V, ⟨h1, h2, he.famLow hT.internal h1 fun i => ⟨0, fun k hk => by rw [h3, if_neg (by omega)]⟩⟩,
    ⟨h.sub h1, hm.sub h2, he.famHigh hT.internal (h.sub h1) fun i => ⟨0, fun k hk => ?_⟩⟩, (add_sub_cancel V Φ).symm⟩
  change Φ k (e i) - V k (e i) = 0
  rw [h3, if_pos (by omega), sub_self]

/-- **The connecting map is surjective.** -/
theorem IsBasis.exists_connecting (he : IsBasis P e c γ) (hT : IsGradedAlg 𝒯) (h𝒜 : ∀ a, a ∈ 𝒜 ()) (hℬ : ∀ b, b ∈ ℬ ())
    (hs : πS s = 1) (ht : πT t = 1) (htm : t ∈ 𝒯 1) {η : P.X →ₗ[R] P.X} (hη1 : Bilin (X := P) (Y := P) η)
    (hη2 : Bideg (X := P) (Y := P) η (-1) 1) (hη : ∀ x, diff P s t x = P.d (η x) + η (P.d x))
    {m m' m'' : ℤ} (hm : m = m' + 1) (hm'' : m'' = m + 1) {Φ : ℤ → P.X →ₗ[R] M.X} (h : IsFam πS πT Φ) (hd : FamDeg Φ m)
    (h0 : famD m Φ = 0) :
    ∃ Ψ : ℤ → P.X →ₗ[R] M.X, (IsFam πS πT Ψ ∧ FamDeg Ψ m'' ∧ FamLow Ψ ∧ FamHigh Ψ ∧ famD m'' Ψ = 0) ∧
      ∀ ζ V W : ℤ → P.X →ₗ[R] M.X, IsFam πS πT ζ → FamDeg ζ m → FamLow ζ → FamHigh ζ →
        FamLow V → FamHigh W → famDiff V = Ψ - famD m ζ → famDiff W = Ψ - famD m ζ →
          ∃ Θ : ℤ → P.X →ₗ[R] M.X, IsFam πS πT Θ ∧ FamDeg Θ m' ∧
            Φ = famD m' Θ - (eps m : R) • fun k => (V - W) k ∘ₗ η := by
  obtain ⟨Φ₁, Φ₂, ⟨a1, a2, a3⟩, ⟨b1, b2, b3⟩, rfl⟩ := he.exists_split hT h𝒜 hℬ h hd
  have e1 : famD m Φ₂ = -famD m Φ₁ := by rw [famD_add] at h0; exact (neg_eq_of_add_eq_zero_right h0).symm
  refine ⟨famD m Φ₁, ⟨a1.famD m, a2.famD hm'', a3.famD m, ?_, famD_famD m m'' hm'' Φ₁⟩, fun ζ V W c1 c2 c3 c4 c5 c6 c7 c8 => ?_⟩
  · have := (b3.famD m).smul (-1 : R)
    rwa [e1, neg_one_smul, neg_neg] at this
  · obtain ⟨U₁, d1, d2, d3, d4⟩ := he.exists_sum_low hT h𝒜 hℬ (a1.sub c1) (a2.sub c2) (a3.sub c3)
    obtain ⟨U₂, f1, f2, f3, f4⟩ := he.exists_sum_high hT h𝒜 hℬ (b1.add c1) (b2.add c2) (b3.add c4)
    have g1 : famD m U₁ = V := fam_ext_low (d3.famD m) c5 fun k => by
      change famDiff (famD m U₁) k = famDiff V k
      rw [famDiff_famD, d4, c7, famD_sub]
    have g2 : famD m U₂ = (-1 : R) • W := fam_ext_high (f3.famD m) (c6.smul _) fun k => by
      change famDiff (famD m U₂) k = (-1 : R) • W k - (-1 : R) • W (k - 1)
      rw [famDiff_famD, f4, ← smul_sub, famD_add, e1]
      change _ = (-1 : R) • famDiff W k
      rw [c8, neg_one_smul]
      change -famD m Φ₁ k + famD m ζ k = -(famD m Φ₁ k - famD m ζ k)
      abel
    refine ⟨(eps m : R) • fun k => (U₁ + U₂) k ∘ₗ η, ((d1.add f1).comp hη1).smul _,
      ((d2.add f2).comp hη2 (by omega)).smul _, ?_⟩
    rw [famD_smul, famD_comp (d1.add f1) hs ht htm hη m m' hm, famDiff_add, d4, f4, famD_add, g1, g2, neg_one_smul,
      ← sub_eq_add_neg, smul_add, smul_smul, eps_mul_self, one_smul]
    abel

/-- **The connecting map is injective.** -/
theorem IsBasis.exists_of_connecting (he : IsBasis P e c γ) (hT : IsGradedAlg 𝒯) (h𝒜 : ∀ a, a ∈ 𝒜 ()) (hℬ : ∀ b, b ∈ ℬ ())
    (hs : πS s = 1) (ht : πT t = 1) (htm : t ∈ 𝒯 1) {η : P.X →ₗ[R] P.X} (hη1 : Bilin (X := P) (Y := P) η)
    (hη2 : Bideg (X := P) (Y := P) η (-1) 1) (hη : ∀ x, diff P s t x = P.d (η x) + η (P.d x))
    {m m' m'' : ℤ} (hm : m = m' + 1) (hm'' : m' = m'' + 1) {Θ V W : ℤ → P.X →ₗ[R] M.X} (h : IsFam πS πT Θ)
    (hd : FamDeg Θ m'') (hV1 : IsFam πS πT V) (hV2 : FamDeg V m) (hV3 : FamLow V) (hV4 : famD m V = 0)
    (hW3 : FamHigh W) (h0 : (fun k => (V - W) k ∘ₗ η) = famD m'' Θ) :
    ∃ ζ : ℤ → P.X →ₗ[R] M.X, IsFam πS πT ζ ∧ FamDeg ζ m' ∧ FamLow ζ ∧ FamHigh ζ ∧ famDiff V = famD m' ζ := by
  obtain ⟨Θ₁, Θ₂, ⟨a1, a2, a3⟩, ⟨b1, b2, b3⟩, rfl⟩ := he.exists_split hT h𝒜 hℬ h hd
  let ζ : ℤ → P.X →ₗ[R] M.X := (fun k => V k ∘ₗ η) - famD m'' Θ₁
  have h1 : ζ = (fun k => W k ∘ₗ η) + famD m'' Θ₂ := by
    have : (fun k => V k ∘ₗ η) = (fun k => W k ∘ₗ η) + fun k => (V - W) k ∘ₗ η := by
      funext k; refine LinearMap.ext fun x => ?_
      change V k (η x) = W k (η x) + (V k (η x) - W k (η x)); abel
    change (fun k => V k ∘ₗ η) - famD m'' Θ₁ = _
    rw [this, h0, famD_add]; abel
  refine ⟨(eps m : R) • ζ, ((hV1.comp hη1).sub (a1.famD m'')).smul _,
    ((hV2.comp hη2 (by omega)).sub (a2.famD hm'')).smul _, ((hV3.comp η).sub (a3.famD m'')).smul _, ?_, ?_⟩
  · rw [h1]; exact ((hW3.comp η).add (b3.famD m'')).smul _
  · rw [famD_smul, famD_sub, famD_famD m'' m' hm'', sub_zero, famD_comp hV1 hs ht htm hη m m' hm, hV4]
    have : (fun k => (0 : ℤ → P.X →ₗ[R] M.X) k ∘ₗ η) = 0 := rfl
    rw [this, zero_add, smul_smul, eps_mul_self, one_smul]

end MathlibExt.DGBimodule
