//! WebAssembly bindings for `qou-mesh`.
//!
//! The ring is chosen at construction from a fixed menu of moduli (const generics need the
//! modulus at compile time). Residues cross the boundary as integers in `0..N`, which are
//! exact in JavaScript for every modulus offered. A pressure that is undefined (amplitude not
//! a unit) is returned as `-1`.

use num_rational::BigRational;
use qou_mesh::aether::{self, ScreenedNetwork};
use qou_mesh::builders::{bring_graph, complete, grid, SlitLayout};
use qou_mesh::network;
use qou_mesh::ribbon::ribbon_mesh;
use qou_mesh::spiral;
use qou_mesh::step::{self, StepRule};
use qou_mesh::{Mesh, RingScalar, ZMod};
use wasm_bindgen::prelude::*;

/// Moduli the pages may choose. 12 is the one non-field, to show zero divisors.
pub const MODULI: [u64; 5] = [7, 12, 101, 257, 65537];

#[wasm_bindgen]
pub fn qou_mesh_version() -> String {
    env!("CARGO_PKG_VERSION").to_string()
}

#[wasm_bindgen]
pub fn qou_mesh_moduli() -> Vec<u32> {
    MODULI.iter().map(|&m| m as u32).collect()
}

struct Inner<const N: u64> {
    mesh: Mesh<ZMod<N>>,
    a: Vec<ZMod<N>>,
    q: ZMod<N>,
    rule: StepRule,
    steps: u64,
    /// The same network over the rationals, kept for small graphs so resistances can be shown
    /// exactly (for example 29/60 on Bring's graph) next to their residues.
    exact: Option<Mesh<BigRational>>,
    /// The shunt to ground at each vertex (zero except on the aether) and the particle
    /// sources `J` of the configuration.
    shunt: Vec<ZMod<N>>,
    j: Vec<ZMod<N>>,
    /// `(k, levels, tail)` when the mesh is the aether of `V_k`; its shunt follows `q`.
    aether: Option<(usize, usize, bool)>,
    /// `q` as the integer the caller gave, for the exact rational view.
    q_int: i64,
}

impl<const N: u64> Inner<N> {
    fn new(mesh: Mesh<ZMod<N>>, exact: Option<Mesh<BigRational>>) -> Self {
        let n = mesh.len();
        let mut s = Self {
            mesh,
            a: vec![ZMod::zero(); n],
            q: ZMod::new(2),
            rule: StepRule::Pressure,
            steps: 0,
            exact,
            shunt: vec![ZMod::zero(); n],
            j: vec![ZMod::zero(); n],
            aether: None,
            q_int: 2,
        };
        s.refresh_shunt();
        s
    }
    fn net(&self) -> ScreenedNetwork<ZMod<N>> {
        ScreenedNetwork { mesh: self.mesh.clone(), shunt: self.shunt.clone() }
    }
    /// Recompute the aether shunt for the current q (zero when q is not a unit).
    fn refresh_shunt(&mut self) {
        if let Some((k, levels, tail)) = self.aether {
            self.shunt = aether::aether(&self.q, k, levels, tail)
                .map_or(vec![ZMod::zero(); levels], |n| n.shunt);
        }
    }
    fn step(&mut self) -> bool {
        match step::step_screened(&self.net(), &self.j, self.rule, &self.q, &self.a) {
            Some(next) => {
                self.a = next;
                self.steps += 1;
                true
            }
            None => false,
        }
    }
    fn pressure(&self) -> Vec<i64> {
        self.mesh
            .pressure(&self.a)
            .into_iter()
            .map(|p| p.map_or(-1, |x| x.residue() as i64))
            .collect()
    }
    fn cycle(&self, limit: usize) -> Option<(usize, usize)> {
        let net = self.net();
        let mut seen = std::collections::HashMap::new();
        let mut cur = self.a.clone();
        for t in 0..=limit {
            if let Some(&s) = seen.get(&cur) {
                return Some((s, t - s));
            }
            seen.insert(cur.clone(), t);
            cur = step::step_screened(&net, &self.j, self.rule, &self.q, &cur)?;
        }
        None
    }
}

