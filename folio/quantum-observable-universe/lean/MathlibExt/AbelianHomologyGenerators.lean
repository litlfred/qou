import MathlibExt.AbelianSecondHomology
import MathlibExt.PrimitiveAdditiveForm

/-!
# Generators of the homology of an abelian group

Let `G` be an abelian group and `k` a commutative ring. The multiplication `G × G → G` and the cross
product make the homology of `G` an associative ring (the Pontryagin product).

* `groupHomology.nerveEquiv_cross`: the cross products on the homology of nerves and on group homology
  agree.
* `AbelianHomology.prod`, `AbelianHomology.prod_assoc`: the product and its associativity.
* `AbelianHomology.wedge`: the product of the classes of `n + 1` elements of `G`, a class of degree `n + 1`.
* `AbelianHomology.span_wedge`: if `k` is a `ℚ`-algebra, these classes span `H_{n+1}(G; k)`.

Reference: K. S. Brown, *Cohomology of groups*, V.6.
-/

open CategoryTheory groupHomology KTheory TensorProduct MonoidalCategory

universe u

namespace groupHomology

/-- **The cross product of nerves is the cross product of group homology.** -/
theorem nerveEquiv_cross (k : Type u) [CommRing k] {G H : Type u} [Group G] [Group H] {p q n : ℕ}
    (h : p + q = n) (x : SSet.H k (N G) p) (y : SSet.H k (N H) q) :
    nerveEquiv (G × H) k n (SSet.Hmap k (inv (prodNerve G H)) n (SSet.cross h (x ⊗ₜ y))) =
      cross k h (nerveEquiv G k p x ⊗ₜ nerveEquiv H k q y) := by
  have e (G : Type u) [Group G] (p : ℕ) (x : SSet.H k (N G) p) :
      (HomologicalComplex.homologyMap (nerveIso k G).inv p).hom (nerveEquiv G k p x) = x :=
    (nerveEquiv G k p).symm_apply_apply x
  refine Eq.trans ?_ (congrArg (fun t => (HomologicalComplex.homologyMap (Φ k G H) n).hom (ChainTensor.cross h t))
    (congrArg₂ (· ⊗ₜ[k] ·) (e G p x) (e H q y))).symm
  have hΦ := (HomologicalComplex.homologyMap_comp ((SSet.EZ.aw k).app (N G, N H))
    ((SSet.chains k).map (inv (prodNerve G H)) ≫ (nerveIso k (G × H)).hom) n).trans
      (congrArg (_ ≫ ·) (HomologicalComplex.homologyMap_comp _ _ n))
  exact (ConcreteCategory.congr_hom hΦ _).symm

end groupHomology

namespace AbelianHomology

variable (k : Type u) [CommRing k] {G H : Type u} [CommGroup G] [CommGroup H]

noncomputable section

/-- **The product on the homology of an abelian group.** -/
def prod {p q n : ℕ} (h : p + q = n) : groupHomology (Rep.trivial k G k) p →ₗ[k]
    groupHomology (Rep.trivial k G k) q →ₗ[k] groupHomology (Rep.trivial k G k) n :=
  (AlgebraTensorModule.mk k k _ _).compr₂ (homologyMap k (mulHom G) n ∘ₗ cross k h)

theorem prod_apply {p q n : ℕ} (h : p + q = n) (x : groupHomology (Rep.trivial k G k) p)
    (y : groupHomology (Rep.trivial k G k) q) :
    prod k h x y = homologyMap k (mulHom G) n (cross k h (x ⊗ₜ y)) := rfl

variable (G) in
/-- The homology of the nerve of an abelian group, with its product. -/
def nerveProduct : SSet.HomologyProduct k (N G) :=
  homologyProduct (μ := mulHom G)
    (fun _ _ => ⟨1, fun s _ => by
      rw [one_mul, inv_one, mul_one]; exact mul_assoc s.1.1 s.1.2 s.2⟩)
    (fun _ _ => ⟨1, fun s _ => by rw [one_mul, inv_one, mul_one]; exact one_mul s⟩)
    (fun _ _ => ⟨1, fun s _ => by rw [one_mul, inv_one, mul_one]; exact mul_one s⟩)

