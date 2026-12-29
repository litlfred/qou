import MathlibExt.KanComplex.Hurewicz
import MathlibExt.KanComplex.KillHomotopy
import MathlibExt.TorsionIso

/-!
# The rational Whitehead theorem

Let `k` be a commutative `ℚ`-algebra and let `f : X ⟶ Y` be a map of simply connected Kan
complexes. If `f` is an isomorphism on homology with coefficients `k`, then it is an isomorphism
`k ⊗ π_j(X) → k ⊗ π_j(Y)` for all `j ≥ 2` (`SSet.bijective_pi_of_homology`).

The proof is by induction on the first degree `m` in which there may be homotopy. By the Hurewicz
theorem `f` is an isomorphism on `k ⊗ π_m`. So the map of the Eilenberg–MacLane complexes
`K(π_m, m - 1)` is an isomorphism on homology, and by the comparison theorem `f` lifts to a map with the
same property of the total spaces `SSet.killed`, which have no homotopy in degree `m` and the same
homotopy above.
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial ChainComplex

universe u

namespace SSet

variable {k : Type u} [CommRing k] {X Y : SSet.{u}} [HornFilling X] [HornFilling Y] (f : X ⟶ Y)
  (x : X _⦋0⦌) (n : ℕ)

section Naturality

variable [Subsingleton (X _⦋n + 1⦌)] [Subsingleton (Y _⦋n + 1⦌)]

theorem map_simplexClass (z : X _⦋n + 2⦌) :
    KanPi.map f x (n + 1) (simplexClass x n z) = simplexClass (f.app _ x) n (f.app _ z) := rfl

/-- The map of the total spaces. -/
noncomputable def killedMap : killed x n ⟶ killed (f.app _ x) n where
  app Δ := TypeCat.ofHom fun z => ⟨(f.app Δ z.1.1, (Coch.map (n + 1) (KanPi.map f x (n + 1))).app Δ z.1.2), by
    refine Eq.trans (Subtype.ext (funext fun t => ?_))
      ((congrArg ((EM.map (n + 2) (KanPi.map f x (n + 1))).app Δ) z.2).trans
        (ConcreteCategory.congr_hom (NatTrans.congr_app (EM.coboundary_naturality (KanPi.map f x (n + 1))) Δ) z.1.2))
    exact congrArg (simplexClass (f.app _ x) n) (ConcreteCategory.congr_hom (f.naturality t.op) z.1.1).symm⟩
  naturality _ _ g := by
    refine ConcreteCategory.hom_ext _ _ fun z => Subtype.ext (Prod.ext ?_ ?_)
    · exact ConcreteCategory.congr_hom (f.naturality g) z.1.1
    · rfl

theorem killedMap_base : (killedMap f x n).app _ (killed.base x n) = killed.base (f.app _ x) n :=
  Subtype.ext (Prod.ext rfl (funext fun _ => map_one (KanPi.map f x (n + 1))))

/-- **The map of the total spaces is an isomorphism on homology.** -/
theorem bijective_killedMap [Algebra ℚ k] [SSet.SplitChains k]
    (h : (KanPi.map f x (n + 1)).IsTorsionIso) (hf : ∀ m, Function.Bijective (hm ((chains k).map f) m))
    (m : ℕ) : Function.Bijective (hm ((chains k).map (killedMap f x n)) m) :=
  (killed.isPrincipal_proj x n).bijective_of_quotient (killedMap f x n) f rfl
    (EM.map (n + 1) (KanPi.map f x (n + 1))) (killed.isPrincipal_proj (f.app _ x) n)
    (fun _ _ => Subtype.ext (Prod.ext rfl (funext fun _ => map_mul (KanPi.map f x (n + 1)) _ _))) EM.isGeneratedBy_one
    (Subtype.ext (funext fun _ => map_one _)) (EM.bijective_map h.ker h.coker n) hf m

theorem map_proj_killedMap (j : ℕ) (a : KanPi (killed.base x n) j) :
    KanPi.map (killed.proj (f.app _ x) n) ((killedMap f x n).app _ (killed.base x n)) j
      (KanPi.map (killedMap f x n) (killed.base x n) j a) =
    KanPi.map f x j (KanPi.map (killed.proj x n) (killed.base x n) j a) := by
  obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
  rfl

/-- The property passes from the total spaces to the base spaces. -/
theorem isTorsionIso_of_killedMap {j : ℕ} (hj : n + 2 ≤ j)
    (h : (KanPi.map (killedMap f x n) (killed.base x n) j).IsTorsionIso) :
    (KanPi.map f x j).IsTorsionIso := by
  have h₁ (v) (hv : v = killed.base (f.app _ x) n) :
      Function.Bijective (KanPi.map (killed.proj (f.app _ x) n) v j) := by
    subst hv
    exact killed.bijective_pi hj
  exact h.of_square (killed.bijective_pi hj) (h₁ _ (killedMap_base f x n)) (map_proj_killedMap f x n j)