enum Any {
    M7(Inner<7>),
    M12(Inner<12>),
    M101(Inner<101>),
    M257(Inner<257>),
    M65537(Inner<65537>),
}

macro_rules! each {
    ($s:expr, $i:ident => $body:expr) => {
        match $s {
            Any::M7($i) => $body,
            Any::M12($i) => $body,
            Any::M101($i) => $body,
            Any::M257($i) => $body,
            Any::M65537($i) => $body,
        }
    };
}

fn build<R: RingScalar>(kind: &str, p: &serde_json::Value) -> Result<Mesh<R>, String> {
    let u = |k: &str, d: u64| p.get(k).and_then(|v| v.as_u64()).unwrap_or(d) as usize;
    let w = R::from_i64(p.get("weight").and_then(|v| v.as_i64()).unwrap_or(1));
    match kind {
        "complete" => Ok(complete(u("n", 4), &w)),
        "aether" => Ok(aether::fusion_graph(u("k", 1), u("levels", 24))),
        "bring" => Ok(bring_graph(&w)),
        "grid" => Ok(grid(u("cols", 16), u("rows", 16), &w)),
        "ribbon" => Ok(ribbon_mesh(u("tetrahedra", 8), &w)),
        "slit" => {
            let layout: SlitLayout = serde_json::from_value(p.clone()).map_err(|e| e.to_string())?;
            Ok(layout.mesh(&w))
        }
        other => Err(format!("unknown mesh kind {other}")),
    }
}

/// A mesh with an amplitude over a chosen finite ring.
#[wasm_bindgen]
pub struct MeshEngine {
    inner: Any,
}

#[wasm_bindgen]
impl MeshEngine {
    /// `kind` is `"grid"` (`cols`, `rows`), `"ribbon"` (`tetrahedra`), `"complete"` (`n`),
    /// `"bring"` (Bring's map graph, 30 vertices) or `"slit"`
    /// (`cols`, `rows`, `wall_row`, `openings`); `params` is JSON and may set `weight`.
    #[wasm_bindgen(constructor)]
    pub fn new(modulus: u32, kind: &str, params: &str) -> Result<MeshEngine, JsValue> {
        let p: serde_json::Value =
            serde_json::from_str(params).map_err(|e| JsValue::from_str(&e.to_string()))?;
        let e = |s: String| JsValue::from_str(&s);
        let exact: Option<Mesh<BigRational>> = build(kind, &p).ok().filter(|m: &Mesh<BigRational>| m.len() <= 64);
        let inner = match modulus {
            7 => Any::M7(Inner::new(build(kind, &p).map_err(e)?, exact)),
            12 => Any::M12(Inner::new(build(kind, &p).map_err(e)?, exact)),
            101 => Any::M101(Inner::new(build(kind, &p).map_err(e)?, exact)),
            257 => Any::M257(Inner::new(build(kind, &p).map_err(e)?, exact)),
            65537 => Any::M65537(Inner::new(build(kind, &p).map_err(e)?, exact)),
            m => return Err(JsValue::from_str(&format!("modulus {m} not offered"))),
        };
        let mut eng = MeshEngine { inner };
        if kind == "aether" {
            let u = |k: &str, d: u64| p.get(k).and_then(|v| v.as_u64()).unwrap_or(d) as usize;
            let tail = p.get("tail").and_then(|v| v.as_bool()).unwrap_or(true);
            let spec = (u("k", 1), u("levels", 24), tail);
            each!(&mut eng.inner, s => { s.aether = Some(spec); s.refresh_shunt(); });
        }
        Ok(eng)
    }

    pub fn modulus(&self) -> u32 {
        match &self.inner {
            Any::M7(_) => 7,
            Any::M12(_) => 12,
            Any::M101(_) => 101,
            Any::M257(_) => 257,
            Any::M65537(_) => 65537,
        }
    }

    pub fn len(&self) -> usize {
        each!(&self.inner, s => s.mesh.len())
    }

    pub fn is_empty(&self) -> bool {
        self.len() == 0
    }

