# HPTucker

HPTucker: Out-of-Core Tucker Decomposition of Billion-Scale Sparse Tensors with Tensor Cores and CPU–GPU Co-Processing

HPTucker is a heterogeneous out-of-core Tucker decomposition system, which exploits the CPUs, CUDA cores, and tensor cores of a single node together.
HPTucker selects the operator, the device, and the processing order for each tensor block through (1) row-adaptive hybrid execution that preserves the decomposition quality while bounding the intermediate results; (2) cost-based device assignment between GPUs and idle CPU cores; and (3) a plan-aligned out-of-core pipeline that supplies data in the order determined by the assignment.

> **Source code availability.** The paper describing HPTucker is currently under review. Until the paper is accepted, this repository provides **prebuilt binaries only**; the full source code (headers and implementation files) will be released here **after the paper is accepted**.

## Features

- **Row-Adaptive Hybrid Execution**: A row-oriented block layout and a row-wise kernel that fit the execution model of GPUs, and row-adaptive hybrid execution on top of them, which exploits tensor cores while bounding the intermediate results.
- **Cost-Based Device Assignment**: Device assignment that exploits idle CPU cores together with GPUs, and is calibrated by runtime observations.
- **Plan-Aligned Out-of-Core Pipeline**: An out-of-core pipeline that supplies data in accordance with the processing order.

## License

This project is licensed under the terms of the GNU General Public License v3.0 (GPLv3). See the [LICENSE](LICENSE) file for details.

### Disclaimer

**THERE IS NO WARRANTY FOR THE PROGRAM, TO THE EXTENT PERMITTED BY APPLICABLE LAW.** EXCEPT WHEN OTHERWISE STATED IN WRITING THE COPYRIGHT HOLDERS AND/OR OTHER PARTIES PROVIDE THE PROGRAM "AS IS" WITHOUT WARRANTY OF ANY KIND, EITHER EXPRESSED OR IMPLIED, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE. THE ENTIRE RISK AS TO THE QUALITY AND PERFORMANCE OF THE PROGRAM IS WITH YOU. SHOULD THE PROGRAM PROVE DEFECTIVE, YOU ASSUME THE COST OF ALL NECESSARY SERVICING, REPAIR OR CORRECTION.

## Prerequisites

- **Linux on x86-64** with an **NVIDIA GPU of compute capability 8.6 or later** (the kernels are compiled for `sm_86`, and the embedded PTX is compiled at load time on newer GPUs).
- **CUDA 13 runtime** (`libcudart.so.13`) and a driver that supports it.
- **Boost runtime libraries**: `boost_program_options`, `boost_filesystem` (1.74).
- **OpenMP runtime**: libgomp.
- **Python 3 with NumPy** for the helpers in `tools/`.
- For Fig. 1 only: NVIDIA Nsight Systems (`nsys`) with `kernel.perf_event_paranoid` ≤ 2. For Fig. 15(c) only: cgroup v2 and a systemd user session (`systemd-run --user`).

The experiments in the paper were run on two Xeon Gold 6240R CPUs (96 hardware threads), 512 GB of main memory, one RTX A5000 GPU (24 GB) connected through PCIe 3.0 ×16, and a 1 TB NVMe SSD, with Ubuntu 22.04, CUDA 13.1, and GCC 12.3.

## Getting the Binaries

The source code is withheld until the paper is accepted (see the note above), so the repository cannot be built from source yet. Instead, a prebuilt executable is provided in `bin/`: `bin/HPTucker`, which is used in all the experiments of the paper.

`tools/gen_synth` generates the synthetic tensors of the paper (`scripts/datasets.sh synthetic`).

## Usage

Run the executable with the required arguments. Without options, HPTucker runs in the configuration used in the paper.

```bash
./bin/HPTucker -i <input_file> -o <order> [options]
```

### Command Line Options

| Option                                 | Description                                                                                                   | Default                                 |
| -------------------------------------- | ------------------------------------------------------------------------------------------------------------- | --------------------------------------- |
| `-i`, `-o`                             | Input tensor file and its order N.                                                                            | **Required**                            |
| `-r`, `-m`                             | Tucker rank J_n of every mode (at most 50) and the number of ALS iterations.                                  | 10, 1                                   |
| `-c`, `--cpu-fraction`                 | Number of CPU threads (0: GPU only); fixed ratio φ of the blocks on the CPUs instead of the cost-based device assignment. | all hardware threads, cost-based |
| `--tc-min-row`                         | ℓ_n: rows with at least this number of nonzero entries are processed by tensor cores.                        | ⌈1.5 J_n⌉                               |
| `--fp64`, `--nnz-only`, `--pbc-mode atomic` | HPTucker (FP64); K_nnz on both devices (without the hybrid execution); every nonzero entry in FP64 on the GPU. | off                                |
| `-b`, `--host-mem`, `-w`               | Directory for the tensor blocks; host memory budget θ_H in GiB (Eq. (12)); number of blocks prefetched ahead of their use. | `/tmp`, physical memory, 4  |
| `-D`, `--sync-io`, `--no-zero-copy`    | Direct I/O (O_DIRECT) instead of buffered I/O; synchronous I/O; copying the blocks to GPU memory instead of zero-copy access. | off                     |
| `-t`, `-P`                             | Number of CUDA streams n_str; manual partition parameters, one per mode (e.g., `-P 1,4,1`).                   | 4, automatic                            |
| `--profile`, `--dump-bc`               | Processing time of each block; row-wise statistics B_i, c_i of the first update of each mode (`<prefix>_ax<k>.bin`). | off                              |