end Naturality

/-- The map of the Eilenberg subcomplexes. -/
def eilenbergMap (M : ℕ) : (eilenberg x M : SSet.{u}) ⟶ (eilenberg (f.app _ x) M : SSet.{u}) where
  app Δ := TypeCat.ofHom fun z => ⟨f.app Δ z.1, fun g => (ConcreteCategory.congr_hom (f.naturality g.op) z.1).symm.trans
    ((congrArg (f.app _) (z.2 g)).trans (app_pt f x M))⟩
  naturality _ _ g := ConcreteCategory.hom_ext _ _ fun z => Subtype.ext (ConcreteCategory.congr_hom (f.naturality g) z.1)

variable {x n}

/-- The lowest homotopy group. -/
theorem isTorsionIso_of_hurewicz [Algebra ℚ k] [Nontrivial k] (hX : IsConnectedAt x)
    (hY : IsConnectedAt (f.app _ x)) (h₁ : ∀ i ≤ n, Subsingleton (KanPi x i))
    (h₂ : ∀ i ≤ n, Subsingleton (KanPi (f.app _ x) i))
    (hf : Function.Bijective (hm ((chains k).map f) (n + 2))) :
    (KanPi.map f x (n + 1)).IsTorsionIso := by
  refine MonoidHom.isTorsionIso_of_bijective (k := k) ?_
  refine (Function.Bijective.of_comp_iff' (hurewicz_bijective k (f.app _ x) n hY h₂) _).mp ?_
  convert hf.comp (hurewicz_bijective k x n hX h₁) using 1
  exact funext fun t => (homologyMap_hurewiczTensor k x n f t).symm

/-- The statement in the form for the induction on `d`. -/
theorem isTorsionIso_aux [Algebra ℚ k] [SSet.SplitChains k] [Nontrivial k] (d : ℕ) :
    ∀ (n : ℕ) {X Y : SSet.{u}} [HornFilling X] [HornFilling Y] (f : X ⟶ Y) (x : X _⦋0⦌),
      IsConnectedAt x → IsConnectedAt (f.app _ x) → (∀ i ≤ n, Subsingleton (KanPi x i)) →
      (∀ i ≤ n, Subsingleton (KanPi (f.app _ x) i)) →
      (∀ m, Function.Bijective (hm ((chains k).map f) m)) → ∀ j ≤ n + 1 + d,
      (KanPi.map f x j).IsTorsionIso := by
  induction d with
  | zero =>
    intro n X Y _ _ f x hX hY h₁ h₂ hf j hj
    rcases hj.eq_or_lt with rfl | hj
    · exact isTorsionIso_of_hurewicz f hX hY h₁ h₂ (hf _)
    · have := h₁ j (by omega)
      have := h₂ j (by omega)
      exact MonoidHom.isTorsionIso_of_subsingleton _
  | succ d ih =>
    intro n X Y _ _ f x hX hY h₁ h₂ hf j hj
    rcases Nat.lt_or_ge j (n + 2) with h | h
    · exact ih n f x hX hY h₁ h₂ hf j (by omega)
    let f' := eilenbergMap f x (n + 1)
    let x' := eilenberg.vertex x (n + 1)
    have hq {X : SSet.{u}} [HornFilling X] (x : X _⦋0⦌) (hX : IsConnectedAt x)
        (h : ∀ i ≤ n, Subsingleton (KanPi x i)) (m : ℕ) :
        Function.Bijective (hm ((chains k).map (eilenberg x (n + 1)).ι) m) := by
      have := (eilenberg.deformation hX fun i hi => h i (Nat.le_of_lt_succ hi)).quasiIso_ι k
        (K := eilenberg x (n + 1)) fun _ => rfl
      exact ConcreteCategory.bijective_of_isIso
        (HomologicalComplex.homologyMap ((chains k).map (eilenberg x (n + 1)).ι) m)
    have hf' (m : ℕ) : Function.Bijective (hm ((chains k).map f') m) := by
      refine (Function.Bijective.of_comp_iff' (hq _ hY h₂ m) _).mp ?_
      have e : ⇑(hm ((chains k).map (eilenberg (f.app _ x) (n + 1)).ι) m) ∘ ⇑(hm ((chains k).map f') m) =
          ⇑(hm ((chains k).map f) m) ∘ ⇑(hm ((chains k).map (eilenberg x (n + 1)).ι) m) :=
        funext fun t => by
          rw [Function.comp_apply, Function.comp_apply, ← hm_comp, ← hm_comp, ← Functor.map_comp,
            ← Functor.map_comp]
          rfl
      rw [e]
      exact (hf m).comp (hq _ hX h₁ m)
    suffices h' : (KanPi.map f' x' j).IsTorsionIso from
      h'.of_square (eilenberg.piEquiv (x := x) (by omega)).bijective
        (eilenberg.piEquiv (x := f.app _ x) (by omega)).bijective fun a => by
          obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
          rfl
    have s₁ := eilenberg.subsingleton (x := x) (M := n + 1) le_rfl
    have s₂ := eilenberg.subsingleton (x := f.app _ x) (M := n + 1) le_rfl
    have pi {X : SSet.{u}} [HornFilling X] [Subsingleton (X _⦋n + 1⦌)] (x : X _⦋0⦌) (i : ℕ) (hi : i ≤ n) :
        Subsingleton (KanPi x i) := by
      have := subsingleton_of_le (X := X) (j := i + 1) (n := n + 1) (by omega)
      refine ⟨fun a b => ?_⟩
      obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
      obtain ⟨b, rfl⟩ := KanPi.mk_surjective b
      exact congrArg _ (Subtype.ext (Subsingleton.elim _ _))
    have conn {X : SSet.{u}} [Subsingleton (X _⦋n + 1⦌)] (x : X _⦋0⦌) : IsConnectedAt x := fun v => by
      have := subsingleton_of_le (X := X) (j := 0) (n := n + 1) (by omega)
      exact ⟨pt x 1, Subsingleton.elim _ _, Subsingleton.elim _ _⟩
    have h₃ : (KanPi.map f' x' (n + 1)).IsTorsionIso :=
      isTorsionIso_of_hurewicz (k := k) f' (conn x') (conn _) (pi x') (pi _) (hf' _)
    refine isTorsionIso_of_killedMap f' x' n h (ih (n + 1) (killedMap f' x' n) (killed.base x' n)
      killed.isConnectedAt_base ?_ (fun i hi => killed.subsingleton_pi hi) ?_
      (bijective_killedMap f' x' n h₃ hf') j (by omega))
    · rw [killedMap_base]
      exact killed.isConnectedAt_base
    · rw [killedMap_base]
      exact fun i hi => killed.subsingleton_pi hi

variable [Algebra ℚ k] [SSet.SplitChains k]

/-- **The rational Whitehead theorem.** Let `f` be a map of simply connected Kan complexes that is an
isomorphism on homology with coefficients in a nontrivial commutative `ℚ`-algebra. Then the
kernel and the cokernel of `f` on every homotopy group are torsion. -/
theorem isTorsionIso_pi_of_homology [Nontrivial k] (hX : IsConnectedAt x) (hY : IsConnectedAt (f.app _ x))
    (h₁ : Subsingleton (KanPi x 0)) (h₂ : Subsingleton (KanPi (f.app _ x) 0))
    (hf : ∀ m, Function.Bijective (hm ((chains k).map f) m)) (j : ℕ) :
    (KanPi.map f x j).IsTorsionIso :=
  isTorsionIso_aux (k := k) j 0 f x hX hY (fun i hi => Nat.le_zero.mp hi ▸ h₁)
    (fun i hi => Nat.le_zero.mp hi ▸ h₂) hf j (by omega)

/-- **The rational Whitehead theorem**, with the tensor product: the map
`k ⊗ π_(j+2)(X) → k ⊗ π_(j+2)(Y)` is bijective. -/
theorem bijective_pi_of_homology (hX : IsConnectedAt x) (hY : IsConnectedAt (f.app _ x))
    (h₁ : Subsingleton (KanPi x 0)) (h₂ : Subsingleton (KanPi (f.app _ x) 0))
    (hf : ∀ m, Function.Bijective (hm ((chains k).map f) m)) (j : ℕ) :
    Function.Bijective ((KanPi.map f x (j + 1)).toAdditive.toIntLinearMap.lTensor k) := by
  cases subsingleton_or_nontrivial k with
  | inl h =>
    have h₃ (M : Type u) [AddCommGroup M] : Subsingleton (TensorProduct ℤ k M) :=
      Module.subsingleton k _
    exact ⟨fun _ _ _ => (h₃ _).elim _ _, fun _ => ⟨0, (h₃ _).elim _ _⟩⟩
  | inr h => exact (isTorsionIso_pi_of_homology (k := k) f hX hY h₁ h₂ hf (j + 1)).bijective k

end SSet
