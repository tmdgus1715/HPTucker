# HPTucker

HPTucker: Out-of-Core Tucker Decomposition of Billion-Scale Sparse Tensors with Tensor Cores and CPU–GPU Co-Processing

HPTucker는 단일 노드의 CPU, CUDA Core, Tensor Core를 함께 활용하는 이기종 out-of-core Tucker 분해 시스템이다.
HPTucker는 (1) 중간 결과의 크기를 제한하면서 분해 품질을 유지하는 행 적응형 하이브리드 실행, (2) GPU와 유휴 CPU 코어 사이의 비용 기반 장치 배정, (3) 배정이 정한 순서대로 데이터를 공급하는 플랜 정렬 out-of-core 파이프라인을 통해 텐서 블록마다 연산자, 장치, 처리 순서를 선택한다.

> **소스 코드 공개.** HPTucker를 다룬 논문은 현재 심사 중이다. 논문이 게재 확정되기 전까지 이 저장소는 **미리 빌드한 실행 파일만** 제공하며, 전체 소스 코드(헤더와 구현 파일)는 **논문 게재 확정 후** 이 저장소에 공개한다.

## 특징

- **행 적응형 하이브리드 실행**: GPU의 실행 모델에 맞는 행 지향 블록 배치와 행 단위 커널, 그리고 그 위에서 중간 결과의 크기를 제한하면서 Tensor Core를 활용하는 행 적응형 하이브리드 실행.
- **비용 기반 장치 배정**: 유휴 CPU 코어를 GPU와 함께 활용하고 런타임 관측으로 보정하는 장치 배정.
- **플랜 정렬 out-of-core 파이프라인**: 처리 순서에 맞추어 데이터를 공급하는 out-of-core 파이프라인.

## 라이선스

이 프로젝트는 GNU General Public License v3.0 (GPLv3)을 따른다. 자세한 내용은 [LICENSE](LICENSE) 파일을 참고한다.

### 면책 조항

아래는 GPLv3의 면책 조항 원문이다.

**THERE IS NO WARRANTY FOR THE PROGRAM, TO THE EXTENT PERMITTED BY APPLICABLE LAW.** EXCEPT WHEN OTHERWISE STATED IN WRITING THE COPYRIGHT HOLDERS AND/OR OTHER PARTIES PROVIDE THE PROGRAM "AS IS" WITHOUT WARRANTY OF ANY KIND, EITHER EXPRESSED OR IMPLIED, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE. THE ENTIRE RISK AS TO THE QUALITY AND PERFORMANCE OF THE PROGRAM IS WITH YOU. SHOULD THE PROGRAM PROVE DEFECTIVE, YOU ASSUME THE COST OF ALL NECESSARY SERVICING, REPAIR OR CORRECTION.

## 요구 사항

- **x86-64 Linux**와 **compute capability 8.6 이상의 NVIDIA GPU** (커널은 `sm_86`용으로 컴파일되어 있으며, 더 새로운 GPU에서는 함께 들어 있는 PTX가 실행 시 컴파일된다).
- **CUDA 13 런타임** (`libcudart.so.13`)과 이를 지원하는 드라이버.
- **Boost 런타임 라이브러리**: `boost_program_options`, `boost_filesystem` (1.74).
- **OpenMP 런타임**: libgomp.
- `tools/`의 보조 도구용 **Python 3와 NumPy**.
- 그림 1에만: NVIDIA Nsight Systems (`nsys`)와 `kernel.perf_event_paranoid` ≤ 2. 그림 15(c)에만: cgroup v2와 systemd 사용자 세션 (`systemd-run --user`).

논문의 실험은 Xeon Gold 6240R CPU 2개(하드웨어 스레드 96개), 주 메모리 512 GB, PCIe 3.0 ×16으로 연결된 RTX A5000 GPU 1개(24 GB), 1 TB NVMe SSD를 갖춘 서버에서 Ubuntu 22.04, CUDA 13.1, GCC 12.3으로 수행했다.

## 실행 파일

소스 코드는 논문 게재 확정 전까지 공개하지 않으므로(위의 안내 참고) 아직 소스에서 빌드할 수 없다. 대신 `bin/`에 미리 빌드한 실행 파일 `bin/HPTucker`를 제공하며, 논문의 모든 실험에 이 실행 파일을 사용한다.