/-- The class in the total homology. -/
def total (n : ℕ) : groupHomology (Rep.trivial k G k) n →ₗ[k] (nerveProduct k G).Hopf :=
  (nerveProduct k G).inc n ∘ₗ (nerveEquiv G k n).symm.toLinearMap

theorem total_injective (n : ℕ) : Function.Injective (total k (G := G) n) :=
  (SSet.ι_injective n).comp (nerveEquiv G k n).symm.injective

theorem total_prod {p q n : ℕ} (h : p + q = n) (x : groupHomology (Rep.trivial k G k) p)
    (y : groupHomology (Rep.trivial k G k) q) : total k n (prod k h x y) = total k p x * total k q y := by
  obtain ⟨x, rfl⟩ := (nerveEquiv G k p).surjective x
  obtain ⟨y, rfl⟩ := (nerveEquiv G k q).surjective y
  have e : (nerveEquiv G k n).symm (prod k h (nerveEquiv G k p x) (nerveEquiv G k q y)) =
      SSet.Hmap k (nerveMul (mulHom G)) n (SSet.cross h (x ⊗ₜ y)) := by
    rw [LinearEquiv.symm_apply_eq, prod_apply, ← nerveEquiv_cross, ← nerveEquiv_Hmap, nerveMul, SSet.Hmap_comp]
  have ex (p : ℕ) (x : SSet.H k (N G) p) : total k p (nerveEquiv G k p x) = (nerveProduct k G).inc p x :=
    congrArg ((nerveProduct k G).inc p) ((nerveEquiv G k p).symm_apply_apply x)
  rw [ex, ex, SSet.HomologyProduct.mul_def]
  refine (congrArg (SSet.ι k (N G) n) e).trans ?_
  refine Eq.trans ?_ (congrArg (SSet.HTmap k (nerveMul (mulHom G))) (SSet.crossT_ι h x y)).symm
  exact (SSet.HTmap_ι _ _ _).symm