    /// Set q (reduced mod N). Returns `false` when q is not a unit (the pressure step is then
    /// undefined).
    pub fn set_q(&mut self, q: i64) -> bool {
        each!(&mut self.inner, s => {
            s.q = ZMod::new(q);
            s.q_int = q;
            s.refresh_shunt();
            s.q.try_inv().is_some()
        })
    }

    /// `"pressure"`, `"reemission"` or `"fieldsum"` (relax to the configuration's field-sum
    /// pressure at rate `nu_q = hbar_q / 2`).
    pub fn set_rule(&mut self, rule: &str) -> Result<(), JsValue> {
        let r = match rule {
            "pressure" => StepRule::Pressure,
            "reemission" => StepRule::Reemission,
            "fieldsum" => StepRule::FieldSum,
            o => return Err(JsValue::from_str(&format!("unknown rule {o}"))),
        };
        each!(&mut self.inner, s => s.rule = r);
        Ok(())
    }

    /// Set every amplitude (values reduced mod N). Resets the step counter.
    pub fn set_amplitude(&mut self, a: Vec<i64>) -> Result<(), JsValue> {
        each!(&mut self.inner, s => {
            if a.len() != s.mesh.len() {
                return Err(JsValue::from_str("amplitude length differs from mesh size"));
            }
            s.a = a.iter().map(|&x| ZMod::new(x)).collect();
            s.steps = 0;
        });
        Ok(())
    }

    /// Residues of the amplitude.
    pub fn amplitude(&self) -> Vec<u32> {
        each!(&self.inner, s => s.a.iter().map(|x| x.residue() as u32).collect())
    }

    /// Residues of the discrete quantum pressure, `-1` where undefined.
    pub fn pressure(&self) -> Vec<i64> {
        each!(&self.inner, s => s.pressure())
    }

    /// Advance `count` steps. Returns the number taken (fewer only if q is not a unit).
    pub fn step(&mut self, count: u32) -> u32 {
        let mut taken = 0;
        for _ in 0..count {
            if !each!(&mut self.inner, s => s.step()) {
                break;
            }
            taken += 1;
        }
        taken
    }

    pub fn steps(&self) -> f64 {
        each!(&self.inner, s => s.steps) as f64
    }

    /// `[dirichlet, 2 sum a^2 Q]` as residues; they are equal on a symmetric mesh.
    pub fn energy_check(&self) -> Vec<u32> {
        each!(&self.inner, s => vec![
            s.mesh.dirichlet_energy(&s.a).residue() as u32,
            s.mesh.pressure_energy_twice(&s.a).residue() as u32,
        ])
    }

    /// `[pre-period, period]` of the orbit from the current state, or empty if not found
    /// within `limit` steps.
    pub fn cycle(&self, limit: usize) -> Vec<u32> {
        each!(&self.inner, s => s.cycle(limit).map_or(vec![], |(a, b)| vec![a as u32, b as u32]))
    }

    /// Multiplicative order of q (the q-spiral period, a Reading), or 0 if q is not a unit.
    pub fn q_order(&self) -> u32 {
        each!(&self.inner, s => spiral::order(&s.q, 70000).unwrap_or(0) as u32)
    }

    /// Neighbour lists as a flat JSON array of arrays (for drawing edges).
    pub fn neighbours_json(&self) -> String {
        each!(&self.inner, s => {
            let v: Vec<Vec<usize>> = (0..s.mesh.len()).map(|i| s.mesh.neighbours(i).collect()).collect();
            serde_json::to_string(&v).unwrap()
        })
    }

    /// Potential residues when a unit current enters at `source` and leaves at `sink`
    /// (grounded). Empty when the reduced Laplacian has no unit pivot in this ring.
    pub fn potential(&self, source: usize, sink: usize) -> Vec<u32> {
        each!(&self.inner, s => network::unit_current_potential(&s.mesh, source, sink)
            .map_or(vec![], |v| v.iter().map(|x| x.residue() as u32).collect()))
    }

