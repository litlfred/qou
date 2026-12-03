//! WebAssembly bindings for `qou-mesh`.
//!
//! The ring is chosen at construction from a fixed menu of moduli (const generics need the
//! modulus at compile time). Residues cross the boundary as integers in `0..N`, which are
//! exact in JavaScript for every modulus offered. A pressure that is undefined (amplitude not
//! a unit) is returned as `-1`.

use qou_mesh::builders::{grid, SlitLayout};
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
}

impl<const N: u64> Inner<N> {
    fn new(mesh: Mesh<ZMod<N>>) -> Self {
        let n = mesh.len();
        Self { mesh, a: vec![ZMod::zero(); n], q: ZMod::new(2), rule: StepRule::Pressure, steps: 0 }
    }
    fn step(&mut self) -> bool {
        match step::step(&self.mesh, self.rule, &self.q, &self.a) {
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
        step::find_cycle(&self.mesh, self.rule, &self.q, &self.a, limit)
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

fn build<const N: u64>(kind: &str, p: &serde_json::Value) -> Result<Mesh<ZMod<N>>, String> {
    let u = |k: &str, d: u64| p.get(k).and_then(|v| v.as_u64()).unwrap_or(d) as usize;
    let w = ZMod::<N>::new(p.get("weight").and_then(|v| v.as_i64()).unwrap_or(1));
    match kind {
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
    /// `kind` is `"grid"` (`cols`, `rows`), `"ribbon"` (`tetrahedra`) or `"slit"`
    /// (`cols`, `rows`, `wall_row`, `openings`); `params` is JSON and may set `weight`.
    #[wasm_bindgen(constructor)]
    pub fn new(modulus: u32, kind: &str, params: &str) -> Result<MeshEngine, JsValue> {
        let p: serde_json::Value =
            serde_json::from_str(params).map_err(|e| JsValue::from_str(&e.to_string()))?;
        let e = |s: String| JsValue::from_str(&s);
        let inner = match modulus {
            7 => Any::M7(Inner::new(build(kind, &p).map_err(e)?)),
            12 => Any::M12(Inner::new(build(kind, &p).map_err(e)?)),
            101 => Any::M101(Inner::new(build(kind, &p).map_err(e)?)),
            257 => Any::M257(Inner::new(build(kind, &p).map_err(e)?)),
            65537 => Any::M65537(Inner::new(build(kind, &p).map_err(e)?)),
            m => return Err(JsValue::from_str(&format!("modulus {m} not offered"))),
        };
        Ok(MeshEngine { inner })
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
        each!(&mut self.inner, s => { s.q = ZMod::new(q); s.q.try_inv().is_some() })
    }

    /// `"pressure"` or `"reemission"`.
    pub fn set_rule(&mut self, rule: &str) -> Result<(), JsValue> {
        let r = match rule {
            "pressure" => StepRule::Pressure,
            "reemission" => StepRule::Reemission,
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
}