/-- **The product is associative.** -/
theorem prod_assoc {p q r m s n : ℕ} (h' : p + q = m) (h : m + r = n) (hs : q + r = s) (hn : p + s = n)
    (x : groupHomology (Rep.trivial k G k) p) (y : groupHomology (Rep.trivial k G k) q)
    (z : groupHomology (Rep.trivial k G k) r) : prod k h (prod k h' x y) z = prod k hn x (prod k hs y z) :=
  total_injective k n (by rw [total_prod, total_prod, total_prod, total_prod, mul_assoc])

theorem homologyMap_prod (f : G →* H) {p q n : ℕ} (h : p + q = n) (x : groupHomology (Rep.trivial k G k) p)
    (y : groupHomology (Rep.trivial k G k) q) :
    homologyMap k f n (prod k h x y) = prod k h (homologyMap k f p x) (homologyMap k f q y) := by
  rw [prod_apply, prod_apply, ← homologyMap_comp, comp_mulHom, homologyMap_comp, homologyMap_cross]

variable {k}

/-- **The products of classes of positive degree span the homology** in degree `≥ 2`, over a
`ℚ`-algebra. -/
theorem mem_of_prod_mem [Algebra ℚ k] {n : ℕ} (hn : 2 ≤ n)
    (W : Submodule k (groupHomology (Rep.trivial k G k) n))
    (h : ∀ (p q : ℕ) (hpq : p + q = n), p ≠ 0 → q ≠ 0 → ∀ a b, prod k hpq a b ∈ W) (w) : w ∈ W := by
  have h0 (q : ℕ) (hq : q ≠ 0) (x : groupHomology (Rep.trivial k G k) q) : homologyMap k (1 : G →* G) q x = 0 :=
    CentralKill.homologyMap_one k hq x
  let L : groupHomology (Rep.trivial k (G × G) k) n →ₗ[k] groupHomology (Rep.trivial k G k) n :=
    homologyMap k (mulHom G) n - homologyMap k (MonoidHom.fst G G) n - homologyMap k (MonoidHom.snd G G) n
  have hL : W.mkQ ∘ₗ L = 0 := cross_ext k fun p q hpq a b => by
    rw [LinearMap.zero_apply, LinearMap.comp_apply]
    refine (Submodule.Quotient.mk_eq_zero W).2 ?_
    have e₁ : MonoidHom.fst G G = (mulHom G).comp ((MonoidHom.id G).prodMap 1) :=
      MonoidHom.ext fun x => (mul_one x.1).symm
    have e₂ : MonoidHom.snd G G = (mulHom G).comp ((1 : G →* G).prodMap (MonoidHom.id G)) :=
      MonoidHom.ext fun x => (one_mul x.2).symm
    rw [LinearMap.sub_apply, LinearMap.sub_apply, e₁, e₂, homologyMap_comp, homologyMap_comp, homologyMap_cross,
      homologyMap_cross, homologyMap_id', homologyMap_id']
    rcases Nat.eq_zero_or_pos p with rfl | hp
    · rw [homologyMap_zero_end, h0 q (by omega), tmul_zero, map_zero, map_zero, sub_zero, sub_self]
      exact W.zero_mem
    · rcases Nat.eq_zero_or_pos q with rfl | hq
      · rw [homologyMap_zero_end, h0 p (by omega), zero_tmul, map_zero, map_zero, sub_self, sub_zero]
        exact W.zero_mem
      · rw [h0 p hp.ne', h0 q hq.ne', tmul_zero, zero_tmul, map_zero, map_zero, sub_zero, sub_zero]
        exact h p q hpq hp.ne' hq.ne' a b
  have h2 := LinearMap.congr_fun hL (homologyMap k ((MonoidHom.id G).prod (MonoidHom.id G)) n w)
  replace h2 := (Submodule.Quotient.mk_eq_zero W).1 h2
  rw [LinearMap.sub_apply, LinearMap.sub_apply, ← homologyMap_comp, ← homologyMap_comp, ← homologyMap_comp,
    MonoidHom.fst_comp_prod, MonoidHom.snd_comp_prod, homologyMap_id',
    show (mulHom G).comp ((MonoidHom.id G).prod (MonoidHom.id G)) = powMonoidHom 2 from
      MonoidHom.ext fun x => (pow_two x).symm, homologyMap_pow] at h2
  have h4 : (2 : ℚ) ^ n - 1 - 1 ≠ 0 := by
    have h4 : (2 : ℚ) ^ 2 ≤ 2 ^ n := pow_le_pow_right₀ (by norm_num) hn
    linarith
  have hu := (IsUnit.mk0 _ h4).map (algebraMap ℚ k)
  rw [map_sub, map_sub, map_pow, map_one, map_ofNat] at hu
  obtain ⟨c, hc⟩ := hu.exists_left_inv
  have e : ((2 : ℕ) : k) ^ n • w - w - w = ((2 : k) ^ n - 1 - 1) • w := by
    rw [Nat.cast_ofNat, sub_smul, sub_smul, one_smul]
  rw [e] at h2
  have := W.smul_mem c h2
  rwa [smul_smul, hc, one_smul] at this

variable (k)

/-- **The product of the classes of `n + 1` elements**, in degree `n + 1`. -/
def wedge : (n : ℕ) → (Fin (n + 1) → G) → groupHomology (Rep.trivial k G k) (n + 1)
  | 0, a => classOne k (a 0) 1
  | n + 1, a => prod k rfl (wedge n (Fin.init a)) (classOne k (a (Fin.last (n + 1))) 1)

theorem wedge_zero (a : Fin 1 → G) : wedge k 0 a = classOne k (a 0) 1 := rfl

theorem wedge_succ (n : ℕ) (a : Fin (n + 2) → G) :
    wedge k (n + 1) a = prod k rfl (wedge k n (Fin.init a)) (classOne k (a (Fin.last (n + 1))) 1) := rfl

theorem homologyMap_wedge (f : G →* H) (n : ℕ) (a : Fin (n + 1) → G) :
    homologyMap k f (n + 1) (wedge k n a) = wedge k n (f ∘ a) := by
  induction n with
  | zero => exact homologyMap_classOne k f _ _
  | succ n ih => rw [wedge_succ, homologyMap_prod, ih, homologyMap_classOne]; rfl

theorem span_wedge_zero : Submodule.span k (Set.range (wedge k (G := G) 0)) = ⊤ := by
  refine eq_top_iff.2 fun x _ => ?_
  induction x using classOne_induction with
  | zero => exact Submodule.zero_mem _
  | add x y hx hy => exact Submodule.add_mem _ (hx trivial) (hy trivial)
  | cls g c =>
    rw [classOne_eq_smul k g c]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨fun _ => g, rfl⟩)

/-- A bilinear map sends spans to a submodule if it sends the generators to it. -/
theorem mem_of_span {A B C : Type*} [AddCommGroup A] [Module k A] [AddCommGroup B] [Module k B] [AddCommGroup C]
    [Module k C] (f : A →ₗ[k] B →ₗ[k] C) {S : Set A} {T : Set B} (W : Submodule k C)
    (h : ∀ a ∈ S, ∀ b ∈ T, f a b ∈ W) {a b} (ha : a ∈ Submodule.span k S) (hb : b ∈ Submodule.span k T) :
    f a b ∈ W :=
  Submodule.span_le (p := W.comap (f.flip b)).2
    (fun a ha => Submodule.span_le (p := W.comap (f a)).2 (h a ha) hb) ha

theorem prod_mem_span_wedge (p q : ℕ) : ∀ (n : ℕ) (h : p + 1 + (q + 1) = n + 1) (a : Fin (p + 1) → G)
    (b : Fin (q + 1) → G), prod k h (wedge k p a) (wedge k q b) ∈ Submodule.span k (Set.range (wedge k (G := G) n)) := by
  induction q with
  | zero =>
    intro n h a b
    obtain rfl : p + 1 = n := by omega
    refine Submodule.subset_span ⟨Fin.snoc a (b 0), ?_⟩
    rw [wedge_succ, Fin.init_snoc, Fin.snoc_last]
    rfl
  | succ q ih =>
    intro n h a b
    obtain rfl : p + (q + 1) + 1 = n := by omega
    rw [wedge_succ, ← prod_assoc k (m := p + (q + 1) + 1) (by omega) rfl]
    refine mem_of_span k (prod k rfl) _ ?_ (ih (p + (q + 1)) (by omega) a (Fin.init b))
      (span_wedge_zero k (G := G) ▸ Submodule.mem_top)
    rintro _ ⟨c, rfl⟩ _ ⟨d, rfl⟩
    refine Submodule.subset_span ⟨Fin.snoc c (d 0), ?_⟩
    rw [wedge_succ, Fin.init_snoc, Fin.snoc_last]
    rfl

/-- **The products of `n + 1` elements span `H_{n+1}(G; k)`**, over a `ℚ`-algebra. -/
theorem span_wedge [Algebra ℚ k] (n : ℕ) : Submodule.span k (Set.range (wedge k (G := G) n)) = ⊤ := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  rcases n with _ | n
  · exact span_wedge_zero k
  refine eq_top_iff.2 fun w _ => mem_of_prod_mem (by omega) _ (fun p q h hp hq a b => ?_) w
  obtain ⟨p, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hp
  obtain ⟨q, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hq
  refine mem_of_span k (prod k h) _ ?_ ((ih p (by omega)).symm ▸ Submodule.mem_top)
    ((ih q (by omega)).symm ▸ Submodule.mem_top)
  rintro _ ⟨c, rfl⟩ _ ⟨d, rfl⟩
  exact prod_mem_span_wedge k p q _ h c d

end

end AbelianHomology
