#![forbid(unsafe_code)]
#![warn(missing_docs)]
//! # `qou-shaders-native`
//!
//! Runs the compute shaders of `qou-shaders` through `wgpu`. It uses any Vulkan,
//! Metal or DirectX 12 device, including a software one such as Mesa's lavapipe,
//! which is what a container without a GPU has.
//!
//! The results are candidates (design note §10.1). The integration tests compare
//! them word for word with the CPU kernels in [`qou_shaders::cpu`]. Both kernels are
//! integer arithmetic, so no tolerance is involved.

use bytemuck::cast_slice;
use qou_shaders::cpu::Tri;
use qou_shaders::{Shader, SUBDIVIDE_EXPAND, SWEEP_MOD_P};
use wgpu::util::DeviceExt;

/// Invocations per workgroup, as both compute shaders declare.
const WORKGROUP: usize = 64;

/// Why a kernel could not run.
#[derive(Debug)]
pub enum GpuError {
    /// No adapter, or no device on it.
    NoDevice(String),
    /// The input has more rows than one dispatch covers on this device.
    TooLarge {
        /// Rows asked for.
        rows: usize,
        /// Rows one dispatch covers.
        limit: usize,
    },
    /// The device was lost or a buffer could not be read back.
    Failed(String),
}

impl std::fmt::Display for GpuError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        match self {
            Self::NoDevice(e) => write!(f, "no usable GPU device: {e}"),
            Self::TooLarge { rows, limit } => write!(f, "{rows} rows exceed one dispatch ({limit})"),
            Self::Failed(e) => write!(f, "GPU run failed: {e}"),
        }
    }
}

impl std::error::Error for GpuError {}

/// A sparse square matrix modulo `p`, compressed by rows, as the sweep shader reads it.
#[derive(Clone, Copy, Debug)]
pub struct Csr<'a> {
    /// Row starts, one more than the number of rows.
    pub row_ptr: &'a [u32],
    /// Column of each stored entry.
    pub col_idx: &'a [u32],
    /// Residue of each stored entry.
    pub vals: &'a [u32],
}

/// An open device.
pub struct Gpu {
    device: wgpu::Device,
    queue: wgpu::Queue,
    /// Adapter name and driver, for the record of a run.
    pub adapter: String,
}

impl Gpu {
    /// Open the default adapter.
    pub fn open() -> Result<Self, GpuError> {
        let none = |e: &dyn std::fmt::Display| GpuError::NoDevice(e.to_string());
        let instance = wgpu::Instance::new(wgpu::InstanceDescriptor::new_without_display_handle_from_env());
        let adapter = pollster::block_on(instance.request_adapter(&wgpu::RequestAdapterOptions::default()))
            .map_err(|e| none(&e))?;
        let info = adapter.get_info();
        let (device, queue) = pollster::block_on(adapter.request_device(&wgpu::DeviceDescriptor::default()))
            .map_err(|e| none(&e))?;
        Ok(Self { device, queue, adapter: format!("{} ({:?}, {})", info.name, info.backend, info.driver_info) })
    }

    fn storage(&self, bytes: &[u8]) -> wgpu::Buffer {
        // A zero-sized binding is not allowed; an empty matrix still needs a buffer.
        let bytes = if bytes.is_empty() { &[0u8; 4][..] } else { bytes };
        self.device.create_buffer_init(&wgpu::util::BufferInitDescriptor {
            label: None,
            contents: bytes,
            usage: wgpu::BufferUsages::STORAGE,
        })
    }

    fn uniform(&self, bytes: &[u8]) -> wgpu::Buffer {
        self.device.create_buffer_init(&wgpu::util::BufferInitDescriptor {
            label: None,
            contents: bytes,
            usage: wgpu::BufferUsages::UNIFORM,
        })
    }

