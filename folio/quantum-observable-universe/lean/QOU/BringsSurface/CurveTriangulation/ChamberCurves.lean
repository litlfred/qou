/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.BringsSurface.CurveTriangulation.ChamberJump
import QOU.Core.SurfaceSideValues

/-!
# Eight closed curves on the chambers of Bring's curve

`sides o` is the surface of the 240 chambers as a set of triangles with glued sides, with the
orientation `o`. The curves `loopA o k` and `loopB o k`, `k < 4`, pass through 36 and 44 chambers.
They have the intersection numbers of a symplectic basis: `loopA o k` meets `loopB o k` once, and all
other intersection numbers are `0` (`crossing_AB`, `crossing_AA`, `crossing_BB`; the function
`crossing` is twice the intersection number).

The curves are tables: `enT` has the sides of entry, `exT` the sides of exit, `thT` the third sides,
and `tuT` the turns. The side `(i, e)` has the number `3 i + e`. The curves `loopB` have opposite
directions for the two orientations. The tables are checked by the kernel.
-/

set_option autoImplicit false

namespace QOU.Brings.ChamberTable

open QOU.Core.AngledGluing Finset

/-- The surface of the chambers, with an orientation. -/
def sides (o : Bool) : Sides (Fin 240 × Fin 3) where
  rot x := (x.1, if sg x.1 = o then x.2 + 1 else x.2 + 2)
  cross x := (nb x.2 x.1, x.2)
  rot_rot_rot x := by
    have h : ∀ e : Fin 3, e + 1 + 1 + 1 = e ∧ e + 2 + 2 + 2 = e := by decide
    ext1
    · rfl
    · dsimp only; split
      · exact (h _).1
      · exact (h _).2
  rot_ne x h := by
    have h1 := congrArg Prod.snd h
    have h2 : ∀ e : Fin 3, e + 1 ≠ e ∧ e + 2 ≠ e := by decide
    dsimp only at h1; split at h1
    · exact (h2 _).1 h1
    · exact (h2 _).2 h1
  cross_cross x := Prod.ext (nb_nb _ _) rfl
  cross_ne x h := by
    have h1 := congrArg (fun y => sg y.1) h
    dsimp only at h1
    rw [sg_nb] at h1
    cases h2 : sg x.1 <;> rw [h2] at h1 <;> exact Bool.noConfusion h1

/-- An entry of a table of numbers with `w` bits. -/
def ent (T : List ℕ) (w c j : ℕ) : ℕ := T.getD c 0 / 2 ^ (w * j) % 2 ^ w

/-- The sides of entry. -/
def enT : List ℕ := [
    0x140f04029c9f2788b96a9b9f281a19795f57b7299f4210d448d1354d4004504e13d5053f75a471e8661ac6405414,
    0x1a1685f161374bd2d7a23582a0f821af69da5711813d8fb3ccf243cce0180a0a42d0ac92a0d7637c300d43a06c1a,
    0x621fcaa0dc180742107cb655d3a13c000140901c263a8ef3a1735ad696e2b9a9aaba9257941f57d1211986b18c62,
    0x3d29085170180742107cb655d3a1385312c491d24d7d1204952a5254d532056a9af69da5711813d8fb3d0470fc3d,
    0x140f041118f53e4f7609c271dc0adeafaba8f909da77a2189624b15d06619c86e1459d60354d40000414c4b12474935f4484661ac6405414,
    0x190e0a9200610481703c0d321153a8ef3a1735ad696e2b9aa2709d67a27c9e22e5aa6a9fa5e95b321d769df761434ed39560b50782306c19,
    0x621fcaa0dc1807421080554d15d348d73411342d09681c95f0d8374e20cc322be665b9735b1bb6cdb2afe288b6327c5f57d1211986b18c62,
    0x131887f2a8360ec330c4e05d1795f9cd745cfb1a2289e2077dd775a471e8661a9254a5287b6308456259d6035ccf335103c4440301105413,
    0x140f04029c9f2788b96a9b9f281a19795f57b7299f4210d448d1354d4004504e13d5053f75a471e8661ac6405414,
    0x1a1685f161374bd2d7a23582a0f821af69da5711813d8fb3ccf243cce0180a0a42d0ac92a0d7637c300d43a06c1a,
    0x621fcaa0dc180742107cb655d3a13c000140901c263a8ef3a1735ad696e2b9a9aaba9257941f57d1211986b18c62,
    0x3d29085170180742107cb655d3a1385312c491d24d7d1204952a5254d532056a9af69da5711813d8fb3d0470fc3d,
    0x12058651a467489f3938731204d14803008d23596159a158699b669cfb1a2289e20775dc90690ab2b1ad9c1715c4604f63ecf411c3f0f812,
    0x180742107cb655d384f542765dd76e1eb2e94a669da72592309c2827b9ce72a9eba6dd685b5723a4ed3ad1631c0c0441504c621fcaa0dc18,
    0x601946919d227c9f77c2338ae29b01b06d5ba5b5715c2652c0300d0e336cda5edca67d0843512344d534d5e4cc560782306c190e0a920060,
    0x1205c0f038433c90f330d1359615956384a2f7b9264ad241a4681e648751d977a2189624b15ce74dcc5fd775d8df0c0350e4382a48018412]