    /// Current residues along each edge `x -> y` for that potential, as JSON
    /// `[[x, y, residue], ...]` with `x < y`.
    pub fn currents_json(&self, source: usize, sink: usize) -> String {
        each!(&self.inner, s => {
            let mut out: Vec<(usize, usize, u64)> = vec![];
            if let Some(phi) = network::unit_current_potential(&s.mesh, source, sink) {
                for x in 0..s.mesh.len() {
                    for y in s.mesh.neighbours(x) {
                        if x < y {
                            out.push((x, y, network::current(&s.mesh, &phi, x, y).residue()));
                        }
                    }
                }
            }
            serde_json::to_string(&out).unwrap()
        })
    }

    /// Effective resistance between `x` and `y`, as JSON
    /// `{"residue": n | null, "exact": "p/q" | null}`.
    pub fn resistance_json(&self, x: usize, y: usize) -> String {
        each!(&self.inner, s => {
            let r = network::green_ground(&s.mesh, 0).map(|g| network::resistance(&g, x, y).residue());
            let ex = s.exact.as_ref().and_then(|m| network::green_ground(m, 0))
                .map(|g| network::resistance(&g, x, y).to_string());
            serde_json::json!({"residue": r, "exact": ex}).to_string()
        })
    }

    /// Foster's sum and `2 (|V| - 1)` as residues; empty when the Green function is not found.
    pub fn foster(&self) -> Vec<u32> {
        each!(&self.inner, s => network::green_ground(&s.mesh, 0).map_or(vec![], |g| {
            let (a, b) = network::foster_check(&s.mesh, &g);
            vec![a.residue() as u32, b.residue() as u32]
        }))
    }

    /// Kron-eliminate the last vertex (star-mesh; with a shunt or sources, the Schur complement
    /// of `L + m^2` and the effective charges). Returns `false` if the pivot is not a unit.
    /// The amplitude loses that vertex.
    pub fn kron_step(&mut self) -> bool {
        each!(&mut self.inner, s => {
            let v = s.mesh.len().saturating_sub(1);
            if s.mesh.len() < 3 { return false; }
            if s.shunt.iter().any(|x| !x.is_zero()) || s.j.iter().any(|x| !x.is_zero()) {
                // Screened network or sources: the Schur complement of L + m^2 with the
                // effective charges. The result is no longer the bare ladder, so its shunt
                // stops following q.
                return match s.net().eliminate(v, &s.j) {
                    Some((net, j)) => {
                        s.mesh = net.mesh;
                        s.shunt = net.shunt;
                        s.j = j;
                        s.a.truncate(v);
                        s.exact = None;
                        s.aether = None;
                        true
                    }
                    None => false,
                };
            }
            match s.mesh.star_mesh(v) {
                Some(m) => {
                    s.mesh = m;
                    s.a.truncate(v);
                    s.exact = s.exact.as_ref().and_then(|e| e.star_mesh(v));
                    true
                }
                None => false,
            }
        })
    }

    /// Residues of the shunt to ground at each vertex (the forced aether shunt
    /// `[k+1] - (k+1)`, plus `hbar_q` on the last vertex when the tail is kept).
    pub fn shunt(&self) -> Vec<u32> {
        each!(&self.inner, s => s.shunt.iter().map(|x| x.residue() as u32).collect())
    }

    /// Set the particle sources `J` (values reduced mod N).
    pub fn set_sources(&mut self, j: Vec<i64>) -> Result<(), JsValue> {
        each!(&mut self.inner, s => {
            if j.len() != s.mesh.len() {
                return Err(JsValue::from_str("source length differs from mesh size"));
            }
            s.j = j.iter().map(|&x| ZMod::new(x)).collect();
        });
        Ok(())
    }

    /// Residues of the particle sources `J`.
    pub fn sources(&self) -> Vec<u32> {
        each!(&self.inner, s => s.j.iter().map(|x| x.residue() as u32).collect())
    }

    /// Residues of `(L + m^2) a` for the current amplitude: the sources it would need. For
    /// empty aether this is zero in the bulk and non-zero only on the walls.
    pub fn implied_sources(&self) -> Vec<u32> {
        each!(&self.inner, s => s.net().apply(&s.a).iter().map(|x| x.residue() as u32).collect())
    }