    /// Run `shader` once with `buffers` at bindings `0, 1, …`, one invocation per
    /// row, and read back the buffer at binding `out`.
    fn run(&self, shader: &Shader, buffers: &[wgpu::Buffer], out: usize, rows: usize) -> Result<Vec<u8>, GpuError> {
        let limit = self.device.limits().max_compute_workgroups_per_dimension as usize * WORKGROUP;
        if rows > limit {
            return Err(GpuError::TooLarge { rows, limit });
        }
        let module = self.device.create_shader_module(wgpu::ShaderModuleDescriptor {
            label: Some(shader.name),
            source: wgpu::ShaderSource::Wgsl(shader.source.into()),
        });
        let pipeline = self.device.create_compute_pipeline(&wgpu::ComputePipelineDescriptor {
            label: Some(shader.name),
            layout: None,
            module: &module,
            entry_point: Some(shader.entry),
            compilation_options: Default::default(),
            cache: None,
        });
        let entries: Vec<_> = buffers
            .iter()
            .enumerate()
            .map(|(i, b)| wgpu::BindGroupEntry { binding: i as u32, resource: b.as_entire_binding() })
            .collect();
        let bind = self.device.create_bind_group(&wgpu::BindGroupDescriptor {
            label: None,
            layout: &pipeline.get_bind_group_layout(0),
            entries: &entries,
        });
        let size = buffers[out].size();
        let staging = self.device.create_buffer(&wgpu::BufferDescriptor {
            label: None,
            size,
            usage: wgpu::BufferUsages::MAP_READ | wgpu::BufferUsages::COPY_DST,
            mapped_at_creation: false,
        });
        let mut enc = self.device.create_command_encoder(&Default::default());
        {
            let mut pass = enc.begin_compute_pass(&Default::default());
            pass.set_pipeline(&pipeline);
            pass.set_bind_group(0, &bind, &[]);
            pass.dispatch_workgroups(rows.div_ceil(WORKGROUP) as u32, 1, 1);
        }
        enc.copy_buffer_to_buffer(&buffers[out], 0, &staging, 0, size);
        self.queue.submit([enc.finish()]);

        let failed = |e: &dyn std::fmt::Display| GpuError::Failed(e.to_string());
        let (tx, rx) = std::sync::mpsc::channel();
        staging.map_async(wgpu::MapMode::Read, .., move |r| {
            let _ = tx.send(r);
        });
        self.device.poll(wgpu::PollType::wait_indefinitely()).map_err(|e| failed(&e))?;
        rx.recv().map_err(|e| failed(&e))?.map_err(|e| failed(&e))?;
        let view = staging.get_mapped_range(..).map_err(|e| failed(&e))?;
        Ok(view.to_vec())
    }

    fn output(&self, bytes: u64) -> wgpu::Buffer {
        self.device.create_buffer(&wgpu::BufferDescriptor {
            label: None,
            size: bytes,
            usage: wgpu::BufferUsages::STORAGE | wgpu::BufferUsages::COPY_SRC,
            mapped_at_creation: false,
        })
    }

    /// `M · cur (mod p)`; the twin of [`qou_shaders::cpu::sweep_step_mod_p`].
    ///
    /// Entries of `m` and `cur` must be reduced modulo `p < 2^31`.
    pub fn sweep_step_mod_p(&self, m: Csr<'_>, cur: &[u32], p: u32) -> Result<Vec<u32>, GpuError> {
        let rows = m.row_ptr.len() - 1;
        if rows == 0 {
            return Ok(Vec::new());
        }
        let buffers = [
            self.uniform(cast_slice(&[p, rows as u32])),
            self.storage(cast_slice(m.row_ptr)),
            self.storage(cast_slice(m.col_idx)),
            self.storage(cast_slice(m.vals)),
            self.storage(cast_slice(cur)),
            self.output(4 * rows as u64),
        ];
        let bytes = self.run(&SWEEP_MOD_P, &buffers, 5, rows)?;
        Ok(words(&bytes).map(u32::from_le_bytes).collect())
    }

    /// One 1 → 3 subdivision; the twin of [`qou_shaders::cpu::subdivide_expand`].
    /// Drawing only. The weights must sum to [`qou_shaders::cpu::ONE`].
    pub fn subdivide_expand(&self, parents: &[Tri], w: [u32; 3]) -> Result<Vec<Tri>, GpuError> {
        if parents.is_empty() {
            return Ok(Vec::new());
        }
        let padded: Vec<i32> = parents.iter().flatten().flat_map(|v| [v[0], v[1], v[2], 0]).collect();
        let buffers = [
            self.storage(cast_slice(&padded)),
            self.output(3 * 4 * padded.len() as u64),
            self.uniform(cast_slice(&[w[0], w[1], w[2], 0])),
        ];
        let bytes = self.run(&SUBDIVIDE_EXPAND, &buffers, 1, parents.len())?;
        let f: Vec<i32> = words(&bytes).map(i32::from_le_bytes).collect();
        Ok(f.chunks_exact(12).map(|t| [0, 4, 8].map(|k| [t[k], t[k + 1], t[k + 2]])).collect())
    }
}

fn words(bytes: &[u8]) -> impl Iterator<Item = [u8; 4]> + '_ {
    bytes.chunks_exact(4).map(|c| c.try_into().expect("four bytes"))
}
