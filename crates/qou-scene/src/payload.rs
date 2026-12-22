//! The kind-specific fields of a scene object, and the library function each kind maps to.
//!
//! | Kind | Fields | Library |
//! |---|---|---|
//! | `qTetrahedron` | `chirality`, optional `subdivision` | `qou_mesh::ribbon` (one tetrahedron), `qou_mesh::facet` |
//! | `subdivision` | `subdivision` | `qou_mesh::facet` |
//! | `foldingWord` | `letters`, or `source` naming a fold file | `qou_mesh::ribbon` |
//! | `towerGraph` | `k`, `levels` | `qou_mesh::aether::fusion_graph` |
//! | `knotOperator` | `strands`, `letters` | `qou_mesh::braid` |
//! | `mesh` | `builder` and its arguments | `qou_mesh::builders` |
//! | `path` | none | none: a path is drawn only |

use qou_mesh::braid::Letter;
use qou_mesh::builders::{bring_graph, complete, grid, SlitLayout};
use qou_mesh::ribbon::ribbon_mesh;
use qou_mesh::{aether, Mesh, RingScalar};
use serde::{Deserialize, Serialize};

use crate::{ObjectKind, SceneObject};

/// The deepest subdivision a scene may ask for: `3^10` triangles per facet.
pub const MAX_DEPTH: u32 = 10;

/// The orientation of a q-tetrahedron.
#[derive(Clone, Copy, Debug, Serialize, Deserialize, PartialEq, Eq)]
pub enum Chirality {
    /// Drawn in the `plus` colour.
    #[serde(rename = "+")]
    Plus,
    /// Drawn in the `minus` colour, hatched.
    #[serde(rename = "-")]
    Minus,
}

/// How a facet is split.
#[derive(Clone, Copy, Debug, Serialize, Deserialize, PartialEq, Eq)]
pub enum SubdivisionRule {
    /// At the q-barycentre, `qou_mesh::facet::q_barycentre_weights`.
    #[serde(rename = "q-barycentric")]
    QBarycentric,
}

/// A repeated 1 → 3 facet subdivision.
#[derive(Clone, Copy, Debug, Serialize, Deserialize, PartialEq, Eq)]
#[serde(deny_unknown_fields)]
pub struct Subdivision {
    /// The splitting rule.
    pub rule: SubdivisionRule,
    /// Number of rounds, at most [`MAX_DEPTH`].
    pub depth: u32,
}

/// Fields of a `qTetrahedron`.
#[derive(Clone, Copy, Debug, Serialize, Deserialize, PartialEq, Eq)]
#[serde(deny_unknown_fields)]
pub struct QTetrahedron {
    /// Orientation.
    pub chirality: Chirality,
    /// Facet subdivision, if any.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub subdivision: Option<Subdivision>,
}

/// Fields of a `subdivision`.
#[derive(Clone, Copy, Debug, Serialize, Deserialize, PartialEq, Eq)]
#[serde(deny_unknown_fields)]
pub struct SubdivisionObject {
    /// The subdivision drawn.
    pub subdivision: Subdivision,
}

/// Fields of a `foldingWord`. Its letters are given here or by the object's `source`.
#[derive(Clone, Debug, Default, Serialize, Deserialize, PartialEq, Eq)]
#[serde(deny_unknown_fields)]
pub struct FoldingWord {
    /// Signed letters: `+(i+1)` is `σ_i`, `−(i+1)` is `σ_i^{-1}`.
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub letters: Vec<i32>,
}

/// Fields of a `towerGraph`: the fusion graph of `V_k` on the first `levels` levels.
#[derive(Clone, Copy, Debug, Serialize, Deserialize, PartialEq, Eq)]
#[serde(deny_unknown_fields)]
pub struct TowerGraph {
    /// The generator's highest weight, at least 1.
    pub k: usize,
    /// Number of levels kept, at least 1.
    pub levels: usize,
}

/// Fields of a `knotOperator`: a braid word, drawn with its closure.
#[derive(Clone, Debug, Serialize, Deserialize, PartialEq, Eq)]
#[serde(deny_unknown_fields)]
pub struct KnotOperator {
    /// Number of strands.
    pub strands: usize,
    /// Signed letters, as in [`FoldingWord::letters`].
    pub letters: Vec<i32>,
}