/-- The sides of exit. -/
def exT : List ℕ := [
    0xf83f298a12708c9669c9f67fa1d785fd7a725a04250b44cd035cd20084f4e93b50d3e756481e4681a46505812,
    0x1705d165364c52c79e3682e0d825ae6a5a470d823dcf93d4f0440cd020090a02f0a891a1175380310cc3b07018,
    0x200a90e01906c23078b5561391400100c0b018253b0ed3a5725b5686debaa9ea9a9656945f67c92219c6919460,
    0x28c8616c1a06c23078b55613914051134481ce4e7cd2248d2b5214f52a066adad6a5a470d823dcf93d4461043c,
    0xf83f11cf43ecf6605c4715c1adab1ab290905dc7762089e22b19cf6699b86a1559961358d2008031484d12073939f3488671a46505812,
    0xdcaa1fc6204c150440c31d163aced3a5725b5686debaa9e729ce7b2809c23259a729da6694b2e1e76ddd765424f53855cb607c2107418,
    0x200a90e01906c23078564cd5e34cd5345124350867dca5ecda36ce30d0302c2655c1715b5ba6d5b0b02298ae337c1f77c92219c6919460,
    0x184802a4380e4350c0df5d9775fdcc74dceb162489621779d9752481e4681a5244ad267ba2f8496359561358d13310f3c8430380f05c12,
    0xf83f298a12708c9669c9f67fa1d785fd7a725a04250b44cd035cd20084f4e93b50d3e756481e4681a46505812,
    0x1705d165364c52c79e3682e0d825ae6a5a470d823dcf93d4f0440cd020090a02f0a891a1175380310cc3b07018,
    0x200a90e01906c23078b5561391400100c0b018253b0ed3a5725b5686debaa9ea9a9656945f67c92219c6919460,
    0x28c8616c1a06c23078b55613914051134481ce4e7cd2248d2b5214f52a066adad6a5a470d823dcf93d4461043c,
    0x54641ac66485f4934741244b14c04000d43556059e1486d9c661d0b162489621779da90a8fabaafaddc071dc2608f73e4f5118410f014,
    0x6c23078b5561394ed43761df76a1db3295a5e9fa6a5a22c9e27e7a9d670aa2b96e1695ad733a0ef3a9153200d03c1704861200a90e019,
    0x18c6b199217d1f57c6328b628afdb26cdbb5b1735ba662bc320cce2374d85f1c96810942d13340d73495d4d05508021074180dcaa1fc62,
    0x5411030443c510334cf35d6059d62846307b5284a5251a8661ea47759d777e2089e22b19cf745cd5f9795d0e00c4330ec362a87f18813]

