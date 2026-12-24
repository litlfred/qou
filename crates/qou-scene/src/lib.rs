#![forbid(unsafe_code)]
#![warn(missing_docs)]
//! # `qou-scene`
//!
//! Types and validator for `qou-scene/v1` (issue #11112, design note §3.1).
//! The JSON schema twin is `schemas/qou-scene/qou-scene.schema.json`.

use serde::{Deserialize, Serialize};

pub mod frame;
pub mod payload;

pub use frame::Frame;
pub use payload::Payload;

/// The schema tag every scene must carry.
pub const SCHEMA_TAG: &str = "qou-scene/v1";

/// A whole scene.
#[derive(Clone, Debug, Serialize, Deserialize, PartialEq)]
pub struct Scene {
    /// Must equal [`SCHEMA_TAG`].
    #[serde(rename = "$schema")]
    pub schema: String,
    /// The value of q the scene is realised at.
    pub q: QSpec,
    /// The objects drawn.
    pub objects: Vec<SceneObject>,
    /// Drawing encodings (palette, status style).
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub encoding: Option<serde_json::Value>,
}

/// Which q the realisation layer evaluates at.
#[derive(Clone, Debug, Serialize, Deserialize, PartialEq)]
pub struct QSpec {
    /// A named exact pin (for example `q0-proton`) or an exact rational such as `3/2`.
    pub exact: String,
    /// The f64 shown on screen. Never a source of a proved value.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub display: Option<f64>,
}

/// The object kinds of the first versions (design note §3.1).
#[derive(Clone, Copy, Debug, Serialize, Deserialize, PartialEq, Eq)]
#[serde(rename_all = "camelCase")]
pub enum ObjectKind {
    /// A q-tetrahedron with its q-barycentric subdivision.
    QTetrahedron,
    /// A folding word: fold ribbon and fold steps.
    FoldingWord,
    /// A Tait-graph / Hecke tower graph.
    TowerGraph,
    /// A braid word and its closure.
    KnotOperator,
    /// A particle network or slit lattice.
    Mesh,
    /// A subdivision on its own.
    Subdivision,
    /// A drawn path with no corpus statement.
    Path,
}

/// Epistemic status of a drawn element.
#[derive(Clone, Copy, Debug, Serialize, Deserialize, PartialEq, Eq)]
pub enum Status {
    /// Backed by a Lean declaration.
    Proved,
    /// Depends on named conjectures.
    Conditional,
    /// A drawing choice the corpus does not fix.
    DrawnOnly,
    /// Status varies by step; resolved per step by the object kind.
    #[serde(rename = "byStep")]
    ByStep,
}

/// One object in a scene.
#[derive(Clone, Debug, Serialize, Deserialize, PartialEq)]
#[serde(rename_all = "camelCase")]
pub struct SceneObject {
    /// Unique id within the scene.
    pub id: String,
    /// What it is.
    pub kind: ObjectKind,
    /// See [`Status`].
    pub status: Status,
    /// Lean declaration, `qou:<Decl.Path>`. Required when `Proved`.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub lean: Option<String>,
    /// Conjecture labels. Required (non-empty) when `Conditional`.
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub conditional_on: Vec<String>,
    /// What was chosen. Required when `DrawnOnly`.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub note: Option<String>,
    /// Repository path of the corpus data the object is built from.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub source: Option<String>,
    /// Step range `[first, last]`. Required when `byStep`.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub steps: Option<[u32; 2]>,
    /// Kind-specific fields as written; [`Payload::of`] reads them.
    #[serde(flatten)]
    pub extra: serde_json::Map<String, serde_json::Value>,
}

/// Why a scene does not load.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum SceneError {
    /// `$schema` is not `qou-scene/v1`.
    WrongSchema(String),
    /// Two objects share an id.
    DuplicateId(String),
    /// `Proved` without a `lean` name.
    ProvedWithoutLean(String),
    /// A `lean` name without the `qou:` package prefix.
    LeanNotPackageQualified(String),
    /// `Conditional` with no conjecture labels.
    ConditionalWithoutConjecture(String),
    /// `DrawnOnly` without a note.
    DrawnOnlyWithoutNote(String),
    /// `byStep` without a step range.
    ByStepWithoutSteps(String),
    /// A step range whose first step comes after its last.
    EmptyStepRange(String),
    /// The kind-specific fields do not fit the kind; the second string says why.
    BadPayload(String, String),
}

impl Scene {
    /// Parse a scene from JSON (shape only; call [`Scene::validate`] next).
    pub fn from_json(s: &str) -> serde_json::Result<Self> {
        serde_json::from_str(s)
    }