`./bin/HPTucker --help` lists all the options.

### Example

```bash
./bin/HPTucker -i datasets/nell-2.tns -o 3 -r 10 -m 3 -b /nvme/hptucker_blocks
```

This command runs three Tucker-ALS iterations on `nell-2.tns` (order 3) with rank 10 in the configuration of HPTucker in the paper, storing the tensor blocks in `/nvme/hptucker_blocks`. For each iteration, the binary prints the fit and the elapsed time (`iterK : Fit : ... Elapsed Time : ...`).

## Input Format

The input file should be in a coordinate format, where each line represents a non-zero element:

```
<index_1> <index_2> ... <index_N> <value>

1    1    1    4.0
1    2    1    5.5
2    1    1    3.2
...
```

- Indices are 1-based.
- Indices and value are tab- or space-separated.

The real-world tensors of the paper are downloaded by `scripts/datasets.sh`, and the synthetic tensors are generated by `scripts/datasets.sh synthetic`. For more datasets, refer to [FROSTT](http://frostt.io/). `test/tiny.tns` is a small tensor for a quick check:

```bash
./bin/HPTucker -i test/tiny.tns -o 3 -r 4 -m 3 -b out/blocks
```

## Comparison Methods

The methods compared in the paper are available at the following repositories:

| Method                   | Repository                                                           |
| ------------------------ | -------------------------------------------------------------------- |
| P-Tucker                 | https://github.com/sejoonoh/P-Tucker                                 |
| S-HOT                    | https://github.com/jinohoh/WSDM17_shot                               |
| FTcom                    | https://github.com/donalee/ftcom                                     |
| VeST                     | https://github.com/leesael/VeST                                      |
| GTA                      | https://github.com/sejoonoh/GTA-Tensor                               |
| GPUTucker                | https://github.com/DevelopNumericalLibraryForSupercomputer/GPUTucker |
| GSP-Tucker               | https://github.com/tmdgus1715/GSPTucker                              |
| ParTI!                   | https://github.com/hpcgarage/ParTI (branch `jpdc`)                   |
| CFT+TC (cuFastTuckerPlusTC) | https://github.com/ZixuanLi-China/cuFastTuckerPlus                |

`baselines/` holds the executables that produced the values in the figures. The public codes stop after a built-in number of iterations or at a convergence criterion, so they were built with a fixed number of iterations (`-it3`, `-it30`; the 30-iteration builds have the early stop disabled).

| Binary                                   | Method      | Build                                                                                     | Figures       |
| ---------------------------------------- | ----------- | ----------------------------------------------------------------------------------------- | ------------- |
| `P-Tucker-it3`                           | P-Tucker    | 3 iterations                                                                              | 8             |
| `P-Tucker-it30-sameinit`                 | P-Tucker    | 30 iterations, same initialization as the GPU-based row-wise ALS methods                 | 10            |
| `S-HOT`                                  | S-HOT       | scan-based version (`--scan`)                                                             | 8             |
| `FTcom`                                  | FTcom       | coordinate-descent-based version; iterations given on the command line                    | 8, 10         |
| `VeST`                                   | VeST        |                                                                                           | 8             |
| `GTA-it3`, `GTA-it30`                    | GTA         | CUDA reimplementation of GTA                                                              | 1, 8, 9 / 10  |
| `GPUTucker-it3`, `GPUTucker-it30`        | GPUTucker   | λ = 0.001                                                                                 | 1, 8, 9 / 10  |
| `GSPTucker-it3`, `GSPTucker-it30`        | GSP-Tucker  | host memory budget given as an argument (`-H`, GB); the scripts use 300                   | 1, 8, 9 / 10  |
| `ParTI-tucker`                           | ParTI!      | HOOI, 3 iterations                                                                        | 1, 8, 9       |
| `ParTI-detect-devices`                   | ParTI!      | lists the device ids (`--dev`)                                                            | 1, 8, 9       |
| `CFT-TC-o3`, `CFT-TC-o4`                 | CFT+TC      | third- and fourth-order tensors; J = R = 16 as fixed by the public code                  | 1, 11         |

ParTI! additionally needs `liblapacke.so.3` and `libtmglib.so.3` (Ubuntu packages `liblapacke` and `libtmglib3`) and reads a header with the order and the dimensions in front of the tensor (`tools/parti_dims.sh`); CFT+TC needs cuBLAS (CUDA 13).

`baselines/NOTICE` lists the upstream commit, the license, and the modifications of each method; the license texts are in `baselines/LICENSES/` and the source modifications in `baselines/patches/`.

## Directory Structure

- `bin/`: Prebuilt executable of HPTucker.
- `baselines/`: Binaries of the comparison methods used in the experiments, with their licenses and modifications (`NOTICE`, `LICENSES/`, `patches/`).
- `scripts/`: One script per figure of the paper and one for the experiment on the number of blocks in Section 5.4.2, with every run written out as its own command line, plus the dataset script (`datasets.sh`).
- `tools/`: Helpers the scripts call — the synthetic tensor generator, the host memory limit wrapper, and the analysis of the row statistics, the assignment search, and the cost model.
- `test/`: Small input for a quick check (`tiny.tns`).
- `HPTucker_Supple.pdf`: Supplementary material of the paper (proofs and additional experimental results).
- `datasets/`: Created by `scripts/datasets.sh`; the input tensors.
- `results/`: Created by the scripts; the standard output of every run.

The source tree (`include/`, `source/`, `main.cu`, and `Makefile`) will be added when the source code is released after paper acceptance.