/-- The third sides. -/
def thT : List ℕ := [
    0xf441294a02748a9629a9fa80a15775f97c7219e4290c444cf358d30004e4e53c50940752461e0671a86305c13,
    0x16c5e15d354c12e79a348320e81dad6a1a6709803e0fa3d0f1438cc01c0b09c2e0b090a0974378320d03907419,
    0x1f8a80d81a07022080b455938138020100a020243acee39d715b16a6dab8aa2aaa8e5593df77cd201a06a19061,
    0x288841681907022080b45593813c521304a1ca4c7c9214912951d4e52e046b1ae6a1a6709803e0fa3cc451003e,
    0xf440114f33e8f8601c3719bfad6b0ab68e901db77e1f89a23b11ce6659d866135955f35cd3004051444c12872931f2480681a86305c13,
    0xd8a81f860050160400e319143b0ee39d715b16a6dab8a9a719d2792849d22a58a6e9ea6296b2a1c771de75d414f13a558b4080220701a,
    0x1f8a80d81a0702207c544c95c350d633d114310a679c85e8d9370e10d4312ba645bd725adb96d1b1afa2a8b2317bdf67cd201a06a19061,
    0x1807e2a0370e8340c8de5d5785f5cb749d0b122389a1f775d8756461e0671ad234a9277b22e841645995f354d03390e3c0420341005814,
    0xf441294a02748a9629a9fa80a15775f97c7219e4290c444cf358d30004e4e53c50940752461e0671a86305c13,
    0x16c5e15d354c12e79a348320e81dad6a1a6709803e0fa3d0f1438cc01c0b09c2e0b090a0974378320d03907419,
    0x1f8a80d81a07022080b455938138020100a020243acee39d715b16a6dab8aa2aaa8e5593df77cd201a06a19061,
    0x288841681907022080b45593813c521304a1ca4c7c9214912951d4e52e046b1ae6a1a6709803e0fa3cc451003e,
    0x5c631a868481f2930721284c14405004d335d5f596138659d665ceb122389a1f77ddb9028eab6b0ad5bf719c3600f83e8f3114400f413,
    0x7022080b45593a4f14175dde7721cb2a96a629ea6e582289d286799d271a9ab86d96a5b17139cee3b1143180e04016050601f8a80d81a,
    0x1906a1a1207cdf67be318b22aaf9b16d1b95ad725be642b8310d4e1370d95e9c86790a4311133cd63515c4c85407c220701a0d8a81f861,
    0x5810034423c10e338d03555f599648422e7b1274a9231ac671e246755d87761f89a23b11d0749cb5f5785d4de0c8340e8372a07e18014]

/-- The turns. -/
def tuT : List ℕ := [
    0x58b4b311a,
    0xcb4b72a15,
    0x1212cb457,
    0xe23b996d2,
    0x35994d095ea,
    0xf6d2e53b4b6,
    0x11d2e533597,
    0x1d35994e971,
    0xa74b4cee5,
    0x34b48d5ea,
    0xeded34ba8,
    0x1dc46692d,
    0xaf521653358,
    0xda5b94e96de,
    0xd35994e9711,
    0x1d2e5335971]

/-- The number of the curve: orientation, kind and place. -/
def num (o t : Bool) (k : Fin 4) : ℕ := 8 * o.toNat + 4 * t.toNat + k.val

/-- The number of chambers on a curve. -/
def len (t : Bool) : ℕ := if t then 44 else 36

/-- A side from its number. -/
def dec (n : ℕ) : Fin 240 × Fin 3 := (Fin.ofNat 240 (n / 3), Fin.ofNat 3 n)

/-- The number of a side. -/
def cod (x : Fin 240 × Fin 3) : ℕ := 3 * x.1.val + x.2.val

theorem cod_injective {x y : Fin 240 × Fin 3} (h : cod x = cod y) : x = y := by
  obtain ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ := x
  obtain ⟨⟨c, hc⟩, ⟨d, hd⟩⟩ := y
  simp only [cod] at h
  simp only [Prod.mk.injEq, Fin.mk.injEq]
  omega