    /// Set the amplitude to the quantum dimensions `[n + 1]` (empty aether). `false` when q is
    /// not a unit. Resets the step counter.
    pub fn set_empty_aether(&mut self) -> bool {
        each!(&mut self.inner, s => match aether::quantum_dims(&s.q, s.mesh.len()) {
            Some(d) => { s.a = d; s.steps = 0; true }
            None => false,
        })
    }

    /// Residues of the field-sum pressure `P = (L + m^2)^{-1} J` of the configuration; empty
    /// when `L + m^2` has no unit-pivot inverse in this ring.
    pub fn field_sum(&self) -> Vec<u32> {
        each!(&self.inner, s => s.net().field_sum(&s.j)
            .map_or(vec![], |p| p.iter().map(|x| x.residue() as u32).collect()))
    }

    /// Set the amplitude to the field-sum pressure. `false` when it does not exist here.
    pub fn set_field_sum(&mut self) -> bool {
        each!(&mut self.inner, s => match s.net().field_sum(&s.j) {
            Some(p) => { s.a = p; s.steps = 0; true }
            None => false,
        })
    }

    /// The same configuration over the rationals, with q the integer last given to `set_q`:
    /// JSON `{"P": ["p/q", ...], "Q": ["p/q" | null, ...]}`, or `{"error": ...}`. Only for the
    /// aether with at most 64 levels.
    pub fn field_sum_exact_json(&self) -> String {
        let md = self.modulus() as u64;
        each!(&self.inner, s => {
            let Some((k, levels, tail)) = s.aether else {
                return serde_json::json!({"error": "not an aether mesh"}).to_string();
            };
            if levels > 64 {
                return serde_json::json!({"error": "more than 64 levels"}).to_string();
            }
            let q = BigRational::from_integer(s.q_int.into());
            let Some(net) = aether::aether(&q, k, levels, tail) else {
                return serde_json::json!({"error": "q is not invertible"}).to_string();
            };
            let half = md / 2;
            let j: Vec<BigRational> = s.j.iter().map(|x| {
                let r = x.residue() as i64;
                BigRational::from_integer((if r as u64 > half { r - md as i64 } else { r }).into())
            }).collect();
            match net.field_sum(&j) {
                Some(p) => {
                    let qp: Vec<Option<String>> = net.pressure(&p).into_iter().map(|x| x.map(|v| v.to_string())).collect();
                    serde_json::json!({"P": p.iter().map(|v| v.to_string()).collect::<Vec<_>>(), "Q": qp}).to_string()
                }
                None => serde_json::json!({"error": "L + m^2 is singular"}).to_string(),
            }
        })
    }

    /// What an observer keeping only the first `keep` levels sees: Kron-reduce with the
    /// sources and solve. JSON `{"reduced": [...], "full": [...], "agree": bool,
    /// "shunt": [...], "charges": [...]}` (residues); `{"error": ...}` when a pivot is not a unit.
    pub fn observer_json(&self, keep: usize) -> String {
        each!(&self.inner, s => {
            let net = s.net();
            let r = |v: &[ZMod<_>]| v.iter().map(|x| x.residue()).collect::<Vec<u64>>();
            let (Some(full), Some((red, jr))) = (net.field_sum(&s.j), net.kron_onto(keep, &s.j)) else {
                return serde_json::json!({"error": "a pivot is not a unit in this ring"}).to_string();
            };
            let Some(pr) = red.field_sum(&jr) else {
                return serde_json::json!({"error": "the reduced network is singular here"}).to_string();
            };
            let k = keep.min(full.len());
            serde_json::json!({
                "reduced": r(&pr), "full": r(&full[..k]), "agree": pr == full[..k],
                "shunt": r(&red.shunt), "charges": r(&jr),
            }).to_string()
        })
    }

    /// JSON `{"m2": r, "hbar": r | null, "nu": r | null, "k": k, "levels": n, "tail": b}` for
    /// the aether (`m2` is the forced shunt), or `{}` for any other mesh.
    pub fn aether_info_json(&self) -> String {
        each!(&self.inner, s => match s.aether {
            Some((k, levels, tail)) => serde_json::json!({
                "m2": aether::forced_shunt(&s.q, k).map(|x| x.residue()),
                "hbar": step::q_reeb_weight(&s.q).map(|x| x.residue()),
                "nu": aether::nu_q(&s.q).map(|x| x.residue()),
                "k": k, "levels": levels, "tail": tail,
            }).to_string(),
            None => "{}".to_string(),
        })
    }