    /// Check the status rules. An empty result means the scene loads.
    ///
    /// Lean names are only checked for shape here; that they resolve is
    /// `scripts/lean-ref-check.py`'s job.
    pub fn validate(&self) -> Vec<SceneError> {
        let mut errs = Vec::new();
        if self.schema != SCHEMA_TAG {
            errs.push(SceneError::WrongSchema(self.schema.clone()));
        }
        let mut seen = std::collections::BTreeSet::new();
        for o in &self.objects {
            if !seen.insert(o.id.as_str()) {
                errs.push(SceneError::DuplicateId(o.id.clone()));
            }
            if let Some(l) = &o.lean {
                if !l.starts_with("qou:") {
                    errs.push(SceneError::LeanNotPackageQualified(o.id.clone()));
                }
            }
            match o.status {
                Status::Proved if o.lean.is_none() => {
                    errs.push(SceneError::ProvedWithoutLean(o.id.clone()))
                }
                Status::Conditional if o.conditional_on.is_empty() => {
                    errs.push(SceneError::ConditionalWithoutConjecture(o.id.clone()))
                }
                Status::DrawnOnly if o.note.as_deref().is_none_or(str::is_empty) => {
                    errs.push(SceneError::DrawnOnlyWithoutNote(o.id.clone()))
                }
                Status::ByStep if o.steps.is_none() => {
                    errs.push(SceneError::ByStepWithoutSteps(o.id.clone()))
                }
                _ => {}
            }
            if o.steps.is_some_and(|[first, last]| first > last) {
                errs.push(SceneError::EmptyStepRange(o.id.clone()));
            }
            if let Err(why) = Payload::of(o) {
                errs.push(SceneError::BadPayload(o.id.clone(), why));
            }
        }
        errs
    }
}

/// Status codes as written into the per-element GPU attribute buffer
/// (matches `STATUS_*` in `qou-shaders/wgsl/status_style.wgsl`).
pub fn status_code(s: Status) -> u32 {
    match s {
        Status::Proved => 0,
        Status::Conditional => 1,
        Status::DrawnOnly => 2,
        Status::ByStep => u32::MAX,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const EXAMPLE: &str =
        include_str!("../../../schemas/qou-scene/examples/beta-and-tetrahedron.json");

    #[test]
    fn example_scene_loads() {
        let s = Scene::from_json(EXAMPLE).unwrap();
        assert_eq!(s.validate(), vec![]);
        assert_eq!(s.objects.len(), 3);
    }

    #[test]
    fn each_status_rule_rejects() {
        let mut s = Scene::from_json(EXAMPLE).unwrap();
        s.objects[1].lean = None; // the Proved tetrahedron
        s.objects[2].note = None; // the DrawnOnly path
        s.objects.push(SceneObject {
            id: "c".into(),
            kind: ObjectKind::FoldingWord,
            status: Status::Conditional,
            lean: Some("MathlibExt.X".into()),
            conditional_on: vec![],
            note: None,
            source: None,
            steps: None,
            extra: Default::default(),
        });
        s.objects[0].steps = Some([5, 4]);
        let e = s.validate();
        assert!(e.contains(&SceneError::EmptyStepRange("beta".into())));
        assert!(e.contains(&SceneError::ProvedWithoutLean("t0".into())));
        assert!(e.contains(&SceneError::DrawnOnlyWithoutNote("spiral".into())));
        assert!(e.contains(&SceneError::ConditionalWithoutConjecture("c".into())));
        assert!(e.contains(&SceneError::LeanNotPackageQualified("c".into())));
    }

    fn object(json: &str) -> SceneObject {
        serde_json::from_str(json).unwrap()
    }

    #[test]
    fn each_kind_reads_its_fields_and_maps_to_the_library() {
        use qou_mesh::ZMod;
        type F = ZMod<101>;
        let vertices = |json: &str| {
            let p = Payload::of(&object(json)).unwrap_or_else(|e| panic!("{json}: {e}"));
            p.mesh::<F>().map(|m| m.len())
        };
        let head = |kind: &str, rest: &str| {
            format!(r#"{{"id":"x","status":"DrawnOnly","note":"test","kind":"{kind}"{rest}}}"#)
        };
        assert_eq!(vertices(&head("qTetrahedron", r#","chirality":"-""#)), Some(4));
        assert_eq!(vertices(&head("foldingWord", r#","letters":[1,-2,1]"#)), Some(6));
        assert_eq!(vertices(&head("towerGraph", r#","k":1,"levels":5"#)), Some(5));
        assert_eq!(vertices(&head("knotOperator", r#","strands":3,"letters":[1,2,1]"#)), None);
        assert_eq!(vertices(&head("mesh", r#","builder":"grid","cols":3,"rows":4"#)), Some(12));
        assert_eq!(vertices(&head("mesh", r#","builder":"ribbon","tetrahedra":2"#)), Some(5));
        assert_eq!(
            vertices(&head("mesh", r#","builder":"slit","cols":5,"rows":3,"wall_row":1,"openings":[[1,2],[3,4]]"#)),
            Some(15)
        );
        assert!(vertices(&head("mesh", r#","builder":"bring""#)).is_some());
        assert_eq!(vertices(&head("path", "")), None);
    }

    #[test]
    fn misplaced_or_impossible_fields_are_reported() {
        for (kind, rest) in [
            ("qTetrahedron", r#","chirality":"left""#),
            ("qTetrahedron", r#","chirality":"+","depth":3"#),
            ("subdivision", r#","subdivision":{"rule":"q-barycentric","depth":11}"#),
            ("foldingWord", ""),
            ("foldingWord", r#","letters":[1],"source":"a.json""#),
            ("towerGraph", r#","k":0,"levels":3"#),
            ("knotOperator", r#","strands":3,"letters":[3]"#),
            ("knotOperator", r#","strands":3,"letters":[0]"#),
            ("mesh", r#","builder":"torus""#),
            ("path", r#","k":1"#),
        ] {
            let json = format!(r#"{{"id":"x","status":"DrawnOnly","note":"t","kind":"{kind}"{rest}}}"#);
            assert!(Payload::of(&object(&json)).is_err(), "{json}");
        }
    }
}