/-- The side of entry number `j`. -/
def enter (o t : Bool) (k : Fin 4) (j : ℕ) : Fin 240 × Fin 3 := dec (ent enT 10 (num o t k) j)

/-- The turn number `j`. -/
def turn (o t : Bool) (k : Fin 4) (j : ℕ) : Bool := ent tuT 1 (num o t k) j == 1

theorem enter_succ : ∀ o t k, ∀ j < len t,
    (sides o).move (turn o t k j) (enter o t k j) = enter o t k (j + 1) := by decide +kernel

theorem enter_len : ∀ o t k, enter o t k (len t) = enter o t k 0 := by decide +kernel

theorem walk_eq (o t : Bool) (k : Fin 4) {j : ℕ} (hj : j ≤ len t) :
    walk (sides o).move (enter o t k 0) (turn o t k) j = enter o t k j := by
  induction j with
  | zero => rfl
  | succ j ih => rw [walk, ih (by omega), enter_succ o t k j (by omega)]

/-- The closed curves: `t = false` for the first kind and `t = true` for the second kind. -/
def loop (o t : Bool) (k : Fin 4) : (sides o).Curve where
  start := enter o t k 0
  turns := turn o t k
  length := len t
  closed := (walk_eq o t k le_rfl).trans (enter_len o t k)

/-! ## The intersection numbers -/

theorem cod_enter : ∀ o t k, ∀ j < len t, cod (enter o t k j) = ent enT 10 (num o t k) j := by
  decide +kernel

theorem cod_exit : ∀ o t k, ∀ j < len t, cod ((sides o).exit (turn o t k j) (enter o t k j)) =
    ent exT 10 (num o t k) j := by decide +kernel

theorem cod_third : ∀ o t k, ∀ j < len t, cod ((sides o).exit (!turn o t k j) (enter o t k j)) =
    ent thT 10 (num o t k) j := by decide +kernel

/-- The exits minus the entries of a curve through the side with number `n`, from the tables. -/
def fluxT (o t : Bool) (k : Fin 4) (n : ℕ) : ℤ :=
  ∑ j ∈ range (len t), ((if ent exT 10 (num o t k) j = n then 1 else 0) -
    if ent enT 10 (num o t k) j = n then 1 else 0)

theorem flux_loop (o t : Bool) (k : Fin 4) (e : Fin 240 × Fin 3) :
    (loop o t k).flux e = fluxT o t k (cod e) := by
  rw [Sides.Curve.flux, Sides.flux, fluxT]
  refine sum_congr rfl fun j hj => ?_
  have hj' := mem_range.1 hj
  have h1 := walk_eq o t k hj'.le
  have h2 : ∀ x, (x = e) = (cod x = cod e) := fun x =>
    propext ⟨congrArg cod, cod_injective⟩
  change ((if (sides o).exit (turn o t k j) (walk (sides o).move (enter o t k 0) (turn o t k) j) = e
    then 1 else 0) - if walk (sides o).move (enter o t k 0) (turn o t k) j = e then 1 else 0) = _
  simp only [h1, h2, cod_enter o t k j hj', cod_exit o t k j hj']

theorem crossing_loop (o t t' : Bool) (k k' : Fin 4) :
    (loop o t k).crossing (loop o t' k') = ∑ j ∈ range (len t'),
      sgn (turn o t' k' j) * fluxT o t k (ent thT 10 (num o t' k') j) := by
  rw [Sides.Curve.crossing, Sides.Curve.eval, Sides.period]
  refine sum_congr rfl fun j hj => ?_
  have hj' := mem_range.1 hj
  have h1 := walk_eq o t' k' hj'.le
  change sgn (turn o t' k' j) • (loop o t k).flux ((sides o).exit (!turn o t' k' j)
    (walk (sides o).move (enter o t' k' 0) (turn o t' k') j)) = _
  rw [h1, flux_loop, cod_third o t' k' j hj', smul_eq_mul]

end QOU.Brings.ChamberTable