/// Fields of a `mesh`: which builder makes it.
#[derive(Clone, Debug, Serialize, Deserialize, PartialEq, Eq)]
#[serde(tag = "builder", rename_all = "camelCase", deny_unknown_fields)]
pub enum MeshSpec {
    /// `qou_mesh::builders::grid`.
    Grid {
        /// Width.
        cols: usize,
        /// Height.
        rows: usize,
    },
    /// `qou_mesh::builders::SlitLayout::mesh`.
    Slit(SlitLayout),
    /// `qou_mesh::builders::complete`.
    Complete {
        /// Number of vertices.
        n: usize,
    },
    /// `qou_mesh::builders::bring_graph`.
    Bring {},
    /// `qou_mesh::ribbon::ribbon_mesh`.
    Ribbon {
        /// Number of tetrahedra.
        tetrahedra: usize,
    },
}

/// The typed fields of one object.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Payload {
    /// See [`QTetrahedron`].
    QTetrahedron(QTetrahedron),
    /// See [`FoldingWord`].
    FoldingWord(FoldingWord),
    /// See [`TowerGraph`].
    TowerGraph(TowerGraph),
    /// See [`KnotOperator`].
    KnotOperator(KnotOperator),
    /// See [`MeshSpec`].
    Mesh(MeshSpec),
    /// See [`SubdivisionObject`].
    Subdivision(SubdivisionObject),
    /// A path has no fields of its own.
    Path,
}

/// Signed letters as `qou_mesh::braid` letters, or `None` when a letter is `0` or
/// needs a strand beyond `strands`.
pub fn braid_letters(letters: &[i32], strands: usize) -> Option<Vec<Letter>> {
    letters
        .iter()
        .map(|&l| {
            let i = l.unsigned_abs() as usize;
            (i >= 1 && i < strands).then(|| (i - 1, l > 0))
        })
        .collect()
}

impl Payload {
    /// Read the fields of `o` for its kind. The message says what is wrong.
    pub fn of(o: &SceneObject) -> Result<Self, String> {
        fn read<T: serde::de::DeserializeOwned>(o: &SceneObject) -> Result<T, String> {
            serde_json::from_value(serde_json::Value::Object(o.extra.clone())).map_err(|e| e.to_string())
        }
        let p = match o.kind {
            ObjectKind::QTetrahedron => Self::QTetrahedron(read(o)?),
            ObjectKind::FoldingWord => Self::FoldingWord(read(o)?),
            ObjectKind::TowerGraph => Self::TowerGraph(read(o)?),
            ObjectKind::KnotOperator => Self::KnotOperator(read(o)?),
            ObjectKind::Mesh => Self::Mesh(read(o)?),
            ObjectKind::Subdivision => Self::Subdivision(read(o)?),
            ObjectKind::Path => match o.extra.keys().next() {
                Some(k) => return Err(format!("a path has no field `{k}`")),
                None => Self::Path,
            },
        };
        p.check(o)?;
        Ok(p)
    }

    fn check(&self, o: &SceneObject) -> Result<(), String> {
        let depth = match self {
            Self::QTetrahedron(t) => t.subdivision.map(|s| s.depth),
            Self::Subdivision(s) => Some(s.subdivision.depth),
            _ => None,
        };
        if depth.is_some_and(|d| d > MAX_DEPTH) {
            return Err(format!("subdivision depth is at most {MAX_DEPTH}"));
        }
        match self {
            Self::FoldingWord(w) if w.letters.is_empty() == o.source.is_none() => {
                Err("a folding word needs either `letters` or `source`, not both".into())
            }
            Self::FoldingWord(w) if w.letters.contains(&0) => Err("0 is not a letter".into()),
            Self::TowerGraph(t) if t.k == 0 || t.levels == 0 => Err("`k` and `levels` start at 1".into()),
            Self::KnotOperator(k) if braid_letters(&k.letters, k.strands).is_none() => {
                Err(format!("a letter is not a generator on {} strands", k.strands))
            }
            _ => Ok(()),
        }
    }

    /// The graph this object draws, with unit edge weights, from the `qou-mesh`
    /// function named in the module table. `None` for kinds that are not graphs.
    pub fn mesh<R: RingScalar>(&self) -> Option<Mesh<R>> {
        let w = R::one();
        Some(match self {
            Self::QTetrahedron(_) => ribbon_mesh(1, &w),
            Self::FoldingWord(f) if !f.letters.is_empty() => ribbon_mesh(f.letters.len(), &w),
            Self::TowerGraph(t) => aether::fusion_graph(t.k, t.levels),
            Self::Mesh(MeshSpec::Grid { cols, rows }) => grid(*cols, *rows, &w),
            Self::Mesh(MeshSpec::Slit(s)) => s.mesh(&w),
            Self::Mesh(MeshSpec::Complete { n }) => complete(*n, &w),
            Self::Mesh(MeshSpec::Bring {}) => bring_graph(&w),
            Self::Mesh(MeshSpec::Ribbon { tetrahedra }) => ribbon_mesh(*tetrahedra, &w),
            _ => return None,
        })
    }
}
