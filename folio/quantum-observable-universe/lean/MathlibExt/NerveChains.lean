import MathlibExt.SimplicialChains
import Mathlib.AlgebraicTopology.SimplicialSet.Nerve
import Mathlib.CategoryTheory.SingleObj
import Mathlib.RepresentationTheory.Homological.GroupHomology.Functoriality

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The chains of the nerve of a group

`groupHomology.nerveIso k G`: the chains of the nerve of `G` are the inhomogeneous chains of `G`
with trivial coefficients. In `SingleObj G` the composition is `f ≫ g = g * f`, so the isomorphism
sends the composable arrows `a₀, a₁, …` to the tuple `(a₀⁻¹, a₁⁻¹, …)`.
-/

open CategoryTheory Opposite Simplicial

universe u

namespace groupHomology

variable {k : Type u} [CommRing k] {G H : Type u} [Group G] [Group H] {n : ℕ}

/-- The element of the group from vertex `i` to vertex `j`. -/
def edge (x : (nerve (SingleObj G)) _⦋n⦌) (i j : Fin (n + 1)) (h : i ≤ j) : G :=
  (show G from (show ComposableArrows (SingleObj G) n from x).map (homOfLE h))⁻¹

theorem edge_mul (x : (nerve (SingleObj G)) _⦋n⦌) {i j l : Fin (n + 1)} (h : i ≤ j) (h' : j ≤ l) :
    edge x i j h * edge x j l h' = edge x i l (h.trans h') := by
  rw [edge, edge, edge, ← mul_inv_rev]
  exact congrArg _ ((show ComposableArrows (SingleObj G) n from x).map_comp
    (homOfLE h) (homOfLE h')).symm

/-- The bar notation of a simplex. -/
def bar (x : (nerve (SingleObj G)) _⦋n⦌) (i : Fin n) : G :=
  edge x i.castSucc i.succ (Fin.castSucc_lt_succ (i := i)).le

theorem edge_self (x : (nerve (SingleObj G)) _⦋n⦌) (i : Fin (n + 1)) : edge x i i le_rfl = 1 := by
  have := edge_mul x (le_refl i) (le_refl i)
  exact mul_eq_left.mp this

theorem edge_eq_of_bar_eq {x y : (nerve (SingleObj G)) _⦋n⦌} (h : bar x = bar y) :
    ∀ (d : ℕ) (i j : Fin (n + 1)) (hij : i ≤ j) (_ : (j : ℕ) = i + d), edge x i j hij = edge y i j hij
  | 0, i, j, hij, e => by
    obtain rfl : j = i := Fin.ext e
    rw [edge_self, edge_self]
  | d + 1, i, j, hij, e => by
    let l : Fin n := ⟨i + d, by omega⟩
    have hj : j = l.succ := Fin.ext e
    clear_value l
    subst hj
    have hd : (l.castSucc : ℕ) = i + d := by
      rw [Fin.val_succ] at e; rw [Fin.coe_castSucc]; omega
    have hl : i ≤ l.castSucc := Fin.le_def.mpr (by omega)
    rw [← edge_mul x hl (Fin.castSucc_lt_succ (i := l)).le, ← edge_mul y hl (Fin.castSucc_lt_succ (i := l)).le,
      edge_eq_of_bar_eq h d i _ hl hd]
    exact congrArg _ (congrFun h l)

theorem bar_injective : Function.Injective (bar (G := G) (n := n)) := by
  intro x y h
  refine CategoryTheory.Functor.ext (fun _ => rfl) fun i j f => ?_
  have e := inv_injective (edge_eq_of_bar_eq h (j - i) i j (leOfHom f) (by
    have := leOfHom f; omega))
  simp only [eqToHom_refl, Category.comp_id, Category.id_comp]
  exact e

theorem bar_surjective : Function.Surjective (bar (G := G) (n := n)) := by
  intro g
  refine ⟨ComposableArrows.mkOfObjOfMapSucc (fun _ => SingleObj.star G) fun i => (g i)⁻¹, ?_⟩
  funext i
  refine (congrArg (fun a : G => a⁻¹) (ComposableArrows.mkOfObjOfMapSucc_map_succ
    (fun _ => SingleObj.star G) (fun i => ((g i)⁻¹ : G)) i i.2)).trans (inv_inv _)

/-- The simplices of the nerve are the tuples. -/
noncomputable def barEquiv (G : Type u) [Group G] (n : ℕ) :
    (nerve (SingleObj G)) _⦋n⦌ ≃ (Fin n → G) :=
  Equiv.ofBijective bar ⟨bar_injective, bar_surjective⟩

theorem bar_δ (x : (nerve (SingleObj G)) _⦋n + 1⦌) (i : Fin (n + 2)) (j : Fin n) :
    bar ((nerve (SingleObj G)).δ i x) j =
      edge x (i.succAbove j.castSucc) (i.succAbove j.succ)
        ((Fin.strictMono_succAbove i).monotone (Fin.castSucc_lt_succ (i := j)).le) := rfl

theorem edge_congr (x : (nerve (SingleObj G)) _⦋n⦌) {i j i' j' : Fin (n + 1)} (h : i ≤ j)
    (hi : i = i') (hj : j = j') : edge x i j h = edge x i' j' (hi ▸ hj ▸ h) := by
  subst hi hj; rfl

theorem bar_δ_zero (x : (nerve (SingleObj G)) _⦋n + 1⦌) :
    bar ((nerve (SingleObj G)).δ 0 x) = fun j => bar x j.succ := by
  funext j
  rw [bar_δ]
  exact edge_congr x _ (Fin.succAbove_zero_apply _) (Fin.succAbove_zero_apply _)

theorem bar_δ_succ (x : (nerve (SingleObj G)) _⦋n + 1⦌) (i : Fin (n + 1)) :
    bar ((nerve (SingleObj G)).δ i.succ x) = Fin.contractNth i (· * ·) (bar x) := by
  funext j
  rw [bar_δ]
  rcases lt_trichotomy (j : ℕ) i with h | h | h
  · rw [Fin.contractNth_apply_of_lt _ _ _ _ h]
    exact edge_congr x _ (Fin.succAbove_of_castSucc_lt _ _ (by simp [Fin.lt_def]; omega))
      (Fin.succAbove_of_castSucc_lt _ _ (by simp [Fin.lt_def]; omega))
  · rw [Fin.contractNth_apply_of_eq _ _ _ _ h, bar, bar]
    refine (edge_congr x _ (Fin.succAbove_of_castSucc_lt _ _ (by simp [Fin.lt_def]; omega))
      (Fin.succAbove_of_le_castSucc _ _ (by simp [Fin.le_def]; omega))).trans ?_
    exact (edge_mul x (Fin.castSucc_lt_succ (i := _)).le (Fin.castSucc_lt_succ (i := j.succ)).le).symm
  · rw [Fin.contractNth_apply_of_gt _ _ _ _ h]
    exact edge_congr x _ (Fin.succAbove_of_le_castSucc _ _ (by simp [Fin.le_def]; omega))
      (Fin.succAbove_of_le_castSucc _ _ (by simp [Fin.le_def]; omega))

theorem bar_map (f : G →* H) (x : (nerve (SingleObj G)) _⦋n⦌) :
    bar ((nerveMap (SingleObj.mapHom G H f)).app _ x) = f ∘ bar x := by
  funext i
  exact (map_inv f _).symm

variable (k) in
/-- The chains of the nerve are the inhomogeneous chains. -/
noncomputable def nerveIso (G : Type u) [Group G] :
    (SSet.chains k).obj (nerve (SingleObj G)) ≅ inhomogeneousChains (Rep.trivial k G k) :=
  HomologicalComplex.Hom.isoOfComponents
    (fun n => (Finsupp.domLCongr (R := k) (barEquiv G n)).toModuleIso) (by
      rintro _ n rfl
      refine ModuleCat.hom_ext ((SSet.chainsBasis (k := k) _ (n + 1)).ext fun x => ?_)
      have single (n : ℕ) (x : (nerve (SingleObj G)) _⦋n⦌) :
          Finsupp.domLCongr (R := k) (M := k) (barEquiv G n) (SSet.single (k := k) x) =
            Finsupp.single (bar x) 1 := Finsupp.domLCongr_single _ _ _
      change (inhomogeneousChains (Rep.trivial k G k)).d (n + 1) n
          (Finsupp.domLCongr (R := k) (M := k) (barEquiv G (n + 1)) (SSet.single (k := k) x)) =
        Finsupp.domLCongr (R := k) (M := k) (barEquiv G n)
          (((SSet.chains k).obj (nerve (SingleObj G))).d (n + 1) n (SSet.single x))
      rw [single, SSet.chains_d_single, inhomogeneousChains.d_def, map_sum, Fin.sum_univ_succ]
      refine (inhomogeneousChains.d_single (A := Rep.trivial k G k) n (bar x) (1 : k)).trans ?_
      refine congrArg₂ (· + ·) ?_ (Finset.sum_congr rfl fun i _ => ?_)
      · refine Eq.trans ?_ (congrArg _ (one_smul ℤ _)).symm
        rw [single, bar_δ_zero]; rfl
      · refine Eq.trans ?_ (map_zsmul _ _ _).symm
        rw [single, bar_δ_succ, ← Int.cast_smul_eq_zsmul k]
        simp)

section

variable {k : Type u} [CommRing k] {G H : Type u} [Group G] [Group H]

/-- The map of trivial representations over a homomorphism. -/
noncomputable abbrev trivialMap (k : Type u) [CommRing k] (f : G →* H) :
    Rep.trivial k G k ⟶ (Rep.res f (Rep.trivial k H k)) := 𝟙 _

theorem nerveIso_naturality (f : G →* H) :
    (SSet.chains k).map (nerveMap (SingleObj.mapHom G H f)) ≫ (nerveIso k H).hom =
      (nerveIso k G).hom ≫ chainsMap f (trivialMap k f) := by
  refine HomologicalComplex.hom_ext _ _ fun n => ModuleCat.hom_ext
    ((SSet.chainsBasis (k := k) _ n).ext fun x => ?_)
  have single {G : Type u} [Group G] (x : (nerve (SingleObj G)) _⦋n⦌) :
      ((nerveIso k G).hom).f n (SSet.single (k := k) x) = Finsupp.single (bar x) (1 : k) :=
    Finsupp.domLCongr_single _ _ _
  change ((nerveIso k H).hom).f n
      (((SSet.chains k).map (nerveMap (SingleObj.mapHom G H f))).f n (SSet.single x)) =
    (chainsMap f (trivialMap k f)).f n (((nerveIso k G).hom).f n (SSet.single x))
  rw [SSet.chains_map_single, single, single, bar_map]
  exact (chainsMap_f_single f (trivialMap k f) n (bar x) (1 : k)).symm

end

end groupHomology
