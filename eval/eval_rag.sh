#!/usr/bin/env bash
set -e
cd "$(dirname "$0")/.."

# No Retrieval — parametric knowledge only (the reference row).
python RAG/eval.py --model qwen2.5:32b --dataset hotpotqa --retrieval none --reasoning cot
python RAG/eval.py --model qwen2.5:32b --dataset hotpotqa --retrieval none --reasoning fot

python RAG/eval.py --model qwen2.5:32b --dataset musique --retrieval none --reasoning cot
python RAG/eval.py --model qwen2.5:32b --dataset musique --retrieval none --reasoning fot

python RAG/eval.py --model qwen2.5:32b --dataset 2wikimqa --retrieval none --reasoning cot
python RAG/eval.py --model qwen2.5:32b --dataset 2wikimqa --retrieval none --reasoning fot

python RAG/eval.py --model qwen2.5:32b --dataset iirc --retrieval none --reasoning cot
python RAG/eval.py --model qwen2.5:32b --dataset iirc --retrieval none --reasoning fot

python RAG/eval.py --model qwen2.5:32b --dataset strategyqa --retrieval none --reasoning cot
python RAG/eval.py --model qwen2.5:32b --dataset strategyqa --retrieval none --reasoning fot

# Single-round — retrieve once with the question, before reasoning.
python RAG/eval.py --model qwen2.5:32b --dataset hotpotqa --retrieval single --reasoning cot
python RAG/eval.py --model qwen2.5:32b --dataset hotpotqa --retrieval single --reasoning fot

python RAG/eval.py --model qwen2.5:32b --dataset musique --retrieval single --reasoning cot
python RAG/eval.py --model qwen2.5:32b --dataset musique --retrieval single --reasoning fot

python RAG/eval.py --model qwen2.5:32b --dataset 2wikimqa --retrieval single --reasoning cot
python RAG/eval.py --model qwen2.5:32b --dataset 2wikimqa --retrieval single --reasoning fot

python RAG/eval.py --model qwen2.5:32b --dataset iirc --retrieval single --reasoning cot
python RAG/eval.py --model qwen2.5:32b --dataset iirc --retrieval single --reasoning fot

python RAG/eval.py --model qwen2.5:32b --dataset strategyqa --retrieval single --reasoning cot
python RAG/eval.py --model qwen2.5:32b --dataset strategyqa --retrieval single --reasoning fot

# IRCoT — retrieve again after every CoT sentence, with that sentence as the query.
python RAG/eval.py --model qwen2.5:32b --dataset hotpotqa --retrieval ircot --reasoning cot
python RAG/eval.py --model qwen2.5:32b --dataset hotpotqa --retrieval ircot --reasoning fot

python RAG/eval.py --model qwen2.5:32b --dataset musique --retrieval ircot --reasoning cot
python RAG/eval.py --model qwen2.5:32b --dataset musique --retrieval ircot --reasoning fot

python RAG/eval.py --model qwen2.5:32b --dataset 2wikimqa --retrieval ircot --reasoning cot
python RAG/eval.py --model qwen2.5:32b --dataset 2wikimqa --retrieval ircot --reasoning fot

python RAG/eval.py --model qwen2.5:32b --dataset iirc --retrieval ircot --reasoning cot
python RAG/eval.py --model qwen2.5:32b --dataset iirc --retrieval ircot --reasoning fot

python RAG/eval.py --model qwen2.5:32b --dataset strategyqa --retrieval ircot --reasoning cot
python RAG/eval.py --model qwen2.5:32b --dataset strategyqa --retrieval ircot --reasoning fot