    /// Edge weights as JSON `[[x, y, residue], ...]` with `x < y`.
    pub fn edges_json(&self) -> String {
        each!(&self.inner, s => {
            let mut out: Vec<(usize, usize, u64)> = vec![];
            for x in 0..s.mesh.len() {
                for y in s.mesh.neighbours(x) {
                    if x < y { out.push((x, y, s.mesh.weight(x, y).residue())); }
                }
            }
            serde_json::to_string(&out).unwrap()
        })
    }
}

fn parse_word(word: &str, strands: usize) -> Result<Vec<qou_mesh::braid::Letter>, String> {
    let mut w = vec![];
    for t in word.split(|c: char| c.is_whitespace() || c == ',').filter(|t| !t.is_empty()) {
        let k: i64 = t.parse().map_err(|_| format!("bad letter {t}"))?;
        let i = k.unsigned_abs() as usize;
        if k == 0 || i >= strands {
            return Err(format!("letter {k} needs 1 <= |k| < {strands}"));
        }
        w.push((i - 1, k > 0));
    }
    Ok(w)
}

fn braid_ring<const N: u64>(
    st: &qou_mesh::braid::BraidState,
    fl: &Option<qou_mesh::braid::BraidState>,
    gamma: &[i64],
    q: i64,
) -> serde_json::Value {
    use qou_mesh::braid::hecke_projectors;
    let g: Vec<ZMod<N>> = (0..st.c.len()).map(|k| ZMod::new(*gamma.get(k).unwrap_or(&1))).collect();
    let h = |s: &qou_mesh::braid::BraidState| s.twice_mutual_helicity(&g).residue();
    let proj = hecke_projectors(&ZMod::<N>::new(q))
        .map(|(p, m)| serde_json::json!({"plus": [p[0].residue(), p[1].residue()], "minus": [m[0].residue(), m[1].residue()]}));
    serde_json::json!({
        "helicity2": h(st),
        "helicity2_flipped": fl.as_ref().map(h),
        "projectors": proj,
    })
}

/// Run a braid word and report the crossing matrix, before and after flipping letter `flip`
/// (`-1` for none), as JSON. `word` is space-separated signed generator indices, 1-based
/// (`1 -2` is sigma_1 sigma_2^{-1}). `gamma` are circulations (residues mod `modulus`) used for
/// twice the mutual helicity; `q` feeds the Hecke crossing projectors.
#[wasm_bindgen]
pub fn braid_json(strands: usize, word: &str, flip: i32, modulus: u32, gamma: Vec<i64>, q: i64) -> String {
    use qou_mesh::braid::{crossing_change, BraidState};
    let w = match parse_word(word, strands) {
        Ok(w) => w,
        Err(e) => return serde_json::json!({"error": e}).to_string(),
    };
    let st = BraidState::run(strands, &w);
    let fl = (flip >= 0 && (flip as usize) < w.len())
        .then(|| BraidState::run(strands, &crossing_change(&w, flip as usize)));
    let ring = match modulus {
        7 => braid_ring::<7>(&st, &fl, &gamma, q),
        12 => braid_ring::<12>(&st, &fl, &gamma, q),
        101 => braid_ring::<101>(&st, &fl, &gamma, q),
        257 => braid_ring::<257>(&st, &fl, &gamma, q),
        65537 => braid_ring::<65537>(&st, &fl, &gamma, q),
        m => return serde_json::json!({"error": format!("modulus {m} not offered")}).to_string(),
    };
    serde_json::json!({
        "letters": w.len(),
        "pure": st.is_pure(),
        "perm": st.pos,
        "c": st.c,
        "c_flipped": fl.as_ref().map(|s| s.c.clone()),
        "pure_flipped": fl.as_ref().map(|s| s.is_pure()),
        "ring": ring,
    })
    .to_string()
}
