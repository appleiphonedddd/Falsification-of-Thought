<div align="center">

# 🧠 Falsification-of-Thought (FoT)

**Falsification-of-Thought for Large Language Model Reasoning via Metamorphic Testing**

[![Python](https://img.shields.io/badge/Python-3.11-3776AB?logo=python&logoColor=white)](https://www.python.org/)
[![CUDA](https://img.shields.io/badge/CUDA-12.8-76B900?logo=nvidia&logoColor=white)](https://developer.nvidia.com/cuda-toolkit)
[![Ollama](https://img.shields.io/badge/Local%20LLM-Ollama-FF6B35)](https://ollama.com/)
[![License](https://img.shields.io/badge/License-Apache%202.0-blue)](LICENSE)

</div>

---

## Overview

This repository contains the implementation of **Falsification-of-Thought (FoT)**, an inference-time reasoning framework that searches for counter-evidence against candidate answers through executable falsification and metamorphic testing, followed by witness-guided repair without additional model training.

---

## Methodology

FoT consists of three core operators:

| Operator | Description |
|---|---|
| **SOLVE** | Generates an initial candidate answer. |
| **FALSIFY** | Searches for counter-evidence using executable checkers or metamorphic relations. |
| **REPAIR** | Revises the candidate based on the observed witness and witness history. |

FoT operates under two falsification regimes:

- **Executable Falsification:** Uses task-specific checkers to identify concrete failures in candidate answers.
- **Metamorphic Falsification:** Independently solves transformed problem instances and identifies inconsistencies through predefined metamorphic relations and orbit-majority agreement.

The process iterates until no falsifying witness is found or the inference budget is exhausted.

Surviving falsification does not constitute a proof of correctness.

---

## 📋 Experimental Environment

| Component | Specification |
|---|---|
| OS | Ubuntu 24.04 |
| GPU | NVIDIA L40S × 2 |
| CUDA | 12.8 |
| Python | 3.11.14 |
| LLM Serving | Ollama |
| Quantization | Q4_K_M |

The above specifications represent the experimental environment used in the paper rather than minimum hardware requirements.

---

## 🗂️ Baseline Methods

| Baseline | Key Idea | Reference |
|---|---|---|
| **Standard** | Direct question answering | [Brown et al., NeurIPS 2020](https://papers.nips.cc/paper_files/paper/2020/file/1457c0d6bfcb4967418bfb8ac142f64a-Paper.pdf) |
| **Zero-Shot CoT** | Step-by-step reasoning | [Kojima et al., NeurIPS 2022](https://openreview.net/pdf?id=e2TBb5y0yFf) |
| **Tree-of-Thought (ToT)** | Exploration and evaluation of multiple reasoning paths | [Yao et al., NeurIPS 2023](https://openreview.net/pdf?id=5Xc1ecxO1h) |
| **Graph-of-Thought (GoT)** | Graph-structured reasoning and aggregation | [Besta et al., AAAI 2024](https://ojs.aaai.org/index.php/AAAI/article/view/29720) |
| **Buffer-of-Thought (BoT)** | Retrieval and reuse of thought templates | [Yang et al., NeurIPS 2024](https://openreview.net/pdf?id=ANO1i9JPtb) |
| **Reversal-of-Thought (RoT)** | Preference-guided reverse reasoning | [Yuan et al., ACL 2025](https://aclanthology.org/2025.acl-long.955.pdf) |

---

## ⚡ Quick Start

### Step 1 — Create Environment

```bash
# Clone the repository
git clone https://github.com/appleiphonedddd/Prompt-based-Reasoning.git

# Enter the repository
cd Prompt-based-Reasoning

# Create and activate the Conda environment
conda env create -f env.yaml
conda activate Prompt
```

### Step 2a — Local Model

```bash
# First-time GPU and Ollama setup
bash setup_ollama_gpu.sh

# Download the model
docker exec -it ollama ollama pull qwen2.5:32b

# Configure the local API
export API_KEY="ollama"

# Run FoT evaluation
python main.py --model qwen2.5:32b --baseline fot --benchmark gameof24
```

### Step 2b — Cloud Model

```bash
# Configure the API key
export API_KEY="your_key_here"

# Run FoT evaluation
python main.py --model gpt:gpt-4o-mini --baseline fot --benchmark mgsm
```

---

## 🧪 Reproduce the Experiments

Evaluation scripts for FoT, baseline methods, ablation studies, and RAG experiments are provided under [`eval/`](eval/).

### Evaluated Language Models

| Model | Model Identifier |
|---|---|
| Qwen2.5-32B-Instruct | `qwen2.5:32b` |
| Granite4.1-30B-Instruct | `granite4.1:30b` |
| Gemma3-27B-Instruct | `gemma3:27b` |

### Reasoning Benchmarks

| Category | Benchmark |
|---|---|
| Mathematical Reasoning | Game of 24 |
| Mathematical Reasoning | MGSM |
| Mathematical Reasoning | Multi-Step Arithmetic |
| Spatial Reasoning | Geometric Shapes |
| Code Reasoning | CRUXEval |
| Code Reasoning | Python Puzzles |
| Semantic Commonsense | Penguins in a Table |
| Semantic Commonsense | Word Sorting |
| Semantic Commonsense | Date Understanding |
| Semantic Commonsense | Sonnet Writing |
| Semantic Commonsense | Checkmate-in-One |

### Main Experiments

Run the configurations provided in the FoT evaluation script:

```bash
bash eval/eval_fot.sh
```

| Script | Method |
|---|---|
| [`eval/eval_standard.sh`](eval/eval_standard.sh) | Standard prompting |
| [`eval/eval_cot.sh`](eval/eval_cot.sh) | Zero-Shot Chain-of-Thought |
| [`eval/eval_tot.sh`](eval/eval_tot.sh) | Tree-of-Thought |
| [`eval/eval_got.sh`](eval/eval_got.sh) | Graph-of-Thought |
| [`eval/eval_bot.sh`](eval/eval_bot.sh) | Buffer-of-Thought |
| [`eval/eval_rot.sh`](eval/eval_rot.sh) | Reversal-of-Thought |
| [`eval/eval_fot.sh`](eval/eval_fot.sh) | Falsification-of-Thought |

### Ablation Studies

| Script | Description |
|---|---|
| [`eval/eval_ablation_Witness_History.sh`](eval/eval_ablation_Witness_History.sh) | FoT without witness history |
| [`eval/eval_ablation_Majority_Orbit.sh`](eval/eval_ablation_Majority_Orbit.sh) | FoT without the orbit-majority condition |

### Knowledge-Intensive QA

| Script | Description |
|---|---|
| [`eval/eval_rag.sh`](eval/eval_rag.sh) | Evaluation of CoT and FoT under different retrieval strategies |

The RAG experiments include No Retrieval, Single-round Retrieval, and IRCoT across HotpotQA, MuSiQue, 2WikiMQA, IIRC, and StrategyQA.

Evaluation results are saved in `results/`, while RAG evaluation results are saved in `RAG/results/`.

Model configurations and hyperparameters can be adjusted within the corresponding evaluation scripts.

### FoT Hyperparameters

| Parameter | Argument | Default |
|---|---|---|
| Falsify–Repair Budget | `--fot_budget` | 3 |
| Number of Probes | `--fot_probes` | 3 |
| Refutation Threshold | `--fot_tau` | 2 |
| Solve Temperature | `--fot_solve_temp` | 0.0 |
| Falsify Temperature | `--fot_falsify_temp` | 0.7 |
| Repair Temperature | `--fot_repair_temp` | 0.0 |

<details>
<summary><strong>Running a Single Configuration</strong></summary>

```bash
python main.py \
    --model qwen2.5:32b \
    --baseline fot \
    --benchmark mgsm \
    --num_runs 1
```

Available reasoning methods:

- `standard`
- `zerocot`
- `zerocot_single`
- `tot`
- `got`
- `bot`
- `rot`
- `fot`

For BigBenchHard tasks, specify the corresponding subtask:

```bash
python main.py \
    --model qwen2.5:32b \
    --baseline fot \
    --benchmark bigbenchhard \
    --bigbenchhard_task geometric_shapes
```

For additional arguments:

```bash
python main.py --help
```

</details>

<details>
<summary><strong>All 27 BigBenchHard Task Options</strong></summary>

| Category | `--bigbenchhard_task` |
|---|---|
| Boolean / Yes-No | `boolean_expressions` `causal_judgement` `formal_fallacies` `navigate` `sports_understanding` `web_of_lies` |
| Multiple Choice | `date_understanding` `disambiguation_qa` `geometric_shapes` `hyperbaton` `logical_deduction_3` `logical_deduction_5` `logical_deduction_7` `movie_recommendation` `penguins_in_a_table` `reasoning_about_colored_objects` `ruin_names` `salient_translation_error_detection` `snarks` `temporal_sequences` `tracking_shuffled_objects_3` `tracking_shuffled_objects_5` `tracking_shuffled_objects_7` |
| Numeric | `multistep_arithmetic_two` `object_counting` |
| Free-form | `dyck_languages` `word_sorting` |

</details>

---

## 📁 Repository Structure

```text
Prompt-based-Reasoning/
├── baseline/
│   ├── FoT/
│   │   ├── fot.py          # Core FoT implementation
│   │   ├── checkers.py     # Executable falsification
│   │   └── relations.py    # Metamorphic relations
│   ├── CoT/
│   ├── ToT/
│   ├── GoT/
│   ├── BoT/
│   ├── RoT/
│   └── Standard/
├── benchmark/              # Reasoning benchmarks
├── models/                 # LLM interfaces
├── eval/                   # Evaluation and ablation scripts
├── RAG/                    # Knowledge-intensive QA experiments
├── casestudy/              # Case studies
├── tests/                  # Test cases
├── utils/                  # Evaluation utilities
├── main.py                 # Main evaluation entry point
├── config.yaml             # Model configuration
├── env.yaml                # Conda environment
└── LICENSE
```

---

## 🔧 Extending the Framework

The framework uses a **Registry Pattern** to support additional language models, reasoning methods, and benchmarks.

<details>
<summary><strong>Add a New Model</strong></summary>

```python
# 1. Create models/my_model.py
from models.base import BaseLLM, LLMResponse

class MyModelClient(BaseLLM):
    def generate(self, prompt: str, temperature: float = 0) -> LLMResponse:
        return LLMResponse(
            content="...",
            model_name=self.model,
            input_tokens=0,
            output_tokens=0
        )

# 2. Register the model in main.py
MODEL_REGISTRY["mymodel"] = MyModelClient
```

</details>

<details>
<summary><strong>Add a New Baseline</strong></summary>

```python
# 1. Create baseline/MyMethod/my_method.py
from baseline.basebaseline import BaseBaseline, BaselineResponse

class MyMethodBaseline(BaseBaseline):
    def run(self, question: str, **kwargs) -> BaselineResponse:
        return self.create_response(
            final_answer="...",
            reasoning_trace="..."
        )

# 2. Register the baseline in main.py
BASELINE_REGISTRY["mymethod"] = (
    MyMethodBaseline,
    lambda a: {}
)
```

</details>

<details>
<summary><strong>Add a New Benchmark</strong></summary>

```python
# 1. Create benchmark/MyBench/mybench.py
from benchmark.datasetbase import DatasetBase

class MyBenchmark(DatasetBase):
    def load_dataset(self): ...

    def get_problem(self, index): ...

    def evaluate_answer(self, prediction, ground_truth): ...

# 2. Register the benchmark in benchmark/__init__.py
DATASET_REGISTRY["mybench"] = (
    MyBenchmark,
    lambda _: {}
)
```

</details>

---

## Citation

**Falsification-of-Thought for Large Language Model Reasoning via Metamorphic Testing**

Submitted to [Information and Software Technology (IST)](https://www.sciencedirect.com/journal/information-and-software-technology).

BibTeX citation will be available upon publication.

---

## License

See [LICENSE](LICENSE) for licensing information.