`tools/gen_synth`는 논문의 합성 텐서를 생성한다(`scripts/datasets.sh synthetic`).

## 사용법

필수 인자를 주고 실행 파일을 실행한다. 옵션을 주지 않으면 HPTucker는 논문에서 사용한 구성으로 실행된다.

```bash
./bin/HPTucker -i <input_file> -o <order> [options]
```

### 실행 옵션

| 옵션                                   | 설명                                                                                             | 기본값                          |
| -------------------------------------- | ------------------------------------------------------------------------------------------------ | ------------------------------- |
| `-i`, `-o`                             | 입력 텐서 파일과 차수 N.                                                                         | **필수**                        |
| `-r`, `-m`                             | 모든 모드의 Tucker 랭크 J_n(최대 50)과 ALS 반복 횟수.                                            | 10, 1                           |
| `-c`, `--cpu-fraction`                 | CPU 스레드 수(0: GPU만), 비용 기반 장치 배정 대신 CPU에 고정할 블록 비율 φ.                      | 모든 하드웨어 스레드, 비용 기반 |
| `--tc-min-row`                         | ℓ_n: 논제로 원소가 이 수 이상인 행을 Tensor Core로 처리한다.                                    | ⌈1.5 J_n⌉                       |
| `--fp64`, `--nnz-only`, `--pbc-mode atomic` | HPTucker (FP64), 두 장치 모두 K_nnz(하이브리드 실행 제외), GPU에서 모든 논제로 원소를 FP64로 처리. | 끔                        |
| `-b`, `--host-mem`, `-w`               | 텐서 블록 디렉터리, 호스트 메모리 예산 θ_H(GiB, 식 (12)), 미리 읽어 두는 블록 수.               | `/tmp`, 물리 메모리, 4          |
| `-D`, `--sync-io`, `--no-zero-copy`    | buffered I/O 대신 direct I/O(O_DIRECT), 동기식 I/O, zero-copy 접근 대신 GPU 메모리로 복사.       | 끔                              |
| `-t`, `-P`                             | CUDA 스트림 수 n_str, 모드마다 하나씩 지정하는 분할 수(예: `-P 1,4,1`).                          | 4, 자동                         |
| `--profile`, `--dump-bc`               | 블록마다 처리 시간 출력, 각 모드의 첫 갱신에서 행 단위 통계량 B_i, c_i 기록(`<prefix>_ax<k>.bin`). | 끔                            |

`./bin/HPTucker --help`로 모든 옵션을 볼 수 있다.

### 예시

```bash
./bin/HPTucker -i datasets/nell-2.tns -o 3 -r 10 -m 3 -b /nvme/hptucker_blocks
```

이 명령은 `nell-2.tns`(3차)에 대해 랭크 10으로 Tucker-ALS를 3회 반복하며, 논문의 HPTucker 구성으로 실행하고 텐서 블록을 `/nvme/hptucker_blocks`에 저장한다. 반복마다 fit과 경과 시간을 출력한다(`iterK : Fit : ... Elapsed Time : ...`).

## 입력 형식

입력 파일은 좌표(COO) 형식이며, 한 줄이 논제로 원소 하나를 나타낸다.

```
<index_1> <index_2> ... <index_N> <value>

1    1    1    4.0
1    2    1    5.5
2    1    1    3.2
...
```

- 인덱스는 1부터 시작한다.
- 인덱스와 값은 탭이나 공백으로 구분한다.

