//! Flat buffers for one frame, in the layout the vertex buffers use.
//!
//! These cross the wasm boundary as typed arrays, so every attribute is its own
//! contiguous `Vec` of `f32` or `u32`. The positions are drawing values only.

use crate::{status_code, Status};

/// One drawn piece (a strand segment, an edge, a facet): its vertices share these.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Style {
    /// Category index into the palette of `qou-shaders`.
    pub category: u32,
    /// Epistemic status.
    pub status: Status,
    /// Whether the piece carries a minus sign, which is drawn hatched.
    pub negative: bool,
}

/// Why a piece was refused.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum FrameError {
    /// `byStep` must be resolved to the status of the step before drawing.
    UnresolvedStatus,
    /// An index points outside the piece's own vertices.
    IndexOutOfRange,
    /// A coordinate or arc length is not finite.
    NotFinite,
    /// The arc lengths do not match the vertices one to one.
    LengthMismatch,
}

/// The buffers of one frame. All attributes have one entry per vertex.
#[derive(Clone, Debug, Default, PartialEq)]
pub struct Frame {
    /// `x, y, z` per vertex.
    positions: Vec<f32>,
    /// Arc length along the piece, for dashes.
    arc_lengths: Vec<f32>,
    /// Palette category.
    categories: Vec<u32>,
    /// Status code, see [`status_code`].
    statuses: Vec<u32>,
    /// 1 for a minus sign.
    negatives: Vec<u32>,
    /// Vertex indices.
    indices: Vec<u32>,
}

impl Frame {
    /// An empty frame.
    pub fn new() -> Self {
        Self::default()
    }

    /// Append a piece. `indices` count from the piece's first vertex. On an error
    /// the frame is unchanged.
    pub fn push(
        &mut self,
        vertices: &[[f32; 3]],
        arc_lengths: &[f32],
        indices: &[u32],
        style: Style,
    ) -> Result<(), FrameError> {
        if style.status == Status::ByStep {
            return Err(FrameError::UnresolvedStatus);
        }
        if vertices.len() != arc_lengths.len() {
            return Err(FrameError::LengthMismatch);
        }
        if indices.iter().any(|&i| i as usize >= vertices.len()) {
            return Err(FrameError::IndexOutOfRange);
        }
        if !vertices.iter().flatten().chain(arc_lengths).all(|x| x.is_finite()) {
            return Err(FrameError::NotFinite);
        }
        let base = self.vertex_count() as u32;
        let n = vertices.len();
        self.positions.extend(vertices.iter().flatten());
        self.arc_lengths.extend(arc_lengths);
        self.categories.extend(std::iter::repeat_n(style.category, n));
        self.statuses.extend(std::iter::repeat_n(status_code(style.status), n));
        self.negatives.extend(std::iter::repeat_n(u32::from(style.negative), n));
        self.indices.extend(indices.iter().map(|i| base + i));
        Ok(())
    }

    /// Number of vertices.
    pub fn vertex_count(&self) -> usize {
        self.arc_lengths.len()
    }

    /// `x, y, z` per vertex.
    pub fn positions(&self) -> &[f32] {
        &self.positions
    }

    /// Arc length per vertex.
    pub fn arc_lengths(&self) -> &[f32] {
        &self.arc_lengths
    }

    /// Palette category per vertex.
    pub fn categories(&self) -> &[u32] {
        &self.categories
    }

    /// Status code per vertex.
    pub fn statuses(&self) -> &[u32] {
        &self.statuses
    }

    /// 1 per vertex of a piece with a minus sign, else 0.
    pub fn negatives(&self) -> &[u32] {
        &self.negatives
    }

    /// Vertex indices.
    pub fn indices(&self) -> &[u32] {
        &self.indices
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const STYLE: Style = Style { category: 1, status: Status::Conditional, negative: true };

    #[test]
    fn pieces_are_offset_and_attributes_stay_aligned() {
        let mut f = Frame::new();
        let tri = [[0.0, 0.0, 0.0], [1.0, 0.0, 0.0], [0.0, 1.0, 0.0]];
        f.push(&tri, &[0.0, 1.0, 2.0], &[0, 1, 2], STYLE).unwrap();
        f.push(&tri[..2], &[0.0, 1.0], &[0, 1], Style { status: Status::Proved, ..STYLE }).unwrap();
        assert_eq!(f.vertex_count(), 5);
        assert_eq!(f.positions().len(), 15);
        assert_eq!(f.indices(), [0, 1, 2, 3, 4]);
        assert_eq!(f.statuses(), [1, 1, 1, 0, 0]);
        assert_eq!(f.categories().len(), 5);
        assert_eq!(f.negatives(), [1; 5]);
    }

    #[test]
    fn a_refused_piece_leaves_the_frame_alone() {
        let mut f = Frame::new();
        let v = [[0.0f32; 3]];
        let by_step = Style { status: Status::ByStep, ..STYLE };
        assert_eq!(f.push(&v, &[0.0], &[0], by_step), Err(FrameError::UnresolvedStatus));
        assert_eq!(f.push(&v, &[0.0], &[1], STYLE), Err(FrameError::IndexOutOfRange));
        assert_eq!(f.push(&v, &[], &[0], STYLE), Err(FrameError::LengthMismatch));
        assert_eq!(f.push(&[[f32::NAN; 3]], &[0.0], &[0], STYLE), Err(FrameError::NotFinite));
        assert_eq!(f, Frame::new());
    }
}
