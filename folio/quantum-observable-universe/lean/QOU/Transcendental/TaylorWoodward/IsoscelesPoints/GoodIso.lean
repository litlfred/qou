/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesPoints.SerrIso

set_option autoImplicit false

/-!
# The asymptotics nearLabels isosceles tetrahedra, for all labels: `good_iso`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation IsoSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {p : EdgeSpace}

/-- **Isosceles labels.** -/
theorem good_iso (H : IsPhase Φ) (hp : IsoPt p) : Good Φ (St 0 0) p := by
  set P : ℝ × Lab → Prop := fun z => 0 < z.1 ∧ z.2 ∈ St 0 0 ∧ Adm z.2 with hP
  set l := nearLabels (St 0 0) p with hl0
  have hh := near_h (St 0 0) p
  have ev : ∀ᶠ z in l, P z := (hh.eventually self_mem_nhdsWithin).and ((eventually_principal.2 fun _ h => h).filter_mono inf_le_right : ∀ᶠ z in nearLabels (St 0 0) p, z.2 ∈ (St 0 0) ∧ Adm z.2)
  have rg : range (Subtype.val : {z // P z} → ℝ × Lab) ∈ l := by rwa [Subtype.range_coe_subtype]
  set l' : Filter {z // P z} := comap Subtype.val l with hl'
  have ml : map Subtype.val l' = l := map_comap_of_mem rg
  have back : Tendsto Subtype.val l' l := tendsto_comap
  have hy := (near_pos (St 0 0) p).comp back
  obtain ⟨⟨⟨e1, e2, e3, e4, e5, e6⟩, ⟨t1, t2, t3, t4⟩, g⟩, i1, i2⟩ := id hp
  have tr := triangle_of_triDet e2 e3 e5 t3
  have Q : IsoSeq l' (fun i => i.1.1) (fun i => six 0 i.1.2.2.1 i.1.2.2.2.1 i.1.2.2.2.1 i.1.2.2.2.2.2.1 i.1.2.2.2.2.2.1)
      (fun i => i.1.2.2.2.1) (fun i => i.1.2.2.2.2.2.1) (fun i => i.1.2.2.1) p.2.1 p.2.2.1 p.2.2.2.2.1 :=
    { pos := fun i => i.2.1
      lim := (hh.mono_right nhdsWithin_le_nhds).comp back
      iso := fun i => ⟨rfl, rfl, rfl, rfl, rfl⟩
      symm := fun i => six_symm _ _ _ _ _ _
      even := fun i => i.2.2.2.2.2.1
      hf := ((by fun_prop : Continuous fun y : EdgeSpace => y.2.1).tendsto p).comp hy
      ha := ((by fun_prop : Continuous fun y : EdgeSpace => y.2.2.1).tendsto p).comp hy
      hb := ((by fun_prop : Continuous fun y : EdgeSpace => y.2.2.2.2.1).tendsto p).comp hy
      f0 := e2, a0 := e3, b0 := e5
      t1 := by linarith [tr.2.1], t2 := by linarith [tr.2.2], t3 := tr.1 }
  have pe : toEdge (p.1, p.2.1, p.2.2.1, p.2.2.2.2.1) = p := by
    obtain ⟨x, f, a, b, c, d⟩ := p
    dsimp only at i1 i2
    simp only [toEdge, i1, i2]
  have pt' : toEdge (p.1, p.2.1, p.2.2.1, p.2.2.2.2.1) ∈ tetDom := by rw [pe]; exact hp.1
  have half : ∀ i : {z // P z}, i.1.2.1 = 2 * (i.1.2.1 / 2) := fun i => by
    obtain ⟨⟨h, x, f, a, b, c, d⟩, h0, ⟨s1, s2⟩, ad, -⟩ := i
    change a = b + 0 at s1
    change Even (x + a + b) at ad
    rw [Nat.even_iff] at ad
    show x = 2 * (x / 2)
    omega
  have E := Q.tendsto_osc (Φ := flatPhase) (fun y hy => flatPhase_deriv hy) flatPhase_zero e1
    (fun t ht => (shorten pt' ht.1 ht.2).1) (m := fun i => i.1.2.1 / 2) (by
      refine (((by fun_prop : Continuous fun y : EdgeSpace => y.1).tendsto p).comp hy).congr fun i => ?_
      show len i.1.1 i.1.2.1 = _
      have : (i.1.2.1 : ℝ) = 2 * ((i.1.2.1 / 2 : ℕ) : ℝ) := by exact_mod_cast half i
      rw [len, ← this])
  have dm := (mem_iff (pos_of_mem pt')).1 pt'
  have S : Tendsto (fun i : {z // P z} => √(sinCoef ic (pt i.1.1 (isoP i.1.1 i.1.2.2.2.1 i.1.2.2.2.2.2.1 i.1.2.2.1) (i.1.2.1 / 2)))) l'
      (𝓝 √(sinCoef ic (p.1, p.2.1, p.2.2.1, p.2.2.2.2.1))) := by
    have c : ContinuousAt (fun y : IsoSpace => √(sinCoef ic y)) (p.1, p.2.1, p.2.2.1, p.2.2.2.2.1) :=
      (contDiffAt_sne (contDiffAt_ic (n := 0) dm) (ic_sq_lt dm)).continuousAt.sqrt
    refine c.tendsto.comp ?_
    refine Tendsto.prodMk_nhds ?_ (Q.hf.prodMk_nhds (Q.ha.prodMk_nhds Q.hb))
    refine (((by fun_prop : Continuous fun y : EdgeSpace => y.1).tendsto p).comp hy).congr fun i => ?_
    show len i.1.1 i.1.2.1 = _
    have : (i.1.2.1 : ℝ) = 2 * ((i.1.2.1 / 2 : ℕ) : ℝ) := by exact_mod_cast half i
    rw [len, ← this]
  have key := S.mul E
  rw [mul_zero] at key
  refine ⟨?_⟩
  rw [← hl0, ← ml, tendsto_map'_iff]
  refine key.congr' ?_
  filter_upwards [hy.eventually (isOpen_tetDom.mem_nhds hp.1)] with i hi
  have h2 := half i
  obtain ⟨⟨h, x, f, a, b, c, d⟩, h0, ⟨s1, s2⟩, ad⟩ := i
  dsimp only at s1 s2 h2
  simp only [add_zero] at s1 s2
  subst s1 s2
  simp only [Function.comp] at hi ⊢
  rw [h2] at hi
  refine Eq.trans ?_ (congrArg (fun v => serr Φ h (v, f, a, a, c, c)) h2.symm)
  exact (serr_iso H hi (hh := fun i : {z // P z} => i.1.1)
    (n := fun i => six 0 i.1.2.2.1 i.1.2.2.2.1 i.1.2.2.2.1 i.1.2.2.2.2.2.1 i.1.2.2.2.2.2.1)
    (A := fun i => i.1.2.2.2.1) (B := fun i => i.1.2.2.2.2.2.1) (F := fun i => i.1.2.2.1)
    (i := ⟨(h, x, f, a, a, c, c), h0, ⟨rfl, rfl⟩, ad⟩) rfl rfl rfl rfl rfl).symm

end Lab

end

end QOU.TaylorWoodward