논문의 실세계 텐서는 `scripts/datasets.sh`로 내려받고, 합성 텐서는 `scripts/datasets.sh synthetic`으로 생성한다. 더 많은 데이터셋은 [FROSTT](http://frostt.io/)를 참고한다. `test/tiny.tns`는 빠른 확인용 작은 텐서이다.

```bash
./bin/HPTucker -i test/tiny.tns -o 3 -r 4 -m 3 -b out/blocks
```

## 비교 방법

논문에서 비교한 방법은 다음 저장소에서 구할 수 있다.

| 방법                        | 저장소                                                               |
| --------------------------- | -------------------------------------------------------------------- |
| P-Tucker                    | https://github.com/sejoonoh/P-Tucker                                 |
| S-HOT                       | https://github.com/jinohoh/WSDM17_shot                               |
| FTcom                       | https://github.com/donalee/ftcom                                     |
| VeST                        | https://github.com/leesael/VeST                                      |
| GTA                         | https://github.com/sejoonoh/GTA-Tensor                               |
| GPUTucker                   | https://github.com/DevelopNumericalLibraryForSupercomputer/GPUTucker |
| GSP-Tucker                  | https://github.com/tmdgus1715/GSPTucker                              |
| ParTI!                      | https://github.com/hpcgarage/ParTI (`jpdc` 브랜치)                   |
| CFT+TC (cuFastTuckerPlusTC) | https://github.com/ZixuanLi-China/cuFastTuckerPlus                   |

`baselines/`에는 그림의 값을 만든 실행 파일이 들어 있다. 공개 코드는 내장된 반복 횟수나 수렴 조건에서 멈추므로, 반복 횟수를 고정해 빌드했다(`-it3`, `-it30`; 30회 빌드는 조기 종료를 끈 것이다).

| 실행 파일                                | 방법        | 빌드                                                                | 그림          |
| ---------------------------------------- | ----------- | ------------------------------------------------------------------- | ------------- |
| `P-Tucker-it3`                           | P-Tucker    | 3회 반복                                                            | 8             |
| `P-Tucker-it30-sameinit`                 | P-Tucker    | 30회 반복, GPU 기반 행 단위 ALS 방법과 같은 초기화                  | 10            |
| `S-HOT`                                  | S-HOT       | scan 기반 버전 (`--scan`)                                           | 8             |
| `FTcom`                                  | FTcom       | coordinate descent 기반 버전, 반복 횟수는 명령줄로 지정             | 8, 10         |
| `VeST`                                   | VeST        |                                                                     | 8             |
| `GTA-it3`, `GTA-it30`                    | GTA         | GTA의 CUDA 재구현                                                   | 1, 8, 9 / 10  |
| `GPUTucker-it3`, `GPUTucker-it30`        | GPUTucker   | λ = 0.001                                                           | 1, 8, 9 / 10  |
| `GSPTucker-it3`, `GSPTucker-it30`        | GSP-Tucker  | 호스트 메모리 예산을 인자로 받음(`-H`, GB). 스크립트는 300 사용      | 1, 8, 9 / 10  |
| `ParTI-tucker`                           | ParTI!      | HOOI, 3회 반복                                                      | 1, 8, 9       |
| `ParTI-detect-devices`                   | ParTI!      | 장치 번호(`--dev`) 목록 출력                                        | 1, 8, 9       |
| `CFT-TC-o3`, `CFT-TC-o4`                 | CFT+TC      | 3차, 4차 텐서용. 공개 코드가 고정한 J = R = 16                      | 1, 11         |

ParTI!는 추가로 `liblapacke.so.3`와 `libtmglib.so.3`(Ubuntu 패키지 `liblapacke`, `libtmglib3`)가 필요하며, 텐서 앞에 차수와 차원 크기를 담은 머리말을 붙여 읽는다(`tools/parti_dims.sh`). CFT+TC는 cuBLAS(CUDA 13)가 필요하다.

`baselines/NOTICE`에 방법마다 원 저장소 커밋, 라이선스, 수정 내역을 적었다. 라이선스 원문은 `baselines/LICENSES/`, 소스 수정분은 `baselines/patches/`에 있다.

## 디렉터리 구조

- `bin/`: 미리 빌드한 HPTucker 실행 파일.
- `baselines/`: 실험에 사용한 비교 방법의 실행 파일과 라이선스·수정 내역(`NOTICE`, `LICENSES/`, `patches/`).
- `scripts/`: 논문의 그림마다 하나씩 있는 스크립트와 5.4.2절의 블록 수 실험 스크립트(실행 하나가 명령 한 줄), 데이터셋 스크립트(`datasets.sh`).
- `tools/`: 스크립트가 호출하는 보조 도구 — 합성 텐서 생성기, 호스트 메모리 한도 적용 도구, 행 통계량·배정 탐색·비용 모델 분석 도구.
- `test/`: 빠른 확인용 작은 입력(`tiny.tns`).
- `datasets/`: `scripts/datasets.sh`가 만드는 입력 텐서 디렉터리.
- `results/`: 스크립트가 만드는 디렉터리로, 각 실행의 표준 출력이 기록된다.

소스 트리(`include/`, `source/`, `main.cu`, `Makefile`)는 논문 게재 확정 후 소스 코드를 공개할 때 추가한다.
